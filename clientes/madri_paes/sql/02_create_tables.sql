--
-- PostgreSQL database dump
--

\restrict 7e7sz1DTc2S312G1v2j2Bdtz4Qfu9kwHFPgrs0BYZjq0cca5Mo2RVX2scHCkRl3

-- Dumped from database version 13.16
-- Dumped by pg_dump version 16.13

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: notafiscal; Type: TABLE; Schema: public; Owner: replica
--

CREATE TABLE public.notafiscal (
    id bigint NOT NULL,
    tipodocumento character varying(2),
    idfilial bigint,
    identidade bigint,
    numeronotafiscal character varying(11),
    documentoorigem bigint,
    idrepresentante bigint,
    idcfop bigint,
    descricaocfop character varying(1024),
    baseicms numeric(12,2) DEFAULT 0.00,
    icms numeric(12,2) DEFAULT 0.00,
    baseicmssubstituicao numeric(12,2) DEFAULT 0.00,
    icmssubstituicao numeric(12,2) DEFAULT 0.00,
    acrescimosproduto numeric(12,2) DEFAULT 0.00,
    descontoproduto numeric(12,2),
    razaosocial character varying(60),
    endereco character varying(60),
    bairro character varying(50),
    complemento character varying(50),
    cep character varying(9),
    idcidade bigint,
    cidade character varying(50),
    estado character(2),
    cnpjcpf character varying(20),
    inscricaoestadual character varying(20),
    totalproduto numeric(12,2) DEFAULT 0.00,
    frete numeric(12,2) DEFAULT 0.00,
    seguro numeric(12,2) DEFAULT 0.00,
    outrasdespesas numeric(12,2) DEFAULT 0.00,
    extra numeric(12,2),
    ipi numeric(12,2) DEFAULT 0.00,
    totalservicos numeric(12,2),
    acrescimoservicos numeric(12,2) DEFAULT 0.00,
    descontoservicos numeric(12,2) DEFAULT 0.00,
    iss numeric(12,2) DEFAULT 0.00,
    idtransportadora bigint,
    nometransportadora character varying(60),
    cnpjcpftransportadora character varying(18),
    enderecotransportadora character varying(60),
    idcidadetransportadora bigint,
    cidadetransportadora character varying(50),
    estadotransportadora character(2),
    inscricaoestadualtransportadora character varying(20),
    tipofrete smallint,
    placaveiculo character varying(8),
    estadoveiculo character(2),
    quantidade numeric(15,6),
    especie character varying(60),
    marca character varying(60),
    numero character varying(60),
    pesobruto public.peso DEFAULT 0.000,
    pesoliquido public.peso DEFAULT 0.000,
    status smallint,
    informacoescomplementaresgeradas text,
    emissao date,
    entradasaida date,
    horasaida time without time zone,
    datahoransu timestamp without time zone,
    nsu integer DEFAULT 0,
    valortotalnota numeric(12,2),
    impresso smallint,
    tipoemissao character(1),
    codigoantecipacaotributaria smallint,
    serie character varying(6),
    telefone character varying(40),
    funrural numeric(12,2),
    idestado bigint,
    descontosubtotal numeric(12,2),
    modelo character varying(4),
    pautapreco smallint,
    idestadotransportadora bigint,
    idestadoveiculo bigint,
    proprio smallint,
    avista numeric(12,2),
    aprazo numeric(12,2),
    numeroendereco character varying(6),
    chavenfe character varying(50),
    recibotransmissaonfe character varying(18),
    codigostatustransmissaonfe smallint,
    mensagemtransmissaonfe text,
    protocolonfe character varying(18),
    codigostatusprotocolonfe smallint,
    mensagemprotocolonfe text,
    recebimentonfe character varying(30),
    cancelamento timestamp without time zone,
    justificativacancelamentonfe character varying(255),
    idmotivodesconto bigint,
    notaempenho character varying(22),
    pedido character varying(60),
    contrato character varying(60),
    idoperacao bigint,
    dinheiro numeric(12,2),
    cheque numeric(12,2),
    devolucao numeric(12,2),
    financiado numeric(12,2),
    outros numeric(12,2),
    idtipodocumento bigint,
    idcondicaopagto bigint,
    transferencia smallint,
    tipoambientenfe smallint,
    enderecoentrega character varying(60),
    complementoentrega character varying(60),
    bairroentrega character varying(50),
    idcidadeentrega bigint,
    cepentrega character varying(9),
    numeroenderecoentrega character varying(6),
    telefoneentrega character varying(40),
    celularentrega character varying(40),
    idestadoentrega bigint,
    idnotareferenciada bigint,
    informacoescomplementarespersonalizadas text,
    retencaoiss numeric(12,2),
    pis numeric(12,2),
    cofins numeric(12,2),
    impostorenda numeric(12,2),
    inss numeric(12,2),
    contribuicaosocial numeric(12,2),
    baseiss numeric(12,2),
    idusuarioinclusao bigint,
    idusuarioalteracao bigint,
    datainclusao timestamp without time zone,
    dataalteracao timestamp without time zone,
    arquivoxmlautorizada bytea,
    arquivoxmlcancelada bytea,
    percentualdescontosubtotal numeric(5,2),
    arquivoxmlcontingencia bytea,
    motivocontingencia character varying(256),
    datacontingencia character varying(10),
    horacontingencia character varying(8),
    tipoorigem smallint,
    numeronfse character varying(20),
    valoricmsoutras numeric(12,2),
    valoricmsisenta numeric(12,2),
    aliquotaicms numeric(12,2),
    naturezaoperacaoconhecimentotransporte character varying(5),
    percentualcomissaofaturamento numeric(5,2),
    percentualcomissaoquitacao numeric(5,2),
    idnotafiscaltransferenciadestino bigint,
    despesasimportacao numeric(12,2),
    idpais bigint,
    numerodi character varying(15),
    datadi date,
    localdesembaraco character varying(60),
    idestadodesembaraco bigint,
    datadesembaraco date,
    codigoexportador character varying(60),
    numerodrawback character varying(20),
    tipodocumentoimportacao smallint,
    baseicmsdiferido numeric(12,2),
    icmsdiferido numeric(12,2),
    currenttimemillis bigint,
    idserie bigint,
    cstpiscofinsconhecimento character varying(2),
    basepiscofinsconhecimento numeric(12,2),
    indicadornaturezafrete smallint,
    naturezabasecalculocredito character varying(2),
    aliquotapisconhecimento numeric(12,2),
    aliquotacofinsconhecimento numeric(12,2),
    ietransportadora character varying(20),
    infocompgerada text,
    infocomppersonalizada text,
    arquivoxmlnotaoriginal bytea,
    cfopconhecimentotransporte character varying(5),
    idnotafiscaltransfdestino bigint,
    datapedido date,
    diafaturamentocontrato smallint,
    alterado smallint,
    idnotarelacionadaconhecimento bigint,
    idbasecalculocredito bigint,
    idtipocredito bigint,
    possuicartacorrecao smallint,
    impostoimportacao numeric(12,2),
    consumoenergia character varying(2),
    tipoligacao character varying(2),
    tipotensao character varying(2),
    tipoassinante character varying(2),
    consumoagua character varying(2),
    baseicmsnaoaproveitado numeric(12,2),
    icmsnaoaproveitado numeric(12,2),
    baseicmsstanterior numeric(12,2),
    valoricmsstanterior numeric(12,2),
    dataemissaonotaprodutor date,
    numeroserienotaprodutor character varying(3),
    numeronotaprodutor character varying(9),
    infofisco text,
    notafiscalseraentregue smallint,
    statuscarga smallint,
    notafiscalseraretirada smallint,
    statusretirada smallint,
    canceladoporevento smallint,
    notadesagregacaoinsumos smallint,
    iddocumentoconsignacao bigint,
    tipodocumentoconsignacao smallint,
    idnotaentradaconsignacao bigint,
    consignacaogerada smallint,
    dataextemporanea date,
    classeconsumoenergia character varying(2),
    classeconsumogas character varying(2),
    classeconsumoagua character varying(2),
    classeconsumocomunicacao character varying(2),
    numerocheque character varying(20),
    vencimentocheque date,
    idbancocheque bigint,
    agenciabancocheque character varying(10),
    numerocontacorrentebancocheque character varying(10),
    cpfcnpjemitentecheque character varying(20),
    nomeemitentecheque character varying(60),
    impostoaproximado numeric(12,2),
    observacao text,
    conferenciafinanceira smallint,
    conferenciafisica smallint,
    idobservacaolancamentofiscal bigint,
    cnpjcpfentrega character varying(18),
    idoperacaofiscal bigint,
    posavista numeric(12,2),
    posaprazo numeric(12,2),
    taxasiscomex numeric(12,2),
    formaemissaonfe smallint,
    datahoraemissao timestamp without time zone,
    datahoraentradasaida timestamp without time zone,
    modelodocumentoreferenciado character varying(10),
    chavedocumentoreferenciado character varying(44),
    numerodocumentoreferenciado character varying(11),
    seriedocumentoreferenciado character varying(6),
    coodocumentoreferenciado integer,
    pdvdocumentoreferenciado smallint,
    datadocumentoreferenciado date,
    valorimpostosincentivados numeric(12,2),
    valorpisincentivado numeric(12,2),
    valorcofinsincentivado numeric(12,2),
    valoricmsincentivado numeric(12,2),
    mediaaliquotapisincentivado numeric(12,2),
    mediaaliquotacofinsincentivado numeric(12,2),
    mediaaliquotaicmsincentivado numeric(12,2),
    tipoviatransporteinternacional smallint,
    valorafrmm numeric(12,2),
    formaintermedioimportacao smallint,
    numeroregistroexportacao character varying(12),
    chavenferecebidaexportacao character varying(44),
    localsaidapais character varying(60),
    localdespacho character varying(60),
    idestadosaidapais bigint,
    identidadefilialanterior bigint,
    datavencimentocontrato date,
    linknfse text,
    codigoautenticidadenfse character varying(255),
    numeroloteenvio integer,
    numerolotecancelamento integer,
    csticmsconhecimento character varying(3),
    csticmssnconhecimento character varying(3),
    percentualredbaseicmsconhec numeric(5,2),
    ecfseriedocumentoreferenciado character varying(20),
    finalidadeemissaonfe smallint,
    modelonotaprodutor character varying(2),
    icmsdestino numeric(12,2),
    icmsremetente numeric(12,2),
    icmsfundopobreza numeric(12,2),
    basecalculoicmsdifal numeric(12,2),
    tipocontribuinte smallint,
    consumidorfinal smallint,
    conferencia smallint,
    idusuarioconffinanceira bigint,
    dataconffinanceira timestamp without time zone,
    idusuarioconfcega bigint,
    dataconfcega timestamp without time zone,
    idcidadeprestacaoservico bigint,
    idestadoprestacaoservico bigint,
    tiponotadocumentoreferenciado character varying(3),
    origemprincipal integer,
    transferenciaentradaautomatica smallint,
    idlocalestoqueentradatransf bigint,
    idrepresentante2 bigint,
    idlocalestoque bigint,
    idbeneficiador bigint,
    idclientedobeneficiador bigint,
    icmsfundopobrezainterno numeric(12,2),
    icmsfundopobrezainternonaoapro numeric(12,2),
    icmsfundopobrezast numeric(12,2),
    devolucaoautomatica smallint,
    latitude numeric(10,7),
    longitude numeric(10,7),
    numeroenderecotransportadora character varying(6),
    infofiscogerada text,
    valorvendor numeric(12,2),
    tipotelefone smallint,
    protocoloepec character varying(50),
    deposito numeric(12,2),
    pix numeric(12,2),
    carteiradigital numeric(12,2),
    idcontacorrentedeposito bigint,
    idcontacorrentepix bigint,
    idadmcarteiradigital bigint,
    latitudeentrega numeric(10,7),
    longitudeentrega numeric(10,7),
    baseimpostorenda numeric(12,2),
    basecontribuicaosocial numeric(12,2),
    baseinss numeric(12,2),
    basepisretido numeric(12,2),
    pisretido numeric(12,2),
    basecofinsretido numeric(12,2),
    cofinsretido numeric(12,2),
    arquivoxmlconsultasituacao bytea,
    datahoraconsultasituacao timestamp without time zone,
    arquivoxmldenegada bytea,
    arquivoxmlassinado bytea,
    tiporateioconhecimento smallint,
    percentualcomissaofaturamento2 numeric(5,2),
    percentualcomissaoquitacao2 numeric(5,2),
    idnotafiscalvendaexpedicao bigint,
    arquivoxmleventoepec bytea,
    tipocte character varying(2),
    basefcpstanterior numeric(12,2),
    valorfcpstanterior numeric(12,2),
    idnotadesagregacaoinsumos bigint,
    idlocalestoquesaidatransf bigint,
    precopendente smallint,
    idplanocontas bigint,
    tiporateiocentrocusto smallint,
    datapreparacao date,
    idcidadeobra bigint,
    idestadoobra bigint,
    numeroart character varying(20),
    numerocei character varying(20),
    numeromatricula character varying(20),
    numeroprojeto character varying(20),
    numeroobra character varying(20),
    bairroobra character varying(60),
    complementolocalobra character varying(255),
    logradouroobra character varying(255),
    cepobra character varying(9),
    idestadoorigemconhec bigint,
    idestadodestinoconhec bigint,
    idcidadeorigemconhec bigint,
    idcidadedestinoconhec bigint,
    cnpjemissor character varying(14),
    inddescontosubtotal character varying(1),
    indacrescimosubtotal character varying(1),
    acrescimosubtotal numeric(12,2),
    acrescimocancelamento numeric(12,2),
    ordemdescontoacrescimo character varying(1),
    tipodocumentopaf character varying(1),
    hash bigint,
    cpfcnpjautorizadoxml character varying(20),
    pendenciarps smallint,
    baseicmsefetivo numeric(12,2),
    valoricmsefetivo numeric(12,2),
    valoricmsdesoneradosemdesconto numeric(12,2),
    statusconsignacaoentrada smallint,
    idtransacaofinanceira bigint,
    idintermediadormarketplace bigint,
    presencaconsumidor smallint,
    statusdesagregacao character(1),
    idlocalretirada bigint,
    razaosocialnomeentrega character varying(60),
    emailentrega character varying(60),
    idusuarioliberouatraso bigint,
    idusuarioliberoulimite bigint,
    subserie character varying(3),
    statusconferencia smallint,
    idusuarioconferencia bigint,
    dataconferencia timestamp without time zone,
    movimentacaogravadaconferencia smallint,
    totalqtdicmsmonofasicoproprio numeric(12,2),
    totalicmsmonofasicoproprio numeric(12,2),
    totalqtdicmsmonofasicoretencao numeric(12,2),
    totalicmsmonofasicoretencao numeric(12,2),
    totalqtdicmsmonoretanterior numeric(12,2),
    totalicmsmonoretanterior numeric(12,2),
    ipiorigemdevolucao numeric(12,2),
    baseipiorigemdevolucao numeric(12,2),
    icmsstorigemdevolucao numeric(12,2),
    baseicmsstorigemdevolucao numeric(12,2),
    arquivoxmldps bytea,
    chavedps character varying(42),
    pdfnfsenacional bytea,
    nfsenacional smallint,
    idtranspredesp bigint,
    nometranspredesp character varying(60),
    cnpjcpftranspredesp character varying(18),
    enderecotranspredesp character varying(60),
    numeroenderecotranspredesp character varying(6),
    idcidadetranspredesp bigint,
    cidadetranspredesp character varying(50),
    estadotranspredesp character(2),
    ietranspredesp character varying(20),
    obstranspredesp character varying(128),
    idestadotranspredesp bigint,
    baseicmsstpresumido numeric(12,2),
    valoricmsstpresumido numeric(12,2),
    codigoautorizacaopix character varying(128),
    transmissaopdv smallint,
    pixdinamico smallint,
    tipoemissaoregimeespecial smallint,
    idregimeespecial bigint,
    finalidadenfcom smallint,
    faturamentonfcom smallint,
    tipoguiatransito smallint,
    idestadoguiatransito bigint,
    numeroguiatransito character varying(9),
    serieguiatransito character varying(9),
    idusuarioestornoconferencia bigint,
    basecalculoibscbs numeric(12,2),
    valoribsuf numeric(12,2),
    valoribsmun numeric(12,2),
    valoribs numeric(12,2),
    valorcbs numeric(12,2),
    previsaoentrega date,
    valoribsmonofasicoretido numeric(12,2),
    valorcbsmonofasicoretido numeric(12,2),
    valoribsufdiferido numeric(12,2),
    valoribsmundiferido numeric(12,2),
    valorcbsdiferido numeric(12,2),
    inscricaoimobiliariaobra character varying(30),
    numeroidentificacaoobra character varying(30),
    codigocadimobiliarioobra character varying(8),
    nomeevento character varying(255),
    datainicioevento date,
    datafimevento date,
    codigoidentificadorevento character varying(30),
    numeroenderecoevento character varying(60),
    bairroevento character varying(60),
    complementoevento character varying(156),
    logradouroevento character varying(255),
    cepevento character varying(9),
    idusuariocancelamento bigint
);


