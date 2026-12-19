-- =============================================================================
-- Body Motor — تحميل ماركات وموديلات جديدة (الدفعة الثانية)
-- بيعمل إيه بالظبط:
--   * بيضيف 55 ماركة جديدة في public.brands.
--   * بيضيف 540 موديل ناقص في public.models (موديلات ماركات جديدة + موديلات ناقصة
--     في ماركات موجودة عندنا أصلاً).
--   * مفيش أي حذف ولا تعديل على أي صف موجود. كل جملة فيها ON CONFLICT DO NOTHING،
--     فلو الماركة أو الموديل موجود بالفعل بيتخطى بدل ما يتكرر.
--   * الموديل بيتربط بالماركة باسمها (select b.id ... where b.name = '...')، فلو الماركة
--     اتضافت في نفس الملف أو كانت موجودة أصلاً، الربط بيشتغل صح.
--
-- الأعمدة المستخدمة:
--   brands(name, slug)                    — name و slug عليهم unique
--   models(brand_id, name, slug, source)  — unique (brand_id, slug)، و source = 'official'
--
-- آمن إنك تشغله أكتر من مرة: المرة التانية مش هتضيف أي صف جديد.
-- التنفيذ: Supabase → SQL Editor → الصق الملف كله → Run مرة واحدة.
-- =============================================================================

begin;

-- ---------- الماركات الجديدة (55) ----------
insert into public.brands (name, slug) values ('Abarth', 'abarth') on conflict do nothing;
insert into public.brands (name, slug) values ('Arcfox', 'arcfox') on conflict do nothing;
insert into public.brands (name, slug) values ('BAW', 'baw') on conflict do nothing;
insert into public.brands (name, slug) values ('Borgward', 'borgward') on conflict do nothing;
insert into public.brands (name, slug) values ('Brilliance', 'brilliance') on conflict do nothing;
insert into public.brands (name, slug) values ('Buick', 'buick') on conflict do nothing;
insert into public.brands (name, slug) values ('Chana', 'chana') on conflict do nothing;
insert into public.brands (name, slug) values ('Changhe', 'changhe') on conflict do nothing;
insert into public.brands (name, slug) values ('Daewoo', 'daewoo') on conflict do nothing;
insert into public.brands (name, slug) values ('Daihatsu', 'daihatsu') on conflict do nothing;
insert into public.brands (name, slug) values ('Datsun', 'datsun') on conflict do nothing;
insert into public.brands (name, slug) values ('Domy', 'domy') on conflict do nothing;
insert into public.brands (name, slug) values ('El Nasr', 'el-nasr') on conflict do nothing;
insert into public.brands (name, slug) values ('Emgrand', 'emgrand') on conflict do nothing;
insert into public.brands (name, slug) values ('Faw', 'faw') on conflict do nothing;
insert into public.brands (name, slug) values ('Foton', 'foton') on conflict do nothing;
insert into public.brands (name, slug) values ('Great Wall', 'great-wall') on conflict do nothing;
insert into public.brands (name, slug) values ('Hafei', 'hafei') on conflict do nothing;
insert into public.brands (name, slug) values ('Haima', 'haima') on conflict do nothing;
insert into public.brands (name, slug) values ('Hawtai', 'hawtai') on conflict do nothing;
insert into public.brands (name, slug) values ('Hummer', 'hummer') on conflict do nothing;
insert into public.brands (name, slug) values ('Isuzu', 'isuzu') on conflict do nothing;
insert into public.brands (name, slug) values ('JMC', 'jmc') on conflict do nothing;
insert into public.brands (name, slug) values ('Jonway', 'jonway') on conflict do nothing;
insert into public.brands (name, slug) values ('Karry', 'karry') on conflict do nothing;
insert into public.brands (name, slug) values ('Kenbo', 'kenbo') on conflict do nothing;
insert into public.brands (name, slug) values ('KYC', 'kyc') on conflict do nothing;
insert into public.brands (name, slug) values ('Lada', 'lada') on conflict do nothing;
insert into public.brands (name, slug) values ('Lancia', 'lancia') on conflict do nothing;
insert into public.brands (name, slug) values ('Landwind', 'landwind') on conflict do nothing;
insert into public.brands (name, slug) values ('Lifan', 'lifan') on conflict do nothing;
insert into public.brands (name, slug) values ('Lotus', 'lotus') on conflict do nothing;
insert into public.brands (name, slug) values ('M-Hero', 'm-hero') on conflict do nothing;
insert into public.brands (name, slug) values ('Mahindra', 'mahindra') on conflict do nothing;
insert into public.brands (name, slug) values ('Maxus', 'maxus') on conflict do nothing;
insert into public.brands (name, slug) values ('Mercury', 'mercury') on conflict do nothing;
insert into public.brands (name, slug) values ('Pontiac', 'pontiac') on conflict do nothing;
insert into public.brands (name, slug) values ('Rehigh', 'rehigh') on conflict do nothing;
insert into public.brands (name, slug) values ('Rely', 'rely') on conflict do nothing;
insert into public.brands (name, slug) values ('Riddara', 'riddara') on conflict do nothing;
insert into public.brands (name, slug) values ('Saipa', 'saipa') on conflict do nothing;
insert into public.brands (name, slug) values ('Sandstorm', 'sandstorm') on conflict do nothing;
insert into public.brands (name, slug) values ('Scion', 'scion') on conflict do nothing;
insert into public.brands (name, slug) values ('Senova', 'senova') on conflict do nothing;
insert into public.brands (name, slug) values ('Shineray', 'shineray') on conflict do nothing;
insert into public.brands (name, slug) values ('Sokon', 'sokon') on conflict do nothing;
insert into public.brands (name, slug) values ('Speranza', 'speranza') on conflict do nothing;
insert into public.brands (name, slug) values ('SsangYong', 'ssangyong') on conflict do nothing;
insert into public.brands (name, slug) values ('Subaru', 'subaru') on conflict do nothing;
insert into public.brands (name, slug) values ('SWM', 'swm') on conflict do nothing;
insert into public.brands (name, slug) values ('Venucia', 'venucia') on conflict do nothing;
insert into public.brands (name, slug) values ('VGV', 'vgv') on conflict do nothing;
insert into public.brands (name, slug) values ('Weltmeister', 'weltmeister') on conflict do nothing;
insert into public.brands (name, slug) values ('Wingamm', 'wingamm') on conflict do nothing;
insert into public.brands (name, slug) values ('Zotye', 'zotye') on conflict do nothing;

