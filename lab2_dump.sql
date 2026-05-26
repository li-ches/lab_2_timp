--
-- PostgreSQL database dump
--


-- Dumped from database version 16.13 (Ubuntu 16.13-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.13 (Ubuntu 16.13-0ubuntu0.24.04.1)

-- Started on 2026-05-08 02:27:20 +07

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
-- TOC entry 236 (class 1259 OID 17184)
-- Name: asset_vulnerability; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.asset_vulnerability (
    record_id integer NOT NULL,
    asset_id integer NOT NULL,
    vulnerability_id integer NOT NULL,
    linked_at date NOT NULL,
    note character varying(300)
);


ALTER TABLE public.asset_vulnerability OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 17183)
-- Name: asset_vulnerability_record_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.asset_vulnerability_record_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.asset_vulnerability_record_id_seq OWNER TO postgres;

--
-- TOC entry 3568 (class 0 OID 0)
-- Dependencies: 235
-- Name: asset_vulnerability_record_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.asset_vulnerability_record_id_seq OWNED BY public.asset_vulnerability.record_id;


--
-- TOC entry 222 (class 1259 OID 17090)
-- Name: criticality_level; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.criticality_level (
    criticality_id integer NOT NULL,
    name character varying(50) NOT NULL,
    score integer NOT NULL
);


ALTER TABLE public.criticality_level OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 17089)
-- Name: criticality_level_criticality_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.criticality_level_criticality_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.criticality_level_criticality_id_seq OWNER TO postgres;

--
-- TOC entry 3569 (class 0 OID 0)
-- Dependencies: 221
-- Name: criticality_level_criticality_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.criticality_level_criticality_id_seq OWNED BY public.criticality_level.criticality_id;


--
-- TOC entry 216 (class 1259 OID 17064)
-- Name: department; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.department (
    department_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description character varying(300)
);


ALTER TABLE public.department OWNER TO postgres;

--
-- TOC entry 215 (class 1259 OID 17063)
-- Name: department_department_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.department_department_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.department_department_id_seq OWNER TO postgres;

--
-- TOC entry 3570 (class 0 OID 0)
-- Dependencies: 215
-- Name: department_department_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.department_department_id_seq OWNED BY public.department.department_id;


--
-- TOC entry 218 (class 1259 OID 17071)
-- Name: employee; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.employee (
    employee_id integer NOT NULL,
    department_id integer NOT NULL,
    last_name character varying(50) NOT NULL,
    first_name character varying(50) NOT NULL,
    middle_name character varying(50),
    "position" character varying(100) NOT NULL,
    email character varying(100),
    hire_date date NOT NULL
);


ALTER TABLE public.employee OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 17070)
-- Name: employee_employee_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.employee_employee_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.employee_employee_id_seq OWNER TO postgres;

--
-- TOC entry 3571 (class 0 OID 0)
-- Dependencies: 217
-- Name: employee_employee_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.employee_employee_id_seq OWNED BY public.employee.employee_id;


--
-- TOC entry 238 (class 1259 OID 17203)
-- Name: incident; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.incident (
    incident_id integer NOT NULL,
    employee_id integer,
    name character varying(200) NOT NULL,
    status character varying(50) NOT NULL,
    description character varying(500),
    detection_source character varying(100) NOT NULL,
    registered_at date NOT NULL,
    closed_at date
);


ALTER TABLE public.incident OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 17202)
-- Name: incident_incident_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.incident_incident_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.incident_incident_id_seq OWNER TO postgres;

--
-- TOC entry 3572 (class 0 OID 0)
-- Dependencies: 237
-- Name: incident_incident_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.incident_incident_id_seq OWNED BY public.incident.incident_id;


--
-- TOC entry 240 (class 1259 OID 17217)
-- Name: incident_vulnerability; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.incident_vulnerability (
    record_id integer NOT NULL,
    incident_id integer NOT NULL,
    vulnerability_id integer NOT NULL
);


ALTER TABLE public.incident_vulnerability OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 17216)
-- Name: incident_vulnerability_record_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.incident_vulnerability_record_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.incident_vulnerability_record_id_seq OWNER TO postgres;

--
-- TOC entry 3573 (class 0 OID 0)
-- Dependencies: 239
-- Name: incident_vulnerability_record_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.incident_vulnerability_record_id_seq OWNED BY public.incident_vulnerability.record_id;


--
-- TOC entry 234 (class 1259 OID 17170)
-- Name: information_asset; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.information_asset (
    asset_id integer NOT NULL,
    employee_id integer NOT NULL,
    name character varying(200) NOT NULL,
    asset_type character varying(100) NOT NULL,
    ip_address character varying(50),
    commissioned_at date NOT NULL,
    location character varying(200),
    business_criticality character varying(50) NOT NULL
);


ALTER TABLE public.information_asset OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 17169)
-- Name: information_asset_asset_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.information_asset_asset_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.information_asset_asset_id_seq OWNER TO postgres;