ALTER TABLE public.notafiscal OWNER TO postgres;

--
-- Name: COLUMN notafiscal.id; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.id IS 'id da nota fiscal';


--
-- Name: COLUMN notafiscal.tipodocumento; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.tipodocumento IS 'E=Nota fiscal de entrada; S=Nota fiscal de saÃ­da';


--
-- Name: COLUMN notafiscal.idfilial; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.idfilial IS 'id da filial';


--
-- Name: COLUMN notafiscal.identidade; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.identidade IS 'id da entidade';


--
-- Name: COLUMN notafiscal.numeronotafiscal; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.numeronotafiscal IS 'nÃºmero da nota fiscal';


--
-- Name: COLUMN notafiscal.documentoorigem; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.documentoorigem IS 'cÃ³digo do documento de origem';


--
-- Name: COLUMN notafiscal.idrepresentante; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.idrepresentante IS 'id do representante';


--
-- Name: COLUMN notafiscal.idcfop; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.idcfop IS 'id da cfop';


--
-- Name: COLUMN notafiscal.descricaocfop; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.descricaocfop IS 'descriÃ§Ã£o do cfop';


--
-- Name: COLUMN notafiscal.baseicms; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.baseicms IS 'base de cÃ¡lculo do icms';


--
-- Name: COLUMN notafiscal.icms; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.icms IS 'valor do icms da nota';


--
-- Name: COLUMN notafiscal.baseicmssubstituicao; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.baseicmssubstituicao IS 'base de cÃ¡lculo do icms substituiÃ§Ã£o tributÃ¡ria';


--
-- Name: COLUMN notafiscal.icmssubstituicao; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.icmssubstituicao IS 'valor do icms substituiÃ§Ã£o tributÃ¡ria';


--
-- Name: COLUMN notafiscal.acrescimosproduto; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.acrescimosproduto IS 'valor do acrÃ©scimo nos produtos';


--
-- Name: COLUMN notafiscal.descontoproduto; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.descontoproduto IS 'valor do desconto nos produtos';


--
-- Name: COLUMN notafiscal.razaosocial; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.razaosocial IS 'razÃ£o social';


--
-- Name: COLUMN notafiscal.endereco; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.endereco IS 'endereÃ§o';


--
-- Name: COLUMN notafiscal.bairro; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.bairro IS 'bairro';


--
-- Name: COLUMN notafiscal.complemento; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.complemento IS 'complemento';


--
-- Name: COLUMN notafiscal.cep; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.cep IS 'cep';


--
-- Name: COLUMN notafiscal.idcidade; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.idcidade IS 'id da cidade da entidade';


--
-- Name: COLUMN notafiscal.cidade; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.cidade IS 'cidade';


--
-- Name: COLUMN notafiscal.estado; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.estado IS 'estado';


--
-- Name: COLUMN notafiscal.cnpjcpf; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.cnpjcpf IS 'CNPJ ou CPF';


--
-- Name: COLUMN notafiscal.inscricaoestadual; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.inscricaoestadual IS 'inscriÃ§Ã£o estadual';


--
-- Name: COLUMN notafiscal.totalproduto; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.totalproduto IS 'valor total do produtos';


--
-- Name: COLUMN notafiscal.frete; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.frete IS 'valor do frete';


--
-- Name: COLUMN notafiscal.seguro; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.seguro IS 'valor do seguro';


--
-- Name: COLUMN notafiscal.outrasdespesas; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.outrasdespesas IS 'valor de outras despesas';


--
-- Name: COLUMN notafiscal.extra; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.extra IS 'campo extra a ser configurado pelo usuÃ¡rio';


--
-- Name: COLUMN notafiscal.ipi; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.ipi IS 'valor do ipi';


--
-- Name: COLUMN notafiscal.totalservicos; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.totalservicos IS 'valor total dos serviÃ§os';


--
-- Name: COLUMN notafiscal.acrescimoservicos; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.acrescimoservicos IS 'valor do acrÃ©scimo nos serviÃ§os';


--
-- Name: COLUMN notafiscal.descontoservicos; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.descontoservicos IS 'valor do desconto nos serviÃ§os';


--
-- Name: COLUMN notafiscal.iss; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.iss IS 'valor do iss';


--
-- Name: COLUMN notafiscal.idtransportadora; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.idtransportadora IS 'id da transportadora';


--
-- Name: COLUMN notafiscal.nometransportadora; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.nometransportadora IS 'nome da transportadora';


--
-- Name: COLUMN notafiscal.cnpjcpftransportadora; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.cnpjcpftransportadora IS 'CNPJ ou CPF da transportadora';


--
-- Name: COLUMN notafiscal.enderecotransportadora; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.enderecotransportadora IS 'endereÃ§o da transportadora';


--
-- Name: COLUMN notafiscal.idcidadetransportadora; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.idcidadetransportadora IS 'id da cidade da transortadora';


--
-- Name: COLUMN notafiscal.cidadetransportadora; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.cidadetransportadora IS 'cidade da transportadora';


--
-- Name: COLUMN notafiscal.estadotransportadora; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.estadotransportadora IS 'estado da transportadora';


--
-- Name: COLUMN notafiscal.inscricaoestadualtransportadora; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.inscricaoestadualtransportadora IS 'inscriÃ§Ã£o estadual da transportadora';


--
-- Name: COLUMN notafiscal.tipofrete; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.tipofrete IS '0=CIF; 1=FOB';


--
-- Name: COLUMN notafiscal.placaveiculo; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.placaveiculo IS 'placa do veÃ­culo';


--
-- Name: COLUMN notafiscal.estadoveiculo; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.estadoveiculo IS 'UF do veÃ­culo';


--
-- Name: COLUMN notafiscal.quantidade; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.quantidade IS 'quantidade';


--
-- Name: COLUMN notafiscal.especie; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.especie IS 'espÃ©cie da mercadoria';


--
-- Name: COLUMN notafiscal.marca; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.marca IS 'marca da mercadoria';


--
-- Name: COLUMN notafiscal.numero; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.numero IS 'nÃºmero do roda pÃ© da NF';


--
-- Name: COLUMN notafiscal.pesobruto; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.pesobruto IS 'peso bruto da mercadoria';


--
-- Name: COLUMN notafiscal.pesoliquido; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.pesoliquido IS 'peso liquido da mercadoria';


