-- View: vw_movimentacoes
CREATE OR REPLACE VIEW public.vw_movimentacoes AS
SELECT
    N.NUMPED,
    N.NUMNOTA,
    N.NUMTRANS,
    N.CODFILIAL AS "Filial",
    CASE N.POSICAO
           WHEN 'B' THEN 'BLOQUEADO'
           WHEN 'L' THEN 'LIBERADO'
           WHEN 'P' THEN 'PENDENTE'
           WHEN 'F' THEN 'FATURADO'
           WHEN 'C' THEN 'CANCELADO'
    END AS POSICAO,
    N.CODOPER,
    TIPO_DOC.DESCRICAO AS OPERACAO,
    C.CODCLI,
    C.NOME,
    C.FANTASIA,
    C.BAIRRO,
    N.DTEMISSAO,
    COALESCE(N.DTSAIDA, N.DTEMISSAO) AS DTSAIDA,
    N.CODVENDEDOR,
    FUNC.NOME AS VENDEDOR,
    P.CODPROD,
    COALESCE(CEMB.CODBARRA, P.CODBARRA) AS "Cod. Barra",
    COALESCE(CEMB.DESCRICAO, P.DESCRICAO) AS "Descricao",
    P.UNIDADE,
    P.EMBALAGEM,
    P.CODMARCA,
    MARCA_PROD.MARCA AS MARCA,
    P.CODSEC,
    SECAO_PROD.DESCRICAO AS SECAO,
    ROUND(M.QT, 2) AS QT,
    ROUND(M.PUNIT, 2) AS PUNIT,
    ROUND(M.VLPROD, 2) AS VLPROD,
    ROUND(COALESCE(NULLIF(M.CONF_PESO, 0), M.PESO_BRUTO), 4) AS PESO_BRUTO,
    -- Power Query M Code Columns
    ROUND(COALESCE(NULLIF(M.CONF_PESO, 0), M.PESO_BRUTO) / NULLIF(M.QT, 0), 4) AS "PESO MEDIO",
    ROUND(M.VLPROD / NULLIF(COALESCE(NULLIF(M.CONF_PESO, 0), M.PESO_BRUTO), 0), 4) AS "PUNIT/KG"
FROM
    erp_replica.msnf N
    JOIN erp_replica.msmov M          ON N.NUMTRANS  = M.NUMTRANS
    LEFT JOIN erp_replica.mscliente C ON N.CODCLI    = C.CODCLI
    LEFT JOIN erp_replica.msproduto P ON M.CODPROD   = P.CODPROD
    LEFT JOIN erp_replica.mscodbarra CEMB 
           ON CEMB.CODPROD      = P.CODPROD
          AND CEMB.DTEXCLUSAO   IS NULL
    LEFT JOIN erp_replica.mstipodoc TIPO_DOC 
           ON TIPO_DOC.CODOPER  = N.CODOPER
    LEFT JOIN erp_replica.msfunc FUNC 
           ON FUNC.MATRICULA    = N.CODVENDEDOR
    LEFT JOIN erp_replica.msmarca MARCA_PROD 
           ON MARCA_PROD.CODMARCA = P.CODMARCA
    LEFT JOIN erp_replica.mssecao SECAO_PROD 
           ON SECAO_PROD.CODSEC   = P.CODSEC
WHERE
    M.DTCANCEL IS NULL;