--
-- TOC entry 3574 (class 0 OID 0)
-- Dependencies: 233
-- Name: information_asset_asset_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.information_asset_asset_id_seq OWNED BY public.information_asset.asset_id;


--
-- TOC entry 242 (class 1259 OID 17236)
-- Name: remediation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.remediation (
    remediation_id integer NOT NULL,
    vulnerability_id integer NOT NULL,
    employee_id integer,
    name character varying(200) NOT NULL,
    description character varying(500),
    started_at date NOT NULL,
    completed_at date,
    status character varying(50) NOT NULL
);


ALTER TABLE public.remediation OWNER TO postgres;

--
-- TOC entry 241 (class 1259 OID 17235)
-- Name: remediation_remediation_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.remediation_remediation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.remediation_remediation_id_seq OWNER TO postgres;

--
-- TOC entry 3575 (class 0 OID 0)
-- Dependencies: 241
-- Name: remediation_remediation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.remediation_remediation_id_seq OWNED BY public.remediation.remediation_id;


--
-- TOC entry 226 (class 1259 OID 17116)
-- Name: risk; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.risk (
    risk_id integer NOT NULL,
    exploit_probability numeric(4,2) NOT NULL,
    damage_level character varying(50) NOT NULL,
    total_score numeric(5,2) NOT NULL,
    description character varying(300)
);


ALTER TABLE public.risk OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 17115)
-- Name: risk_risk_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.risk_risk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.risk_risk_id_seq OWNER TO postgres;

--
-- TOC entry 3576 (class 0 OID 0)
-- Dependencies: 225
-- Name: risk_risk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.risk_risk_id_seq OWNED BY public.risk.risk_id;


--
-- TOC entry 244 (class 1259 OID 17255)
-- Name: scanning; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.scanning (
    scan_id integer NOT NULL,
    employee_id integer NOT NULL,
    scan_date date NOT NULL,
    tool character varying(100) NOT NULL,
    vuln_count integer NOT NULL,
    description character varying(300),
    conclusion character varying(500)
);


ALTER TABLE public.scanning OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 17254)
-- Name: scanning_scan_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.scanning_scan_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.scanning_scan_id_seq OWNER TO postgres;

--
-- TOC entry 3577 (class 0 OID 0)
-- Dependencies: 243
-- Name: scanning_scan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.scanning_scan_id_seq OWNED BY public.scanning.scan_id;


--
-- TOC entry 230 (class 1259 OID 17142)
-- Name: threat; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.threat (
    threat_id integer NOT NULL,
    name character varying(200) NOT NULL,
    threat_type character varying(100) NOT NULL,
    description character varying(500)
);


ALTER TABLE public.threat OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 17151)
-- Name: threat_risk; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.threat_risk (
    record_id integer NOT NULL,
    threat_id integer NOT NULL,
    risk_id integer NOT NULL
);


ALTER TABLE public.threat_risk OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 17150)
-- Name: threat_risk_record_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.threat_risk_record_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.threat_risk_record_id_seq OWNER TO postgres;

--
-- TOC entry 3578 (class 0 OID 0)
-- Dependencies: 231
-- Name: threat_risk_record_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.threat_risk_record_id_seq OWNED BY public.threat_risk.record_id;


--
-- TOC entry 229 (class 1259 OID 17141)
-- Name: threat_threat_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.threat_threat_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.threat_threat_id_seq OWNER TO postgres;

--
-- TOC entry 3579 (class 0 OID 0)
-- Dependencies: 229
-- Name: threat_threat_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.threat_threat_id_seq OWNED BY public.threat.threat_id;


--
-- TOC entry 224 (class 1259 OID 17097)
-- Name: vulnerability; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vulnerability (
    vulnerability_id integer NOT NULL,
    category_id integer NOT NULL,
    criticality_id integer NOT NULL,
    name character varying(200) NOT NULL,
    description character varying(500),
    detected_at date NOT NULL,
    resolved_at date,
    deadline date
);


ALTER TABLE public.vulnerability OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 17083)
-- Name: vulnerability_category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vulnerability_category (
    category_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description character varying(300)
);


ALTER TABLE public.vulnerability_category OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17082)
-- Name: vulnerability_category_category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.vulnerability_category_category_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vulnerability_category_category_id_seq OWNER TO postgres;

--
-- TOC entry 3580 (class 0 OID 0)
-- Dependencies: 219
-- Name: vulnerability_category_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vulnerability_category_category_id_seq OWNED BY public.vulnerability_category.category_id;


--
-- TOC entry 228 (class 1259 OID 17123)
-- Name: vulnerability_risk; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vulnerability_risk (
    record_id integer NOT NULL,
    vulnerability_id integer NOT NULL,
    risk_id integer NOT NULL
);


ALTER TABLE public.vulnerability_risk OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 17122)
-- Name: vulnerability_risk_record_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.vulnerability_risk_record_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vulnerability_risk_record_id_seq OWNER TO postgres;