--
-- Name: COLUMN notafiscal.status; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.status IS '0=Normal; 1=Cancelada; 2=Em ediÃ§Ã£o';


--
-- Name: COLUMN notafiscal.informacoescomplementaresgeradas; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.informacoescomplementaresgeradas IS 'informaÃ§Ãµes complementares';


--
-- Name: COLUMN notafiscal.emissao; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.emissao IS 'data de emissÃ£o';


--
-- Name: COLUMN notafiscal.entradasaida; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.entradasaida IS 'data de entrada ou de saÃ­da da nota fiscal';


--
-- Name: COLUMN notafiscal.horasaida; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.horasaida IS 'hora da saÃ­da nota fiscal';


--
-- Name: COLUMN notafiscal.datahoransu; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.datahoransu IS 'data e hora de geraÃ§Ã£o do nsu';


--
-- Name: COLUMN notafiscal.nsu; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.nsu IS 'nÃºmero sequencial Ãºnico';


--
-- Name: COLUMN notafiscal.valortotalnota; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.valortotalnota IS 'valor total da nota';


--
-- Name: COLUMN notafiscal.impresso; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.impresso IS '0=nÃ£o;1=sim';


--
-- Name: COLUMN notafiscal.tipoemissao; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.tipoemissao IS 'Emitente da NF P=Propria; T=Terceiros';


--
-- Name: COLUMN notafiscal.codigoantecipacaotributaria; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.codigoantecipacaotributaria IS '1=efet.p/dest; 2=c/compl.; 3=Margem de Valor Agregado); 4=Efet.c/ MVA (Margem de Valor Agregado); 5=Subst.int.motivada p/reg.esp.de trib ;6=ICMS pago na importaÃ§Ã£o...
0=(BRANCO)-substituto ou p/ substituÃ­do que ';


--
-- Name: COLUMN notafiscal.telefone; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.notafiscal.telefone IS 'telefone';


--
-- Name: operacao; Type: TABLE; Schema: public; Owner: replica
--

CREATE TABLE public.operacao (
    id bigint NOT NULL,
    empresa character varying(4),
    filial character varying(4),
    data date NOT NULL,
    pdv smallint NOT NULL,
    usuario character varying(10),
    sequencia smallint NOT NULL,
    guia character varying(14),
    listapresente character varying(14),
    cliente character varying(14),
    coo integer,
    horainicial timestamp without time zone,
    horafinal timestamp without time zone,
    tipo smallint,
    historico character varying(60),
    atualizacao smallint,
    cancelado smallint,
    canceladousuario character varying(10),
    canceladodata timestamp without time zone,
    valorbruto numeric(12,2),
    arredondamento numeric(12,2),
    descontosubtotal numeric(12,2),
    valorliquido numeric(12,2),
    financiamento numeric(12,2),
    motivodescontosubtotal smallint,
    usuariodescontosubtotal character varying(10),
    offline smallint,
    replicacao smallint,
    centrolucro character varying(3),
    entreganome character varying(60),
    entregacpfcnpj character varying(18),
    entregaendereco character varying(60),
    entreganumero character varying(6),
    entregacomplemento character varying(60),
    entregacep character varying(9),
    entregacidade character varying(50),
    entregaestado character varying(3),
    entregaddd character varying(4),
    entregatelefone character varying(40),
    entregaobservacao character varying(4000),
    entregadata date,
    documento character varying(40),
    ccfgnf integer,
    manualordem character varying(6),
    manualserie character varying(6),
    manualsubserie character varying(6),
    manual smallint,
    consumidorcpfcnpj character varying(20),
    consumidornome character varying(60),
    ecfserie character varying(20),
    ecfmodelo character varying(20),
    ecfproprietario smallint,
    ecftipo character varying(7),
    ecfmarca character varying(20),
    ecfmfadicional character varying(1),
    motivo smallint,
    localhost character varying(20),
    cartaoproprio character varying(20),
    cartaopropriolido smallint,
    hash bigint,
    mesa bigint,
    condicaopagamento character varying(6),
    hash2 character varying(64),
    currenttimemillis bigint,
    entregabairro character varying(50),
    cro smallint,
    emoffline smallint,
    idcontacliente bigint,
    build bigint,
    fechamentocaixa smallint,
    sobracaixa numeric(12,2),
    motivosobracaixa smallint,
    canceladoretaguarda smallint,
    registroimportado smallint,
    senhacartaoproprio smallint,
    erroprocessamento smallint,
    md5 character varying(32),
    cartaofidelidadepontos numeric(12,2),
    sequenciarecebimentocancelado smallint,
    versaounipaf character varying(25),
    nfce smallint,
    modelonfce character varying(4),
    serienfce character varying(4),
    numeronfce character varying(11),
    numerochaveacessonfce integer,
    chaveacessonfce character varying(44),
    statusnfce smallint,
    formaemissaonfce smallint,
    tipoambientenfce smallint,
    xmlnfceautorizado bytea,
    statusretornonfce smallint,
    mensagemretornonfce character varying(200),
    statusprotocolonfce smallint,
    mensagemprotocolonfce character varying(200),
    numeroprotocolonfce character varying(18),
    recibotransmissaonfce character varying(18),
    datahoratransmissaonfce character varying(30),
    xmlnfcecancelamento bytea,
    formaemissaodocumento smallint,
    tipoambiente smallint,
    chaveacesso character varying(44),
    codigochaveacesso character varying(44),
    crz smallint,
    inddescontosubtotal character varying(1),
    indacrescimosubtotal character varying(1),
    acrescimocancelamento numeric(12,2),
    ordemdescontoacrescimo character varying(1),
    numeroprotocolocancelamento character varying(18),
    datahoracancelamentonfce character varying(30),
    consumidorendereco character varying(60),
    consumidornumero character varying(6),
    consumidorcomplemento character varying(60),
    consumidorbairro character varying(50),
    consumidorcep character varying(9),
    consumidoridcidade bigint,
    consumidoridestado bigint,
    consumidortelefone character varying(15),
    idrecebimentocancelado bigint,
    hashcontacliente character varying(40),
    statusprocessamento smallint,
    coorecebimentocancelado integer,
    numerosessao integer,
    satserie character varying(20),
    entregaidcidade bigint,
    entregaidestado bigint,
    tempoautorizacao integer,
    operacaolocal smallint,
    autorizacaolocal smallint,
    uuid character varying(40),
    entregavolumes character varying(256),
    tipoentrega smallint,
    idrota bigint,
    integracao smallint,
    msgadicional text,
    registraproducao smallint,
    danferelatoriogerencial smallint,
    convenioicmsecf smallint,
    vendaabortada smallint,
    descontoitem numeric(12,2),
    descontopromocao numeric(12,2),
    acrescimoitem numeric(12,2),
    entreganumvias integer,
    consumidoridpais bigint,
    cancelarconta smallint,
    iddependente bigint,
    cancelamentoautomatico smallint,
    email character varying(200),
    totalprodutos numeric(12,2),
    totalservicos numeric(12,2),
    statusscanntech smallint,
    cnpjemissor character varying(14),
    tipodocumento smallint,
    pontosabatidos smallint,
    versaonfce smallint,
    idrps bigint,
    rpsavulso smallint,
    valorrepique numeric(12,2),
    baseicmsefetivo numeric(12,2),
    valoricmsefetivo numeric(12,2),
    idfechamento bigint,
    serienfcependente character varying(4),
    numeronfcependente character varying(11),
    chaveacessonfcependente character varying(44),
    statusnfcependente smallint,
    numeroprotocolonfcependente character varying(18),
    xmlnfceautorizadopendente bytea,
    xmlnfcecancelamentopendente bytea,
    protocolocancelamentopendente character varying(18),
    idnfcesubstituta bigint,
    avista numeric(12,2),
    aprazo numeric(12,2),
    datahoracancelamentopendente timestamp without time zone,
    parceirointegracao smallint,
    hashpafnfce bigint,
    horatransmissao timestamp without time zone,
    tipofrete smallint,
    acumularpontosdotz smallint,
    optindotz smallint,
    fechamentolocal smallint,
    clubemercafacil smallint,
    promocaomercafacil character varying(25),
    cpfcnpjintegracao character varying(20),
    frete numeric(12,2),
    idtransportadora bigint,
    web smallint,
    statusaguardarvenda smallint,
    idsobrafalta bigint,
    totalqtdicmsmonoretanterior numeric(12,2),
    totalicmsmonoretanterior numeric(12,2),
    descontointegracao numeric(12,2),
    idlocalestoque bigint,
    qtdenvioscanntech smallint DEFAULT 0,
    uuidoperacaonaofiscal character varying(36),
    usuarioparceirointegracao character varying(60),
    idusuarioalteracaomp bigint,
    datahoraalteracaomp timestamp without time zone,
    tipocontribuinte smallint,
    consumidorie character varying(20),
    sobragerasaida smallint,
    idoperacaorecuperada bigint,
    omitirclientedocfiscal smallint DEFAULT 0,
    msgnfe text,
    idclienteintegracao character varying(36),
    codigorequisicaoexterna character varying(50),
    cnpjrequisicaoexterna character varying(14),
    basecalculoibscbs numeric(12,2),
    valoribsuf numeric(12,2),
    valoribsmun numeric(12,2),
    valoribs numeric(12,2),
    valorcbs numeric(12,2),
    valoribsmonofasicoretido numeric(12,2),
    valorcbsmonofasicoretido numeric(12,2),
    valoribsufdiferido numeric(12,2),
    valoribsmundiferido numeric(12,2),
    valorcbsdiferido numeric(12,2),
    codigovalegas text,
    autorizacaovalegas text,
    identificadortefvalegas text,
    codigoprodutovalegas character varying(60),
    comprovantevalegas text
);


ALTER TABLE public.operacao OWNER TO postgres;

--
-- Name: COLUMN operacao.id; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.operacao.id IS 'id da operaÃ§Ã£o';


--
-- Name: COLUMN operacao.ecftipo; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.operacao.ecftipo IS 'Tipo de ECF';


--
-- Name: COLUMN operacao.ecfmarca; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.operacao.ecfmarca IS 'marca do ecf';


--
-- Name: contacorrente; Type: TABLE; Schema: public; Owner: replica
--

