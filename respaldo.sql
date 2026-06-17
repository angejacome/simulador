--
-- PostgreSQL database dump
--

\restrict hHuKH0LhKJUHyfphMwkjkmbUzv8ImZYiTH5EColWRFp0kvrCOJl6qOQTS1g8doL

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- Name: cache; Type: TABLE; Schema: public; Owner: sail
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration bigint NOT NULL
);


ALTER TABLE public.cache OWNER TO sail;

--
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: sail
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration bigint NOT NULL
);


ALTER TABLE public.cache_locks OWNER TO sail;

--
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: sail
--

CREATE TABLE public.failed_jobs (
    id bigint NOT NULL,
    uuid character varying(255) NOT NULL,
    connection character varying(255) NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    exception text NOT NULL,
    failed_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.failed_jobs OWNER TO sail;

--
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: sail
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.failed_jobs_id_seq OWNER TO sail;

--
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: sail
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- Name: job_batches; Type: TABLE; Schema: public; Owner: sail
--

CREATE TABLE public.job_batches (
    id character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    total_jobs integer NOT NULL,
    pending_jobs integer NOT NULL,
    failed_jobs integer NOT NULL,
    failed_job_ids text NOT NULL,
    options text,
    cancelled_at integer,
    created_at integer NOT NULL,
    finished_at integer
);


ALTER TABLE public.job_batches OWNER TO sail;

--
-- Name: jobs; Type: TABLE; Schema: public; Owner: sail
--

CREATE TABLE public.jobs (
    id bigint NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    attempts smallint NOT NULL,
    reserved_at integer,
    available_at integer NOT NULL,
    created_at integer NOT NULL
);


ALTER TABLE public.jobs OWNER TO sail;

--
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: sail
--

CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.jobs_id_seq OWNER TO sail;

--
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: sail
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- Name: migrations; Type: TABLE; Schema: public; Owner: sail
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


ALTER TABLE public.migrations OWNER TO sail;

--
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: sail
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.migrations_id_seq OWNER TO sail;

--
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: sail
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: sail
--

CREATE TABLE public.password_reset_tokens (
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
);


ALTER TABLE public.password_reset_tokens OWNER TO sail;

--
-- Name: preguntas; Type: TABLE; Schema: public; Owner: sail
--

CREATE TABLE public.preguntas (
    id bigint NOT NULL,
    tema character varying(255) NOT NULL,
    tipo character varying(255) NOT NULL,
    pregunta text NOT NULL,
    opciones json,
    respuesta json,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    extra json,
    CONSTRAINT preguntas_tipo_check CHECK (((tipo)::text = ANY ((ARRAY['vf'::character varying, 'multiple'::character varying, 'emparejamiento'::character varying, 'concepto'::character varying])::text[])))
);


ALTER TABLE public.preguntas OWNER TO sail;

--
-- Name: preguntas_id_seq; Type: SEQUENCE; Schema: public; Owner: sail
--

CREATE SEQUENCE public.preguntas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.preguntas_id_seq OWNER TO sail;

--
-- Name: preguntas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: sail
--

ALTER SEQUENCE public.preguntas_id_seq OWNED BY public.preguntas.id;


--
-- Name: sessions; Type: TABLE; Schema: public; Owner: sail
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity integer NOT NULL
);


ALTER TABLE public.sessions OWNER TO sail;

--
-- Name: users; Type: TABLE; Schema: public; Owner: sail
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    email_verified_at timestamp(0) without time zone,
    password character varying(255) NOT NULL,
    remember_token character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.users OWNER TO sail;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: sail
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO sail;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: sail
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: sail
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: sail
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: sail
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- Name: preguntas id; Type: DEFAULT; Schema: public; Owner: sail
--