--
-- TOC entry 3581 (class 0 OID 0)
-- Dependencies: 227
-- Name: vulnerability_risk_record_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vulnerability_risk_record_id_seq OWNED BY public.vulnerability_risk.record_id;


--
-- TOC entry 223 (class 1259 OID 17096)
-- Name: vulnerability_vulnerability_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.vulnerability_vulnerability_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vulnerability_vulnerability_id_seq OWNER TO postgres;

--
-- TOC entry 3582 (class 0 OID 0)
-- Dependencies: 223
-- Name: vulnerability_vulnerability_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vulnerability_vulnerability_id_seq OWNED BY public.vulnerability.vulnerability_id;


--
-- TOC entry 3331 (class 2604 OID 17187)
-- Name: asset_vulnerability record_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asset_vulnerability ALTER COLUMN record_id SET DEFAULT nextval('public.asset_vulnerability_record_id_seq'::regclass);


--
-- TOC entry 3324 (class 2604 OID 17093)
-- Name: criticality_level criticality_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.criticality_level ALTER COLUMN criticality_id SET DEFAULT nextval('public.criticality_level_criticality_id_seq'::regclass);


--
-- TOC entry 3321 (class 2604 OID 17067)
-- Name: department department_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.department ALTER COLUMN department_id SET DEFAULT nextval('public.department_department_id_seq'::regclass);


--
-- TOC entry 3322 (class 2604 OID 17074)
-- Name: employee employee_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employee ALTER COLUMN employee_id SET DEFAULT nextval('public.employee_employee_id_seq'::regclass);


--
-- TOC entry 3332 (class 2604 OID 17206)
-- Name: incident incident_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.incident ALTER COLUMN incident_id SET DEFAULT nextval('public.incident_incident_id_seq'::regclass);


--
-- TOC entry 3333 (class 2604 OID 17220)
-- Name: incident_vulnerability record_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.incident_vulnerability ALTER COLUMN record_id SET DEFAULT nextval('public.incident_vulnerability_record_id_seq'::regclass);


--
-- TOC entry 3330 (class 2604 OID 17173)
-- Name: information_asset asset_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.information_asset ALTER COLUMN asset_id SET DEFAULT nextval('public.information_asset_asset_id_seq'::regclass);


--
-- TOC entry 3334 (class 2604 OID 17239)
-- Name: remediation remediation_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.remediation ALTER COLUMN remediation_id SET DEFAULT nextval('public.remediation_remediation_id_seq'::regclass);


--
-- TOC entry 3326 (class 2604 OID 17119)
-- Name: risk risk_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.risk ALTER COLUMN risk_id SET DEFAULT nextval('public.risk_risk_id_seq'::regclass);


--
-- TOC entry 3335 (class 2604 OID 17258)
-- Name: scanning scan_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.scanning ALTER COLUMN scan_id SET DEFAULT nextval('public.scanning_scan_id_seq'::regclass);


--
-- TOC entry 3328 (class 2604 OID 17145)
-- Name: threat threat_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.threat ALTER COLUMN threat_id SET DEFAULT nextval('public.threat_threat_id_seq'::regclass);


--
-- TOC entry 3329 (class 2604 OID 17154)
-- Name: threat_risk record_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.threat_risk ALTER COLUMN record_id SET DEFAULT nextval('public.threat_risk_record_id_seq'::regclass);


--
-- TOC entry 3325 (class 2604 OID 17100)
-- Name: vulnerability vulnerability_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vulnerability ALTER COLUMN vulnerability_id SET DEFAULT nextval('public.vulnerability_vulnerability_id_seq'::regclass);


--
-- TOC entry 3323 (class 2604 OID 17086)
-- Name: vulnerability_category category_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vulnerability_category ALTER COLUMN category_id SET DEFAULT nextval('public.vulnerability_category_category_id_seq'::regclass);


--
-- TOC entry 3327 (class 2604 OID 17126)
-- Name: vulnerability_risk record_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vulnerability_risk ALTER COLUMN record_id SET DEFAULT nextval('public.vulnerability_risk_record_id_seq'::regclass);


--
-- TOC entry 3554 (class 0 OID 17184)
-- Dependencies: 236
-- Data for Name: asset_vulnerability; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.asset_vulnerability (record_id, asset_id, vulnerability_id, linked_at, note) FROM stdin;
1	1	1	2024-01-13	Обнаружено при ручном пентесте формы входа
2	2	1	2024-01-13	Аналогичный запрос уходит и в БД через ORM
3	1	2	2024-02-04	Параметр поиска на главной странице
4	5	3	2024-02-19	SSH открыт на внешнем интерфейсе VPN-шлюза
5	1	3	2024-02-19	Веб-сервер также слушает 22 порт
6	4	4	2024-03-06	OpenSSL 1.0.2 используется в GitLab Runner
7	6	5	2024-03-14	Ключи найдены в .env файле в публичном репо
\.