CREATE TABLE public.contacorrente (
    id bigint NOT NULL,
    descricao character varying(50),
    codigo bigint,
    idbanco bigint,
    agencia character varying(25),
    abertura date,
    numeroconta character varying(15),
    gerente character varying(40),
    telefonegerente character varying(20),
    cnpjcpftitular character varying(20),
    observacao character varying(150),
    agenciadv character varying(1),
    contadv character varying(2),
    codigocedente character varying(20),
    codigocedentedv character varying(1),
    carteira character varying(6),
    operacao character varying(5),
    aceite smallint DEFAULT 0,
    nossonumeroseq bigint,
    codigofornecidoagencia character varying(10),
    codigofornecidoagenciadv character varying(2),
    instrucao1 character varying(100),
    instrucao2 character varying(100),
    instrucao3 character varying(100),
    instrucao4 character varying(100),
    especiedocumento character varying(3),
    tamanhocodigobarras smallint DEFAULT 0,
    tipoimpressao smallint DEFAULT 0,
    bancoemiteboleto smallint,
    arquivolicenca character varying(255),
    diasprotesto smallint,
    layoutarquivoremessa character varying(100),
    sequenciaremessa integer,
    outrodadoconfiguracao1 character varying(20),
    outrodadoconfiguracao2 character varying(20),
    layoutarquivoretorno character varying(100),
    layoutboleto character varying(255),
    caixa smallint,
    idfilial bigint,
    codigoinstrucao1 character varying(10),
    codigoinstrucao2 character varying(10),
    codigoinstrucao3 character varying(10),
    currenttimemillis bigint,
    nometitular character varying(20),
    aceitecobrebem character varying(5),
    layoutboletopredefinido character varying(255),
    nomearquivoremessa character varying(50),
    formatoarquivo smallint,
    alturapapelboleto smallint,
    margemsuperiorboleto smallint,
    margemesquerdaboleto smallint,
    naogerarmensagemprotesto smallint,
    naogerarmensagemjuros smallint,
    naogerarmensagemmulta smallint,
    naogerarinstrucaocaixaremessa smallint,
    localpagamentoboleto character varying(200),
    valorinstrucao1 character varying(20),
    valorinstrucao2 character varying(20),
    valorinstrucao3 character varying(20),
    naousarfatorvencimento smallint,
    processaretornonumerodocumento smallint,
    razaosocial character varying(60),
    cnpj character varying(18),
    cep character varying(9),
    idestado bigint,
    idcidade bigint,
    endereco character varying(50),
    numeroendereco character varying(6),
    bairro character varying(50),
    inativo smallint,
    bancogeranossonumero smallint,
    emissaoboleto smallint,
    distribuicaoboleto smallint,
    tipoprotesto smallint,
    tipojuros smallint,
    tipomulta smallint,
    naogerarregistrodetalhe3 smallint,
    postobeneficiario character varying(5),
    tipoimpressaouboleto smallint,
    tipoidentificacaobeneficiario smallint,
    caminhoimagemboleto character varying(255),
    redimensionarimagemboleto smallint,
    tipoidentificacaocliente smallint,
    localimpressaoinstrucaouboleto smallint,
    caixapadrao smallint,
    numerobeneficiarioboleto character varying(30),
    numeroversaolayoutarquivo character varying(3),
    numeroversaolayoutlote character varying(3),
    codigooperacao character varying(20),
    idcontacontabilintegracao bigint,
    valoracrescimo numeric(10,2),
    codificacaoarquivoremessa character varying(10),
    jurosencargos numeric(12,2),
    multaencargos numeric(12,2),
    imagemboleto bytea,
    tipovalidacaoarquivoretorno smallint,
    idconveniado bigint,
    geracaonossonumero smallint,
    receberpixpdv smallint,
    identidade bigint,
    calcularencargosfinanceiros smallint,
    descontoantecipacao numeric(5,2),
    desconsiderasabado smallint,
    desconsideradomingo smallint,
    diasdesconsiderarjuros smallint,
    diasdesconsiderarmulta smallint,
    diasdesconsiderardesconto smallint,
    chavepix character varying(100),
    tipointegracao smallint,
    chaveapi character varying(512),
    tipoambienteintegracao smallint,
    idcertificadointegracao bigint,
    diaslimitepagamento smallint,
    tokentemporario text,
    clientsecret text,
    chaveprivada text,
    chavepublica text,
    certificado text,
    certificadobase64 text,
    desconsiderapixconciliacao smallint,
    tipochavepix smallint,
    localimpressaoimagemuboleto smallint DEFAULT 0,
    identidadeadquirente bigint
);


ALTER TABLE public.contacorrente OWNER TO postgres;

--
-- Name: COLUMN contacorrente.id; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrente.id IS 'identificador unico de contacorrente';


--
-- Name: COLUMN contacorrente.descricao; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrente.descricao IS 'descricao da conta corrente';


--
-- Name: COLUMN contacorrente.codigo; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrente.codigo IS 'codigo de consultas e integracao';


--
-- Name: COLUMN contacorrente.idbanco; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrente.idbanco IS 'identificacao do banco';


--
-- Name: COLUMN contacorrente.agencia; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrente.agencia IS 'numero da agencia referente a conta';


--
-- Name: COLUMN contacorrente.abertura; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrente.abertura IS 'data da abertura da conta';


--
-- Name: COLUMN contacorrente.numeroconta; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrente.numeroconta IS 'numero da  conta corrente';


--
-- Name: COLUMN contacorrente.gerente; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrente.gerente IS 'nome do gerente da conta';


--
-- Name: COLUMN contacorrente.telefonegerente; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrente.telefonegerente IS 'numero do telefone do gerente';


--
-- Name: COLUMN contacorrente.cnpjcpftitular; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrente.cnpjcpftitular IS 'CNPJ ou CPF do titular da conta';


--
-- Name: COLUMN contacorrente.observacao; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrente.observacao IS 'qualquer informacao sobre a conta';


--
-- Name: contacorrente_id_seq; Type: SEQUENCE; Schema: public; Owner: replica
--

CREATE SEQUENCE public.contacorrente_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.contacorrente_id_seq OWNER TO postgres;

--
-- Name: contacorrente_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: replica
--

ALTER SEQUENCE public.contacorrente_id_seq OWNED BY public.contacorrente.id;


--
-- Name: contacorrentelancamento; Type: TABLE; Schema: public; Owner: replica
--

CREATE TABLE public.contacorrentelancamento (
    id bigint NOT NULL,
    idcontacorrente bigint NOT NULL,
    datahora date,
    tipo character(1),
    valor numeric(12,2),
    saldoanterior numeric(12,2),
    saldoatual numeric(12,2),
    historico text,
    idusuario bigint,
    idplanocontas bigint,
    evento bigint,
    debito numeric(12,2),
    documento character varying(30),
    currenttimemillis bigint,
    identificado smallint,
    depositonaoidentificado smallint,
    tiporateiocentrocusto smallint,
    idlancamentotransferencia bigint,
    dataconciliacao date,
    idusuarioconciliacao bigint,
    idlancamentoestornado bigint,
    idpagamento bigint,
    enviadoparaconciliacao smallint,
    percentualtaxatransacao numeric(12,2),
    ideventoreferencia bigint,
    idfilial bigint,
    idconciliacaorecebimento bigint
);


ALTER TABLE public.contacorrentelancamento OWNER TO postgres;

--
-- Name: COLUMN contacorrentelancamento.id; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrentelancamento.id IS 'identificacao unica do movimento da conta corrente';


--
-- Name: COLUMN contacorrentelancamento.idcontacorrente; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrentelancamento.idcontacorrente IS 'identificacao cÃ³digo da conta corrente';


--
-- Name: COLUMN contacorrentelancamento.datahora; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrentelancamento.datahora IS 'data / hora do movimento';


--
-- Name: COLUMN contacorrentelancamento.tipo; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrentelancamento.tipo IS 'D=Debito;C=Credito referente ao movimento realizado';


--
-- Name: COLUMN contacorrentelancamento.valor; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrentelancamento.valor IS 'valor do movimento gerado';


--
-- Name: COLUMN contacorrentelancamento.saldoanterior; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrentelancamento.saldoanterior IS 'valor de saldo anterior ao movimento';


--
-- Name: COLUMN contacorrentelancamento.saldoatual; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrentelancamento.saldoatual IS 'valor de saldo posterior ao movimento realizado';


--
-- Name: COLUMN contacorrentelancamento.historico; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrentelancamento.historico IS 'historico do lancamento';


--
-- Name: COLUMN contacorrentelancamento.idusuario; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrentelancamento.idusuario IS 'identificacao do usuÃ¡rio que gerou o  movimento';


--
-- Name: COLUMN contacorrentelancamento.idplanocontas; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrentelancamento.idplanocontas IS 'identificacao do plano de contas';


--
-- Name: COLUMN contacorrentelancamento.evento; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.contacorrentelancamento.evento IS '1 = se originou de um evento';


--
-- Name: contacorrentelancamento_id_seq; Type: SEQUENCE; Schema: public; Owner: replica
--

CREATE SEQUENCE public.contacorrentelancamento_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.contacorrentelancamento_id_seq OWNER TO postgres;

--
-- Name: contacorrentelancamento_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: replica
--

ALTER SEQUENCE public.contacorrentelancamento_id_seq OWNED BY public.contacorrentelancamento.id;


--
-- Name: entidade; Type: TABLE; Schema: public; Owner: replica
--

