CREATE OR REPLACE VIEW public.vw_financeiro AS
with
-- 1. Mapeamento de Contas Correntes para evitar duplicidade de linhas por evento
fin_cc as (
select
	fl.idfinanceiro as financeiro_id,
	MAX(cl.idcontacorrente) as idcontacorrente,
	MAX(cc.descricao) as contacorrente
from
	financeirolancamento fl
left join contacorrentelancamento cl
        on
	cl.evento = fl.evento
left join contacorrente cc
        on
	cc.id = cl.idcontacorrente
group by
	fl.idfinanceiro
),
-- 2. Pagamentos do PDV (Origem: Operação/Pagamento)
pag_raw as (
select
	coalesce(e.nome, 'CONSUMIDOR') as cliente,
	o.numeronfce,
	p.idoperacao,
	p.documento as documento_pagamento,
	p.nomefinalizador,
	p.valorparcela::numeric as valorparcela,
	o.id as operacao_id,
	o.data::date as data_mov,
	o.data::date as vencimento,
	o.data::date as pagamento,
	'Vendas'::text as planocontas,
	71::bigint as idplanocontas
from
	pagamento p
join operacao o
        on
	o.id = p.idoperacao
left join entidade e
        on
	e.codigo = o.cliente
where
	o.cancelado::text <> '1'
	and o.statusnfce::text = '1'
	and p.valorparcela::numeric > 0
	and o.modelonfce::text = '65'
	and not exists (
	select
		1
	from
		financeiro f
	where
		f.documento::text = p.documento::text
		and f.tipoorigem = 1
		and f.idorigem = o.id
        )
),
-- 3. Normalização das Formas de Pagamento do PDV
pag_norm as (
select
	case
		when UPPER(regexp_replace(unaccent(BTRIM(nomefinalizador)), '\s+', ' ', 'g')) like 'PIX%' then 'PIX'
		when UPPER(regexp_replace(unaccent(BTRIM(nomefinalizador)), '\s+', ' ', 'g')) in ('POS CREDITO', 'CREDITO', 'CARTAO CREDITO') then 'POS Crédito'
		when UPPER(regexp_replace(unaccent(BTRIM(nomefinalizador)), '\s+', ' ', 'g')) in ('POS DEBITO', 'DEBITO', 'CARTAO DEBITO') then 'POS Débito'
		when UPPER(regexp_replace(unaccent(BTRIM(nomefinalizador)), '\s+', ' ', 'g')) = 'CREDIARIO' then 'Crediário'
		else BTRIM(nomefinalizador)
	end as forma,
	operacao_id,
	documento_pagamento,
	valorparcela,
	data_mov,
	vencimento,
	pagamento,
	numeronfce,
	cliente,
	idplanocontas,
	planocontas
from
	pag_raw
),
-- 4. Detalhe de NFC-e (PDV) ->  pagamentos que NÃO têm financeiro
nfce_detalhe as (
select
	null::text as status,
	'NFC-e (PDV)'::text as origem,
	p.data_mov as data_movimento,
	p.vencimento as vencimento,
	p.pagamento as pagamento,
	p.idplanocontas::bigint as idplanocontas,
	p.planocontas::text as planocontas,
	null::bigint as idcontacorrente,
	null::text as contacorrente,
	null::text as cod_parceiro,
	p.cliente::text as nome_parceiro,
	p.documento_pagamento::text as documento,
	p.operacao_id::bigint as id_documento,
	p.forma::text as forma,
	p.valorparcela::numeric as valor_total,
	0::numeric as valorpagorecebido,
	null::text as tipo,
	null::text as historico
from
	pag_norm p
),
-- 5. Financeiro 
fin_core as (
select
	f.id as financeiro_id,
	f.idorigem,
	f.documento,
	f.emissao::date as data_movimento,
	f.vencimento,
	f.pagamento,
	f.idcodigocontabil,
	f.identidade,
	f.status,
	coalesce(f.valorpagorecebido, 0)::numeric as valorpagorecebido,
	f.tipo,
	f.historico,
	coalesce(t.descricao, 'Sem Tipo') as forma_raw
from
	financeiro f
left join tipodocumentofinanceiro t
        on
	t.id = f.idtipodocumentofinanceiro
),

fin_com_nota as (
select
	fc.*,
	nf.id as nfe_id,
	nf.numeronotafiscal,
	e.codigo as cod_parceiro,
	e.nome as nome_parceiro
from
	fin_core fc
left join notafiscal nf
        on
	nf.id = fc.idorigem
left join entidade e
        on
	e.id = coalesce(nf.identidade, fc.identidade)
),
-- 6. Detalhe do Financeiro Geral
fin_detalhe as (
select
	f.status::text as status,
	'Financeiro (NF-e/Manual)'::text as origem,
	f.data_movimento as data_movimento,
	f.vencimento as vencimento,
	f.pagamento as pagamento,
	p.id::bigint as idplanocontas,
	p.nome::text as planocontas,
	ccx.idcontacorrente::bigint as idcontacorrente,
	ccx.contacorrente::text as contacorrente,
	f.cod_parceiro::text as cod_parceiro,
	f.nome_parceiro::text as nome_parceiro,
	coalesce(f.numeronotafiscal::text, f.documento::text) as documento,
	f.financeiro_id::bigint as id_documento,
	case
		when UPPER(regexp_replace(unaccent(BTRIM(f.forma_raw)), '\s+', ' ', 'g')) like 'PIX%' then 'PIX'
		when UPPER(regexp_replace(unaccent(BTRIM(f.forma_raw)), '\s+', ' ', 'g')) = 'CREDIARIO' then 'Crediário'
		when UPPER(regexp_replace(unaccent(BTRIM(f.forma_raw)), '\s+', ' ', 'g')) in ('POS CREDITO', 'CREDITO', 'CARTAO CREDITO') then 'POS Crédito'
		when UPPER(regexp_replace(unaccent(BTRIM(f.forma_raw)), '\s+', ' ', 'g')) in ('POS DEBITO', 'DEBITO', 'DEBITO', 'CARTAO DEBITO') then 'POS Débito'
		else BTRIM(f.forma_raw)
	end::text as forma,
	f.valorpagorecebido::numeric as valor_total,
	f.valorpagorecebido::numeric as valorpagorecebido,
	f.tipo::text as tipo,
	f.historico::text as historico
from
	fin_com_nota f
left join planocontas p
        on
	p.id = f.idcodigocontabil
left join fin_cc ccx
        on
	ccx.financeiro_id = f.financeiro_id
),

final as (
select
	*
from
	nfce_detalhe
union all
select
	*
from
	fin_detalhe
)

select
	status,
	origem,
	data_movimento,
	vencimento,
	pagamento,
	idplanocontas,
	planocontas,
	idcontacorrente,
	contacorrente,
	cod_parceiro,
	nome_parceiro,
	documento,
	id_documento,
	forma,
	valor_total,
	valorpagorecebido,
	tipo,
	historico
from
	final
order by
	data_movimento,
	origem,
	documento