--
-- TOC entry 3540 (class 0 OID 17090)
-- Dependencies: 222
-- Data for Name: criticality_level; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.criticality_level (criticality_id, name, score) FROM stdin;
1	Критический	5
2	Высокий	4
3	Средний	3
4	Низкий	2
5	Информационный	1
\.


--
-- TOC entry 3534 (class 0 OID 17064)
-- Dependencies: 216
-- Data for Name: department; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.department (department_id, name, description) FROM stdin;
1	Отдел информационной безопасности	Мониторинг угроз, реагирование на инциденты, управление уязвимостями
2	DevOps и эксплуатация	CI/CD пайплайны, контейнеризация, деплой и поддержка сервисов
3	Backend-разработка	Разработка серверной части продуктов компании
4	Сетевая инфраструктура	Администрирование сети, межсетевые экраны, VPN, маршрутизация
5	Аудит и комплаенс	Внутренний аудит, соответствие стандартам ISO 27001, PCI DSS
\.


--
-- TOC entry 3536 (class 0 OID 17071)
-- Dependencies: 218
-- Data for Name: employee; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.employee (employee_id, department_id, last_name, first_name, middle_name, "position", email, hire_date) FROM stdin;
1	1	Касперский	Евгений	Валентинович	Руководитель отдела ИБ	kaspersky@itcorp.ru	2018-03-01
2	1	Волков	Дмитрий	Игоревич	Аналитик угроз	volkov@itcorp.ru	2020-06-15
3	2	Новиков	Алексей	Владимирович	DevOps-инженер	novikov@itcorp.ru	2019-11-10
4	3	Матвеев	Михаил	Павлович	Senior Backend-разработчик	matveev@itcorp.ru	2021-02-01
5	4	Смирнов	Алексей	Викторович	Сетевой администратор	smirnov@itcorp.ru	2017-09-20
6	5	Кувшинов	Денис	Игоревич	Аудитор ИБ	kuvshinov@itcorp.ru	2022-04-05
7	1	Бедеров	Игорь	Сергеевич	Специалист по пентестингу	bederov@itcorp.ru	2023-01-16
\.


--
-- TOC entry 3556 (class 0 OID 17203)
-- Dependencies: 238
-- Data for Name: incident; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.incident (incident_id, employee_id, name, status, description, detection_source, registered_at, closed_at) FROM stdin;
1	1	Попытка SQL-инъекции на форму входа	Закрыт	SIEM зафиксировал аномальные запросы с признаками SQLi на /login	SIEM	2024-01-20	2024-01-25
2	2	Брутфорс атака на SSH	Закрыт	IDS обнаружил 3000+ неудачных попыток входа по SSH с одного IP за 10 минут	IDS	2024-02-10	2024-02-11
3	1	Обнаружены ключи AWS в репозитории	Закрыт	GitGuardian прислал алерт об утечке AWS_SECRET_ACCESS_KEY в публичном репо	GitGuardian	2024-03-14	2024-03-16
4	\N	DDoS атака на веб-сервер	Закрыт	Сервис недоступен 35 минут, 2.3 Gbps входящего трафика с ботнета	Мониторинг Zabbix	2024-03-22	2024-03-22
5	2	Подозрительная активность в AD	В работе	Зафиксированы попытки горизонтального перемещения внутри сети	EDR (CrowdStrike)	2024-04-08	\N
6	1	XSS-атака через форму обратной связи	Новый	Пользователь сообщил о редиректе после отправки формы на внешний сайт	Обращение пользователя	2024-04-22	\N
7	7	Сканирование портов периметра	В работе	Обнаружено агрессивное сканирование портов с зарубежного IP-адреса	Firewall Fortigate	2024-04-28	\N
\.


--
-- TOC entry 3558 (class 0 OID 17217)
-- Dependencies: 240
-- Data for Name: incident_vulnerability; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.incident_vulnerability (record_id, incident_id, vulnerability_id) FROM stdin;
1	1	1
2	2	3
3	2	6
4	3	5
5	5	6
6	6	2
7	7	3
\.


--
-- TOC entry 3552 (class 0 OID 17170)
-- Dependencies: 234
-- Data for Name: information_asset; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.information_asset (asset_id, employee_id, name, asset_type, ip_address, commissioned_at, location, business_criticality) FROM stdin;
1	5	Основной веб-сервер (nginx)	Сервер	10.0.1.10	2020-01-15	ЦОД — стойка A1	Критический
2	5	СУБД PostgreSQL (продакшн)	СУБД	10.0.1.20	2020-01-15	ЦОД — стойка A2	Критический
3	5	Корпоративный почтовый сервер	Сервер	10.0.1.30	2021-06-01	ЦОД — стойка B1	Высокий
4	3	CI/CD сервер (GitLab Runner)	Сервер	10.0.2.15	2022-03-10	ЦОД — стойка B2	Высокий
5	5	VPN-шлюз (Cisco ASA)	Сетевое обор.	10.0.0.1	2019-08-20	Серверная №1	Критический
6	3	Kubernetes-кластер (prod)	Облачный ресурс	10.0.3.0/24	2023-01-10	ЦОД — стойка C1	Критический
7	4	Рабочая станция разработчика	Рабочая станция	192.168.1.55	2022-07-01	Офис 404	Средний
\.