CREATE TABLE public.entidade (
    id bigint NOT NULL,
    codigo character varying(14),
    cliente smallint,
    fornecedor smallint,
    transportadora smallint,
    representante smallint,
    idrepresentante bigint,
    idtabelapreco bigint,
    idcondicaopagamento bigint,
    idformapagamento bigint,
    nome character varying(60),
    razaosocial character varying(60),
    tipopessoa smallint,
    cnpjcpf character varying(20),
    inscricaoestadual character varying(20),
    rg character varying(20),
    endereco character varying(60),
    numeroendereco character varying(6),
    complemento character varying(50),
    bairro character varying(50),
    idestado bigint,
    idcidade bigint,
    cep character varying(9),
    telefone character varying(40),
    celular character varying(40),
    fax character varying(40),
    email character varying(200),
    nascimento date,
    limitecredito numeric(12,2),
    creditorestrito smallint DEFAULT 0,
    nomecontato character varying(50),
    nascimentocontato date,
    telefonecontato character varying(40),
    nomecontatoentrega character varying(50),
    nascimentocontatoentrega date,
    enderecoentrega character varying(60),
    numeroenderecoentrega character varying(6),
    complementoentrega character varying(60),
    bairroentrega character varying(50),
    idcidadeentrega bigint,
    cepentrega character varying(9),
    telefoneentrega character varying(40),
    celularentrega character varying(40),
    faxentrega character varying(40),
    emailentrega character varying(200),
    nomecontatocobranca character varying(50),
    nascimentocontatocobranca date,
    enderecocobranca character varying(60),
    numeroenderecocobranca character varying(6),
    complementocobranca character varying(50),
    bairrocobranca character varying(50),
    idcidadecobranca bigint,
    cepcobranca character varying(9),
    telefonecobranca character varying(40),
    celularcobranca character varying(40),
    faxcobranca character varying(40),
    emailcobranca character varying(200),
    idplanocontas bigint,
    comissao numeric(15,4),
    extra1 character varying(512),
    extra2 character varying(512),
    extra3 character varying(512),
    extra4 character varying(512),
    extra5 character varying(512),
    extra6 character varying(512),
    observacao text,
    idcidadenatural bigint,
    estadocivil smallint,
    conjuge character varying(50),
    pai character varying(50),
    mae character varying(50),
    profissao character varying(50),
    localtrabalho character varying(50),
    enderecotrabalho character varying(60),
    numeroenderecotrabalho character varying(6),
    complementotrabalho character varying(50),
    bairrotrabalho character varying(50),
    idcidadetrabalho bigint,
    ceptrabalho character varying(9),
    telefonetrabalho character varying(40),
    renda numeric(12,2),
    imagem bytea,
    idultimotipodocumentofinanceiro bigint,
    datacadastro date DEFAULT ('now'::text)::date,
    tecnico smallint DEFAULT 0,
    placaveiculo character varying(8),
    idestadoentrega bigint,
    idestadocobranca bigint,
    idestadotrabalho bigint,
    idestadonatural bigint,
    idestadoveiculo bigint,
    inscricaosuframa character varying(9),
    destacaricmsst smallint,
    registroimportado smallint,
    comissaoavista numeric(15,4),
    comissaoaprazo numeric(15,4),
    pautapreco smallint,
    tipoenquadramento smallint,
    comprador smallint,
    idrepresentante2 bigint,
    idrepresentante3 bigint,
    comissaonofaturamento numeric(5,2),
    comissaonaquitacao numeric(5,2),
    valorlimitedesconto numeric(12,3),
    transmitelimitedescontonegativo smallint,
    codigosupply character varying(4),
    codigouser character varying(4),
    inativo smallint,
    idpais bigint,
    currenttimemillis bigint,
    idregiao bigint,
    fabricante smallint,
    idultimotipodocfinanceiro bigint,
    transmitelimitedescontoneg smallint,
    limitecreditoespecial numeric(12,3),
    validadeinicialcreditoespecial date,
    validadefinalcreditoespecial date,
    liberarclientecomatraso smallint,
    diavencimento smallint,
    veiculoproprio smallint,
    motorista smallint,
    numerocnh character varying(25),
    categoriacnh character varying(5),
    dataemissaocnh date,
    datavalidadecnh date,
    codigoapogeus character varying(3),
    emailfaturamento character varying(200),
    emailfinanceiro character varying(200),
    rntrctransportador character varying(8),
    emailtecnico character varying(200),
    dialimite smallint,
    site character varying(50),
    saldoadiantamento numeric(12,2),
    doacao smallint,
    idincentivofiscal bigint,
    idoperacaofiscal bigint,
    comissaoquitacao numeric(5,2),
    cartaofidelidade smallint,
    senhacartaofidelidade character varying(256),
    comissaopauta1 numeric(5,2),
    comissaopauta2 numeric(5,2),
    comissaopauta3 numeric(5,2),
    comissaopauta4 numeric(5,2),
    comissaoavistapauta1 numeric(5,2),
    comissaoavistapauta2 numeric(5,2),
    comissaoavistapauta3 numeric(5,2),
    comissaoavistapauta4 numeric(5,2),
    comissaoaprazopauta1 numeric(5,2),
    comissaoaprazopauta2 numeric(5,2),
    comissaoaprazopauta3 numeric(5,2),
    comissaoaprazopauta4 numeric(5,2),
    comissaoquitacaopauta1 numeric(5,2),
    comissaoquitacaopauta2 numeric(5,2),
    comissaoquitacaopauta3 numeric(5,2),
    comissaoquitacaopauta4 numeric(5,2),
    idtipocomissao bigint,
    sexo smallint,
    pertencefilial smallint,
    idtransportadora bigint,
    idtipodocumentofinanceiro bigint,
    produtorrural smallint,
    tipotomadorservico character varying(1),
    tipoavisofinalizaros smallint,
    codigoecommerce character varying(50),
    portador smallint,
    emailcomprador character varying(200),
    saldoprepago numeric(12,2),
    leadtimecompra integer,
    idrota bigint,
    emailcotacao character varying(200),
    tipocontribuinte smallint,
    emailfaturamentocopia character varying(200),
    caminhoimagem character varying(1024),
    entregador smallint,
    inscricaomunicipal character varying(20),
    idfilialcadastro bigint,
    idusuarioinclusao bigint,
    datahorainclusao timestamp without time zone,
    idusuarioalteracao bigint,
    datahoraalteracao timestamp without time zone,
    codigocaptacao bigint,
    comissionado smallint,
    prospect smallint,
    contador smallint,
    idlocalestoque bigint,
    latitude numeric(10,7),
    longitude numeric(10,7),
    celularcontato character varying(40),
    latitudeentrega numeric(10,7),
    longitudeentrega numeric(10,7),
    latitudecobranca numeric(10,7),
    longitudecobranca numeric(10,7),
    extra7 character varying(512),
    extra8 character varying(512),
    extra9 character varying(512),
    extra10 character varying(512),
    extra11 character varying(512),
    extra12 character varying(512),
    extra13 character varying(512),
    extra14 character varying(512),
    extra15 character varying(512),
    extra16 character varying(512),
    latitudetrabalho numeric(10,7),
    longitudetrabalho numeric(10,7),
    enviamobile smallint,
    informacaopdv text,
    idtipoentidadeopfiscal bigint,
    porcmaxgerarflex numeric(5,2),
    trote smallint,
    troteobs text,
    registradospc smallint,
    clienteatacarejo smallint,
    integracaoaccera smallint,
    tiporevenda smallint,
    idclassificacaocliente bigint,
    vendermobilepauta0 smallint,
    vendermobilepauta1 smallint,
    vendermobilepauta2 smallint,
    vendermobilepauta3 smallint,
    vendermobilepauta4 smallint,
    tipotelefone smallint,
    dataultcompra date,
    substitutotributarioiss smallint,
    idifood character varying(64),
    phoneifood character varying(64),
    numeropedidosifood bigint,
    idmercadolivre bigint,
    uniplusshop smallint,
    senhauniplusshop character varying(256),
    chaveuniplusshop character(40),
    idfilialshop bigint,
    referencia character varying(50),
    nomepersonalizadoshop character varying(30),
    percentualdescontoboleto numeric(5,2),
    whatsapp character varying(40),
    idcategoriacliente bigint,
    tipopessoaentrega smallint,
    cnpjcpfentrega character varying(20),
    idmercos bigint,
    senhades character varying(16),
    senha3des character varying(16),
    repositor smallint,
    observacaonotafiscal text,
    permitiralterarsistemacontrato smallint DEFAULT 0,
    garcom smallint,
    diafaturamentocontrato smallint,
    bloqueiaencerracontrato smallint DEFAULT 0,
    permitirativarlicenca smallint DEFAULT 0,
    valorcreditointelidata numeric(12,2),
    permitircomprarportal smallint DEFAULT 0,
    utilizaaws smallint DEFAULT 0,
    permitirdegustacao smallint DEFAULT 0,
    idanotaai character varying(32),
    utilizanovolicenciamento smallint DEFAULT 0,
    tipofrete smallint,
    ciclocompras integer,
    prazoentrega integer,
    recebernotificacoes smallint,
    codigovendedormercos character varying(15),
    enviarmercos smallint,
    seguradora smallint,
    tipowhatsapp smallint,
    numeroapolice character varying(20),
    averbacoes text,
    codigowoocommerce bigint,
    codigonuvemshop bigint,
    exibirnovidades smallint DEFAULT 0,
    idgrupofornecedor bigint,
    creditoicmscotacao numeric(5,2),
    pedidominimo numeric(12,2),
    adquirente smallint,
    idoperadoraconciliacao bigint,
    statustokenizacaocpf smallint,
    idlotetokenizacaocpf text,
    idclassificacaorota bigint
);


ALTER TABLE public.entidade OWNER TO postgres;

--
-- Name: COLUMN entidade.id; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.id IS 'id desta tabela';


--
-- Name: COLUMN entidade.codigo; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.codigo IS 'cÃ³digo da entidade';


--
-- Name: COLUMN entidade.cliente; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.cliente IS '0=Entidade Ã© um cliente; 1=Entidade nÃ£o Ã© um cliente';


--
-- Name: COLUMN entidade.fornecedor; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.fornecedor IS '0=Entidade Ã© um fornecedor; 1=Entidade nÃ£o Ã© um fornecedor';


--
-- Name: COLUMN entidade.transportadora; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.transportadora IS '0=Entidade Ã© uma transportadora; 1=Entidade nÃ£o Ã© um transportadora';


--
-- Name: COLUMN entidade.representante; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.representante IS '0=Entidade Ã© um representante; 1=Entidade nÃ£o Ã© um representante';


--
-- Name: COLUMN entidade.idrepresentante; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.idrepresentante IS 'id do representante para essa entidade';


--
-- Name: COLUMN entidade.idtabelapreco; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.idtabelapreco IS 'id da Ãºltima tabela de preÃ§os usada por essa entidade';


--
-- Name: COLUMN entidade.idcondicaopagamento; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.idcondicaopagamento IS 'id da Ãºltima condiÃ§Ã£o de pagamento usada por essa entidade';


--
-- Name: COLUMN entidade.idformapagamento; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.idformapagamento IS 'id da Ãºltima forma de pagamento usada por essa entidade';


--
-- Name: COLUMN entidade.nome; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.nome IS 'nome da entidade';


--
-- Name: COLUMN entidade.razaosocial; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.razaosocial IS 'razÃ£o social da entidade';


--
-- Name: COLUMN entidade.tipopessoa; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.tipopessoa IS '0=FÃ­sica; 1=JurÃ­dica';


--
-- Name: COLUMN entidade.cnpjcpf; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.cnpjcpf IS 'CNPJ/CPF da entidade';


--
-- Name: COLUMN entidade.inscricaoestadual; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.inscricaoestadual IS 'inscriÃ§Ã£o estadual da entidade';


--
-- Name: COLUMN entidade.rg; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.rg IS 'RG da entidade';


--
-- Name: COLUMN entidade.endereco; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.endereco IS 'endereÃ§o da entidade';


--
-- Name: COLUMN entidade.numeroendereco; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.numeroendereco IS 'nÃºmero do endereÃ§o';


--
-- Name: COLUMN entidade.complemento; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.complemento IS 'complemento do endereÃ§o da entidade';


--
-- Name: COLUMN entidade.bairro; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.bairro IS 'bairro da entidade';


--
-- Name: COLUMN entidade.idestado; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.idestado IS 'id do estado';


--
-- Name: COLUMN entidade.idcidade; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.idcidade IS 'id da cidade';


--
-- Name: COLUMN entidade.cep; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.cep IS 'cep da entidade';


--
-- Name: COLUMN entidade.telefone; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.telefone IS 'telefone para contato com a entidade';


--
-- Name: COLUMN entidade.celular; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.celular IS 'celular para contato com a entidade';


--
-- Name: COLUMN entidade.fax; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.fax IS 'fax da entidade';


--
-- Name: COLUMN entidade.email; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.email IS 'e-mail da entidade';


--
-- Name: COLUMN entidade.nascimento; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.nascimento IS 'data de nascimento da entidade';


--
-- Name: COLUMN entidade.limitecredito; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.limitecredito IS 'limite de crÃ©dito da entidade';


--
-- Name: COLUMN entidade.creditorestrito; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.creditorestrito IS '0=Entidade nÃ£o terÃ¡ crÃ©dito restrito; 1=Entidade terÃ¡ crÃ©dito restrito';


--
-- Name: COLUMN entidade.nomecontato; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.nomecontato IS 'nome do contato para essa entidade';


--
-- Name: COLUMN entidade.nascimentocontato; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.nascimentocontato IS 'data de nascimento do contato dessa entidade';


--
-- Name: COLUMN entidade.telefonecontato; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.telefonecontato IS 'telefone do contato dessa entidade';


--
-- Name: COLUMN entidade.nomecontatoentrega; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.nomecontatoentrega IS 'nome da contato para entrega de mercadoria';


--
-- Name: COLUMN entidade.nascimentocontatoentrega; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.nascimentocontatoentrega IS 'data de nascimento do contato para entrega de mercadoria';


--
-- Name: COLUMN entidade.enderecoentrega; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.enderecoentrega IS 'endereÃ§o para entrega de mercadoria';


--
-- Name: COLUMN entidade.numeroenderecoentrega; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.numeroenderecoentrega IS 'nÃºmero do endereÃ§o de entrega';


--
-- Name: COLUMN entidade.complementoentrega; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.complementoentrega IS 'complemento do endereÃ§o de entrega da entidade';


--
-- Name: COLUMN entidade.bairroentrega; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.bairroentrega IS 'bairro para entrega de mercadoria';


--
-- Name: COLUMN entidade.idcidadeentrega; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.idcidadeentrega IS 'id da cidade para entrega de mercadoria';


--
-- Name: COLUMN entidade.cepentrega; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.cepentrega IS 'cep para entrega de mercadoria';


--
-- Name: COLUMN entidade.telefoneentrega; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.telefoneentrega IS 'telefone para entrega de mercadoria';


--
-- Name: COLUMN entidade.celularentrega; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.celularentrega IS 'celular para entrega de mercadoria';


--
-- Name: COLUMN entidade.faxentrega; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.faxentrega IS 'fax para entrega de mercadoria';


--
-- Name: COLUMN entidade.emailentrega; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.emailentrega IS 'e-mail para entrega de mercadoria';


--
-- Name: COLUMN entidade.nomecontatocobranca; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.nomecontatocobranca IS 'nome do contato para cobranÃ§a dessa entidade';


--
-- Name: COLUMN entidade.nascimentocontatocobranca; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.nascimentocontatocobranca IS 'data de nascimento do contato para cobranÃ§a dessa entidade';


