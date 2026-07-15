-- ============================================================
-- Project: PostgreSQL Customer Segmentation Analysis
-- File: 02_data_load.sql
-- Purpose: Load the 40-row master customer dataset.
-- Run after: 01_schema_setup.sql
-- ============================================================

COPY customer_segmentation.customers (customer_id, customer_name, email, phone, address, city, country, region, postal_code, registration_date, total_orders, lifetime_value, last_order_date, customer_segment) FROM stdin;
1001	John Smith	john.smith@email.com	555-123-4567	123 Main St	New York	USA	North America	10001	2022-01-15	12	1250.45	2024-02-10	Premium
1002	Sarah Johnson	sarah.j@email.com	555-234-5678	456 Maple Ave	Toronto	Canada	North America	M5V 2H1	2022-02-20	8	920.30	2024-01-22	Standard
1003	Michael Brown	mbrown@email.com	555-345-6789	789 Oak Blvd	Chicago	USA	North America	60614	2022-03-11	15	1875.75	2024-03-01	Premium
1004	Emily Davis	emily.d@email.com	555-456-7890	321 Pine St	Vancouver	Canada	North America	V6B 5Z6	2022-04-05	5	410.25	2023-12-15	Standard
1005	Robert Wilson	rwilson@email.com	555-567-8901	654 Cedar Rd	San Francisco	USA	North America	94105	2022-05-18	20	2340.00	2024-03-05	Premium
1006	Jennifer Lee	jlee@email.com	555-678-9012	987 Birch Ln	Mexico City	Mexico	North America	03810	2022-06-30	3	180.50	2023-11-20	Standard
1007	David Miller	dmiller@email.com	555-789-0123	159 Elm Ct	Montreal	Canada	North America	H2Y 1Z3	2022-07-12	9	1050.60	2024-02-28	Standard
1008	Lisa Anderson	lisa.a@email.com	555-890-1234	753 Spruce Way	Dallas	USA	North America	75201	2022-08-24	18	2100.90	2024-01-30	Premium
1009	James Taylor	jtaylor@email.com	555-901-2345	426 Redwood Dr	Seattle	USA	North America	98101	2022-09-15	7	780.40	2023-12-10	Standard
1010	Amanda Martinez	amanda.m@email.com	555-012-3456	864 Aspen Ave	Boston	USA	North America	02108	2022-10-09	11	1350.25	2024-02-15	Premium
2001	Thomas Schmidt	tschmidt@email.com	+49-123-4567890	Hauptstrasse 25	Berlin	Germany	Europe	10115	2022-01-30	10	1175.50	2024-01-15	Standard
2002	Sophie Dubois	sophie.d@email.com	+33-234-5678901	15 Rue de Rivoli	Paris	France	Europe	75001	2022-02-15	14	1680.30	2024-02-25	Premium
2003	Antonio Rossi	arossi@email.com	+39-345-6789012	Via Roma 42	Rome	Italy	Europe	00184	2022-03-22	6	520.75	2023-12-05	Standard
2004	Emma Wilson	emma.w@email.com	+44-456-7890123	78 Baker Street	London	UK	Europe	W1U 6FE	2022-04-18	16	1920.00	2024-03-10	Premium
2005	Jan Kowalski	jkowalski@email.com	+48-567-8901234	Nowy Świat 33	Warsaw	Poland	Europe	00-029	2022-05-25	4	320.40	2023-11-15	Standard
2006	Elena Popova	epopova@email.com	+34-678-9012345	Calle Mayor 8	Madrid	Spain	Europe	28013	2022-06-10	13	1425.80	2024-01-28	Premium
2007	Henrik Nielsen	hnielsen@email.com	+45-789-0123456	Strøget 45	Copenhagen	Denmark	Europe	1160	2022-07-27	7	840.35	2023-12-22	Standard
2008	Isabella Bianchi	ibianchi@email.com	+39-890-1234567	Via Veneto 67	Milan	Italy	Europe	20121	2022-08-14	19	2250.60	2024-02-20	Premium
2009	Pierre Martin	pmartin@email.com	+33-901-2345678	8 Avenue Montaigne	Paris	France	Europe	75008	2022-09-30	5	550.25	2023-11-30	Standard
2010	Maria Garcia	mgarcia@email.com	+34-012-3456789	Gran Via 21	Barcelona	Spain	Europe	08007	2022-10-22	12	1380.45	2024-03-08	Premium
3001	Wei Zhang	wzhang@email.com	+86-123-45678901	25 Nanjing Road	Shanghai	China	Asia	200002	2022-01-10	8	960.30	2024-01-05	Standard
3002	Hiroshi Tanaka	htanaka@email.com	+81-234-5678901	5-2-1 Ginza	Tokyo	Japan	Asia	104-0061	2022-02-28	17	2040.75	2024-02-18	Premium
3003	Priya Patel	ppatel@email.com	+91-345-67890123	42 MG Road	Mumbai	India	Asia	400001	2022-03-15	6	570.40	2023-12-20	Standard
3004	Min-Jun Kim	mkim@email.com	+82-456-78901234	123 Gangnam-daero	Seoul	South Korea	Asia	06000	2022-04-27	14	1750.20	2024-03-12	Premium
3005	Li Wei	liwei@email.com	+86-567-89012345	36 Wangfujing Street	Beijing	China	Asia	100006	2022-05-10	5	480.60	2023-11-25	Standard
3006	Ananya Sharma	asharma@email.com	+91-678-90123456	78 Connaught Place	New Delhi	India	Asia	110001	2022-06-22	11	1280.90	2024-01-10	Premium
3007	Yuki Yamamoto	yyamamoto@email.com	+81-789-01234567	3-1-15 Shinjuku	Tokyo	Japan	Asia	160-0022	2022-07-05	4	390.25	2023-12-03	Standard
3008	Chen Wang	cwang@email.com	+86-890-12345678	45 East Nanjing Road	Shanghai	China	Asia	200001	2022-08-18	15	1830.45	2024-02-22	Premium
3009	Raj Mehta	rmehta@email.com	+91-901-23456789	25 Linking Road	Mumbai	India	Asia	400050	2022-09-07	7	785.30	2023-11-12	Standard
3010	Sung-Min Park	spark@email.com	+82-012-34567890	56 Jongno-gu	Seoul	South Korea	Asia	03154	2022-10-14	13	1540.80	2024-03-15	Premium
4001	Ahmed Hassan	ahassan@email.com	+20-123-4567890	15 El Tahrir Square	Cairo	Egypt	Africa	11511	2022-01-20	6	560.40	2023-12-12	Standard
4002	Amara Nwosu	anwosu@email.com	+234-234-5678901	42 Broad Street	Lagos	Nigeria	Africa	101233	2022-02-08	9	1080.75	2024-01-25	Standard
4003	Thabo Ndlovu	tndlovu@email.com	+27-345-6789012	78 Long Street	Cape Town	South Africa	Africa	8001	2022-03-25	12	1450.20	2024-02-15	Premium
4004	Nala Adebayo	nadebayo@email.com	+234-456-7890123	25 Marina Road	Lagos	Nigeria	Africa	101222	2022-04-13	4	320.60	2023-11-05	Standard
4005	Kwame Mensah	kmensah@email.com	+233-567-8901234	36 Independence Avenue	Accra	Ghana	Africa	GA-059-5368	2022-05-30	10	1150.45	2024-01-20	Premium
5001	Carlos Rodriguez	crodriguez@email.com	+55-123-45678901	Avenida Paulista 1000	São Paulo	Brazil	South America	01310-100	2022-01-05	11	1350.30	2024-02-05	Premium
5002	Isabella Fernandez	ifernandez@email.com	+54-234-56789012	Avenida 9 de Julio 850	Buenos Aires	Argentina	South America	C1043	2022-02-18	7	760.80	2023-12-28	Standard
5003	Alejandro Martinez	amartinez@email.com	+57-345-67890123	Carrera 7 #72-41	Bogotá	Colombia	South America	110221	2022-03-30	13	1580.45	2024-03-02	Premium
5004	Valentina Silva	vsilva@email.com	+56-456-78901234	Avenida Libertador 456	Santiago	Chile	South America	7500000	2022-04-22	5	430.60	2023-11-18	Standard
5005	Gabriel Santos	gsantos@email.com	+55-567-89012345	Rua Augusta 789	Rio de Janeiro	Brazil	South America	20040-020	2022-05-12	15	1875.25	2024-01-15	Premium
\.