--
-- TOC entry 3560 (class 0 OID 17236)
-- Dependencies: 242
-- Data for Name: remediation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.remediation (remediation_id, vulnerability_id, employee_id, name, description, started_at, completed_at, status) FROM stdin;
1	1	4	Переход на параметризованные запросы	Рефакторинг всех SQL-запросов: ORM или prepared statements вместо конкатенации	2024-01-21	\N	В работе
2	2	4	Экранирование вывода и CSP-заголовки	Добавить htmlspecialchars(), настроить Content-Security-Policy заголовок	2024-02-10	2024-03-10	Выполнено
3	3	5	Ограничение SSH по IP через firewall	Закрыть порт 22 для всех кроме доверенных IP, перевести на нестандартный порт	2024-02-20	\N	В работе
4	4	3	Обновление OpenSSL до 3.x	Обновить OpenSSL на всех серверах, проверить зависимости в контейнерах	2024-03-10	\N	В работе
5	5	1	Ротация скомпрометированных ключей AWS	Немедленно отозвать утёкшие ключи, создать новые с минимальными правами (least privilege)	2024-03-14	2024-03-15	Выполнено
6	6	7	Внедрение rate limiting и CAPTCHA	Настроить nginx rate limiting, добавить CAPTCHA после 5 неудачных попыток входа	2024-04-05	\N	В работе
7	7	4	Валидация и фильтрация при десериализации	Заменить Java Serializable на JSON, добавить whitelist допустимых классов	2024-04-25	\N	Новая
\.


--
-- TOC entry 3544 (class 0 OID 17116)
-- Dependencies: 226
-- Data for Name: risk; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.risk (risk_id, exploit_probability, damage_level, total_score, description) FROM stdin;
1	0.92	Критический	4.60	Полная компрометация БД: чтение, изменение, удаление данных
2	0.65	Высокий	2.60	Перехват сессии пользователя и кража учётных данных
3	0.45	Средний	1.35	Несанкционированный удалённый доступ по SSH
4	0.88	Критический	4.40	Компрометация облачной инфраструктуры через утёкшие ключи
5	0.55	Высокий	2.20	Эксплуатация CVE в устаревшем компоненте
6	0.70	Высокий	2.80	Захват учётной записи через атаку перебором
7	0.30	Низкий	0.60	Удалённое выполнение кода через небезопасную десериализацию
\.


--
-- TOC entry 3562 (class 0 OID 17255)
-- Dependencies: 244
-- Data for Name: scanning; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.scanning (scan_id, employee_id, scan_date, tool, vuln_count, description, conclusion) FROM stdin;
1	7	2024-01-12	Burp Suite Pro	3	Пентест веб-приложения (форма входа, поиск, API)	Обнаружены SQLi и Reflected XSS, рекомендуется немедленное устранение
2	2	2024-02-15	Nessus Pro	4	Плановое сканирование периметра инфраструктуры	Критичных уязвимостей 1, высоких 2, требуется патчинг OpenSSL
3	7	2024-03-01	OpenVAS	2	Внеплановое сканирование после инцидента с SSH	Подтверждены открытые порты, конфигурация SSH не соответствует политике
4	3	2024-03-20	Trivy	5	Сканирование образов Docker в Kubernetes-кластере	Найдено 5 уязвимостей в базовых образах, 3 связаны с устаревшим OpenSSL
5	7	2024-04-05	OWASP ZAP	3	Автоматическое сканирование веб-приложения	Обнаружены XSS, отсутствие CSRF-токенов, незащищённые заголовки
6	2	2024-04-18	Nessus Pro	2	Квартальное сканирование инфраструктуры	Прогресс по устранению уязвимостей: закрыто 3 из 7, в работе 4
7	1	2024-04-25	Nmap + NSE	1	Аудит открытых портов внешнего периметра	Обнаружен нежелательный открытый порт 22, остальные в норме
\.


--
-- TOC entry 3548 (class 0 OID 17142)
-- Dependencies: 230
-- Data for Name: threat; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.threat (threat_id, name, threat_type, description) FROM stdin;
1	SQL Injection атака	Внешняя	Эксплуатация SQL-инъекции для извлечения данных из БД
2	Brute Force на авторизацию	Внешняя	Автоматический перебор паролей через форму входа
3	MITM-атака в сети	Внутренняя	Перехват трафика между клиентом и сервером внутри сети
4	XSS для кражи сессий	Внешняя	Использование XSS для кражи cookie и захвата сессии
5	DDoS на веб-сервер	Внешняя	Распределённая атака с целью отказа в обслуживании
6	Инсайдерская утечка данных	Внутренняя	Намеренная или случайная передача данных сотрудником
7	Эксплуатация CVE в OpenSSL	Внешняя	Использование публично известной уязвимости CVE-2023-0286
\.