--
-- Name: COLUMN entidade.enderecocobranca; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.enderecocobranca IS 'endereÃ§o para cobranÃ§a dessa entidade';


--
-- Name: COLUMN entidade.numeroenderecocobranca; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.numeroenderecocobranca IS 'nÃºmero do endereÃ§o de cobranÃ§a';


--
-- Name: COLUMN entidade.complementocobranca; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.complementocobranca IS 'complemento do endereÃ§o de cobranÃ§a da entidade';


--
-- Name: COLUMN entidade.bairrocobranca; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.bairrocobranca IS 'bairro para cobranÃ§a dessa entidade';


--
-- Name: COLUMN entidade.idcidadecobranca; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.idcidadecobranca IS 'id da cidade para cobranÃ§a dessa entidade';


--
-- Name: COLUMN entidade.cepcobranca; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.cepcobranca IS 'cep para cobranÃ§a dessa entidade';


--
-- Name: COLUMN entidade.telefonecobranca; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.telefonecobranca IS 'telefone para cobranÃ§a dessa entidade';


--
-- Name: COLUMN entidade.celularcobranca; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.celularcobranca IS 'celular para cobranÃ§a dessa entidade';


--
-- Name: COLUMN entidade.faxcobranca; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.faxcobranca IS 'fax para cobranÃ§a dessa entidade';


--
-- Name: COLUMN entidade.emailcobranca; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.emailcobranca IS 'e-mail para cobranÃ§a dessa entidade';


--
-- Name: COLUMN entidade.idplanocontas; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.idplanocontas IS 'id do plano de contas';


--
-- Name: COLUMN entidade.comissao; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.comissao IS 'percentual de comissÃ£o caso a entidade seja um representante';


--
-- Name: COLUMN entidade.extra1; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.extra1 IS 'campo extra 1 (campo utilizado para guardar uma informaÃ§Ã£o qualquer. O label dessa coluna no sistema serÃ¡ definido pela tabela extras)';


--
-- Name: COLUMN entidade.extra2; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.extra2 IS 'campo extra 2 (campo utilizado para guardar uma informaÃ§Ã£o qualquer. O label dessa coluna no sistema serÃ¡ definido pela tabela extras)';


--
-- Name: COLUMN entidade.extra3; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.extra3 IS 'campo extra 3 (campo utilizado para guardar uma informaÃ§Ã£o qualquer. O label dessa coluna no sistema serÃ¡ definido pela tabela extras)';


--
-- Name: COLUMN entidade.extra4; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.extra4 IS 'campo extra 4 (campo utilizado para guardar uma informaÃ§Ã£o qualquer. O label dessa coluna no sistema serÃ¡ definido pela tabela extras)';


--
-- Name: COLUMN entidade.extra5; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.extra5 IS 'campo extra 5 (campo utilizado para guardar uma informaÃ§Ã£o qualquer. O label dessa coluna no sistema serÃ¡ definido pela tabela extras)';


--
-- Name: COLUMN entidade.extra6; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.extra6 IS 'campo extra 6 (campo utilizado para guardar uma informaÃ§Ã£o qualquer. O label dessa coluna no sistema serÃ¡ definido pela tabela extras)';


--
-- Name: COLUMN entidade.observacao; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.observacao IS 'observaÃ§Ã£o da entidade';


--
-- Name: COLUMN entidade.idcidadenatural; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.idcidadenatural IS 'id da cidade de onde a cidade Ã© natural';


--
-- Name: COLUMN entidade.estadocivil; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.estadocivil IS '0=Casado (a); 1=Solteiro (a); 2=Divorciado (a); 3=Desquitado (a); 4=ViÃºvo (a); 5=Amasiaso (a); 6=NÃ£o identificado';


--
-- Name: COLUMN entidade.conjuge; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.conjuge IS 'nome do cÃ´njuge dessa entidade';


--
-- Name: COLUMN entidade.pai; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.pai IS 'nome da pai da entidade';


--
-- Name: COLUMN entidade.mae; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.mae IS 'nome da mae da entidade';


--
-- Name: COLUMN entidade.profissao; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.profissao IS 'profissÃ£o da entidade';


--
-- Name: COLUMN entidade.localtrabalho; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.localtrabalho IS 'descriÃ§Ã£o do local de trabalho/empresa onde a entidade exerce sua profissÃ£o';


--
-- Name: COLUMN entidade.enderecotrabalho; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.enderecotrabalho IS 'endereÃ§o do local de trabalho/empresa da entidade';


--
-- Name: COLUMN entidade.numeroenderecotrabalho; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.numeroenderecotrabalho IS 'nÃºmero do endereÃ§o do trabalho';


--
-- Name: COLUMN entidade.complementotrabalho; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.complementotrabalho IS 'complemento do endereÃ§o do trabalho da entidade';


--
-- Name: COLUMN entidade.bairrotrabalho; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.bairrotrabalho IS 'bairro do local de trabalho/empresa da entidade';


--
-- Name: COLUMN entidade.idcidadetrabalho; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.idcidadetrabalho IS 'id da cidade do local de trabalho/empresa da entidade';


--
-- Name: COLUMN entidade.ceptrabalho; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.ceptrabalho IS 'cep do local de trabalho/empresa da entidade';


--
-- Name: COLUMN entidade.telefonetrabalho; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.telefonetrabalho IS 'telefone do local de trabalho/empresa da entidade';


--
-- Name: COLUMN entidade.renda; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.renda IS 'renda mensal';


--
-- Name: COLUMN entidade.imagem; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.imagem IS 'imagem do cliente';


--
-- Name: COLUMN entidade.idultimotipodocumentofinanceiro; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.entidade.idultimotipodocumentofinanceiro IS 'id do ultimo tipo de documento financeiro usado em nota fiscal';


--
-- Name: entidade_id_seq; Type: SEQUENCE; Schema: public; Owner: replica
--

CREATE SEQUENCE public.entidade_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.entidade_id_seq OWNER TO postgres;

--
-- Name: entidade_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: replica
--

ALTER SEQUENCE public.entidade_id_seq OWNED BY public.entidade.id;


--
-- Name: pagamento; Type: TABLE; Schema: public; Owner: replica
--

CREATE TABLE public.pagamento (
    id bigint NOT NULL,
    idoperacao bigint,
    contador smallint NOT NULL,
    finalizador smallint,
    valortotal numeric(12,2),
    totalparcelas smallint,
    numeroparcela smallint,
    valorparcela numeric(12,2),
    documento character varying(60),
    rede character varying(50),
    tefformapagamento smallint,
    datavencimento date,
    vinculado smallint,
    gnf integer,
    tefdatahora character varying(14),
    nomerede character varying(50),
    troco numeric(12,2),
    hash bigint,
    ecfserie character varying(20),
    coo integer,
    ccf integer,
    hash2 character varying(64),
    currenttimemillis bigint,
    tefparcelamento smallint,
    motivoliberacao smallint,
    usuarioliberacao character varying(10),
    cartaofidelidadepontos numeric(12,2),
    nomebandeira character varying(50),
    autorizacao character varying(50),
    banco character varying(3),
    agencia character varying(10),
    contacorrente character varying(10),
    emitente character varying(60),
    cpfcnpj character varying(18),
    nomefinalizador character varying(50),
    ecfmodelo character varying(20),
    ecfproprietario smallint,
    ecfmfadicional character varying(1),
    indicadorestorno character varying(1),
    valorestorno numeric(12,2),
    gnfvinculado integer,
    codigobandeira character varying(20),
    cnpjrede character varying(18),
    contabilizoumeiopagamentos smallint,
    uuid character varying(40),
    codigobincartao character varying(6),
    grupofinalizador smallint,
    codigopos character varying(14),
    salvoemarmazenamentolocal smallint,
    idfilaintegrador character varying(256),
    codigoautorizacao character varying(256),
    codigopagamentomfe character varying(256),
    instituicaofinanceiramfe character varying(256),
    tipomfe character varying(256),
    pagoaposemitircupom smallint,
    carteiradigital character varying(30),
    integradorcarteiradigital smallint,
    provedorpix character varying(30),
    aprovadoporsenha smallint,
    integracaotef smallint,
    idcontacorrente bigint,
    dotzresgatados numeric(6,0),
    documentocontravale character varying(60),
    ultimosdigitosbin character varying(6),
    cliente character varying(14),
    txid character varying(60),
    desconto numeric(12,2),
    acrescimo numeric(12,2),
    end2end character varying(40),
    motivopagamentopos character varying(60),
    nsu character varying(60),
    datatransacaotef date,
    idposintegrado bigint,
    smartpostransactioncode character varying(128),
    smartpostransactionid character varying(128),
    nsuhost character varying(60),
    nsuoriginal character varying(60),
    comprovantetef text
);


ALTER TABLE public.pagamento OWNER TO postgres;

--
-- Name: COLUMN pagamento.id; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.pagamento.id IS 'id do pagamento';


--
-- Name: COLUMN pagamento.idoperacao; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.pagamento.idoperacao IS 'id da operacao';


--
-- Name: tipodocumentofinanceiro; Type: TABLE; Schema: public; Owner: replica
--

CREATE TABLE public.tipodocumentofinanceiro (
    id bigint NOT NULL,
    descricao character varying(50),
    acao smallint NOT NULL,
    saidafechamento smallint DEFAULT 0,
    inativo smallint DEFAULT 0,
    integracaixabanco smallint DEFAULT 0,
    baixageracomissao smallint,
    currenttimemillis bigint,
    permitegerarboleto smallint,
    idmotivobaixafinanceiro bigint,
    utilizadoemnegociacao smallint,
    tipouso smallint,
    localuso smallint,
    enviamobile smallint,
    restrito smallint,
    calcularencargosfinanceiros smallint,
    juros numeric(5,2),
    multa numeric(5,2),
    descontoantecipacao numeric(5,2),
    desconsiderasabado smallint,
    desconsideradomingo smallint,
    diasdesconsiderarjuros smallint,
    diasdesconsiderarmulta smallint,
    diasdesconsiderardesconto smallint,
    tipocalculojuros smallint,
    consideraparainadimplencia smallint,
    enviaecommerce smallint,
    formapagamentonfe character varying(2),
    tipocobrancaasaas smallint,
    codigomercos bigint
);


ALTER TABLE public.tipodocumentofinanceiro OWNER TO postgres;

--
-- Name: COLUMN tipodocumentofinanceiro.id; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.tipodocumentofinanceiro.id IS 'indentificacao dos tipos de formas';


--
-- Name: COLUMN tipodocumentofinanceiro.descricao; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.tipodocumentofinanceiro.descricao IS 'descricao de cada tipo de forma';


--
-- Name: COLUMN tipodocumentofinanceiro.acao; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.tipodocumentofinanceiro.acao IS 'tipo da acao a ser executada: 
0=ContaCorrente; 2=Receber; 3=Pagar;10=Cheques;11=Cheques Terc;';


--
-- Name: financeiro; Type: TABLE; Schema: public; Owner: replica
--