ALTER TABLE ONLY public.preguntas ALTER COLUMN id SET DEFAULT nextval('public.preguntas_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: sail
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: cache; Type: TABLE DATA; Schema: public; Owner: sail
--

COPY public.cache (key, value, expiration) FROM stdin;
\.


--
-- Data for Name: cache_locks; Type: TABLE DATA; Schema: public; Owner: sail
--

COPY public.cache_locks (key, owner, expiration) FROM stdin;
\.


--
-- Data for Name: failed_jobs; Type: TABLE DATA; Schema: public; Owner: sail
--

COPY public.failed_jobs (id, uuid, connection, queue, payload, exception, failed_at) FROM stdin;
\.


--
-- Data for Name: job_batches; Type: TABLE DATA; Schema: public; Owner: sail
--

COPY public.job_batches (id, name, total_jobs, pending_jobs, failed_jobs, failed_job_ids, options, cancelled_at, created_at, finished_at) FROM stdin;
\.


--
-- Data for Name: jobs; Type: TABLE DATA; Schema: public; Owner: sail
--

COPY public.jobs (id, queue, payload, attempts, reserved_at, available_at, created_at) FROM stdin;
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: sail
--

COPY public.migrations (id, migration, batch) FROM stdin;
1	0001_01_01_000000_create_users_table	1
2	0001_01_01_000001_create_cache_table	1
3	0001_01_01_000002_create_jobs_table	1
4	2026_06_16_220608_create_preguntas_table	1
5	2026_06_16_224601_add_extra_to_preguntas_table	1
\.


--
-- Data for Name: password_reset_tokens; Type: TABLE DATA; Schema: public; Owner: sail
--

COPY public.password_reset_tokens (email, token, created_at) FROM stdin;
\.


--
-- Data for Name: preguntas; Type: TABLE DATA; Schema: public; Owner: sail
--

COPY public.preguntas (id, tema, tipo, pregunta, opciones, respuesta, created_at, updated_at, extra) FROM stdin;
1	Fundamentos	multiple	¿Qué componente almacena temporalmente la información mientras se ejecutan programas?	["CPU","RAM","SSD","BIOS"]	["RAM"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
2	Fundamentos	multiple	¿Qué dispositivo convierte corriente alterna en corriente continua dentro de un computador?	["CPU","Monitor","Fuente de poder","Disco duro"]	["Fuente de poder"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
3	Fundamentos	multiple	¿Qué componente conecta todos los dispositivos internos del computador?	["Tarjeta madre","RAM","Fuente","BIOS"]	["Tarjeta madre"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
4	Redes	multiple	¿Cuál es la función principal de un switch?	["Imprimir documentos","Interconectar equipos en una red","Procesar datos","Almacenar informaci\\u00f3n"]	["Interconectar equipos en una red"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
5	Redes	multiple	¿Qué protocolo se utiliza para navegar páginas web seguras?	["FTP","SMTP","HTTPS","SNMP"]	["HTTPS"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
6	Redes	multiple	¿Qué significa LAN?	["Local Area Network","Long Access Network","Local Access Node","Line Area Node"]	["Local Area Network"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
7	Redes	vf	Una dirección IP identifica un dispositivo dentro de una red.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
8	Redes	vf	El cable RJ45 se utiliza para conexiones Ethernet.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
9	Seguridad	multiple	¿Qué busca obtener un ataque de phishing?	["Informaci\\u00f3n confidencial","Memoria RAM","Drivers","Hardware"]	["Informaci\\u00f3n confidencial"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
10	Seguridad	multiple	¿Cuál es la mejor práctica para proteger contraseñas?	["Compartirlas","Usar la misma en todos los sistemas","Utilizar contrase\\u00f1as fuertes","Anotarlas en el monitor"]	["Utilizar contrase\\u00f1as fuertes"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
11	Seguridad	vf	Actualizar el sistema operativo ayuda a mejorar la seguridad.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
12	Seguridad	vf	El malware es software diseñado para proteger equipos.	["Verdadero","Falso"]	["Falso"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
13	Soporte Técnico	multiple	¿Cuál es el primer paso antes de reemplazar un componente?	["Desechar el equipo","Diagnosticar el problema","Formatear","Actualizar Windows"]	["Diagnosticar el problema"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
14	Soporte Técnico	multiple	¿Qué herramienta permite verificar conectividad de red?	["Word","Ping","Excel","Paint"]	["Ping"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
15	Soporte Técnico	vf	El mantenimiento preventivo ayuda a reducir fallas futuras.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
16	Inventario	multiple	¿Cuál es el objetivo principal del inventario tecnológico?	["Controlar activos","Eliminar equipos","Instalar software","Configurar redes"]	["Controlar activos"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
17	Inventario	multiple	¿Qué permite la trazabilidad?	["Seguir el historial de un activo","Eliminar registros","Borrar equipos","Actualizar drivers"]	["Seguir el historial de un activo"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
18	Inventario	vf	La etiqueta institucional facilita la identificación de equipos.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
19	Inventario	emparejamiento	Relaciona el activo con su categoría	["Monitor","Teclado","Laptop"]	{"Monitor":"Salida","Teclado":"Entrada","Laptop":"Equipo inform\\u00e1tico"}	2026-06-16 22:54:01	2026-06-16 22:54:01	["Salida","Entrada","Equipo inform\\u00e1tico"]
20	Seguridad	emparejamiento	Relaciona el concepto con su función	["Firewall","Antivirus","Backup"]	{"Firewall":"Protecci\\u00f3n de red","Antivirus":"Detecci\\u00f3n de amenazas","Backup":"Respaldo de informaci\\u00f3n"}	2026-06-16 22:54:01	2026-06-16 22:54:01	["Protecci\\u00f3n de red","Detecci\\u00f3n de amenazas","Respaldo de informaci\\u00f3n"]
21	Glosario	concepto	¿Qué es un Activo tecnológico?	\N	["Bien inform\\u00e1tico o tecnol\\u00f3gico perteneciente a la instituci\\u00f3n, sujeto a control, inventario, custodia y seguimiento."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
22	Glosario	concepto	¿Qué es un Acta de entrega-recepción?	\N	["Documento formal mediante el cual se registra la entrega o recepci\\u00f3n de un dispositivo tecnol\\u00f3gico."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
23	Glosario	concepto	¿Qué es un Antivirus?	\N	["Software especializado en la detecci\\u00f3n, prevenci\\u00f3n, bloqueo y eliminaci\\u00f3n de amenazas inform\\u00e1ticas."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
24	Glosario	concepto	¿Qué es un Backup o copia de seguridad?	\N	["Proceso de respaldo de informaci\\u00f3n para garantizar su recuperaci\\u00f3n en caso de p\\u00e9rdida o incidente."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
25	Glosario	concepto	¿Qué es BIOS/UEFI?	\N	["Sistema b\\u00e1sico de configuraci\\u00f3n y arranque que inicializa el hardware antes del sistema operativo."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
26	Glosario	concepto	¿Qué es una Bitácora?	\N	["Registro cronol\\u00f3gico y organizado de eventos, actividades e incidencias t\\u00e9cnicas."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
27	Glosario	concepto	¿Qué es Conectividad?	\N	["Capacidad de un dispositivo para comunicarse con otros equipos, redes o servicios."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
28	Glosario	concepto	¿Qué es un Controlador o Driver?	\N	["Programa que permite la comunicaci\\u00f3n entre el sistema operativo y un componente de hardware."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
29	Glosario	concepto	¿Qué es un Custodio del equipo?	\N	["Funcionario responsable del uso, resguardo y administraci\\u00f3n de un activo tecnol\\u00f3gico."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
30	Glosario	concepto	¿Qué es un Diagnóstico técnico?	\N	["Proceso de an\\u00e1lisis y evaluaci\\u00f3n para identificar fallas y determinar acciones correctivas."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
31	Glosario	concepto	¿Qué es un Dispositivo periférico?	\N	["Elemento externo conectado a un equipo que permite entrada, salida o interacci\\u00f3n con informaci\\u00f3n."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
32	Glosario	concepto	¿Qué es una Etiqueta institucional?	\N	["Identificador f\\u00edsico colocado en un activo tecnol\\u00f3gico para control y trazabilidad."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
33	Glosario	concepto	¿Qué es Hardware?	\N	["Conjunto de componentes f\\u00edsicos que integran un sistema inform\\u00e1tico."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
34	Glosario	concepto	¿Qué es un Inventario tecnológico?	\N	["Registro administrativo y t\\u00e9cnico de los activos tecnol\\u00f3gicos institucionales."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
35	Glosario	concepto	¿Qué es una Dirección IP?	\N	["Identificador num\\u00e9rico asignado a un dispositivo dentro de una red."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
36	Glosario	concepto	¿Qué es una Laptop?	\N	["Equipo inform\\u00e1tico port\\u00e1til dise\\u00f1ado para movilidad y uso en distintos espacios."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
37	Glosario	concepto	¿Qué es Malware?	\N	["Software malicioso dise\\u00f1ado para da\\u00f1ar o comprometer sistemas inform\\u00e1ticos."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
38	Glosario	concepto	¿Qué es Mantenimiento preventivo?	\N	["Acciones programadas orientadas a conservar el correcto funcionamiento de los equipos."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
39	Glosario	concepto	¿Qué es un Monitor?	\N	["Dispositivo perif\\u00e9rico de salida que permite visualizar informaci\\u00f3n procesada."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
40	Glosario	concepto	¿Qué es Phishing?	\N	["T\\u00e9cnica de fraude inform\\u00e1tico para obtener informaci\\u00f3n confidencial mediante enga\\u00f1os."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
41	Glosario	concepto	¿Qué es un Puerto RJ45?	\N	["Interfaz f\\u00edsica utilizada para conexiones de red cableada Ethernet."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
42	Glosario	concepto	¿Qué es una Reasignación?	\N	["Proceso mediante el cual un activo tecnol\\u00f3gico cambia de usuario o dependencia."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
43	Glosario	concepto	¿Qué es una Red institucional?	\N	["Infraestructura tecnol\\u00f3gica que interconecta dispositivos, sistemas y usuarios."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
44	Glosario	concepto	¿Qué es el Saneamiento de información?	\N	["Procedimiento para eliminar o proteger informaci\\u00f3n antes de reutilizar o transferir equipos."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
45	Glosario	concepto	¿Qué es Seguridad de la información?	\N	["Conjunto de controles destinados a proteger la confidencialidad, integridad y disponibilidad de la informaci\\u00f3n."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
46	Glosario	concepto	¿Qué es un Sistema operativo?	\N	["Software principal que administra los recursos del hardware y ejecuta programas."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
47	Glosario	concepto	¿Qué es Software?	\N	["Conjunto de programas e instrucciones que permiten el funcionamiento de un sistema inform\\u00e1tico."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
48	Glosario	concepto	¿Qué es Software no autorizado?	\N	["Programa instalado sin aprobaci\\u00f3n institucional y que puede generar riesgos t\\u00e9cnicos o de seguridad."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
49	Glosario	concepto	¿Qué es Soporte técnico?	\N	["Acciones destinadas a atender, diagnosticar y corregir incidentes tecnol\\u00f3gicos."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
50	Glosario	concepto	¿Qué es un Switch?	\N	["Dispositivo de red que interconecta equipos dentro de una red local."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
51	Glosario	concepto	¿Qué es un Ticket de soporte?	\N	["Registro formal de una incidencia o requerimiento t\\u00e9cnico."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
52	Glosario	concepto	¿Qué es Trazabilidad?	\N	["Capacidad de identificar y seguir el historial, ubicaci\\u00f3n y estado de un activo tecnol\\u00f3gico."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
53	Glosario	concepto	¿Qué es Verificación funcional?	\N	["Proceso t\\u00e9cnico para comprobar que un dispositivo opera correctamente."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
54	Glosario	concepto	¿Qué es Verificación física?	\N	["Inspecci\\u00f3n visual y material para identificar da\\u00f1os o condiciones del equipo."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
55	Glosario	concepto	¿Qué es un Verificador de Dispositivos Tecnológicos?	\N	["Servidor responsable de inspeccionar, validar y controlar el estado f\\u00edsico, funcional y documental de los dispositivos tecnol\\u00f3gicos."]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
56	Fundamentos	vf	La RAM almacena datos de forma permanente.	["Verdadero","Falso"]	["Falso"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
57	Fundamentos	vf	El CPU es el cerebro del computador.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
58	Fundamentos	vf	Un disco duro es un dispositivo de entrada.	["Verdadero","Falso"]	["Falso"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
59	Fundamentos	vf	Los periféricos incluyen teclado y mouse.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
60	Fundamentos	vf	Android es un sistema operativo.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
61	Fundamentos	vf	La fuente de poder almacena datos.	["Verdadero","Falso"]	["Falso"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
62	Fundamentos	vf	El monitor es un dispositivo de salida.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
63	Fundamentos	vf	La BIOS inicia el sistema.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
64	Fundamentos	multiple	¿Qué componente procesa datos?	["RAM","CPU","HDD","Monitor"]	["CPU"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
65	Fundamentos	multiple	¿Cuál dispositivo sirve para el almacenamiento?	["Teclado","RAM","Disco duro","Mouse"]	["Disco duro"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
66	Fundamentos	multiple	¿Qué es hardware?	["Programas","Sistema operativo","Parte f\\u00edsica","Red"]	["Parte f\\u00edsica"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
67	Fundamentos	multiple	¿Qué es software?	["Parte f\\u00edsica","Programas","Cable","Disco"]	["Programas"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
68	Fundamentos	multiple	¿Cuál es un periférico de entrada?	["Monitor","Impresora","Teclado","Parlante"]	["Teclado"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
69	Fundamentos	multiple	¿Cuál es un sistema operativo?	["Word","Windows","Excel","PDF"]	["Windows"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
70	Fundamentos	multiple	¿Qué almacena temporalmente datos?	["HDD","RAM","CPU","BIOS"]	["RAM"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
71	Fundamentos	multiple	¿Qué muestra información?	["CPU","Monitor","RAM","Fuente"]	["Monitor"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
72	Fundamentos	multiple	¿Qué conecta componentes?	["Placa madre","RAM","Disco","Mouse"]	["Placa madre"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
73	Fundamentos	multiple	¿Qué es un dispositivo móvil?	["PC","Smartphone","Monitor","CPU"]	["Smartphone"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
74	Fundamentos	multiple	¿Qué permite interacción?	["CPU","Interfaz","RAM","BIOS"]	["Interfaz"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
75	Fundamentos	multiple	¿Qué es periférico de salida?	["Mouse","Monitor","Teclado","Scanner"]	["Monitor"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
76	Fundamentos	vf	La RAM almacena datos de forma permanente.	["Verdadero","Falso"]	["Falso"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
77	Fundamentos	vf	El CPU es el cerebro del computador.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
78	Fundamentos	vf	Un disco duro es un dispositivo de entrada.	["Verdadero","Falso"]	["Falso"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
79	Fundamentos	vf	Los periféricos incluyen teclado y mouse.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
80	Fundamentos	vf	Android es un sistema operativo.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
81	Fundamentos	vf	La fuente de poder almacena datos.	["Verdadero","Falso"]	["Falso"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
82	Fundamentos	vf	El monitor es un dispositivo de salida.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
83	Fundamentos	vf	La BIOS inicia el sistema.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
84	Fundamentos	multiple	¿Qué componente procesa datos?	["RAM","CPU","HDD","Monitor"]	["CPU"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
85	Fundamentos	multiple	¿Cuál dispositivo sirve para el almacenamiento?	["Teclado","RAM","Disco duro","Mouse"]	["Disco duro"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
86	Fundamentos	multiple	¿Qué es hardware?	["Programas","Sistema operativo","Parte f\\u00edsica","Red"]	["Parte f\\u00edsica"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
87	Fundamentos	multiple	¿Qué es software?	["Parte f\\u00edsica","Programas","Cable","Disco"]	["Programas"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
88	Fundamentos	multiple	¿Cuál es un periférico de entrada?	["Monitor","Impresora","Teclado","Parlante"]	["Teclado"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
89	Fundamentos	multiple	¿Cuál es un sistema operativo?	["Word","Windows","Excel","PDF"]	["Windows"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
90	Fundamentos	multiple	¿Qué almacena temporalmente datos?	["HDD","RAM","CPU","BIOS"]	["RAM"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
91	Fundamentos	multiple	¿Qué muestra información?	["CPU","Monitor","RAM","Fuente"]	["Monitor"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
92	Fundamentos	multiple	¿Qué conecta componentes?	["Placa madre","RAM","Disco","Mouse"]	["Placa madre"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
93	Fundamentos	multiple	¿Qué es un dispositivo móvil?	["PC","Smartphone","Monitor","CPU"]	["Smartphone"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
94	Fundamentos	multiple	¿Qué permite interacción?	["CPU","Interfaz","RAM","BIOS"]	["Interfaz"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
95	Fundamentos	multiple	¿Qué es periférico de salida?	["Mouse","Monitor","Teclado","Scanner"]	["Monitor"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
96	Fundamentos	emparejamiento	Relaciona el dispositivo con su función	["CPU","Monitor","Teclado"]	{"CPU":"Procesamiento","Monitor":"Salida de informaci\\u00f3n","Teclado":"Entrada de datos"}	2026-06-16 22:54:01	2026-06-16 22:54:01	["Procesamiento","Salida de informaci\\u00f3n","Entrada de datos"]
97	Fundamentos	emparejamiento	Relaciona el componente con su característica	["RAM","Disco duro","CPU"]	{"RAM":"Memoria temporal","Disco duro":"Almacenamiento permanente","CPU":"Procesamiento"}	2026-06-16 22:54:01	2026-06-16 22:54:01	["Memoria temporal","Almacenamiento permanente","Procesamiento"]
98	Fundamentos	emparejamiento	Relaciona el dispositivo con su tipo	["Mouse","Impresora","Monitor"]	{"Mouse":"Entrada","Impresora":"Salida","Monitor":"Salida visual"}	2026-06-16 22:54:01	2026-06-16 22:54:01	["Entrada","Salida","Salida visual"]
99	Fundamentos	emparejamiento	Relaciona el concepto con su definición	["Hardware","Software","Red"]	{"Hardware":"Componentes f\\u00edsicos","Software":"Programas","Red":"Conexi\\u00f3n de equipos"}	2026-06-16 22:54:01	2026-06-16 22:54:01	["Componentes f\\u00edsicos","Programas","Conexi\\u00f3n de equipos"]
100	Fundamentos	emparejamiento	Relaciona el sistema con su tipo	["Windows","Excel","Linux"]	{"Windows":"Sistema operativo","Excel":"Aplicaci\\u00f3n","Linux":"Sistema operativo"}	2026-06-16 22:54:01	2026-06-16 22:54:01	["Sistema operativo","Aplicaci\\u00f3n","Sistema operativo"]
101	Diagnóstico y Soporte Técnico	vf	Reiniciar puede solucionar fallas.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
102	Diagnóstico y Soporte Técnico	vf	Un virus mejora el rendimiento.	["Verdadero","Falso"]	["Falso"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
103	Diagnóstico y Soporte Técnico	vf	Formatear elimina datos.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
104	Diagnóstico y Soporte Técnico	vf	Drivers permiten funcionamiento del hardware.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
105	Diagnóstico y Soporte Técnico	vf	El polvo no afecta equipos.	["Verdadero","Falso"]	["Falso"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
106	Diagnóstico y Soporte Técnico	vf	El software no falla.	["Verdadero","Falso"]	["Falso"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
107	Diagnóstico y Soporte Técnico	vf	Antivirus protege el sistema.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
108	Diagnóstico y Soporte Técnico	multiple	¿Qué es diagnóstico?	["Reparar","Analizar falla","Comprar","Instalar"]	["Analizar falla"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
109	Diagnóstico y Soporte Técnico	multiple	¿Qué herramienta mide voltaje?	["Mult\\u00edmetro","Mouse","CPU","Monitor"]	["Mult\\u00edmetro"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
110	Diagnóstico y Soporte Técnico	multiple	¿Qué causa lentitud?	["RAM baja","Monitor","Mouse","Teclado"]	["RAM baja"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
111	Diagnóstico y Soporte Técnico	multiple	¿Qué elimina virus?	["BIOS","Antivirus","RAM","HDD"]	["Antivirus"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
112	Diagnóstico y Soporte Técnico	multiple	¿Qué es driver?	["Programa","Hardware","Cable","Virus"]	["Programa"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
113	Diagnóstico y Soporte Técnico	multiple	¿Qué hacer ante fallo?	["Ignorar","Diagnosticar","Golpear","Apagar"]	["Diagnosticar"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
114	Diagnóstico y Soporte Técnico	multiple	¿Qué es mantenimiento preventivo?	["Reparar","Evitar fallas","Formatear","Instalar"]	["Evitar fallas"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
115	Diagnóstico y Soporte Técnico	multiple	¿Qué es mantenimiento correctivo?	["Evitar","Reparar","Limpiar","Medir"]	["Reparar"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
116	Diagnóstico y Soporte Técnico	multiple	¿Qué software detecta errores?	["Diagn\\u00f3stico","Word","Excel","Paint"]	["Diagn\\u00f3stico"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
117	Diagnóstico y Soporte Técnico	multiple	¿Qué afecta hardware?	["Polvo","Software","Red","Archivo"]	["Polvo"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
118	Diagnóstico y Soporte Técnico	multiple	¿Qué es backup?	["Eliminar","Copia","Virus","RAM"]	["Copia"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
119	Diagnóstico y Soporte Técnico	multiple	¿Qué causa sobrecalentamiento?	["Limpieza","Polvo","Orden","Software"]	["Polvo"]	2026-06-16 22:54:01	2026-06-16 22:54:01	\N
120	Diagnóstico y Soporte Técnico	multiple	¿Qué hacer primero?	["Cambiar","Analizar","Botar","Ignorar"]	["Analizar"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
121	Diagnóstico y Soporte Técnico	emparejamiento	Relaciona el término con su función	["Antivirus","Driver","Router"]	{"Antivirus":"Protecci\\u00f3n","Driver":"Controlador","Router":"Conexi\\u00f3n de red"}	2026-06-16 22:54:02	2026-06-16 22:54:02	["Protecci\\u00f3n","Controlador","Conexi\\u00f3n de red"]
122	Diagnóstico y Soporte Técnico	emparejamiento	Relaciona el concepto con su acción	["Formatear","Instalar","Reiniciar"]	{"Formatear":"Borrar datos","Instalar":"Configurar software","Reiniciar":"Volver a encender sistema"}	2026-06-16 22:54:02	2026-06-16 22:54:02	["Borrar datos","Configurar software","Volver a encender sistema"]
161	Análisis Técnico y Optimización	multiple	¿Qué mejora el rendimiento?	["Borrar","Ignorar","Apagar","Optimizar"]	["Optimizar"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
123	Diagnóstico y Soporte Técnico	emparejamiento	Relaciona el elemento con su función	["IP","Ping","Red LAN"]	{"IP":"Identificaci\\u00f3n","Ping":"Prueba de conexi\\u00f3n","Red LAN":"Red local"}	2026-06-16 22:54:02	2026-06-16 22:54:02	["Identificaci\\u00f3n","Prueba de conexi\\u00f3n","Red local"]
124	Diagnóstico y Soporte Técnico	emparejamiento	Relaciona el mantenimiento con su objetivo	["Preventivo","Correctivo","Predictivo"]	{"Preventivo":"Evitar fallas","Correctivo":"Reparar","Predictivo":"Anticipar fallas"}	2026-06-16 22:54:02	2026-06-16 22:54:02	["Evitar fallas","Reparar","Anticipar fallas"]
125	Diagnóstico y Soporte Técnico	emparejamiento	Relaciona el componente con su uso	["BIOS","Sistema operativo","Software"]	{"BIOS":"Inicio del sistema","Sistema operativo":"Gesti\\u00f3n del equipo","Software":"Programas"}	2026-06-16 22:54:02	2026-06-16 22:54:02	["Inicio del sistema","Gesti\\u00f3n del equipo","Programas"]
126	Gestión y Verificación Técnica	vf	El inventario controla equipos.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
127	Gestión y Verificación Técnica	vf	Verificación no requiere registro.	["Verdadero","Falso"]	["Falso"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
128	Gestión y Verificación Técnica	vf	Informes técnicos documentan hallazgos.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
129	Gestión y Verificación Técnica	vf	La trazabilidad permite seguimiento.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
130	Gestión y Verificación Técnica	vf	Control de calidad no es necesario.	["Verdadero","Falso"]	["Falso"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
131	Gestión y Verificación Técnica	vf	Protocolos guían procesos.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
132	Gestión y Verificación Técnica	vf	Verificar implica pruebas.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
133	Gestión y Verificación Técnica	vf	Inventario no necesita actualización.	["Verdadero","Falso"]	["Falso"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
134	Gestión y Verificación Técnica	multiple	¿Qué es inventario?	["Lista equipos","Reparaci\\u00f3n","Diagn\\u00f3stico","Red"]	["Lista equipos"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
135	Gestión y Verificación Técnica	multiple	¿Qué es trazabilidad?	["P\\u00e9rdida","Seguimiento","Da\\u00f1o","Red"]	["Seguimiento"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
136	Gestión y Verificación Técnica	multiple	¿Qué documento registra fallas?	["Informe","Carta","Memo","Libro"]	["Informe"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
137	Gestión y Verificación Técnica	multiple	¿Qué es verificación?	["Ignorar","Comprobar","Eliminar","Instalar"]	["Comprobar"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
138	Gestión y Verificación Técnica	multiple	¿Qué mide calidad?	["Rendimiento","Color","Tama\\u00f1o","Marca"]	["Rendimiento"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
139	Gestión y Verificación Técnica	multiple	¿Qué asegura proceso de inspección?	["Normas","Juego","Error","Virus"]	["Normas"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
140	Gestión y Verificación Técnica	multiple	¿Qué es protocolo?	["Gu\\u00eda","Juego","Error","Virus"]	["Gu\\u00eda"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
141	Gestión y Verificación Técnica	multiple	¿Qué controla equipos?	["Inventario","CPU","RAM","Monitor"]	["Inventario"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
142	Gestión y Verificación Técnica	multiple	¿Qué registra datos?	["Teclado","CPU","Mouse","Sistema"]	["Sistema"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
143	Gestión y Verificación Técnica	multiple	¿Qué es auditoría?	["Error","Juego","Revisi\\u00f3n","Virus"]	["Revisi\\u00f3n"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
144	Gestión y Verificación Técnica	multiple	¿Qué evalúa el estado de un equipo?	["Virus","Juego","Verificaci\\u00f3n","Error"]	["Verificaci\\u00f3n"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
145	Gestión y Verificación Técnica	multiple	¿Qué permite control?	["Registro","Olvido","Error","Virus"]	["Registro"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
146	Gestión y Verificación Técnica	emparejamiento	Relaciona el proceso con su finalidad	["Diagn\\u00f3stico","Verificaci\\u00f3n","Inventario"]	{"Diagn\\u00f3stico":"Detecci\\u00f3n de fallas","Verificaci\\u00f3n":"Validaci\\u00f3n","Inventario":"Registro"}	2026-06-16 22:54:02	2026-06-16 22:54:02	["Detecci\\u00f3n de fallas","Validaci\\u00f3n","Registro"]
147	Gestión y Verificación Técnica	emparejamiento	Relaciona el concepto con su función	["Seguridad inform\\u00e1tica","Radiocomunicaci\\u00f3n","Conectividad"]	{"Seguridad inform\\u00e1tica":"Protecci\\u00f3n de datos","Radiocomunicaci\\u00f3n":"Uso de frecuencias","Conectividad":"Conexi\\u00f3n de red"}	2026-06-16 22:54:02	2026-06-16 22:54:02	["Protecci\\u00f3n de datos","Uso de frecuencias","Conexi\\u00f3n de red"]
148	Gestión y Verificación Técnica	emparejamiento	Relaciona el tipo de falla	["L\\u00f3gica","F\\u00edsica","Red"]	{"L\\u00f3gica":"Software","F\\u00edsica":"Hardware","Red":"Conectividad"}	2026-06-16 22:54:02	2026-06-16 22:54:02	["Software","Hardware","Conectividad"]
149	Gestión y Verificación Técnica	emparejamiento	Relaciona el proceso técnico	["Validaci\\u00f3n","Control","Supervisi\\u00f3n"]	{"Validaci\\u00f3n":"Confirmaci\\u00f3n","Control":"Verificaci\\u00f3n","Supervisi\\u00f3n":"Monitoreo"}	2026-06-16 22:54:02	2026-06-16 22:54:02	["Confirmaci\\u00f3n","Verificaci\\u00f3n","Monitoreo"]
150	Gestión y Verificación Técnica	emparejamiento	Relaciona el elemento con su función	["Protocolo","Procedimiento","Norma"]	{"Protocolo":"Gu\\u00eda","Procedimiento":"Instrucci\\u00f3n","Norma":"Regla"}	2026-06-16 22:54:02	2026-06-16 22:54:02	["Gu\\u00eda","Instrucci\\u00f3n","Regla"]
151	Análisis Técnico y Optimización	vf	Optimizar mejora rendimiento de un equipo.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
152	Análisis Técnico y Optimización	vf	Las redes no afectan equipos.	["Verdadero","Falso"]	["Falso"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
153	Análisis Técnico y Optimización	vf	La seguridad protege datos.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
154	Análisis Técnico y Optimización	vf	La configuración avanzada mejora el desempeño.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
155	Análisis Técnico y Optimización	vf	La automatización reduce tiempo en realizar un proceso.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
156	Análisis Técnico y Optimización	vf	El análisis no es necesario.	["Verdadero","Falso"]	["Falso"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
157	Análisis Técnico y Optimización	vf	Actualizar mejora la seguridad.	["Verdadero","Falso"]	["Verdadero"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
158	Análisis Técnico y Optimización	multiple	¿Qué es optimización?	["Mejorar","Da\\u00f1ar","Ignorar","Borrar"]	["Mejorar"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
159	Análisis Técnico y Optimización	multiple	¿Qué es una red?	["Conexi\\u00f3n","CPU","RAM","Disco"]	["Conexi\\u00f3n"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
160	Análisis Técnico y Optimización	multiple	¿Qué protege los datos?	["Seguridad","Virus","Error","Polvo"]	["Seguridad"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
162	Análisis Técnico y Optimización	multiple	¿Qué es una IP?	["Direcci\\u00f3n","Error","Virus","Cable"]	["Direcci\\u00f3n"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
163	Análisis Técnico y Optimización	multiple	¿Qué es un firewall?	["RAM","Error","Protecci\\u00f3n","CPU"]	["Protecci\\u00f3n"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
164	Análisis Técnico y Optimización	multiple	¿Qué es una actualización?	["Mejora","Error","Virus","Cable"]	["Mejora"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
165	Análisis Técnico y Optimización	multiple	¿Qué automatiza procesos?	["Scripts","Mouse","RAM","CPU"]	["Scripts"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
166	Análisis Técnico y Optimización	multiple	¿Qué analiza fallas?	["Juego","Diagn\\u00f3stico","Error","Virus"]	["Diagn\\u00f3stico"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
167	Análisis Técnico y Optimización	multiple	¿Qué optimiza un sistema?	["Configuraci\\u00f3n","Error","Virus","Cable"]	["Configuraci\\u00f3n"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
168	Análisis Técnico y Optimización	multiple	¿Qué mejora una red?	["Configuraci\\u00f3n","Error","Virus","Cable"]	["Configuraci\\u00f3n"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
169	Análisis Técnico y Optimización	multiple	¿Qué protege una red?	["Firewall","Error","Virus","Cable"]	["Firewall"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
170	Análisis Técnico y Optimización	multiple	¿Qué reduce fallas?	["Mantenimiento","Error","Virus","Cable"]	["Mantenimiento"]	2026-06-16 22:54:02	2026-06-16 22:54:02	\N
171	Análisis Técnico y Optimización	emparejamiento	Relaciona el concepto con su función	["Optimizaci\\u00f3n","Rendimiento","An\\u00e1lisis"]	{"Optimizaci\\u00f3n":"Mejora","Rendimiento":"Eficiencia","An\\u00e1lisis":"Evaluaci\\u00f3n"}	2026-06-16 22:54:02	2026-06-16 22:54:02	["Mejora","Eficiencia","Evaluaci\\u00f3n"]
172	Análisis Técnico y Optimización	emparejamiento	Relaciona el término con su significado	["Trazabilidad","Auditor\\u00eda","Informe"]	{"Trazabilidad":"Seguimiento","Auditor\\u00eda":"Evaluaci\\u00f3n","Informe":"Documentaci\\u00f3n"}	2026-06-16 22:54:02	2026-06-16 22:54:02	["Seguimiento","Evaluaci\\u00f3n","Documentaci\\u00f3n"]
173	Análisis Técnico y Optimización	emparejamiento	Relaciona el concepto	["Incidente","Riesgo","Seguridad"]	{"Incidente":"Problema","Riesgo":"Probabilidad","Seguridad":"Protecci\\u00f3n"}	2026-06-16 22:54:02	2026-06-16 22:54:02	["Problema","Probabilidad","Protecci\\u00f3n"]
174	Análisis Técnico y Optimización	emparejamiento	Relaciona el principio	["Confidencialidad","Integridad","Disponibilidad"]	{"Confidencialidad":"Protecci\\u00f3n de datos","Integridad":"Exactitud","Disponibilidad":"Acceso"}	2026-06-16 22:54:02	2026-06-16 22:54:02	["Protecci\\u00f3n de datos","Exactitud","Acceso"]
175	Análisis Técnico y Optimización	emparejamiento	Relaciona el proceso	["Monitoreo","Control","Mejora"]	{"Monitoreo":"Supervisi\\u00f3n","Control":"Correcci\\u00f3n","Mejora":"Evaluaci\\u00f3n continua"}	2026-06-16 22:54:02	2026-06-16 22:54:02	["Supervisi\\u00f3n","Correcci\\u00f3n","Evaluaci\\u00f3n continua"]
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: sail
--

COPY public.sessions (id, user_id, ip_address, user_agent, payload, last_activity) FROM stdin;
VIrj378GatIonyUv1DAasvGfzSjB7MgCS6rJCfeD	\N	172.18.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36	eyJfdG9rZW4iOiJobVQxVmtaZGFDbFhYVEpMS3RZUDRDZmJzaE1DWEJKbURJc2FjT1RMIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdFwvc2ltdWxhZG9yIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19	1781652478
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: sail
--

COPY public.users (id, name, email, email_verified_at, password, remember_token, created_at, updated_at) FROM stdin;
\.


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: sail
--

SELECT pg_catalog.setval('public.failed_jobs_id_seq', 1, false);


--
-- Name: jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: sail
--

SELECT pg_catalog.setval('public.jobs_id_seq', 1, false);


--
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: sail
--

SELECT pg_catalog.setval('public.migrations_id_seq', 5, true);


--
-- Name: preguntas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: sail
--

SELECT pg_catalog.setval('public.preguntas_id_seq', 175, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: sail
--

SELECT pg_catalog.setval('public.users_id_seq', 1, false);


--
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: sail
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: sail
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: sail
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: sail
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- Name: job_batches job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: sail
--

ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);


--
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: sail
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: sail
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: sail
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (email);


--
-- Name: preguntas preguntas_pkey; Type: CONSTRAINT; Schema: public; Owner: sail
--

ALTER TABLE ONLY public.preguntas
    ADD CONSTRAINT preguntas_pkey PRIMARY KEY (id);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: sail
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: users users_email_unique; Type: CONSTRAINT; Schema: public; Owner: sail
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_unique UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: sail
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: cache_expiration_index; Type: INDEX; Schema: public; Owner: sail
--

CREATE INDEX cache_expiration_index ON public.cache USING btree (expiration);


--
-- Name: cache_locks_expiration_index; Type: INDEX; Schema: public; Owner: sail
--

CREATE INDEX cache_locks_expiration_index ON public.cache_locks USING btree (expiration);


--
-- Name: failed_jobs_connection_queue_failed_at_index; Type: INDEX; Schema: public; Owner: sail
--

CREATE INDEX failed_jobs_connection_queue_failed_at_index ON public.failed_jobs USING btree (connection, queue, failed_at);


--
-- Name: jobs_queue_index; Type: INDEX; Schema: public; Owner: sail
--

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);


--
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: sail
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: sail
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- PostgreSQL database dump complete
--

\unrestrict hHuKH0LhKJUHyfphMwkjkmbUzv8ImZYiTH5EColWRFp0kvrCOJl6qOQTS1g8doL