--
-- TOC entry 3550 (class 0 OID 17151)
-- Dependencies: 232
-- Data for Name: threat_risk; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.threat_risk (record_id, threat_id, risk_id) FROM stdin;
1	1	1
2	2	6
3	2	3
4	3	3
5	4	2
6	5	5
7	6	4
8	6	1
9	7	5
10	7	7
\.


--
-- TOC entry 3542 (class 0 OID 17097)
-- Dependencies: 224
-- Data for Name: vulnerability; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vulnerability (vulnerability_id, category_id, criticality_id, name, description, detected_at, resolved_at, deadline) FROM stdin;
1	1	1	SQL-инъекция в форме авторизации	Параметры login и password передаются напрямую в SQL-запрос без экранирования	2024-01-12	\N	2024-02-01
2	4	2	Reflected XSS в строке поиска	Пользовательский ввод в параметре q= отражается без HTML-кодирования	2024-02-03	2024-03-10	2024-03-01
3	3	3	SSH доступен из внешней сети	Порт 22 открыт без ограничений по IP на внешнем сетевом интерфейсе	2024-02-18	\N	2024-04-01
4	5	2	Устаревшая версия OpenSSL 1.0.2	Используется версия с известными уязвимостями CVE-2022-0778, CVE-2023-0286	2024-03-05	\N	2024-05-01
5	7	1	Утечка ключей AWS в публичном репозитории	Секретные ключи AWS IAM обнаружены в открытом GitHub-репозитории компании	2024-03-14	2024-03-15	2024-03-20
6	2	3	Отсутствие блокировки после N неудачных входов	Механизм аутентификации не блокирует аккаунт при брутфорсе, нет rate limiting	2024-04-01	\N	2024-06-01
7	6	4	Небезопасная десериализация в API	Endpoint /api/v1/import принимает сериализованный Java-объект без валидации	2024-04-20	\N	2024-07-01
\.


--
-- TOC entry 3538 (class 0 OID 17083)
-- Dependencies: 220
-- Data for Name: vulnerability_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vulnerability_category (category_id, name, description) FROM stdin;
1	Инъекции (Injection)	SQL, NoSQL, OS, LDAP инъекции через недоверенные данные
2	Сломанная аутентификация	Уязвимости в механизмах сессий и аутентификации
3	Небезопасная конфигурация	Ошибки конфигурации серверов, облака, фреймворков
4	Межсайтовый скриптинг (XSS)	Внедрение вредоносных скриптов в веб-страницы
5	Устаревшие и уязвимые компоненты	Использование библиотек и ПО с известными CVE
6	Небезопасная десериализация	Уязвимости при десериализации ненадёжных данных
7	Утечка конфиденциальных данных	Раскрытие чувствительной информации без авторизации
\.


--
-- TOC entry 3546 (class 0 OID 17123)
-- Dependencies: 228
-- Data for Name: vulnerability_risk; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vulnerability_risk (record_id, vulnerability_id, risk_id) FROM stdin;
1	1	1
2	1	6
3	2	2
4	3	3
5	4	5
6	5	4
7	5	1
8	6	6
9	7	7
\.


--
-- TOC entry 3583 (class 0 OID 0)
-- Dependencies: 235
-- Name: asset_vulnerability_record_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.asset_vulnerability_record_id_seq', 7, true);


--
-- TOC entry 3584 (class 0 OID 0)
-- Dependencies: 221
-- Name: criticality_level_criticality_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.criticality_level_criticality_id_seq', 5, true);


--
-- TOC entry 3585 (class 0 OID 0)
-- Dependencies: 215
-- Name: department_department_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.department_department_id_seq', 5, true);


--
-- TOC entry 3586 (class 0 OID 0)
-- Dependencies: 217
-- Name: employee_employee_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employee_employee_id_seq', 7, true);


--
-- TOC entry 3587 (class 0 OID 0)
-- Dependencies: 237
-- Name: incident_incident_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.incident_incident_id_seq', 7, true);


--
-- TOC entry 3588 (class 0 OID 0)
-- Dependencies: 239
-- Name: incident_vulnerability_record_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.incident_vulnerability_record_id_seq', 7, true);


--
-- TOC entry 3589 (class 0 OID 0)
-- Dependencies: 233
-- Name: information_asset_asset_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.information_asset_asset_id_seq', 7, true);


--
-- TOC entry 3590 (class 0 OID 0)
-- Dependencies: 241
-- Name: remediation_remediation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.remediation_remediation_id_seq', 7, true);