CREATE TABLE public.financeiro (
    id bigint NOT NULL,
    idfilial bigint,
    identidade bigint,
    tipo character(1),
    tipoorigem smallint,
    idorigem bigint,
    parcela smallint,
    documento character varying(60),
    idtipodocumentofinanceiro bigint,
    status character(1),
    emissao date,
    vencimento date,
    vencimentooriginal date,
    pagamento date,
    baixa date,
    valor numeric(12,2) DEFAULT 0.00,
    saldo numeric(12,2) DEFAULT 0.00,
    historico text,
    idbanco bigint,
    agencia character varying(15),
    numerocontacorrente character varying(20),
    cnpjcpfemitente character varying(30),
    emitente character varying(60),
    identidadedestino bigint,
    idcodigocontabil bigint,
    juros numeric(15,4) DEFAULT 0.00,
    multa numeric(15,4) DEFAULT 0.00,
    taxafinanciamento numeric(15,4) DEFAULT 0.00,
    evento bigint,
    devolucaocodigo smallint,
    devolucaodescricao character varying(50),
    devolucaodata date,
    protestodate date,
    nossonumero character varying(25),
    idcontageraboleto bigint,
    numerocheque character varying(10),
    remessagerada smallint,
    boletoimpresso smallint,
    idtipocobranca bigint,
    idrepresentante bigint,
    percentualcomissaofaturamento numeric(5,2),
    percentualcomissaoquitacao numeric(12,3),
    currenttimemillis bigint,
    vencimentocalculoencargos date,
    valorbasecomissao numeric(12,3),
    valorpagorecebido numeric(12,3),
    codigobarras character varying(100),
    codigodigitado character varying(100),
    nomebandeira character varying(50),
    valororiginalcomissao numeric(12,3),
    saldocomissao numeric(12,3),
    tiporateiocentrocusto smallint,
    entrada date,
    registro timestamp without time zone,
    baixa2 date,
    idportador bigint,
    idcarteirageradauboleto bigint,
    nomeadministradora character varying(50),
    datareferencia date,
    observacaoboleto text,
    dvnossonumero character varying(3),
    instrucaocobrancaboleto smallint,
    diasinstrucaocobrancaboleto smallint,
    idrepresentante2 bigint,
    percentualcomissaoquitacao2 numeric(12,3),
    valororiginalcomissao2 numeric(12,3),
    saldocomissao2 numeric(12,3),
    iddependente bigint,
    idadministradora bigint,
    idbandeira bigint,
    ultimaocorrenciabancaria text,
    idusuariosupervisor bigint,
    dataliberacaousuariosupervisor timestamp without time zone,
    acaoprocessamentoretorno character varying(50),
    statusjob smallint,
    extra1 character varying(512),
    extra2 character varying(512),
    extra3 character varying(512),
    extra4 character varying(512),
    extra5 character varying(512),
    extra6 character varying(512),
    urlqrcode text,
    tipointegracao smallint,
    referenciaparceiro character varying(256),
    jsonretornodocumento text,
    totalparcelas smallint,
    urldocumento text,
    codigoecommerce character varying(256),
    codigopedidoecommerce character varying(256),
    idconfiguracaoecommerce bigint,
    idpagamentoapi character varying(256),
    autenticacaopagamentoapi character varying(256),
    statuscobrancaonline smallint,
    extra7 character varying(512),
    extra8 character varying(512),
    extra9 character varying(512),
    extra10 character varying(512),
    extra11 character varying(512),
    extra12 character varying(512),
    extra13 character varying(512),
    extra14 character varying(512),
    extra15 character varying(512),
    extra16 character varying(512),
    idpagamento bigint,
    enviadoparaconciliacao smallint
);


ALTER TABLE public.financeiro OWNER TO postgres;

--
-- Name: COLUMN financeiro.id; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.id IS 'identificacao unico do documento';


--
-- Name: COLUMN financeiro.idfilial; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.idfilial IS 'identificacao da filial';


--
-- Name: COLUMN financeiro.identidade; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.identidade IS 'identificacao da entidade';


--
-- Name: COLUMN financeiro.tipo; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.tipo IS 'P=Pagar; R=Receber tipo da conta';


--
-- Name: COLUMN financeiro.tipoorigem; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.tipoorigem IS 'o que originou este documento
0-Manual; 1-PDV; 2-Faturamento; 3-Compra; 
4-DevoluÃ§Ã£o; 5-NegociaÃ§Ã£o;';


--
-- Name: COLUMN financeiro.idorigem; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.idorigem IS 'identificacao da venda / compra / devoluÃ§Ã£o que gerou este documento';


--
-- Name: COLUMN financeiro.parcela; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.parcela IS 'n. da parcela, para documentos que tenham mais de uma';


--
-- Name: COLUMN financeiro.documento; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.documento IS 'numero do documento que gerou o registro';


--
-- Name: COLUMN financeiro.idtipodocumentofinanceiro; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.idtipodocumentofinanceiro IS 'tipo de documento em que se enquadra';


--
-- Name: COLUMN financeiro.status; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.status IS 'estado do documento A=Aberto; Q=Quitado; E=Excluido.';


--
-- Name: COLUMN financeiro.emissao; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.emissao IS 'data que foi emitido';


--
-- Name: COLUMN financeiro.vencimento; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.vencimento IS 'data de vencimento do documento';


--
-- Name: COLUMN financeiro.vencimentooriginal; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.vencimentooriginal IS 'data de vencimento original';


--
-- Name: COLUMN financeiro.pagamento; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.pagamento IS 'data que o pagamento foi realiado';


--
-- Name: COLUMN financeiro.baixa; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.baixa IS 'data que o sistema baixou o documento';


--
-- Name: COLUMN financeiro.valor; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.valor IS 'valor do documento';


--
-- Name: COLUMN financeiro.saldo; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.saldo IS 'saldo restante para quitaÃ§Ã£o';


--
-- Name: COLUMN financeiro.historico; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.historico IS 'historico do documento';


--
-- Name: COLUMN financeiro.idbanco; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.idbanco IS 'identificacao do banco, no caso de cheque ou duplicata';


--
-- Name: COLUMN financeiro.agencia; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.agencia IS 'cÃ³digo da agencia, no caso de cheque ou duplicata';


--
-- Name: COLUMN financeiro.numerocontacorrente; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.numerocontacorrente IS 'cÃ³digo da conta corrente, no caso de cheque';


--
-- Name: COLUMN financeiro.cnpjcpfemitente; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.cnpjcpfemitente IS 'cnpj ou cpf no caso do emitente do cheque';


--
-- Name: COLUMN financeiro.emitente; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.emitente IS 'nome do emitente, no caso de cheque';


--
-- Name: COLUMN financeiro.identidadedestino; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.identidadedestino IS 'identificacao da entidade de destino, no caso de repasse de tÃ­tulos (cheques ou duplicatas) para terceiros.';


--
-- Name: COLUMN financeiro.idcodigocontabil; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.idcodigocontabil IS 'identificacao do plano de contas';


--
-- Name: COLUMN financeiro.juros; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.juros IS 'percentual de juros';


--
-- Name: COLUMN financeiro.multa; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.multa IS 'percentual de multa';


--
-- Name: COLUMN financeiro.taxafinanciamento; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.taxafinanciamento IS 'percentual da taxa de financiamento';


--
-- Name: COLUMN financeiro.evento; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeiro.evento IS 'ID do evento que originou este registro';


--
-- Name: financeiro_id_seq; Type: SEQUENCE; Schema: public; Owner: replica
--

CREATE SEQUENCE public.financeiro_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.financeiro_id_seq OWNER TO postgres;

--
-- Name: financeiro_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: replica
--

ALTER SEQUENCE public.financeiro_id_seq OWNED BY public.financeiro.id;


--
-- Name: financeirolancamento; Type: TABLE; Schema: public; Owner: replica
--

CREATE TABLE public.financeirolancamento (
    idfinanceiro bigint NOT NULL,
    valoranterior numeric(12,2),
    desconto numeric(12,2),
    valor numeric(12,2),
    pagamento date,
    baixa timestamp without time zone,
    juros numeric(12,2),
    multa numeric(12,2),
    usuario character varying(10),
    cancelado smallint DEFAULT (0)::smallint,
    datahoracancelado timestamp without time zone,
    evento bigint NOT NULL,
    id bigint NOT NULL,
    historico text,
    reabertura numeric(12,2),
    observacao text,
    currenttimemillis bigint,
    valorsubstituido numeric(12,2),
    datavencimentoanterior date,
    valordevolucao numeric(12,2),
    valorbaixa numeric(12,2),
    tiporateiocentrocustojuros smallint,
    tiporateiocentrocustomulta smallint,
    tiporateiocentrocustodesconto smallint,
    baixa2 date,
    idplanocontasjuros smallint,
    idplanocontasmulta smallint,
    idplanocontasdesconto smallint,
    idportadoranterior bigint,
    idtipocobrancaanterior bigint,
    acrescimo numeric(12,2),
    idplanocontasacrescimo smallint,
    tiporateiocentrocustoacrescimo smallint,
    automatico smallint,
    percentualtaxatransacao numeric(12,2)
);


ALTER TABLE public.financeirolancamento OWNER TO postgres;

--
-- Name: COLUMN financeirolancamento.idfinanceiro; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeirolancamento.idfinanceiro IS 'identificacao do financeiro';


--
-- Name: COLUMN financeirolancamento.valoranterior; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeirolancamento.valoranterior IS 'valor original do detalhe';


--
-- Name: COLUMN financeirolancamento.desconto; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeirolancamento.desconto IS 'valor do desconto';


--
-- Name: COLUMN financeirolancamento.valor; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeirolancamento.valor IS 'valor final cobrado';


--
-- Name: COLUMN financeirolancamento.pagamento; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeirolancamento.pagamento IS 'data do pagamento do documento';


--
-- Name: COLUMN financeirolancamento.baixa; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeirolancamento.baixa IS 'data e hora em que a baixa foi realizada';


--
-- Name: COLUMN financeirolancamento.juros; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeirolancamento.juros IS 'valor dos juros cobrado';


--
-- Name: COLUMN financeirolancamento.multa; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeirolancamento.multa IS 'valor da multa cobrado';


--
-- Name: COLUMN financeirolancamento.cancelado; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeirolancamento.cancelado IS 'Se 1 = Cancelado';


--
-- Name: COLUMN financeirolancamento.datahoracancelado; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeirolancamento.datahoracancelado IS 'data e hora de cancelamento';


--
-- Name: COLUMN financeirolancamento.evento; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeirolancamento.evento IS 'ID do Evento gerado';


--
-- Name: COLUMN financeirolancamento.historico; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.financeirolancamento.historico IS 'Informacao adicional sobre o lacamento';


--
-- Name: financeirolancamento_id_seq; Type: SEQUENCE; Schema: public; Owner: replica
--

CREATE SEQUENCE public.financeirolancamento_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.financeirolancamento_id_seq OWNER TO postgres;

--
-- Name: financeirolancamento_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: replica
--

ALTER SEQUENCE public.financeirolancamento_id_seq OWNED BY public.financeirolancamento.id;


--
-- Name: notafiscal_id_seq; Type: SEQUENCE; Schema: public; Owner: replica
--

CREATE SEQUENCE public.notafiscal_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.notafiscal_id_seq OWNER TO postgres;

--
-- Name: notafiscal_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: replica
--

ALTER SEQUENCE public.notafiscal_id_seq OWNED BY public.notafiscal.id;


--
-- Name: operacao_id_seq; Type: SEQUENCE; Schema: public; Owner: replica
--

CREATE SEQUENCE public.operacao_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.operacao_id_seq OWNER TO postgres;

--
-- Name: operacao_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: replica
--

ALTER SEQUENCE public.operacao_id_seq OWNED BY public.operacao.id;


--
-- Name: pagamento_id_seq; Type: SEQUENCE; Schema: public; Owner: replica
--

CREATE SEQUENCE public.pagamento_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pagamento_id_seq OWNER TO postgres;

--
-- Name: pagamento_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: replica
--

ALTER SEQUENCE public.pagamento_id_seq OWNED BY public.pagamento.id;


--
-- Name: planocontas; Type: TABLE; Schema: public; Owner: replica
--

CREATE TABLE public.planocontas (
    id bigint NOT NULL,
    codigo character varying(30),
    nome character varying(40),
    tipomovimento character varying(1),
    inativo smallint,
    classe character varying(2),
    currenttimemillis bigint,
    centrocustoobrigatorio smallint,
    tipoconta integer,
    exportaparacontabilidade smallint,
    idgrupodre bigint
);