-- ---------- الموديلات الناقصة (540) ----------
insert into public.models (brand_id, name, slug, source)
select b.id, '595', '595', 'official' from public.brands b where b.name = 'Abarth'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'MiTo', 'mito', 'official' from public.brands b where b.name = 'Alfa Romeo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Alpha S5', 'alpha-s5', 'official' from public.brands b where b.name = 'Arcfox'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Alpha T5', 'alpha-t5', 'official' from public.brands b where b.name = 'Arcfox'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Kaola S', 'kaola-s', 'official' from public.brands b where b.name = 'Arcfox'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'T1', 't1', 'official' from public.brands b where b.name = 'Arcfox'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'A7', 'a7', 'official' from public.brands b where b.name = 'Audi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'A8', 'a8', 'official' from public.brands b where b.name = 'Audi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'e-tron', 'e-tron', 'official' from public.brands b where b.name = 'Audi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Q5 e-tron', 'q5-e-tron', 'official' from public.brands b where b.name = 'Audi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'R8', 'r8', 'official' from public.brands b where b.name = 'Audi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'RS e-tron GT', 'rs-e-tron-gt', 'official' from public.brands b where b.name = 'Audi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'TT', 'tt', 'official' from public.brands b where b.name = 'Audi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '06', '06', 'official' from public.brands b where b.name = 'Avatr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'BJ30', 'bj30', 'official' from public.brands b where b.name = 'BAIC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'BJ80', 'bj80', 'official' from public.brands b where b.name = 'BAIC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'EU5', 'eu5', 'official' from public.brands b where b.name = 'BAIC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Senova D20', 'senova-d20', 'official' from public.brands b where b.name = 'BAIC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'X3', 'x3', 'official' from public.brands b where b.name = 'BAIC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'X5', 'x5', 'official' from public.brands b where b.name = 'BAIC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'X55e', 'x55e', 'official' from public.brands b where b.name = 'BAIC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'M7', 'm7', 'official' from public.brands b where b.name = 'BAW'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'T77 Pro', 't77-pro', 'official' from public.brands b where b.name = 'Bestune'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '4 Series', '4-series', 'official' from public.brands b where b.name = 'BMW'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '6 Series', '6-series', 'official' from public.brands b where b.name = 'BMW'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '8 Series', '8-series', 'official' from public.brands b where b.name = 'BMW'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'i3', 'i3', 'official' from public.brands b where b.name = 'BMW'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'i5', 'i5', 'official' from public.brands b where b.name = 'BMW'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'i8', 'i8', 'official' from public.brands b where b.name = 'BMW'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'iX1', 'ix1', 'official' from public.brands b where b.name = 'BMW'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'iX2', 'ix2', 'official' from public.brands b where b.name = 'BMW'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'iX3', 'ix3', 'official' from public.brands b where b.name = 'BMW'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'M2', 'm2', 'official' from public.brands b where b.name = 'BMW'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'M5', 'm5', 'official' from public.brands b where b.name = 'BMW'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'M8', 'm8', 'official' from public.brands b where b.name = 'BMW'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Z4', 'z4', 'official' from public.brands b where b.name = 'BMW'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'BX5', 'bx5', 'official' from public.brands b where b.name = 'Borgward'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'BX7', 'bx7', 'official' from public.brands b where b.name = 'Borgward'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'FRV', 'frv', 'official' from public.brands b where b.name = 'Brilliance'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'FRV Cross', 'frv-cross', 'official' from public.brands b where b.name = 'Brilliance'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'FSV', 'fsv', 'official' from public.brands b where b.name = 'Brilliance'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Galena', 'galena', 'official' from public.brands b where b.name = 'Brilliance'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'H530', 'h530', 'official' from public.brands b where b.name = 'Brilliance'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'S30', 's30', 'official' from public.brands b where b.name = 'Brilliance'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Splendor', 'splendor', 'official' from public.brands b where b.name = 'Brilliance'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'V3', 'v3', 'official' from public.brands b where b.name = 'Brilliance'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'V5', 'v5', 'official' from public.brands b where b.name = 'Brilliance'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'V6', 'v6', 'official' from public.brands b where b.name = 'Brilliance'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Century', 'century', 'official' from public.brands b where b.name = 'Buick'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Regal', 'regal', 'official' from public.brands b where b.name = 'Buick'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Skylark', 'skylark', 'official' from public.brands b where b.name = 'Buick'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Destroyer 05', 'destroyer-05', 'official' from public.brands b where b.name = 'BYD'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'e6', 'e6', 'official' from public.brands b where b.name = 'BYD'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'L3', 'l3', 'official' from public.brands b where b.name = 'BYD'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'S6', 's6', 'official' from public.brands b where b.name = 'BYD'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Seal', 'seal', 'official' from public.brands b where b.name = 'BYD'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Song L', 'song-l', 'official' from public.brands b where b.name = 'BYD'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Tang L', 'tang-l', 'official' from public.brands b where b.name = 'BYD'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Yuan Plus', 'yuan-plus', 'official' from public.brands b where b.name = 'BYD'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'CTS', 'cts', 'official' from public.brands b where b.name = 'Cadillac'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Escalade IQ', 'escalade-iq', 'official' from public.brands b where b.name = 'Cadillac'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Escalade IQL', 'escalade-iql', 'official' from public.brands b where b.name = 'Cadillac'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Optiq', 'optiq', 'official' from public.brands b where b.name = 'Cadillac'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'SRX', 'srx', 'official' from public.brands b where b.name = 'Cadillac'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Vistiq', 'vistiq', 'official' from public.brands b where b.name = 'Cadillac'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'New Star', 'new-star', 'official' from public.brands b where b.name = 'Chana'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Benni', 'benni', 'official' from public.brands b where b.name = 'Changan'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Benni Mini', 'benni-mini', 'official' from public.brands b where b.name = 'Changan'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'CS15', 'cs15', 'official' from public.brands b where b.name = 'Changan'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'CS35', 'cs35', 'official' from public.brands b where b.name = 'Changan'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'CS55', 'cs55', 'official' from public.brands b where b.name = 'Changan'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'CS75', 'cs75', 'official' from public.brands b where b.name = 'Changan'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Nevo Q05', 'nevo-q05', 'official' from public.brands b where b.name = 'Changan'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Q25', 'q25', 'official' from public.brands b where b.name = 'Changhe'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Q35', 'q35', 'official' from public.brands b where b.name = 'Changhe'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Super Panda', 'super-panda', 'official' from public.brands b where b.name = 'Changhe'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'A15', 'a15', 'official' from public.brands b where b.name = 'Chery'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Arrizo 6', 'arrizo-6', 'official' from public.brands b where b.name = 'Chery'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Tiggo 2', 'tiggo-2', 'official' from public.brands b where b.name = 'Chery'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Tiggo 3', 'tiggo-3', 'official' from public.brands b where b.name = 'Chery'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Tiggo 7', 'tiggo-7', 'official' from public.brands b where b.name = 'Chery'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Tiggo 7 Pro Max', 'tiggo-7-pro-max', 'official' from public.brands b where b.name = 'Chery'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Tiggo 8 Pro', 'tiggo-8-pro', 'official' from public.brands b where b.name = 'Chery'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Bolt', 'bolt', 'official' from public.brands b where b.name = 'Chevrolet'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Captiva EV', 'captiva-ev', 'official' from public.brands b where b.name = 'Chevrolet'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Cavalier', 'cavalier', 'official' from public.brands b where b.name = 'Chevrolet'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Pickup', 'pickup', 'official' from public.brands b where b.name = 'Chevrolet'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Spark', 'spark', 'official' from public.brands b where b.name = 'Chevrolet'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Spark EV', 'spark-ev', 'official' from public.brands b where b.name = 'Chevrolet'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Trax', 'trax', 'official' from public.brands b where b.name = 'Chevrolet'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'C300', 'c300', 'official' from public.brands b where b.name = 'Chrysler'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'PT Cruiser', 'pt-cruiser', 'official' from public.brands b where b.name = 'Chrysler'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Sebring', 'sebring', 'official' from public.brands b where b.name = 'Chrysler'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Town & Country', 'town-and-country', 'official' from public.brands b where b.name = 'Chrysler'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Voyager', 'voyager', 'official' from public.brands b where b.name = 'Chrysler'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Ami', 'ami', 'official' from public.brands b where b.name = 'Citroen'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Xsara', 'xsara', 'official' from public.brands b where b.name = 'Citroen'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Tavascan', 'tavascan', 'official' from public.brands b where b.name = 'Cupra'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Cielo', 'cielo', 'official' from public.brands b where b.name = 'Daewoo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Espero', 'espero', 'official' from public.brands b where b.name = 'Daewoo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Gentra', 'gentra', 'official' from public.brands b where b.name = 'Daewoo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Juliet', 'juliet', 'official' from public.brands b where b.name = 'Daewoo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Lacetti', 'lacetti', 'official' from public.brands b where b.name = 'Daewoo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Lanos', 'lanos', 'official' from public.brands b where b.name = 'Daewoo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Lanos 2', 'lanos-2', 'official' from public.brands b where b.name = 'Daewoo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Leganza', 'leganza', 'official' from public.brands b where b.name = 'Daewoo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Matiz', 'matiz', 'official' from public.brands b where b.name = 'Daewoo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Nubira', 'nubira', 'official' from public.brands b where b.name = 'Daewoo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Nubira 2', 'nubira-2', 'official' from public.brands b where b.name = 'Daewoo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Tico', 'tico', 'official' from public.brands b where b.name = 'Daewoo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Charade', 'charade', 'official' from public.brands b where b.name = 'Daihatsu'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Gran Max', 'gran-max', 'official' from public.brands b where b.name = 'Daihatsu'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Grand Terios', 'grand-terios', 'official' from public.brands b where b.name = 'Daihatsu'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Mira', 'mira', 'official' from public.brands b where b.name = 'Daihatsu'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Sirion', 'sirion', 'official' from public.brands b where b.name = 'Daihatsu'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Terios', 'terios', 'official' from public.brands b where b.name = 'Daihatsu'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'YRV', 'yrv', 'official' from public.brands b where b.name = 'Daihatsu'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '510', '510', 'official' from public.brands b where b.name = 'Datsun'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '600', '600', 'official' from public.brands b where b.name = 'DFSK'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'E5', 'e5', 'official' from public.brands b where b.name = 'DFSK'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'E5 Plus', 'e5-plus', 'official' from public.brands b where b.name = 'DFSK'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Caliber', 'caliber', 'official' from public.brands b where b.name = 'Dodge'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Dart', 'dart', 'official' from public.brands b where b.name = 'Dodge'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Journey', 'journey', 'official' from public.brands b where b.name = 'Dodge'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Nitro', 'nitro', 'official' from public.brands b where b.name = 'Dodge'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Ram', 'ram', 'official' from public.brands b where b.name = 'Dodge'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'X7', 'x7', 'official' from public.brands b where b.name = 'Domy'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '008', '008', 'official' from public.brands b where b.name = 'Dongfeng'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'E Pai 007', 'e-pai-007', 'official' from public.brands b where b.name = 'Dongfeng'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Glory 580', 'glory-580', 'official' from public.brands b where b.name = 'Dongfeng'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Mage', 'mage', 'official' from public.brands b where b.name = 'Dongfeng'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Mage EV', 'mage-ev', 'official' from public.brands b where b.name = 'Dongfeng'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'DS5', 'ds5', 'official' from public.brands b where b.name = 'DS'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '125', '125', 'official' from public.brands b where b.name = 'El Nasr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '126', '126', 'official' from public.brands b where b.name = 'El Nasr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '127', '127', 'official' from public.brands b where b.name = 'El Nasr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '128', '128', 'official' from public.brands b where b.name = 'El Nasr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '133', '133', 'official' from public.brands b where b.name = 'El Nasr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '1100', '1100', 'official' from public.brands b where b.name = 'El Nasr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '1300', '1300', 'official' from public.brands b where b.name = 'El Nasr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '2300', '2300', 'official' from public.brands b where b.name = 'El Nasr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Dogan', 'dogan', 'official' from public.brands b where b.name = 'El Nasr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'E70', 'e70', 'official' from public.brands b where b.name = 'El Nasr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Florida', 'florida', 'official' from public.brands b where b.name = 'El Nasr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Kartal', 'kartal', 'official' from public.brands b where b.name = 'El Nasr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Polonez', 'polonez', 'official' from public.brands b where b.name = 'El Nasr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Regata', 'regata', 'official' from public.brands b where b.name = 'El Nasr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Sahin', 'sahin', 'official' from public.brands b where b.name = 'El Nasr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'EC7', 'ec7', 'official' from public.brands b where b.name = 'Emgrand'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'EX7', 'ex7', 'official' from public.brands b where b.name = 'Emgrand'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'ES', 'es', 'official' from public.brands b where b.name = 'Exeed'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'ET', 'et', 'official' from public.brands b where b.name = 'Exeed'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Besturn', 'besturn', 'official' from public.brands b where b.name = 'Faw'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Van', 'van', 'official' from public.brands b where b.name = 'Faw'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'FF', 'ff', 'official' from public.brands b where b.name = 'Ferrari'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '125', '125', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '126', '126', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '127', '127', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '128', '128', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '131', '131', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '132', '132', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '133', '133', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '1100', '1100', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '1300', '1300', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '2300', '2300', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Brava', 'brava', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Bravo', 'bravo', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Croma', 'croma', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Doblo', 'doblo', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Ducato', 'ducato', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'E-Ulysse', 'e-ulysse', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Grand Punto', 'grand-punto', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Linea', 'linea', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Marea', 'marea', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Palio', 'palio', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Regata', 'regata', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Ritmo', 'ritmo', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Siena', 'siena', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Tempra', 'tempra', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Uno', 'uno', 'official' from public.brands b where b.name = 'Fiat'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Edge', 'edge', 'official' from public.brands b where b.name = 'Ford'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Escape', 'escape', 'official' from public.brands b where b.name = 'Ford'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Escort', 'escort', 'official' from public.brands b where b.name = 'Ford'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Mondeo', 'mondeo', 'official' from public.brands b where b.name = 'Ford'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Taurus', 'taurus', 'official' from public.brands b where b.name = 'Ford'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Transit', 'transit', 'official' from public.brands b where b.name = 'Ford'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'S7', 's7', 'official' from public.brands b where b.name = 'Forthing'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'S7 EV', 's7-ev', 'official' from public.brands b where b.name = 'Forthing'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'S7 REEV', 's7-reev', 'official' from public.brands b where b.name = 'Forthing'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'T5', 't5', 'official' from public.brands b where b.name = 'Forthing'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'T5 EV', 't5-ev', 'official' from public.brands b where b.name = 'Forthing'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'T5 REEV', 't5-reev', 'official' from public.brands b where b.name = 'Forthing'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'U-Tour', 'u-tour', 'official' from public.brands b where b.name = 'Forthing'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'C2', 'c2', 'official' from public.brands b where b.name = 'Foton'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'View', 'view', 'official' from public.brands b where b.name = 'Foton'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Emkoo', 'emkoo', 'official' from public.brands b where b.name = 'GAC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'GS5', 'gs5', 'official' from public.brands b where b.name = 'GAC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'GS8', 'gs8', 'official' from public.brands b where b.name = 'GAC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Boyue', 'boyue', 'official' from public.brands b where b.name = 'Geely'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Cityray', 'cityray', 'official' from public.brands b where b.name = 'Geely'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Emgrand 7', 'emgrand-7', 'official' from public.brands b where b.name = 'Geely'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Emgrand X7', 'emgrand-x7', 'official' from public.brands b where b.name = 'Geely'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Galaxy EX5', 'galaxy-ex5', 'official' from public.brands b where b.name = 'Geely'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Galaxy EX5 EM-i', 'galaxy-ex5-em-i', 'official' from public.brands b where b.name = 'Geely'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Galaxy EX5 EM-R', 'galaxy-ex5-em-r', 'official' from public.brands b where b.name = 'Geely'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Galaxy M9', 'galaxy-m9', 'official' from public.brands b where b.name = 'Geely'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Monjaro EM-i', 'monjaro-em-i', 'official' from public.brands b where b.name = 'Geely'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Pandino', 'pandino', 'official' from public.brands b where b.name = 'Geely'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Starray', 'starray', 'official' from public.brands b where b.name = 'Geely'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Electrified G80', 'electrified-g80', 'official' from public.brands b where b.name = 'Genesis'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Jimmy', 'jimmy', 'official' from public.brands b where b.name = 'GMC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Terrain', 'terrain', 'official' from public.brands b where b.name = 'GMC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'King Kong', 'king-kong', 'official' from public.brands b where b.name = 'Great Wall'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Poer', 'poer', 'official' from public.brands b where b.name = 'Great Wall'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Wingle', 'wingle', 'official' from public.brands b where b.name = 'Great Wall'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Wingle 5', 'wingle-5', 'official' from public.brands b where b.name = 'Great Wall'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Lobo', 'lobo', 'official' from public.brands b where b.name = 'Hafei'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'S5', 's5', 'official' from public.brands b where b.name = 'Haima'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Dargo', 'dargo', 'official' from public.brands b where b.name = 'Haval'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'F7', 'f7', 'official' from public.brands b where b.name = 'Haval'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'H6 HEV', 'h6-hev', 'official' from public.brands b where b.name = 'Haval'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Jolion Pro', 'jolion-pro', 'official' from public.brands b where b.name = 'Haval'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'V7 PHEV', 'v7-phev', 'official' from public.brands b where b.name = 'Haval'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'A25', 'a25', 'official' from public.brands b where b.name = 'Hawtai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'e:NS1', 'e-ns1', 'official' from public.brands b where b.name = 'Honda'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Legend', 'legend', 'official' from public.brands b where b.name = 'Honda'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'E-HS3', 'e-hs3', 'official' from public.brands b where b.name = 'Hongqi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'E-QM5', 'e-qm5', 'official' from public.brands b where b.name = 'Hongqi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'EH7', 'eh7', 'official' from public.brands b where b.name = 'Hongqi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'EHS7', 'ehs7', 'official' from public.brands b where b.name = 'Hongqi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'HS3', 'hs3', 'official' from public.brands b where b.name = 'Hongqi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'HS7', 'hs7', 'official' from public.brands b where b.name = 'Hongqi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'L5', 'l5', 'official' from public.brands b where b.name = 'Hongqi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Ousado', 'ousado', 'official' from public.brands b where b.name = 'Hongqi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'H2', 'h2', 'official' from public.brands b where b.name = 'Hummer'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'H3', 'h3', 'official' from public.brands b where b.name = 'Hummer'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Accent', 'accent', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Atos', 'atos', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Bayon', 'bayon', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Coupe', 'coupe', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Elantra', 'elantra', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Excel', 'excel', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Galloper', 'galloper', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Grand i10', 'grand-i10', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'H-1', 'h-1', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'IONIQ 5 N', 'ioniq-5-n', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'IONIQ 9', 'ioniq-9', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'iX35', 'ix35', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Pony', 'pony', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Santamo', 'santamo', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Stargazer', 'stargazer', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Staria', 'staria', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Terracan', 'terracan', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Trajet', 'trajet', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Veloster', 'veloster', 'official' from public.brands b where b.name = 'Hyundai'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'IM5', 'im5', 'official' from public.brands b where b.name = 'IM Motors'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'IM6', 'im6', 'official' from public.brands b where b.name = 'IM Motors'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'JX', 'jx', 'official' from public.brands b where b.name = 'Infiniti'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Q30', 'q30', 'official' from public.brands b where b.name = 'Infiniti'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'QX70', 'qx70', 'official' from public.brands b where b.name = 'Infiniti'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'D-Max', 'd-max', 'official' from public.brands b where b.name = 'Isuzu'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'NPR', 'npr', 'official' from public.brands b where b.name = 'Isuzu'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Trooper', 'trooper', 'official' from public.brands b where b.name = 'Isuzu'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'A10', 'a10', 'official' from public.brands b where b.name = 'JAC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'A13', 'a13', 'official' from public.brands b where b.name = 'JAC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'B15', 'b15', 'official' from public.brands b where b.name = 'JAC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'J2', 'j2', 'official' from public.brands b where b.name = 'JAC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'J3', 'j3', 'official' from public.brands b where b.name = 'JAC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'J5', 'j5', 'official' from public.brands b where b.name = 'JAC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'JS3', 'js3', 'official' from public.brands b where b.name = 'JAC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'JS8 Pro', 'js8-pro', 'official' from public.brands b where b.name = 'JAC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'S2', 's2', 'official' from public.brands b where b.name = 'JAC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'S7', 's7', 'official' from public.brands b where b.name = 'JAC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'F-TYPE', 'f-type', 'official' from public.brands b where b.name = 'Jaguar'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'X-Type', 'x-type', 'official' from public.brands b where b.name = 'Jaguar'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'XJ', 'xj', 'official' from public.brands b where b.name = 'Jaguar'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Commander', 'commander', 'official' from public.brands b where b.name = 'Jeep'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Liberty', 'liberty', 'official' from public.brands b where b.name = 'Jeep'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'T1', 't1', 'official' from public.brands b where b.name = 'Jetour'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'T2 i-DM', 't2-i-dm', 'official' from public.brands b where b.name = 'Jetour'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'X70S', 'x70s', 'official' from public.brands b where b.name = 'Jetour'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'X90', 'x90', 'official' from public.brands b where b.name = 'Jetour'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'X95', 'x95', 'official' from public.brands b where b.name = 'Jetour'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Boarding', 'boarding', 'official' from public.brands b where b.name = 'JMC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Grand Avenue', 'grand-avenue', 'official' from public.brands b where b.name = 'JMC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'A380', 'a380', 'official' from public.brands b where b.name = 'Jonway'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'X7 I-DM', 'x7-i-dm', 'official' from public.brands b where b.name = 'Kaiyi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Q22', 'q22', 'official' from public.brands b where b.name = 'Karry'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'S3', 's3', 'official' from public.brands b where b.name = 'Kenbo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Tivoli XLV', 'tivoli-xlv', 'official' from public.brands b where b.name = 'KGM'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Carens', 'carens', 'official' from public.brands b where b.name = 'Kia'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Cerato Koup', 'cerato-koup', 'official' from public.brands b where b.name = 'Kia'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'EV5', 'ev5', 'official' from public.brands b where b.name = 'Kia'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Forte', 'forte', 'official' from public.brands b where b.name = 'Kia'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Grand Cerato', 'grand-cerato', 'official' from public.brands b where b.name = 'Kia'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Niro', 'niro', 'official' from public.brands b where b.name = 'Kia'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Optima', 'optima', 'official' from public.brands b where b.name = 'Kia'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Shuma', 'shuma', 'official' from public.brands b where b.name = 'Kia'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Spectra', 'spectra', 'official' from public.brands b where b.name = 'Kia'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Sportage L', 'sportage-l', 'official' from public.brands b where b.name = 'Kia'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Xceed', 'xceed', 'official' from public.brands b where b.name = 'Kia'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'V3', 'v3', 'official' from public.brands b where b.name = 'KYC'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '1500', '1500', 'official' from public.brands b where b.name = 'Lada'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '2104', '2104', 'official' from public.brands b where b.name = 'Lada'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '2105', '2105', 'official' from public.brands b where b.name = 'Lada'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '2107', '2107', 'official' from public.brands b where b.name = 'Lada'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '2110', '2110', 'official' from public.brands b where b.name = 'Lada'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Granta', 'granta', 'official' from public.brands b where b.name = 'Lada'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Kalina', 'kalina', 'official' from public.brands b where b.name = 'Lada'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Largus', 'largus', 'official' from public.brands b where b.name = 'Lada'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Niva', 'niva', 'official' from public.brands b where b.name = 'Lada'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Priora', 'priora', 'official' from public.brands b where b.name = 'Lada'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Samara', 'samara', 'official' from public.brands b where b.name = 'Lada'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Vesta', 'vesta', 'official' from public.brands b where b.name = 'Lada'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Dedra', 'dedra', 'official' from public.brands b where b.name = 'Lancia'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Delta', 'delta', 'official' from public.brands b where b.name = 'Lancia'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Evoque', 'evoque', 'official' from public.brands b where b.name = 'Land Rover'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Velar', 'velar', 'official' from public.brands b where b.name = 'Land Rover'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'X7', 'x7', 'official' from public.brands b where b.name = 'Landwind'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'GS', 'gs', 'official' from public.brands b where b.name = 'Lexus'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'LS', 'ls', 'official' from public.brands b where b.name = 'Lexus'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'LX600', 'lx600', 'official' from public.brands b where b.name = 'Lexus'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'RZ', 'rz', 'official' from public.brands b where b.name = 'Lexus'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '320', '320', 'official' from public.brands b where b.name = 'Lifan'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Eletre', 'eletre', 'official' from public.brands b where b.name = 'Lotus'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Emeya', 'emeya', 'official' from public.brands b where b.name = 'Lotus'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Emira', 'emira', 'official' from public.brands b where b.name = 'Lotus'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '02', '02', 'official' from public.brands b where b.name = 'Lynk & Co'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '08', '08', 'official' from public.brands b where b.name = 'Lynk & Co'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '09', '09', 'official' from public.brands b where b.name = 'Lynk & Co'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '900', '900', 'official' from public.brands b where b.name = 'Lynk & Co'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '817', '817', 'official' from public.brands b where b.name = 'M-Hero'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '917', '917', 'official' from public.brands b where b.name = 'M-Hero'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Scorpio', 'scorpio', 'official' from public.brands b where b.name = 'Mahindra'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'GranCabrio', 'grancabrio', 'official' from public.brands b where b.name = 'Maserati'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'D60', 'd60', 'official' from public.brands b where b.name = 'Maxus'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'G10', 'g10', 'official' from public.brands b where b.name = 'Maxus'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'G50', 'g50', 'official' from public.brands b where b.name = 'Maxus'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'G90', 'g90', 'official' from public.brands b where b.name = 'Maxus'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'T60', 't60', 'official' from public.brands b where b.name = 'Maxus'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'V80', 'v80', 'official' from public.brands b where b.name = 'Maxus'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '2', '2', 'official' from public.brands b where b.name = 'Mazda'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '3', '3', 'official' from public.brands b where b.name = 'Mazda'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '6', '6', 'official' from public.brands b where b.name = 'Mazda'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '121', '121', 'official' from public.brands b where b.name = 'Mazda'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '323', '323', 'official' from public.brands b where b.name = 'Mazda'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '626', '626', 'official' from public.brands b where b.name = 'Mazda'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'CX-9', 'cx-9', 'official' from public.brands b where b.name = 'Mazda'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'CX-60', 'cx-60', 'official' from public.brands b where b.name = 'Mazda'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Familia', 'familia', 'official' from public.brands b where b.name = 'Mazda'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'RX', 'rx', 'official' from public.brands b where b.name = 'Mazda'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'B-Class', 'b-class', 'official' from public.brands b where b.name = 'Mercedes-Benz'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'CLE', 'cle', 'official' from public.brands b where b.name = 'Mercedes-Benz'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'CLS', 'cls', 'official' from public.brands b where b.name = 'Mercedes-Benz'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'EQA', 'eqa', 'official' from public.brands b where b.name = 'Mercedes-Benz'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'EQB', 'eqb', 'official' from public.brands b where b.name = 'Mercedes-Benz'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'EQC', 'eqc', 'official' from public.brands b where b.name = 'Mercedes-Benz'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'GLC Coupé', 'glc-coupe', 'official' from public.brands b where b.name = 'Mercedes-Benz'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'GLK', 'glk', 'official' from public.brands b where b.name = 'Mercedes-Benz'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Maybach EQS SUV', 'maybach-eqs-suv', 'official' from public.brands b where b.name = 'Mercedes-Benz'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Maybach S-Class', 'maybach-s-class', 'official' from public.brands b where b.name = 'Mercedes-Benz'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'SL', 'sl', 'official' from public.brands b where b.name = 'Mercedes-Benz'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Sprinter', 'sprinter', 'official' from public.brands b where b.name = 'Mercedes-Benz'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Vito', 'vito', 'official' from public.brands b where b.name = 'Mercedes-Benz'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Sable', 'sable', 'official' from public.brands b where b.name = 'Mercury'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '3', '3', 'official' from public.brands b where b.name = 'MG'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '5', '5', 'official' from public.brands b where b.name = 'MG'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '6', '6', 'official' from public.brands b where b.name = 'MG'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '7', '7', 'official' from public.brands b where b.name = 'MG'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'RX8', 'rx8', 'official' from public.brands b where b.name = 'MG'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Cooper 3-Door', 'cooper-3-door', 'official' from public.brands b where b.name = 'MINI'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Cooper 5-Door', 'cooper-5-door', 'official' from public.brands b where b.name = 'MINI'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Cooper Convertible', 'cooper-convertible', 'official' from public.brands b where b.name = 'MINI'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Cooper Paceman', 'cooper-paceman', 'official' from public.brands b where b.name = 'MINI'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Countryman E', 'countryman-e', 'official' from public.brands b where b.name = 'MINI'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'John Cooper Works', 'john-cooper-works', 'official' from public.brands b where b.name = 'MINI'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Galant', 'galant', 'official' from public.brands b where b.name = 'Mitsubishi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Grandis', 'grandis', 'official' from public.brands b where b.name = 'Mitsubishi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'L200', 'l200', 'official' from public.brands b where b.name = 'Mitsubishi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'L300', 'l300', 'official' from public.brands b where b.name = 'Mitsubishi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Mirage', 'mirage', 'official' from public.brands b where b.name = 'Mitsubishi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Montero', 'montero', 'official' from public.brands b where b.name = 'Mitsubishi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Nativa', 'nativa', 'official' from public.brands b where b.name = 'Mitsubishi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Outlander Sport', 'outlander-sport', 'official' from public.brands b where b.name = 'Mitsubishi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Space Star', 'space-star', 'official' from public.brands b where b.name = 'Mitsubishi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '370Z', '370z', 'official' from public.brands b where b.name = 'Nissan'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Almera', 'almera', 'official' from public.brands b where b.name = 'Nissan'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Bluebird', 'bluebird', 'official' from public.brands b where b.name = 'Nissan'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Kicks', 'kicks', 'official' from public.brands b where b.name = 'Nissan'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Navara', 'navara', 'official' from public.brands b where b.name = 'Nissan'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'NX8', 'nx8', 'official' from public.brands b where b.name = 'Nissan'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Primera', 'primera', 'official' from public.brands b where b.name = 'Nissan'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Terrano', 'terrano', 'official' from public.brands b where b.name = 'Nissan'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Urvan', 'urvan', 'official' from public.brands b where b.name = 'Nissan'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Vectra', 'vectra', 'official' from public.brands b where b.name = 'Opel'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '205', '205', 'official' from public.brands b where b.name = 'Peugeot'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '207', '207', 'official' from public.brands b where b.name = 'Peugeot'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '305', '305', 'official' from public.brands b where b.name = 'Peugeot'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '307', '307', 'official' from public.brands b where b.name = 'Peugeot'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '308', '308', 'official' from public.brands b where b.name = 'Peugeot'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '405', '405', 'official' from public.brands b where b.name = 'Peugeot'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '406', '406', 'official' from public.brands b where b.name = 'Peugeot'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '407', '407', 'official' from public.brands b where b.name = 'Peugeot'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '504', '504', 'official' from public.brands b where b.name = 'Peugeot'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '505', '505', 'official' from public.brands b where b.name = 'Peugeot'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '605', '605', 'official' from public.brands b where b.name = 'Peugeot'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Boxer', 'boxer', 'official' from public.brands b where b.name = 'Peugeot'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Partner', 'partner', 'official' from public.brands b where b.name = 'Peugeot'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'RCZ', 'rcz', 'official' from public.brands b where b.name = 'Peugeot'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Trans Am', 'trans-am', 'official' from public.brands b where b.name = 'Pontiac'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '718', '718', 'official' from public.brands b where b.name = 'Porsche'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Cayman', 'cayman', 'official' from public.brands b where b.name = 'Porsche'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Exora', 'exora', 'official' from public.brands b where b.name = 'Proton'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Wira', 'wira', 'official' from public.brands b where b.name = 'Proton'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'X50', 'x50', 'official' from public.brands b where b.name = 'Proton'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'X70', 'x70', 'official' from public.brands b where b.name = 'Proton'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '1500 Classic', '1500-classic', 'official' from public.brands b where b.name = 'Ram'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '1500 TRX', '1500-trx', 'official' from public.brands b where b.name = 'Ram'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'RH6', 'rh6', 'official' from public.brands b where b.name = 'Rehigh'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'RH8', 'rh8', 'official' from public.brands b where b.name = 'Rehigh'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'R8', 'r8', 'official' from public.brands b where b.name = 'Rely'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '12', '12', 'official' from public.brands b where b.name = 'Renault'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '19', '19', 'official' from public.brands b where b.name = 'Renault'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '21', '21', 'official' from public.brands b where b.name = 'Renault'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Clio', 'clio', 'official' from public.brands b where b.name = 'Renault'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Espace', 'espace', 'official' from public.brands b where b.name = 'Renault'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Kadjar', 'kadjar', 'official' from public.brands b where b.name = 'Renault'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Kangoo', 'kangoo', 'official' from public.brands b where b.name = 'Renault'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Laguna', 'laguna', 'official' from public.brands b where b.name = 'Renault'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Logan MCV', 'logan-mcv', 'official' from public.brands b where b.name = 'Renault'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Master', 'master', 'official' from public.brands b where b.name = 'Renault'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Sandero Stepway', 'sandero-stepway', 'official' from public.brands b where b.name = 'Renault'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Scenic', 'scenic', 'official' from public.brands b where b.name = 'Renault'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Symbol', 'symbol', 'official' from public.brands b where b.name = 'Renault'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Trafic', 'trafic', 'official' from public.brands b where b.name = 'Renault'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'RD6', 'rd6', 'official' from public.brands b where b.name = 'Riddara'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '01', '01', 'official' from public.brands b where b.name = 'Rox'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Adamas', 'adamas', 'official' from public.brands b where b.name = 'Rox'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Pride', 'pride', 'official' from public.brands b where b.name = 'Saipa'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Pride Sedan', 'pride-sedan', 'official' from public.brands b where b.name = 'Saipa'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Tiba', 'tiba', 'official' from public.brands b where b.name = 'Saipa'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'S24', 's24', 'official' from public.brands b where b.name = 'Sandstorm'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'tC', 'tc', 'official' from public.brands b where b.name = 'Scion'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'xB', 'xb', 'official' from public.brands b where b.name = 'Scion'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Cordoba', 'cordoba', 'official' from public.brands b where b.name = 'SEAT'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Marbella', 'marbella', 'official' from public.brands b where b.name = 'SEAT'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Tarraco', 'tarraco', 'official' from public.brands b where b.name = 'SEAT'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Toledo', 'toledo', 'official' from public.brands b where b.name = 'SEAT'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'A1', 'a1', 'official' from public.brands b where b.name = 'Senova'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'D20', 'd20', 'official' from public.brands b where b.name = 'Senova'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'X35', 'x35', 'official' from public.brands b where b.name = 'Senova'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'X30', 'x30', 'official' from public.brands b where b.name = 'Shineray'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Fantasia', 'fantasia', 'official' from public.brands b where b.name = 'Skoda'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Felicia', 'felicia', 'official' from public.brands b where b.name = 'Skoda'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Kushaq', 'kushaq', 'official' from public.brands b where b.name = 'Skoda'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Rapid', 'rapid', 'official' from public.brands b where b.name = 'Skoda'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Roomster', 'roomster', 'official' from public.brands b where b.name = 'Skoda'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Yeti', 'yeti', 'official' from public.brands b where b.name = 'Skoda'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '#1', '1', 'official' from public.brands b where b.name = 'Smart'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Fortwo', 'fortwo', 'official' from public.brands b where b.name = 'Smart'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Mini Truck', 'mini-truck', 'official' from public.brands b where b.name = 'Sokon'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Mini Van', 'mini-van', 'official' from public.brands b where b.name = 'Sokon'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'S06 DM', 's06-dm', 'official' from public.brands b where b.name = 'Soueast'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'A113', 'a113', 'official' from public.brands b where b.name = 'Speranza'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'A516', 'a516', 'official' from public.brands b where b.name = 'Speranza'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'A620', 'a620', 'official' from public.brands b where b.name = 'Speranza'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Envy', 'envy', 'official' from public.brands b where b.name = 'Speranza'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'M11', 'm11', 'official' from public.brands b where b.name = 'Speranza'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'M12', 'm12', 'official' from public.brands b where b.name = 'Speranza'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Tiggo', 'tiggo', 'official' from public.brands b where b.name = 'Speranza'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Actyon', 'actyon', 'official' from public.brands b where b.name = 'SsangYong'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Korando', 'korando', 'official' from public.brands b where b.name = 'SsangYong'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Kyron', 'kyron', 'official' from public.brands b where b.name = 'SsangYong'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Musso', 'musso', 'official' from public.brands b where b.name = 'SsangYong'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Rexton', 'rexton', 'official' from public.brands b where b.name = 'SsangYong'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Rodius', 'rodius', 'official' from public.brands b where b.name = 'SsangYong'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Tivoli', 'tivoli', 'official' from public.brands b where b.name = 'SsangYong'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Tivoli XLV', 'tivoli-xlv', 'official' from public.brands b where b.name = 'SsangYong'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Torres', 'torres', 'official' from public.brands b where b.name = 'SsangYong'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Forester', 'forester', 'official' from public.brands b where b.name = 'Subaru'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Impreza', 'impreza', 'official' from public.brands b where b.name = 'Subaru'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'XV', 'xv', 'official' from public.brands b where b.name = 'Subaru'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'XV Crosstrek', 'xv-crosstrek', 'official' from public.brands b where b.name = 'Subaru'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Carry', 'carry', 'official' from public.brands b where b.name = 'Suzuki'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Celerio', 'celerio', 'official' from public.brands b where b.name = 'Suzuki'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Dzire', 'dzire', 'official' from public.brands b where b.name = 'Suzuki'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Kizashi', 'kizashi', 'official' from public.brands b where b.name = 'Suzuki'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Swift Dzire', 'swift-dzire', 'official' from public.brands b where b.name = 'Suzuki'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'SX4', 'sx4', 'official' from public.brands b where b.name = 'Suzuki'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'G01', 'g01', 'official' from public.brands b where b.name = 'SWM'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '86', '86', 'official' from public.brands b where b.name = 'Toyota'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Auris', 'auris', 'official' from public.brands b where b.name = 'Toyota'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Coaster', 'coaster', 'official' from public.brands b where b.name = 'Toyota'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Crown', 'crown', 'official' from public.brands b where b.name = 'Toyota'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Echo', 'echo', 'official' from public.brands b where b.name = 'Toyota'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Granvia', 'granvia', 'official' from public.brands b where b.name = 'Toyota'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Hiace', 'hiace', 'official' from public.brands b where b.name = 'Toyota'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Innova', 'innova', 'official' from public.brands b where b.name = 'Toyota'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Land Cruiser 70 Series', 'land-cruiser-70-series', 'official' from public.brands b where b.name = 'Toyota'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Land Cruiser Pickup', 'land-cruiser-pickup', 'official' from public.brands b where b.name = 'Toyota'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Previa', 'previa', 'official' from public.brands b where b.name = 'Toyota'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Prius', 'prius', 'official' from public.brands b where b.name = 'Toyota'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Raize', 'raize', 'official' from public.brands b where b.name = 'Toyota'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Rush', 'rush', 'official' from public.brands b where b.name = 'Toyota'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Tacoma', 'tacoma', 'official' from public.brands b where b.name = 'Toyota'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Yaris Sedan', 'yaris-sedan', 'official' from public.brands b where b.name = 'Toyota'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Star', 'star', 'official' from public.brands b where b.name = 'Venucia'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'V-Online', 'v-online', 'official' from public.brands b where b.name = 'Venucia'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'U70 Pro Plus', 'u70-pro-plus', 'official' from public.brands b where b.name = 'VGV'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'ID.3', 'id-3', 'official' from public.brands b where b.name = 'Volkswagen'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'ID.7', 'id-7', 'official' from public.brands b where b.name = 'Volkswagen'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '240', '240', 'official' from public.brands b where b.name = 'Volvo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '244', '244', 'official' from public.brands b where b.name = 'Volvo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '740', '740', 'official' from public.brands b where b.name = 'Volvo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'S40', 's40', 'official' from public.brands b where b.name = 'Volvo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'S80', 's80', 'official' from public.brands b where b.name = 'Volvo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'S90', 's90', 'official' from public.brands b where b.name = 'Volvo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'V70', 'v70', 'official' from public.brands b where b.name = 'Volvo'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'EX5', 'ex5', 'official' from public.brands b where b.name = 'Weltmeister'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Oasi 540', 'oasi-540', 'official' from public.brands b where b.name = 'Wingamm'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'SU7 Ultra', 'su7-ultra', 'official' from public.brands b where b.name = 'Xiaomi'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'G7', 'g7', 'official' from public.brands b where b.name = 'XPeng'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'GX', 'gx', 'official' from public.brands b where b.name = 'XPeng'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'MONA L03', 'mona-l03', 'official' from public.brands b where b.name = 'XPeng'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'MONA M03', 'mona-m03', 'official' from public.brands b where b.name = 'XPeng'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '001', '001', 'official' from public.brands b where b.name = 'Zeekr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '007', '007', 'official' from public.brands b where b.name = 'Zeekr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '8X', '8x', 'official' from public.brands b where b.name = 'Zeekr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, '9X', '9x', 'official' from public.brands b where b.name = 'Zeekr'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'E100', 'e100', 'official' from public.brands b where b.name = 'Zotye'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'E200', 'e200', 'official' from public.brands b where b.name = 'Zotye'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'E300', 'e300', 'official' from public.brands b where b.name = 'Zotye'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'SR7', 'sr7', 'official' from public.brands b where b.name = 'Zotye'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'T300', 't300', 'official' from public.brands b where b.name = 'Zotye'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'T500', 't500', 'official' from public.brands b where b.name = 'Zotye'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'T600', 't600', 'official' from public.brands b where b.name = 'Zotye'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Xplosion', 'xplosion', 'official' from public.brands b where b.name = 'Zotye'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Z100', 'z100', 'official' from public.brands b where b.name = 'Zotye'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Z300', 'z300', 'official' from public.brands b where b.name = 'Zotye'
on conflict do nothing;
insert into public.models (brand_id, name, slug, source)
select b.id, 'Z500', 'z500', 'official' from public.brands b where b.name = 'Zotye'
on conflict do nothing;