--
-- TOC entry 3591 (class 0 OID 0)
-- Dependencies: 225
-- Name: risk_risk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.risk_risk_id_seq', 7, true);


--
-- TOC entry 3592 (class 0 OID 0)
-- Dependencies: 243
-- Name: scanning_scan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.scanning_scan_id_seq', 7, true);


--
-- TOC entry 3593 (class 0 OID 0)
-- Dependencies: 231
-- Name: threat_risk_record_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.threat_risk_record_id_seq', 10, true);


--
-- TOC entry 3594 (class 0 OID 0)
-- Dependencies: 229
-- Name: threat_threat_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.threat_threat_id_seq', 7, true);


--
-- TOC entry 3595 (class 0 OID 0)
-- Dependencies: 219
-- Name: vulnerability_category_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vulnerability_category_category_id_seq', 7, true);


--
-- TOC entry 3596 (class 0 OID 0)
-- Dependencies: 227
-- Name: vulnerability_risk_record_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vulnerability_risk_record_id_seq', 10, true);


--
-- TOC entry 3597 (class 0 OID 0)
-- Dependencies: 223
-- Name: vulnerability_vulnerability_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vulnerability_vulnerability_id_seq', 7, true);


--
-- TOC entry 3361 (class 2606 OID 17191)
-- Name: asset_vulnerability asset_vulnerability_asset_id_vulnerability_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asset_vulnerability
    ADD CONSTRAINT asset_vulnerability_asset_id_vulnerability_id_key UNIQUE (asset_id, vulnerability_id);


--
-- TOC entry 3363 (class 2606 OID 17189)
-- Name: asset_vulnerability asset_vulnerability_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asset_vulnerability
    ADD CONSTRAINT asset_vulnerability_pkey PRIMARY KEY (record_id);


--
-- TOC entry 3343 (class 2606 OID 17095)
-- Name: criticality_level criticality_level_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.criticality_level
    ADD CONSTRAINT criticality_level_pkey PRIMARY KEY (criticality_id);


--
-- TOC entry 3337 (class 2606 OID 17069)
-- Name: department department_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.department
    ADD CONSTRAINT department_pkey PRIMARY KEY (department_id);


--
-- TOC entry 3339 (class 2606 OID 17076)
-- Name: employee employee_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employee
    ADD CONSTRAINT employee_pkey PRIMARY KEY (employee_id);


--
-- TOC entry 3365 (class 2606 OID 17210)
-- Name: incident incident_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.incident
    ADD CONSTRAINT incident_pkey PRIMARY KEY (incident_id);


--
-- TOC entry 3367 (class 2606 OID 17224)
-- Name: incident_vulnerability incident_vulnerability_incident_id_vulnerability_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.incident_vulnerability
    ADD CONSTRAINT incident_vulnerability_incident_id_vulnerability_id_key UNIQUE (incident_id, vulnerability_id);


--
-- TOC entry 3369 (class 2606 OID 17222)
-- Name: incident_vulnerability incident_vulnerability_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.incident_vulnerability
    ADD CONSTRAINT incident_vulnerability_pkey PRIMARY KEY (record_id);


--
-- TOC entry 3359 (class 2606 OID 17177)
-- Name: information_asset information_asset_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.information_asset
    ADD CONSTRAINT information_asset_pkey PRIMARY KEY (asset_id);


--
-- TOC entry 3371 (class 2606 OID 17243)
-- Name: remediation remediation_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.remediation
    ADD CONSTRAINT remediation_pkey PRIMARY KEY (remediation_id);


--
-- TOC entry 3347 (class 2606 OID 17121)
-- Name: risk risk_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.risk
    ADD CONSTRAINT risk_pkey PRIMARY KEY (risk_id);


--
-- TOC entry 3373 (class 2606 OID 17262)
-- Name: scanning scanning_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.scanning
    ADD CONSTRAINT scanning_pkey PRIMARY KEY (scan_id);


--
-- TOC entry 3353 (class 2606 OID 17149)
-- Name: threat threat_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.threat
    ADD CONSTRAINT threat_pkey PRIMARY KEY (threat_id);


--
-- TOC entry 3355 (class 2606 OID 17156)
-- Name: threat_risk threat_risk_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.threat_risk
    ADD CONSTRAINT threat_risk_pkey PRIMARY KEY (record_id);


--
-- TOC entry 3357 (class 2606 OID 17158)
-- Name: threat_risk threat_risk_threat_id_risk_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.threat_risk
    ADD CONSTRAINT threat_risk_threat_id_risk_id_key UNIQUE (threat_id, risk_id);


--
-- TOC entry 3341 (class 2606 OID 17088)
-- Name: vulnerability_category vulnerability_category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vulnerability_category
    ADD CONSTRAINT vulnerability_category_pkey PRIMARY KEY (category_id);


--
-- TOC entry 3345 (class 2606 OID 17104)
-- Name: vulnerability vulnerability_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vulnerability
    ADD CONSTRAINT vulnerability_pkey PRIMARY KEY (vulnerability_id);