ALTER TABLE public.planocontas OWNER TO postgres;

--
-- Name: COLUMN planocontas.id; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.planocontas.id IS 'identificacao unica do plano de conta';


--
-- Name: COLUMN planocontas.codigo; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.planocontas.codigo IS 'cÃ³digo da conta (3 nÃ­vels de 3 posiÃ§Ãµes cada)';


--
-- Name: COLUMN planocontas.nome; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.planocontas.nome IS 'descriÃ§Ã£o da conta';


--
-- Name: COLUMN planocontas.tipomovimento; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.planocontas.tipomovimento IS 'E = entrada de recursos S = saÃ­da de recursos';


--
-- Name: COLUMN planocontas.inativo; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.planocontas.inativo IS '0 = nÃ£o (ou seja, nÃ£o estÃ¡ inativo)
1 = sim (ou seja, estÃ¡ inativo)';


--
-- Name: COLUMN planocontas.classe; Type: COMMENT; Schema: public; Owner: replica
--

COMMENT ON COLUMN public.planocontas.classe IS 'classe da receita / despesa:
CX - movimentaÃ§Ã£o no CaiXa
FA - receita de FAturamento
CV - custo VariÃ¡vel
DA - Despesa Administrativa
DF - Despesa Finaneira
CF - custo Fixo
IN - Investimento';


--
-- Name: planocontas_id_seq; Type: SEQUENCE; Schema: public; Owner: replica
--

CREATE SEQUENCE public.planocontas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.planocontas_id_seq OWNER TO postgres;

--
-- Name: planocontas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: replica
--

ALTER SEQUENCE public.planocontas_id_seq OWNED BY public.planocontas.id;


--
-- Name: tipodocumentofinanceiro_id_seq; Type: SEQUENCE; Schema: public; Owner: replica
--

CREATE SEQUENCE public.tipodocumentofinanceiro_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tipodocumentofinanceiro_id_seq OWNER TO postgres;

--
-- Name: tipodocumentofinanceiro_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: replica
--

ALTER SEQUENCE public.tipodocumentofinanceiro_id_seq OWNED BY public.tipodocumentofinanceiro.id;


--
-- Name: contacorrente id; Type: DEFAULT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.contacorrente ALTER COLUMN id SET DEFAULT nextval('public.contacorrente_id_seq'::regclass);


--
-- Name: contacorrentelancamento id; Type: DEFAULT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.contacorrentelancamento ALTER COLUMN id SET DEFAULT nextval('public.contacorrentelancamento_id_seq'::regclass);


--
-- Name: entidade id; Type: DEFAULT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.entidade ALTER COLUMN id SET DEFAULT nextval('public.entidade_id_seq'::regclass);


--
-- Name: financeiro id; Type: DEFAULT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.financeiro ALTER COLUMN id SET DEFAULT nextval('public.financeiro_id_seq'::regclass);


--
-- Name: financeirolancamento id; Type: DEFAULT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.financeirolancamento ALTER COLUMN id SET DEFAULT nextval('public.financeirolancamento_id_seq'::regclass);


--
-- Name: notafiscal id; Type: DEFAULT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.notafiscal ALTER COLUMN id SET DEFAULT nextval('public.notafiscal_id_seq'::regclass);


--
-- Name: operacao id; Type: DEFAULT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.operacao ALTER COLUMN id SET DEFAULT nextval('public.operacao_id_seq'::regclass);


--
-- Name: pagamento id; Type: DEFAULT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.pagamento ALTER COLUMN id SET DEFAULT nextval('public.pagamento_id_seq'::regclass);


--
-- Name: planocontas id; Type: DEFAULT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.planocontas ALTER COLUMN id SET DEFAULT nextval('public.planocontas_id_seq'::regclass);


--
-- Name: tipodocumentofinanceiro id; Type: DEFAULT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.tipodocumentofinanceiro ALTER COLUMN id SET DEFAULT nextval('public.tipodocumentofinanceiro_id_seq'::regclass);


--
-- Name: contacorrente contacorrente_pkey; Type: CONSTRAINT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.contacorrente
    ADD CONSTRAINT contacorrente_pkey PRIMARY KEY (id);


--
-- Name: contacorrentelancamento contacorrentelancamento_pkey; Type: CONSTRAINT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.contacorrentelancamento
    ADD CONSTRAINT contacorrentelancamento_pkey PRIMARY KEY (id);


--
-- Name: entidade entidade_codigo_key; Type: CONSTRAINT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.entidade
    ADD CONSTRAINT entidade_codigo_key UNIQUE (codigo);


--
-- Name: entidade entidade_pkey; Type: CONSTRAINT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.entidade
    ADD CONSTRAINT entidade_pkey PRIMARY KEY (id);


--
-- Name: financeiro financeiro_pkey; Type: CONSTRAINT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.financeiro
    ADD CONSTRAINT financeiro_pkey PRIMARY KEY (id);


--
-- Name: financeirolancamento financeirolancamento_pkey; Type: CONSTRAINT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.financeirolancamento
    ADD CONSTRAINT financeirolancamento_pkey PRIMARY KEY (id);


--
-- Name: notafiscal notafiscal_pkey; Type: CONSTRAINT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.notafiscal
    ADD CONSTRAINT notafiscal_pkey PRIMARY KEY (id);


--
-- Name: operacao operacao_pkey; Type: CONSTRAINT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.operacao
    ADD CONSTRAINT operacao_pkey PRIMARY KEY (id);


--
-- Name: pagamento pagamento_pkey; Type: CONSTRAINT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.pagamento
    ADD CONSTRAINT pagamento_pkey PRIMARY KEY (id);


--
-- Name: planocontas planocontas_codigo_key; Type: CONSTRAINT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.planocontas
    ADD CONSTRAINT planocontas_codigo_key UNIQUE (codigo);


--
-- Name: planocontas planocontas_pkey; Type: CONSTRAINT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.planocontas
    ADD CONSTRAINT planocontas_pkey PRIMARY KEY (id);


--
-- Name: tipodocumentofinanceiro tipodocumentofinanceiro_pkey; Type: CONSTRAINT; Schema: public; Owner: replica
--

ALTER TABLE ONLY public.tipodocumentofinanceiro
    ADD CONSTRAINT tipodocumentofinanceiro_pkey PRIMARY KEY (id);


--
-- Name: entidade_cnpjcpf; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX entidade_cnpjcpf ON public.entidade USING btree (cnpjcpf);


--
-- Name: entidade_nome; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX entidade_nome ON public.entidade USING btree (nome);


--
-- Name: entidade_razaosocial; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX entidade_razaosocial ON public.entidade USING btree (razaosocial);


--
-- Name: idx_contacorrentelanc_evento; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX idx_contacorrentelanc_evento ON public.contacorrentelancamento USING btree (evento);


--
-- Name: idx_fin_entid_tipo_status; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX idx_fin_entid_tipo_status ON public.financeiro USING btree (identidade, tipo, status);


--
-- Name: idx_financeiro_emissao; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX idx_financeiro_emissao ON public.financeiro USING btree (emissao);


--
-- Name: idx_financeiro_idfilial; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX idx_financeiro_idfilial ON public.financeiro USING btree (idfilial);


--
-- Name: idx_financeiro_sped; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX idx_financeiro_sped ON public.financeiro USING btree (idorigem, tipoorigem);


--
-- Name: idx_financeiro_status; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX idx_financeiro_status ON public.financeiro USING btree (status);


--
-- Name: idx_financeiro_tipo; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX idx_financeiro_tipo ON public.financeiro USING btree (tipo);


--
-- Name: idx_financeiro_vencimento; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX idx_financeiro_vencimento ON public.financeiro USING btree (vencimento);


--
-- Name: idx_finlan_evento; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX idx_finlan_evento ON public.financeirolancamento USING btree (evento);


--
-- Name: idx_finlan_idfinanceiro; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX idx_finlan_idfinanceiro ON public.financeirolancamento USING btree (idfinanceiro);


--
-- Name: notafiscal_chave; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX notafiscal_chave ON public.notafiscal USING btree (chavenfe);


--
-- Name: notafiscal_entidade; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX notafiscal_entidade ON public.notafiscal USING btree (identidade);


--
-- Name: notafiscal_numeronotafiscal; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX notafiscal_numeronotafiscal ON public.notafiscal USING btree (numeronotafiscal);


--
-- Name: notafiscal_ww; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX notafiscal_ww ON public.notafiscal USING btree (tipodocumento, idfilial, modelo, numeronotafiscal DESC);


--
-- Name: operacao2; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX operacao2 ON public.pagamento USING btree (idoperacao);


--
-- Name: operacao_idx1; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX operacao_idx1 ON public.operacao USING btree (replicacao);


--
-- Name: operacao_idx2; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX operacao_idx2 ON public.operacao USING btree (data, filial);


--
-- Name: operacao_idx3; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX operacao_idx3 ON public.operacao USING btree (cliente);


--
-- Name: operacao_idx4; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX operacao_idx4 ON public.operacao USING btree (idfechamento);


--
-- Name: operacao_idx5; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX operacao_idx5 ON public.operacao USING btree (statusnfce, statusnfcependente, tipo);


--
-- Name: operacao_idx6; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX operacao_idx6 ON public.operacao USING btree (uuid);


--
-- Name: operacao_idxsped; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX operacao_idxsped ON public.operacao USING btree (filial, nfce, data, modelonfce);


--
-- Name: operacao_idxsped2; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX operacao_idxsped2 ON public.operacao USING btree (cancelado);


--
-- Name: operacao_idxsped3; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX operacao_idxsped3 ON public.operacao USING btree (filial, numeronfce, serienfce, tipo);


--
-- Name: operacao_idxsped4; Type: INDEX; Schema: public; Owner: replica
--

CREATE INDEX operacao_idxsped4 ON public.operacao USING btree (filial, numeronfcependente, serienfcependente, tipo);


--
-- Name: TABLE notafiscal; Type: ACL; Schema: public; Owner: replica
--

GRANT SELECT ON TABLE public.notafiscal TO madri;


--
-- Name: TABLE operacao; Type: ACL; Schema: public; Owner: replica
--

GRANT SELECT ON TABLE public.operacao TO madri;


--
-- Name: TABLE contacorrente; Type: ACL; Schema: public; Owner: replica
--

GRANT SELECT ON TABLE public.contacorrente TO madri;


--
-- Name: TABLE contacorrentelancamento; Type: ACL; Schema: public; Owner: replica
--

GRANT SELECT ON TABLE public.contacorrentelancamento TO madri;


--
-- Name: TABLE entidade; Type: ACL; Schema: public; Owner: replica
--

GRANT SELECT ON TABLE public.entidade TO madri;


--
-- Name: TABLE pagamento; Type: ACL; Schema: public; Owner: replica
--

GRANT SELECT ON TABLE public.pagamento TO madri;


--
-- Name: TABLE tipodocumentofinanceiro; Type: ACL; Schema: public; Owner: replica
--

GRANT SELECT ON TABLE public.tipodocumentofinanceiro TO madri;


--
-- Name: TABLE financeiro; Type: ACL; Schema: public; Owner: replica
--

GRANT SELECT ON TABLE public.financeiro TO madri;


--
-- Name: TABLE financeirolancamento; Type: ACL; Schema: public; Owner: replica
--

GRANT SELECT ON TABLE public.financeirolancamento TO madri;


--
-- Name: TABLE planocontas; Type: ACL; Schema: public; Owner: replica
--

GRANT SELECT ON TABLE public.planocontas TO madri;


--
-- PostgreSQL database dump complete
--

\unrestrict 7e7sz1DTc2S312G1v2j2Bdtz4Qfu9kwHFPgrs0BYZjq0cca5Mo2RVX2scHCkRl3