-- View: vw_financeiro
CREATE OR REPLACE VIEW public.vw_financeiro AS
WITH parcelas AS (
    SELECT 
        p.id AS idparcela, 
        p.idlanc, 
        p.numparcela, 
        l.codcli, 
        c.nome AS cliente, 
        p.valor, 
        p.dtvenc, 
        p.dtpagto, 
        p.vpago, 
        l.historico, 
        cc.id AS idcodconta, 
        cc.conta
    FROM 
        erp_replica.msparcelas p
        JOIN erp_replica.mslanc l ON p.idlanc = l.idlanc
        JOIN erp_replica.mscliente c ON l.codcli = c.codcli
        JOIN erp_replica.mscob b ON p.codcob = b.codcob
        JOIN erp_replica.msconta cc ON COALESCE(p.idcodconta, l.idcodconta) = cc.id
    WHERE 
        COALESCE(b.restrita, 'N') = 'N'
),
rateios AS (
    SELECT 
        lr.idparcela,
        lr.idcentrocusto,
        cc.centrocusto,
        lr.percrateio,
        lr.percrateio * p.valor / 100 AS vlrateado
    FROM 
        erp_replica.mslancrateio lr
        JOIN erp_replica.mscentrocusto cc ON lr.idcentrocusto = cc.id
        JOIN erp_replica.msparcelas p ON lr.idparcela = p.id
        JOIN erp_replica.mslanc l ON p.idlanc = l.idlanc
        JOIN erp_replica.msrateiocc rc ON rc.idcodconta = COALESCE(p.idcodconta, l.idcodconta)
                           AND rc.idcentrocusto = cc.id
    UNION ALL
    SELECT 
        CAST(p.id AS INTEGER) AS idparcela,
        rc.idcentrocusto,
        cc.centrocusto,
        rc.percrateio,
        CAST(NULL AS NUMERIC) AS vlrateado
    FROM 
        erp_replica.msrateiocc rc
        JOIN erp_replica.mscentrocusto cc ON rc.idcentrocusto = cc.id
        JOIN erp_replica.msparcelas p ON rc.idcodconta = p.idcodconta
    WHERE 
        cc.id NOT IN (
            SELECT x.idcentrocusto FROM erp_replica.mslancrateio x
        )
),
lanc AS (
    SELECT 
        CASE 
            WHEN p.dtpagto IS NOT NULL AND COALESCE(p.vpago,0)>0 AND DATE_TRUNC('day', p.dtpagto) <= DATE_TRUNC('day', p.dtvenc) THEN 'Pago Em Dia'
            WHEN p.dtpagto IS NOT NULL AND COALESCE(p.vpago,0)>0 AND DATE_TRUNC('day', p.dtpagto) > DATE_TRUNC('day', p.dtvenc) THEN 'Pago Com Atraso'
            WHEN p.dtpagto IS NOT NULL AND COALESCE(p.vpago,0)<=0 THEN 'Baixado'
            WHEN p.dtpagto IS NULL AND DATE_TRUNC('day', p.dtvenc) >= CURRENT_DATE THEN 'Em Aberto'
            WHEN p.dtpagto IS NULL AND DATE_TRUNC('day', p.dtvenc) < CURRENT_DATE THEN 'Vencido'
        END AS situacao,

        p.idlanc, p.dtpagto, p.vpago, p.codcob, cb.cobranca, p.dtvenc, p.id, p.numparcela, p.vllancoriginal,
        p.idbordero, p.codfornec, p.txantecip, p.dtbordero, p.codbanco_custodia,
        p.idparcelaorig, COALESCE(p.dtcompetencia, l.dtcompetencia) as dtcompetencia, 
        p.valor, p.dtcompensado, p.vldesconto, p.vljuros, p.vlacrescimo,
        p.vlencargos, p.vloriginal, p.percmulta, p.percjuros, p.idbaixa, 
        COALESCE(p.idprojeto, l.idprojeto) as idprojeto,
        COALESCE(p.confirmado, 'Não') AS confirmado, p.chq_numcheque, p.codrotinabaixa,
        p.codfuncbaixa, COALESCE(p.codvendedor, n.codvendedor) as codvendedor,
        COALESCE(p.tipolanc, l.tipolanc, 'C') as tipo_conf_prov,
        COALESCE(p.idcodconta, l.idcodconta) as idcodconta, p.moeda, p.duplicata,
        p.obsparcela, p.bol_codbarra, p.bol_linhadigitavel, p.idcheque, p.dtassinatura,
        p.caminho_imagem, p.tef_numdoc, p.tef_nsu, p.tef_numautorizacao, p.dtacertocx,
        p.codbanco_baixa, b.nome AS banco_nome,
        COALESCE(p.vpago, 0) AS vlliquido,
        l.tiporp, l.dtlanc,
        l.idlancorig, l.dtemissao, l.codfilial,
        l.numtrans, COALESCE(n.numnota,p.numnota,l.numnota) as numnota, l.historico, l.historico2, l.codfunclanc,
        l.numtrans_orig, l.codcli, l.codrotinalanc, COALESCE(n.numcar,l.numcar) as numcar,
        NULL AS prazomedio,
        n.numped, n.numnegociacao,
        n.dsaient, n.dtentrega, n.dtcancel,
        n.numprotocolo_envio, n.numprotocolo_canc, n.situacaonfe, n.status,

        r.idcentrocusto,
        r.centrocusto,
        r.percrateio,
        r.vlrateado,

        CASE
            WHEN N.dtcancel IS NULL AND N.numprotocolo_envio IS NOT NULL THEN 'Aprovada'
            WHEN N.dtcancel IS NULL AND N.numprotocolo_envio IS NULL AND N.situacaonfe IS NOT NULL THEN 'Pendente'
            WHEN N.dtcancel IS NULL AND N.numprotocolo_envio IS NULL AND N.situacaonfe IS NULL AND N.status IN ('C', 'A') THEN 'Não Enviada'
            WHEN N.dtcancel IS NOT NULL AND N.numprotocolo_canc IS NOT NULL THEN 'Cancelada'
        END AS NFE,

        CASE WHEN COALESCE(n.numtrans,0) = 0 THEN 'Não' ELSE 'Sim' END as conciliado,
        COALESCE(c.codcliprinc, c.codcli) as codcliprinc, 
        c.nome as parceiro, c.celular, c.fantasia, c.email, c.codcidade, c.uf,
        cc.conta,

        CASE 
            WHEN l.tiporp = 'P' THEN -p.valor 
            ELSE p.valor 
        END AS valor_financeiro,

        CASE 
            WHEN l.tiporp = 'P' THEN -COALESCE(p.vpago, 0) 
            ELSE COALESCE(p.vpago, 0) 
        END AS vlpago_financeiro

    FROM erp_replica.msparcelas p
    JOIN erp_replica.mscob cb ON cb.codcob = p.codcob 
        AND p.codcob NOT IN ('DESD', 'CANC', 'TROCO', 'JURO','DESC','ACRES','PERDA', 'CRED', 'BNF')
    JOIN erp_replica.mslanc l ON l.idlanc = p.idlanc 
    LEFT JOIN erp_replica.mscliente c ON l.codcli = c.codcli
    LEFT JOIN erp_replica.msnf n ON l.numtrans = n.numtrans 
    LEFT JOIN erp_replica.msbanco b ON b.codbanco = p.codbanco_baixa
    LEFT JOIN erp_replica.msconta cc ON COALESCE(p.idcodconta, l.idcodconta) = cc.id
    LEFT JOIN rateios r ON p.id = r.idparcela

    WHERE 
        l.tiporp <> 'E'
        AND (
            (p.dtpagto IS NOT NULL
             AND p.dtpagto >= '2024-01-01'::DATE
             AND p.dtpagto <  '2100-01-01'::DATE
             AND (b.nome IS NULL OR b.nome NOT IN ('CAIXA AJUSTE', 'CAIXA MOTORISTA', 'Temporario'))
            )
            OR
            (p.dtpagto IS NULL
             AND p.dtvenc >= '2024-01-01'::DATE
             AND p.dtvenc <  '2100-01-01'::DATE
            )
        )
)