--
-- TOC entry 3349 (class 2606 OID 17128)
-- Name: vulnerability_risk vulnerability_risk_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vulnerability_risk
    ADD CONSTRAINT vulnerability_risk_pkey PRIMARY KEY (record_id);


--
-- TOC entry 3351 (class 2606 OID 17130)
-- Name: vulnerability_risk vulnerability_risk_vulnerability_id_risk_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vulnerability_risk
    ADD CONSTRAINT vulnerability_risk_vulnerability_id_risk_id_key UNIQUE (vulnerability_id, risk_id);


--
-- TOC entry 3382 (class 2606 OID 17192)
-- Name: asset_vulnerability asset_vulnerability_asset_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asset_vulnerability
    ADD CONSTRAINT asset_vulnerability_asset_id_fkey FOREIGN KEY (asset_id) REFERENCES public.information_asset(asset_id);


--
-- TOC entry 3383 (class 2606 OID 17197)
-- Name: asset_vulnerability asset_vulnerability_vulnerability_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asset_vulnerability
    ADD CONSTRAINT asset_vulnerability_vulnerability_id_fkey FOREIGN KEY (vulnerability_id) REFERENCES public.vulnerability(vulnerability_id);


--
-- TOC entry 3374 (class 2606 OID 17077)
-- Name: employee employee_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employee
    ADD CONSTRAINT employee_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.department(department_id);


--
-- TOC entry 3384 (class 2606 OID 17211)
-- Name: incident incident_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.incident
    ADD CONSTRAINT incident_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.employee(employee_id);


--
-- TOC entry 3385 (class 2606 OID 17225)
-- Name: incident_vulnerability incident_vulnerability_incident_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.incident_vulnerability
    ADD CONSTRAINT incident_vulnerability_incident_id_fkey FOREIGN KEY (incident_id) REFERENCES public.incident(incident_id);


--
-- TOC entry 3386 (class 2606 OID 17230)
-- Name: incident_vulnerability incident_vulnerability_vulnerability_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.incident_vulnerability
    ADD CONSTRAINT incident_vulnerability_vulnerability_id_fkey FOREIGN KEY (vulnerability_id) REFERENCES public.vulnerability(vulnerability_id);


--
-- TOC entry 3381 (class 2606 OID 17178)
-- Name: information_asset information_asset_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.information_asset
    ADD CONSTRAINT information_asset_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.employee(employee_id);


--
-- TOC entry 3387 (class 2606 OID 17249)
-- Name: remediation remediation_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.remediation
    ADD CONSTRAINT remediation_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.employee(employee_id);


--
-- TOC entry 3388 (class 2606 OID 17244)
-- Name: remediation remediation_vulnerability_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.remediation
    ADD CONSTRAINT remediation_vulnerability_id_fkey FOREIGN KEY (vulnerability_id) REFERENCES public.vulnerability(vulnerability_id);


--
-- TOC entry 3389 (class 2606 OID 17263)
-- Name: scanning scanning_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.scanning
    ADD CONSTRAINT scanning_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.employee(employee_id);


--
-- TOC entry 3379 (class 2606 OID 17164)
-- Name: threat_risk threat_risk_risk_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.threat_risk
    ADD CONSTRAINT threat_risk_risk_id_fkey FOREIGN KEY (risk_id) REFERENCES public.risk(risk_id);


--
-- TOC entry 3380 (class 2606 OID 17159)
-- Name: threat_risk threat_risk_threat_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.threat_risk
    ADD CONSTRAINT threat_risk_threat_id_fkey FOREIGN KEY (threat_id) REFERENCES public.threat(threat_id);


--
-- TOC entry 3375 (class 2606 OID 17105)
-- Name: vulnerability vulnerability_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vulnerability
    ADD CONSTRAINT vulnerability_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.vulnerability_category(category_id);


--
-- TOC entry 3376 (class 2606 OID 17110)
-- Name: vulnerability vulnerability_criticality_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vulnerability
    ADD CONSTRAINT vulnerability_criticality_id_fkey FOREIGN KEY (criticality_id) REFERENCES public.criticality_level(criticality_id);


--
-- TOC entry 3377 (class 2606 OID 17136)
-- Name: vulnerability_risk vulnerability_risk_risk_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vulnerability_risk
    ADD CONSTRAINT vulnerability_risk_risk_id_fkey FOREIGN KEY (risk_id) REFERENCES public.risk(risk_id);


--
-- TOC entry 3378 (class 2606 OID 17131)
-- Name: vulnerability_risk vulnerability_risk_vulnerability_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vulnerability_risk
    ADD CONSTRAINT vulnerability_risk_vulnerability_id_fkey FOREIGN KEY (vulnerability_id) REFERENCES public.vulnerability(vulnerability_id);


-- Completed on 2026-05-08 02:27:20 +07

--
-- PostgreSQL database dump complete
--

