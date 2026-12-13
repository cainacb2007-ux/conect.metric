-- Carrega as igrejas e congregações do PCPN (fonte: enderecos_coordenadas.csv, dez/2026)
insert into igrejas (id,tipo,nome,cidade,endereco,lat,lng) values
('1','Igreja','IP Aliança','Campinas','R. Dr. Alves do Banho, 722 – São Bernardo, Campinas – CEP 13030-580',-22.9276816,-47.0739091),
('2','Igreja','IP Barão Geraldo','Campinas','R. Francisco Andreo Aledo, 141 – Barão Geraldo, Campinas – CEP 13084-200',-22.8210801,-47.0836103),
('3','Igreja','IP Betânia','Hortolândia','R. Profa. Paulina Rosa, 236 – Jd. Santa Rita de Cássia, Hortolândia – CEP 13186-292',-22.8789018,-47.1947132),
('4','Igreja','IP Campinas (IPCAMP)','Campinas','R. General Osório, 619 – Centro, Campinas – CEP 13010-110',-22.9053452,-47.0637901),
('5','Igreja','IP Esmeraldina','Campinas','R. Marinês Carichio Bosseli de Souza, 879 – Jd. Esmeraldina, Campinas – CEP 13090-605',-22.9350711,-47.0090972),
('6','Igreja','IP Filadélfia','Campinas','R. Dário Freire Meireles, 728 – Jd. Santa Mônica, Campinas – CEP 13082-045',-22.8559598,-47.1074125),
('7','Igreja','IP Hortolândia','Hortolândia','Av. Amélia Basso Beda, 140 – Vila Real, Hortolândia – CEP 13183-160',-22.859879,-47.2201048),
('8','Igreja','IP Central de Itapira','Itapira','R. Campos Salles, 92 – Centro, Itapira – CEP 13970-170',-22.4379303,-46.8216562),
('9','Igreja','IP Jd. Aeroporto','Campinas','R. Irene Palma, 317 – Chácara São José, Campinas – CEP 13054-069',-22.9688315,-47.1305849),
('10','Igreja','IP Jd. Conceição','Campinas','R. Circolo Italiani Uniti, 113 – Jd. Conceição, Campinas – CEP 13091-090',-22.8730686,-47.029914),
('11','Igreja','IP Jd. Eulina','Campinas','R. Guido Segalho, 863 – Jd. Eulina, Campinas – CEP 13063-020',-22.8915365,-47.1103279),
('12','Igreja','IP Jd. Flamboyant','Campinas','R. Natividade da Serra, 180 – Chácara da Barra, Campinas – CEP 13090-762',-22.8860079,-47.0412281),
('13','Igreja','IP Jd. Garcia','Campinas','R. Miguel Couto, 175 – Jd. Garcia, Campinas – CEP 13061-141',-22.9067298,-47.1140405),
('14','Igreja','IP Jd. Guanabara','Campinas','R. Barbosa da Cunha, 562 – Jd. Guanabara, Campinas – CEP 13073-320',-22.8895317,-47.0701445),
('15','Igreja','IP Jd. Licínia','Campinas','R. Prof. João Augusto de Toledo, 670 – Vila Proost de Souza, Campinas – CEP 13033-720',-22.9059036,-47.0943112),
('16','Igreja','IP Maranata','Hortolândia','R. Osmar Antônio Meira, 200 – Jd. N. Sra. Fátima, Hortolândia – CEP 13185-305',-22.898138,-47.1754663),
('17','Igreja','IP Matão','Sumaré','Av. Emília Pedro Bosco, 55 – Jd. Sta. Clara (Nova Veneza), Sumaré – CEP 13179-216',-22.8286179,-47.1635657),
('18','Igreja','IP Jd. Myrian','Campinas','R. Hermínio Ramos Catarino, 236 – Jd. Myrian, Campinas – CEP 13098-417',-22.8147319,-47.0332309),
('19','Igreja','IP Monte Mor','Monte Mor','Praça da Bandeira, 30 – Centro, Monte Mor – CEP 13190-000',-22.9465448,-47.3161764),
('20','Igreja','IP Nova Aliança','Campinas','R. São Matias, 345 – Vila Padre Anchieta, Campinas – CEP 13068-545',-22.8666842,-47.1497565),
('21','Igreja','IP Novo Campos Elísios (IPNCE)','Campinas','R. Artur Nogueira, 163 – Jd. Novo Campos Elíseos, Campinas – CEP 13050-553',-22.9429895,-47.0992766),
('22','Igreja','IP Pq. Industrial','Campinas','R. José Pinto de Camargo, 90 – Pq. Industrial, Campinas – CEP 13031-407',-22.9185257,-47.0859833),
('23','Igreja','IP Pq. Taquaral','Campinas','R. Paschoal Notte, 289 – Pq. Taquaral, Campinas – CEP 13087-380',-22.8665732,-47.0649183),
('24','Igreja','IP Shalom','Campinas','R. Moraes Navarro, 250 – Vila Marieta, Campinas – CEP 13042-220',-22.9258835,-47.0500362),
('25','Igreja','3ª IP Hortolândia','Hortolândia','R. Almirante Barroso, 45 – Jd. Amanda, Hortolândia – CEP 13188-240',-22.8942462,-47.2408475),
('C1','Congregação','Congregação Presbiterial do Calvário','Paulínia','Av. Severino Beraldo, 186 – Res. Marieta Dian, Paulínia – CEP 13140-000',-22.7246656,-47.1859037),
('C2','Congregação','Congregação Campo Grande → IP Concórdia','Campinas','Campo Grande, Campinas (vai mudar para local central do bairro em 2027)',-22.9562291,-47.1900779),
('C3','Congregação','Congregação do Jd. Paviotti (IP Monte Mor)','Monte Mor','Jd. Paviotti, Monte Mor',-22.914274,-47.2445835)
on conflict (id) do nothing;

-- Uma UMP por igreja (ajustar depois as que não tiverem UMP)
insert into umps (igreja_id,nome) select id, 'UMP '||nome from igrejas on conflict (igreja_id) do nothing;