SELECT 
    x.id,
    x.codcliprinc AS "Cod.Parceiro",
    x.fantasia AS "Fantasia",
    x.parceiro AS "Parceiro",
    x.idcodconta AS "Id.Conta",
    x.conta AS "Conta",
    x.numnota AS "NºNota",
    x.dtcompetencia AS "Dt.Competência",
    x.dtemissao AS "Dt.Emissão",
    x.dtvenc AS "Dt.Venc",
    x.valor_financeiro AS "Valor",
    x.dtpagto AS "Dt.Pagto",
    x.vlpago_financeiro AS "Vl.Pago",
    x.historico AS "Histórico",
    x.codbanco_baixa AS "Cod.Banco",
    CASE 
        WHEN x.banco_nome = 'TESOURARIA' THEN 'Sim' 
        WHEN x.conciliado = 'Sim' THEN 'Sim' 
        ELSE 'Não' 
    END AS "Concil.",
    COALESCE(x.codbanco_baixa::text, '') || ' - ' || COALESCE(x.banco_nome, '') AS "Banco",
    x.codcob AS "Cod.Cob",
    x.cobranca AS "Cobrança",
    x.numparcela AS "NºParcela",
    x.codfilial AS "Cod.Filial",
    x.numped AS "NºPedido",
    x.tipo_conf_prov AS "Tipo Conf./Prov.",
    x.numtrans AS "NºTransação",
    x.tiporp AS "Tipo Lanc.",
    x.idcentrocusto AS "Cod.CentroCusto",
    x.centrocusto AS "Centro de Custo"
FROM lanc x;