-- =============================================================================
-- قرار مطلوب قبل تنفيذ الجزء ده (معلّق بالعمد — مش هيتنفذ زي ما هو)
-- عندنا ماركة موجودة اسمها «Omoda & Jaecoo»، والملف الجديد بيجي بـ«Omoda» و«JAECOO»
-- كماركتين منفصلتين. لو ضفناهم منفصلين هيبقى عندنا نفس الماركة مرتين. اختار:
--   (أ) نسيبهم على «Omoda & Jaecoo» الموجودة → شيل التعليق عن جمل الموديلات بس
--       وغيّر where b.name = 'Omoda' إلى 'Omoda & Jaecoo'، وكذا لـ JAECOO.
--   (ب) نفصلهم كماركتين → شيل التعليق عن كل السطور اللي تحت.
-- =============================================================================
-- insert into public.brands (name, slug) values ('JAECOO', 'jaecoo') on conflict do nothing;

-- insert into public.brands (name, slug) values ('Omoda', 'omoda') on conflict do nothing;

-- insert into public.models (brand_id, name, slug, source)
-- select b.id, 'J5', 'j5', 'official' from public.brands b where b.name = 'JAECOO'
-- on conflict do nothing;

-- insert into public.models (brand_id, name, slug, source)
-- select b.id, 'J7', 'j7', 'official' from public.brands b where b.name = 'JAECOO'
-- on conflict do nothing;

-- insert into public.models (brand_id, name, slug, source)
-- select b.id, 'J7 SHS', 'j7-shs', 'official' from public.brands b where b.name = 'JAECOO'
-- on conflict do nothing;

-- insert into public.models (brand_id, name, slug, source)
-- select b.id, 'J8', 'j8', 'official' from public.brands b where b.name = 'JAECOO'
-- on conflict do nothing;

-- insert into public.models (brand_id, name, slug, source)
-- select b.id, 'C5', 'c5', 'official' from public.brands b where b.name = 'Omoda'
-- on conflict do nothing;

commit;

-- التحقق بعد التنفيذ (الأرقام المفروض تزيد بالفرق اللي فوق):
select
  (select count(*) from public.brands) as brands_count,
  (select count(*) from public.models) as models_count;

-- كل ماركة وكام موديل عندها (اختياري):
-- select b.name, count(m.id) as models from public.brands b
-- left join public.models m on m.brand_id = b.id group by b.name order by b.name;
