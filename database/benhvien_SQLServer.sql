-- =============================================================================
-- MediCare Hospital Flow - Microsoft SQL Server Database Script (Schema + Data)
-- Database: benhvien | Tables: 22
-- Generated cleanly from Microsoft SQL Server 2025 Express
-- =============================================================================

IF DB_ID(N'benhvien') IS NULL
BEGIN
    CREATE DATABASE [benhvien];
END
GO
USE [benhvien];
GO

IF OBJECT_ID(N'[dbo].[departments]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[departments] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [code] varchar(255) NOT NULL,
    [created_at] datetime2(6) NULL,
    [description] varchar(255) NULL,
    [name] varchar(255) NULL,
    CONSTRAINT [PK_departments] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[lab_tests]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[lab_tests] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [active] bit NOT NULL,
    [category] varchar(255) NULL,
    [code] varchar(255) NULL,
    [description] varchar(255) NULL,
    [name] varchar(255) NULL,
    [normal_range] varchar(255) NULL,
    [price] float NULL,
    [unit] varchar(255) NULL,
    CONSTRAINT [PK_lab_tests] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[medications]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[medications] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [active] bit NOT NULL,
    [code] varchar(255) NULL,
    [dosage_form] varchar(255) NULL,
    [generic_name] varchar(255) NULL,
    [manufacturer] varchar(255) NULL,
    [name] varchar(255) NULL,
    [strength] varchar(255) NULL,
    [unit] varchar(255) NULL,
    CONSTRAINT [PK_medications] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[drug_interactions]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[drug_interactions] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [active] bit NOT NULL,
    [clinical_advice] text NULL,
    [description] text NOT NULL,
    [severity] varchar(255) NOT NULL,
    [title] varchar(255) NOT NULL,
    [medication_a_id] bigint NOT NULL,
    [medication_b_id] bigint NOT NULL,
    CONSTRAINT [PK_drug_interactions] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[drug_inventory]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[drug_inventory] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [cost_price] float NOT NULL,
    [created_at] datetime2(6) NOT NULL,
    [expiry_date] date NOT NULL,
    [lot_number] varchar(255) NOT NULL,
    [reorder_level] int NOT NULL,
    [selling_price] float NOT NULL,
    [stock_quantity] int NOT NULL,
    [updated_at] datetime2(6) NOT NULL,
    [medication_id] bigint NOT NULL,
    CONSTRAINT [PK_drug_inventory] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[rooms]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[rooms] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [capacity] int NOT NULL,
    [code] varchar(255) NOT NULL,
    [name] varchar(255) NULL,
    [status] varchar(255) NULL,
    [type] varchar(255) NULL,
    [department_id] bigint NULL,
    CONSTRAINT [PK_rooms] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[system_settings]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[system_settings] (
    [setting_key] varchar(100) NOT NULL,
    [setting_value] text NULL,
    [updated_at] datetime2(6) NULL,
    CONSTRAINT [PK_system_settings] PRIMARY KEY ([setting_key])
);
END
GO

IF OBJECT_ID(N'[dbo].[users]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[users] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [created_at] datetime2(6) NULL,
    [email] varchar(255) NULL,
    [enabled] bit NOT NULL,
    [full_name] varchar(255) NULL,
    [password] varchar(255) NOT NULL,
    [phone] varchar(255) NULL,
    [role] varchar(255) NULL,
    [updated_at] datetime2(6) NULL,
    [username] varchar(255) NOT NULL,
    CONSTRAINT [PK_users] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[doctors]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[doctors] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [created_at] datetime2(6) NULL,
    [license_no] varchar(255) NULL,
    [specialization] varchar(255) NULL,
    [status] varchar(255) NULL,
    [department_id] bigint NULL,
    [user_id] bigint NULL,
    CONSTRAINT [PK_doctors] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[doctor_schedules]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[doctor_schedules] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [booked_slots] int NOT NULL,
    [date] date NULL,
    [end_time] time(7) NULL,
    [max_slots] int NOT NULL,
    [start_time] time(7) NULL,
    [doctor_id] bigint NULL,
    [room_id] bigint NULL,
    CONSTRAINT [PK_doctor_schedules] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[patients]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[patients] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [address] varchar(255) NULL,
    [allergies] text NULL,
    [blood_type] varchar(255) NULL,
    [created_at] datetime2(6) NULL,
    [dob] date NULL,
    [gender] varchar(255) NULL,
    [medical_history] text NULL,
    [patient_code] varchar(255) NOT NULL,
    [user_id] bigint NULL,
    CONSTRAINT [PK_patients] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[appointments]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[appointments] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [appointment_date] date NULL,
    [created_at] datetime2(6) NULL,
    [notes] varchar(255) NULL,
    [reason] varchar(255) NULL,
    [start_time] time(7) NULL,
    [status] varchar(255) NULL,
    [updated_at] datetime2(6) NULL,
    [doctor_id] bigint NULL,
    [patient_id] bigint NULL,
    [schedule_id] bigint NULL,
    CONSTRAINT [PK_appointments] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[check_ins]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[check_ins] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [blood_pressure_diastolic] int NULL,
    [blood_pressure_systolic] int NULL,
    [checked_in_at] datetime2(6) NULL,
    [heart_rate] int NULL,
    [height] float NULL,
    [method] varchar(255) NULL,
    [spo2] int NULL,
    [status] varchar(255) NULL,
    [temperature] float NULL,
    [triage_level] varchar(255) NULL,
    [triaged_at] datetime2(6) NULL,
    [triaged_by_username] varchar(255) NULL,
    [weight] float NULL,
    [appointment_id] bigint NULL,
    CONSTRAINT [PK_check_ins] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[queue_tickets]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[queue_tickets] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [called_at] datetime2(6) NULL,
    [completed_at] datetime2(6) NULL,
    [created_at] datetime2(6) NULL,
    [estimated_wait_minutes] int NULL,
    [is_return_patient] bit NULL,
    [is_walk_in] bit NULL,
    [last_priority_calc_at] datetime2(6) NULL,
    [priority_score] int NOT NULL,
    [queue_date] date NULL,
    [queue_number] varchar(255) NULL,
    [started_at] datetime2(6) NULL,
    [status] varchar(255) NULL,
    [triage_level] varchar(255) NULL,
    [urgency_level] int NOT NULL,
    [check_in_id] bigint NULL,
    [doctor_id] bigint NULL,
    [room_id] bigint NULL,
    CONSTRAINT [PK_queue_tickets] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[examinations]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[examinations] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [blood_pressure] varchar(255) NULL,
    [conclusion] varchar(255) NULL,
    [created_at] datetime2(6) NULL,
    [diagnosis] varchar(255) NULL,
    [ended_at] datetime2(6) NULL,
    [heart_rate] int NULL,
    [height] float NULL,
    [notes] varchar(255) NULL,
    [started_at] datetime2(6) NULL,
    [symptoms] varchar(255) NULL,
    [temperature] float NULL,
    [weight] float NULL,
    [doctor_id] bigint NULL,
    [patient_id] bigint NULL,
    [queue_ticket_id] bigint NULL,
    CONSTRAINT [PK_examinations] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[follow_up_appointments]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[follow_up_appointments] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [created_at] datetime2(6) NULL,
    [notes] varchar(255) NULL,
    [scheduled_date] date NULL,
    [status] varchar(255) NULL,
    [doctor_id] bigint NULL,
    [examination_id] bigint NULL,
    [patient_id] bigint NULL,
    CONSTRAINT [PK_follow_up_appointments] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[invoices]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[invoices] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [consultation_fee] float NOT NULL,
    [created_at] datetime2(6) NOT NULL,
    [discount_amount] float NOT NULL,
    [invoice_number] varchar(255) NOT NULL,
    [lab_fee] float NOT NULL,
    [medication_fee] float NOT NULL,
    [notes] varchar(255) NULL,
    [paid_amount] float NOT NULL,
    [paid_at] datetime2(6) NULL,
    [payment_method] varchar(255) NULL,
    [status] varchar(255) NOT NULL,
    [total_amount] float NOT NULL,
    [updated_at] datetime2(6) NOT NULL,
    [appointment_id] bigint NULL,
    [examination_id] bigint NULL,
    [patient_id] bigint NOT NULL,
    CONSTRAINT [PK_invoices] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[invoice_items]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[invoice_items] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [created_at] datetime2(6) NOT NULL,
    [item_name] varchar(255) NOT NULL,
    [item_type] varchar(255) NOT NULL,
    [quantity] int NOT NULL,
    [reference_id] bigint NULL,
    [total_price] float NOT NULL,
    [unit_price] float NOT NULL,
    [invoice_id] bigint NOT NULL,
    CONSTRAINT [PK_invoice_items] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[lab_orders]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[lab_orders] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [created_at] datetime2(6) NULL,
    [notes] varchar(255) NULL,
    [ordered_at] datetime2(6) NULL,
    [status] varchar(255) NULL,
    [examination_id] bigint NULL,
    [lab_test_id] bigint NULL,
    CONSTRAINT [PK_lab_orders] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[lab_results]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[lab_results] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [attachment_url] varchar(255) NULL,
    [created_at] datetime2(6) NULL,
    [is_abnormal] bit NOT NULL,
    [notes] varchar(255) NULL,
    [result_text] text NULL,
    [result_value] varchar(255) NULL,
    [verified_at] datetime2(6) NULL,
    [lab_order_id] bigint NULL,
    [performed_by_id] bigint NULL,
    CONSTRAINT [PK_lab_results] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[prescriptions]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[prescriptions] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [created_at] datetime2(6) NULL,
    [diagnosis] varchar(255) NULL,
    [notes] varchar(255) NULL,
    [prescribed_at] datetime2(6) NULL,
    [status] varchar(255) NULL,
    [doctor_id] bigint NULL,
    [examination_id] bigint NULL,
    [patient_id] bigint NULL,
    CONSTRAINT [PK_prescriptions] PRIMARY KEY ([id])
);
END
GO

IF OBJECT_ID(N'[dbo].[prescription_items]', N'U') IS NULL
BEGIN
CREATE TABLE [dbo].[prescription_items] (
    [id] bigint IDENTITY(1,1) NOT NULL,
    [created_at] datetime2(6) NULL,
    [dosage] varchar(255) NULL,
    [duration] varchar(255) NULL,
    [frequency] varchar(255) NULL,
    [instruction] varchar(255) NULL,
    [quantity] int NOT NULL,
    [medication_id] bigint NULL,
    [prescription_id] bigint NULL,
    CONSTRAINT [PK_prescription_items] PRIMARY KEY ([id])
);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK8exap5wmg8kmb1g1rx3by21yt')
    ALTER TABLE [dbo].[appointments] ADD CONSTRAINT [FK8exap5wmg8kmb1g1rx3by21yt] FOREIGN KEY ([patient_id]) REFERENCES [dbo].[patients] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKa414dbdx50axobch6e5am3dmu')
    ALTER TABLE [dbo].[appointments] ADD CONSTRAINT [FKa414dbdx50axobch6e5am3dmu] FOREIGN KEY ([schedule_id]) REFERENCES [dbo].[doctor_schedules] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKmujeo4tymoo98cmf7uj3vsv76')
    ALTER TABLE [dbo].[appointments] ADD CONSTRAINT [FKmujeo4tymoo98cmf7uj3vsv76] FOREIGN KEY ([doctor_id]) REFERENCES [dbo].[doctors] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKqt7jg0qmk7ut5hfyu7nqgoaax')
    ALTER TABLE [dbo].[check_ins] ADD CONSTRAINT [FKqt7jg0qmk7ut5hfyu7nqgoaax] FOREIGN KEY ([appointment_id]) REFERENCES [dbo].[appointments] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKeh2pr2q3dmpk37c7g9fnwgxa4')
    ALTER TABLE [dbo].[doctor_schedules] ADD CONSTRAINT [FKeh2pr2q3dmpk37c7g9fnwgxa4] FOREIGN KEY ([room_id]) REFERENCES [dbo].[rooms] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKqptts4sun4tpv6elafrnrfeup')
    ALTER TABLE [dbo].[doctor_schedules] ADD CONSTRAINT [FKqptts4sun4tpv6elafrnrfeup] FOREIGN KEY ([doctor_id]) REFERENCES [dbo].[doctors] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKe9pf5qtxxkdyrwibaevo9frtk')
    ALTER TABLE [dbo].[doctors] ADD CONSTRAINT [FKe9pf5qtxxkdyrwibaevo9frtk] FOREIGN KEY ([user_id]) REFERENCES [dbo].[users] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKl2mro81neln9topymd898urh1')
    ALTER TABLE [dbo].[doctors] ADD CONSTRAINT [FKl2mro81neln9topymd898urh1] FOREIGN KEY ([department_id]) REFERENCES [dbo].[departments] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK1pe0xk2db7jrqj2wiltqj9a')
    ALTER TABLE [dbo].[drug_interactions] ADD CONSTRAINT [FK1pe0xk2db7jrqj2wiltqj9a] FOREIGN KEY ([medication_a_id]) REFERENCES [dbo].[medications] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKdqs69cjbaj5oeblxc67a9m8tg')
    ALTER TABLE [dbo].[drug_interactions] ADD CONSTRAINT [FKdqs69cjbaj5oeblxc67a9m8tg] FOREIGN KEY ([medication_b_id]) REFERENCES [dbo].[medications] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKks56okvj7lygvklteleli6x2m')
    ALTER TABLE [dbo].[drug_inventory] ADD CONSTRAINT [FKks56okvj7lygvklteleli6x2m] FOREIGN KEY ([medication_id]) REFERENCES [dbo].[medications] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKd1s6r4pbghrqpx30l2i45mhph')
    ALTER TABLE [dbo].[examinations] ADD CONSTRAINT [FKd1s6r4pbghrqpx30l2i45mhph] FOREIGN KEY ([doctor_id]) REFERENCES [dbo].[doctors] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKnipam88mle4u3i23mh8fiagis')
    ALTER TABLE [dbo].[examinations] ADD CONSTRAINT [FKnipam88mle4u3i23mh8fiagis] FOREIGN KEY ([queue_ticket_id]) REFERENCES [dbo].[queue_tickets] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKhhwmj40sjjepu3egtvgm4rb4m')
    ALTER TABLE [dbo].[examinations] ADD CONSTRAINT [FKhhwmj40sjjepu3egtvgm4rb4m] FOREIGN KEY ([patient_id]) REFERENCES [dbo].[patients] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK4ip1djhj9agfphixojp2oct1w')
    ALTER TABLE [dbo].[follow_up_appointments] ADD CONSTRAINT [FK4ip1djhj9agfphixojp2oct1w] FOREIGN KEY ([examination_id]) REFERENCES [dbo].[examinations] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKju3c07btkscfbbq07bat4cw1o')
    ALTER TABLE [dbo].[follow_up_appointments] ADD CONSTRAINT [FKju3c07btkscfbbq07bat4cw1o] FOREIGN KEY ([doctor_id]) REFERENCES [dbo].[doctors] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKlfw4tedi2kl2012kboil244y4')
    ALTER TABLE [dbo].[follow_up_appointments] ADD CONSTRAINT [FKlfw4tedi2kl2012kboil244y4] FOREIGN KEY ([patient_id]) REFERENCES [dbo].[patients] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK46ae0lhu1oqs7cv91fn6y9n7w')
    ALTER TABLE [dbo].[invoice_items] ADD CONSTRAINT [FK46ae0lhu1oqs7cv91fn6y9n7w] FOREIGN KEY ([invoice_id]) REFERENCES [dbo].[invoices] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKmoa8pimp7ftj574n7fiyxo000')
    ALTER TABLE [dbo].[invoices] ADD CONSTRAINT [FKmoa8pimp7ftj574n7fiyxo000] FOREIGN KEY ([examination_id]) REFERENCES [dbo].[examinations] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKngg5bc8atao2b9jehl9l8tdsw')
    ALTER TABLE [dbo].[invoices] ADD CONSTRAINT [FKngg5bc8atao2b9jehl9l8tdsw] FOREIGN KEY ([appointment_id]) REFERENCES [dbo].[appointments] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKrpyotno5h237hyoaokuggqqog')
    ALTER TABLE [dbo].[invoices] ADD CONSTRAINT [FKrpyotno5h237hyoaokuggqqog] FOREIGN KEY ([patient_id]) REFERENCES [dbo].[patients] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKfcbsc0mai7eojvuyknj1syuyl')
    ALTER TABLE [dbo].[lab_orders] ADD CONSTRAINT [FKfcbsc0mai7eojvuyknj1syuyl] FOREIGN KEY ([examination_id]) REFERENCES [dbo].[examinations] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKr4yt3vih8c4j7t5wta1ex84qe')
    ALTER TABLE [dbo].[lab_orders] ADD CONSTRAINT [FKr4yt3vih8c4j7t5wta1ex84qe] FOREIGN KEY ([lab_test_id]) REFERENCES [dbo].[lab_tests] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKk973ythbjpucr57e82sdobrfa')
    ALTER TABLE [dbo].[lab_results] ADD CONSTRAINT [FKk973ythbjpucr57e82sdobrfa] FOREIGN KEY ([performed_by_id]) REFERENCES [dbo].[users] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKre7258w851eb8muquk3vseb4o')
    ALTER TABLE [dbo].[lab_results] ADD CONSTRAINT [FKre7258w851eb8muquk3vseb4o] FOREIGN KEY ([lab_order_id]) REFERENCES [dbo].[lab_orders] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKuwca24wcd1tg6pjex8lmc0y7')
    ALTER TABLE [dbo].[patients] ADD CONSTRAINT [FKuwca24wcd1tg6pjex8lmc0y7] FOREIGN KEY ([user_id]) REFERENCES [dbo].[users] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK6uh7tdy2lv6sx34u1365acqsf')
    ALTER TABLE [dbo].[prescription_items] ADD CONSTRAINT [FK6uh7tdy2lv6sx34u1365acqsf] FOREIGN KEY ([prescription_id]) REFERENCES [dbo].[prescriptions] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKedqiiymwh98fpomx841xjuuq7')
    ALTER TABLE [dbo].[prescription_items] ADD CONSTRAINT [FKedqiiymwh98fpomx841xjuuq7] FOREIGN KEY ([medication_id]) REFERENCES [dbo].[medications] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK24chc88e4so7cd6melh11rv6')
    ALTER TABLE [dbo].[prescriptions] ADD CONSTRAINT [FK24chc88e4so7cd6melh11rv6] FOREIGN KEY ([doctor_id]) REFERENCES [dbo].[doctors] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKma7ho09ej09nn5ypo84mmc159')
    ALTER TABLE [dbo].[prescriptions] ADD CONSTRAINT [FKma7ho09ej09nn5ypo84mmc159] FOREIGN KEY ([examination_id]) REFERENCES [dbo].[examinations] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKqydyol76jn1o37k1bdbkjgq74')
    ALTER TABLE [dbo].[prescriptions] ADD CONSTRAINT [FKqydyol76jn1o37k1bdbkjgq74] FOREIGN KEY ([patient_id]) REFERENCES [dbo].[patients] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKc1sj6ljh461pacd51c2j8napx')
    ALTER TABLE [dbo].[queue_tickets] ADD CONSTRAINT [FKc1sj6ljh461pacd51c2j8napx] FOREIGN KEY ([check_in_id]) REFERENCES [dbo].[check_ins] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKd2rq2be3lqopictnqnk98dgfr')
    ALTER TABLE [dbo].[queue_tickets] ADD CONSTRAINT [FKd2rq2be3lqopictnqnk98dgfr] FOREIGN KEY ([room_id]) REFERENCES [dbo].[rooms] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKm55c1jht0ufuuvvfjv2asqt4n')
    ALTER TABLE [dbo].[queue_tickets] ADD CONSTRAINT [FKm55c1jht0ufuuvvfjv2asqt4n] FOREIGN KEY ([doctor_id]) REFERENCES [dbo].[doctors] ([id]);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FKmnnwsm0xvdd30vps6hpm92nm6')
    ALTER TABLE [dbo].[rooms] ADD CONSTRAINT [FKmnnwsm0xvdd30vps6hpm92nm6] FOREIGN KEY ([department_id]) REFERENCES [dbo].[departments] ([id]);
GO

-- Data for [dbo].[departments] (6 rows)
SET IDENTITY_INSERT [dbo].[departments] ON;
INSERT INTO [dbo].[departments] ([id], [code], [created_at], [description], [name]) VALUES (1, N'NOI', '2026-11-17T20:11:41.119', N'Khoa khám và đi?u tr? các b?nh n?i khoa', N'N?i t?ng quát');
INSERT INTO [dbo].[departments] ([id], [code], [created_at], [description], [name]) VALUES (2, N'NGOAI', '2026-11-17T20:11:41.122', N'Khoa khám và đi?u tr? các b?nh ngo?i khoa', N'Ngo?i t?ng quát');
INSERT INTO [dbo].[departments] ([id], [code], [created_at], [description], [name]) VALUES (3, N'TMH', '2026-11-17T20:11:41.123', N'Khoa khám và đi?u tr? tai m?i h?ng', N'Tai M?i H?ng');
INSERT INTO [dbo].[departments] ([id], [code], [created_at], [description], [name]) VALUES (4, N'RHM', '2026-11-17T20:11:41.124', N'Khoa khám và đi?u tr? răng hàm m?t', N'Răng Hàm M?t');
INSERT INTO [dbo].[departments] ([id], [code], [created_at], [description], [name]) VALUES (5, N'MAT', '2026-11-17T20:11:41.125', N'Khoa khám và đi?u tr? m?t', N'M?t');
INSERT INTO [dbo].[departments] ([id], [code], [created_at], [description], [name]) VALUES (6, N'DA', '2026-11-17T20:11:41.126', N'Khoa khám và đi?u tr? da li?u', N'Da li?u');
SET IDENTITY_INSERT [dbo].[departments] OFF;
GO

-- Data for [dbo].[lab_tests] (8 rows)
SET IDENTITY_INSERT [dbo].[lab_tests] ON;
INSERT INTO [dbo].[lab_tests] ([id], [active], [category], [code], [description], [name], [normal_range], [price], [unit]) VALUES (1, 1, N'BLOOD', N'CBC', NULL, N'Công th?c máu (CBC)', N'WBC 4.0-10.0, RBC 4.2-5.4', 120000, N'G/L');
INSERT INTO [dbo].[lab_tests] ([id], [active], [category], [code], [description], [name], [normal_range], [price], [unit]) VALUES (2, 1, N'BLOOD', N'GLU', NULL, N'Đư?ng huy?t (Glucose)', N'3.9 - 6.4 mmol/L', 80000, N'mmol/L');
INSERT INTO [dbo].[lab_tests] ([id], [active], [category], [code], [description], [name], [normal_range], [price], [unit]) VALUES (3, 1, N'BLOOD', N'CHOL', NULL, N'Cholesterol toàn ph?n', N'< 5.2 mmol/L', 95000, N'mmol/L');
INSERT INTO [dbo].[lab_tests] ([id], [active], [category], [code], [description], [name], [normal_range], [price], [unit]) VALUES (4, 1, N'BLOOD', N'CREA', NULL, N'Creatinine huy?t thanh', N'62 - 106 µmol/L', 85000, N'µmol/L');
INSERT INTO [dbo].[lab_tests] ([id], [active], [category], [code], [description], [name], [normal_range], [price], [unit]) VALUES (5, 1, N'BLOOD', N'GOT', NULL, N'Men gan AST/ALT (GOT/GPT)', N'< 40 U/L', 110000, N'U/L');
INSERT INTO [dbo].[lab_tests] ([id], [active], [category], [code], [description], [name], [normal_range], [price], [unit]) VALUES (6, 1, N'URINE', N'URINE', NULL, N'T?ng phân tích nư?c ti?u', N'Âm tính, pH 5.0-7.5', 90000, N'pH / SG');
INSERT INTO [dbo].[lab_tests] ([id], [active], [category], [code], [description], [name], [normal_range], [price], [unit]) VALUES (7, 1, N'BLOOD', N'HBA1C', NULL, N'Đ?nh lư?ng HbA1c', N'4.0 - 5.6 %', 150000, N'%');
INSERT INTO [dbo].[lab_tests] ([id], [active], [category], [code], [description], [name], [normal_range], [price], [unit]) VALUES (8, 1, N'BLOOD', N'TSH', NULL, N'Hormone tuy?n giáp TSH', N'0.4 - 4.0 mIU/L', 180000, N'mIU/L');
SET IDENTITY_INSERT [dbo].[lab_tests] OFF;
GO

-- Data for [dbo].[medications] (10 rows)
SET IDENTITY_INSERT [dbo].[medications] ON;
INSERT INTO [dbo].[medications] ([id], [active], [code], [dosage_form], [generic_name], [manufacturer], [name], [strength], [unit]) VALUES (1, 1, N'M01', N'TABLET', N'Paracetamol', NULL, N'Paracetamol 500mg', NULL, NULL);
INSERT INTO [dbo].[medications] ([id], [active], [code], [dosage_form], [generic_name], [manufacturer], [name], [strength], [unit]) VALUES (2, 1, N'M02', N'CAPSULE', N'Amoxicillin', NULL, N'Amoxicillin 500mg', NULL, NULL);
INSERT INTO [dbo].[medications] ([id], [active], [code], [dosage_form], [generic_name], [manufacturer], [name], [strength], [unit]) VALUES (3, 1, N'M03', N'CAPSULE', N'Omeprazole', NULL, N'Omeprazole 20mg', NULL, NULL);
INSERT INTO [dbo].[medications] ([id], [active], [code], [dosage_form], [generic_name], [manufacturer], [name], [strength], [unit]) VALUES (4, 1, N'M04', N'TABLET', N'Metformin', NULL, N'Metformin 500mg', NULL, NULL);
INSERT INTO [dbo].[medications] ([id], [active], [code], [dosage_form], [generic_name], [manufacturer], [name], [strength], [unit]) VALUES (5, 1, N'M05', N'TABLET', N'Amlodipine', NULL, N'Amlodipine 5mg', NULL, NULL);
INSERT INTO [dbo].[medications] ([id], [active], [code], [dosage_form], [generic_name], [manufacturer], [name], [strength], [unit]) VALUES (6, 1, N'M06', N'TABLET', N'Cetirizine', NULL, N'Cetirizine 10mg', NULL, NULL);
INSERT INTO [dbo].[medications] ([id], [active], [code], [dosage_form], [generic_name], [manufacturer], [name], [strength], [unit]) VALUES (7, 1, N'M07', N'TABLET', N'Ibuprofen', NULL, N'Ibuprofen 400mg', NULL, NULL);
INSERT INTO [dbo].[medications] ([id], [active], [code], [dosage_form], [generic_name], [manufacturer], [name], [strength], [unit]) VALUES (8, 1, N'M08', N'TABLET', N'Ciprofloxacin', NULL, N'Ciprofloxacin 500mg', NULL, NULL);
INSERT INTO [dbo].[medications] ([id], [active], [code], [dosage_form], [generic_name], [manufacturer], [name], [strength], [unit]) VALUES (9, 1, N'M09', N'TABLET', N'Dexamethasone', NULL, N'Dexamethasone', NULL, NULL);
INSERT INTO [dbo].[medications] ([id], [active], [code], [dosage_form], [generic_name], [manufacturer], [name], [strength], [unit]) VALUES (10, 1, N'M10', N'INHALER', N'Salbutamol', NULL, N'Salbutamol', NULL, NULL);
SET IDENTITY_INSERT [dbo].[medications] OFF;
GO

-- Data for [dbo].[drug_interactions] (4 rows)
SET IDENTITY_INSERT [dbo].[drug_interactions] ON;
INSERT INTO [dbo].[drug_interactions] ([id], [active], [clinical_advice], [description], [severity], [title], [medication_a_id], [medication_b_id]) VALUES (1, 1, N'H?n ch? ph?i h?p. N?u b?t bu?c đi?u tr?, ch? đ?nh kèm thu?c ?c ch? bơm proton (Omeprazole) đ? b?o v? niêm m?c d? dày.', N'S? d?ng đ?ng th?i Ibuprofen và Dexamethasone làm tăng đ?t bi?n nguy cơ loét đư?ng tiêu hóa, xu?t huy?t tiêu hóa nghiêm tr?ng và th?ng d? dày.', N'CRITICAL', N'Nguy cơ Loét & Xu?t huy?t Tiêu hóa N?ng (NSAID + Corticosteroid)', 7, 9);
INSERT INTO [dbo].[drug_interactions] ([id], [active], [clinical_advice], [description], [severity], [title], [medication_a_id], [medication_b_id]) VALUES (2, 1, N'Theo d?i huy?t áp đ?nh k? c?a ngư?i b?nh và cân nh?c dùng Paracetamol đ? gi?m đau thay th?.', N'NSAID (Ibuprofen) ?c ch? t?ng h?p prostaglandin t?i th?n, gây ? tr? natri và nư?c, làm suy gi?m hi?u qu? đi?u tr? tăng huy?t áp c?a Amlodipine.', N'WARNING', N'Gi?m tác d?ng h? huy?t áp c?a Amlodipine', 7, 5);
INSERT INTO [dbo].[drug_interactions] ([id], [active], [clinical_advice], [description], [severity], [title], [medication_a_id], [medication_b_id]) VALUES (3, 1, N'Tránh ph?i h?p tr? khi tuy?t đ?i c?n thi?t. Theo d?i sát tri?u ch?ng đau nh?c vùng gót chân c?a b?nh nhân.', N'Ph?i h?p Quinolone (Ciprofloxacin) cùng Corticosteroid (Dexamethasone) làm tăng g?p nhi?u l?n nguy cơ viêm gân và đ?t gân gót Achilles, đ?c bi?t ? ngư?i l?n tu?i.', N'CRITICAL', N'Nguy cơ Viêm đ?t gân gót Achilles (Quinolone + Corticosteroid)', 8, 9);
INSERT INTO [dbo].[drug_interactions] ([id], [active], [clinical_advice], [description], [severity], [title], [medication_a_id], [medication_b_id]) VALUES (4, 1, N'Hư?ng d?n ngư?i b?nh t? theo d?i sát ch? s? đư?ng huy?t mao m?ch trong đ?t đi?u tr? kháng sinh.', N'Ciprofloxacin có th? làm xáo tr?n đư?ng huy?t nghiêm tr?ng (h? đư?ng huy?t quá m?c ho?c tăng đư?ng huy?t) khi dùng chung v?i Metformin.', N'WARNING', N'R?i lo?n dao đ?ng n?ng đ? đư?ng huy?t ? b?nh nhân Đái tháo đư?ng', 4, 8);
SET IDENTITY_INSERT [dbo].[drug_interactions] OFF;
GO

-- Data for [dbo].[drug_inventory] (20 rows)
SET IDENTITY_INSERT [dbo].[drug_inventory] ON;
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (1, 1400, '2026-11-17T20:11:41.237', '2028-05-17T00:00:00.000', N'LOT1-M01', 50, 2000, 200, '2026-11-17T20:11:41.237', 1);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (2, 1400, '2026-11-17T20:11:41.240', '2029-05-17T00:00:00.000', N'LOT2-M01', 50, 2000, 150, '2026-11-17T20:11:41.240', 1);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (3, 3500, '2026-11-17T20:11:41.242', '2028-05-17T00:00:00.000', N'LOT1-M02', 50, 5000, 200, '2026-11-17T20:11:41.242', 2);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (4, 3500, '2026-11-17T20:11:41.243', '2029-05-17T00:00:00.000', N'LOT2-M02', 50, 5000, 150, '2026-11-17T20:11:41.243', 2);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (5, 5600, '2026-11-17T20:11:41.244', '2028-05-17T00:00:00.000', N'LOT1-M03', 50, 8000, 200, '2026-11-17T20:11:41.244', 3);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (6, 5600, '2026-11-17T20:11:41.244', '2029-05-17T00:00:00.000', N'LOT2-M03', 50, 8000, 150, '2026-11-17T20:11:41.244', 3);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (7, 2100, '2026-11-17T20:11:41.245', '2028-05-17T00:00:00.000', N'LOT1-M04', 50, 3000, 200, '2026-11-17T20:11:41.245', 4);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (8, 2100, '2026-11-17T20:11:41.246', '2029-05-17T00:00:00.000', N'LOT2-M04', 50, 3000, 150, '2026-11-17T20:11:41.246', 4);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (9, 4200, '2026-11-17T20:11:41.247', '2028-05-17T00:00:00.000', N'LOT1-M05', 50, 6000, 200, '2026-11-17T20:11:41.247', 5);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (10, 4200, '2026-11-17T20:11:41.249', '2029-05-17T00:00:00.000', N'LOT2-M05', 50, 6000, 150, '2026-11-17T20:11:41.249', 5);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (11, 3500, '2026-11-17T20:11:41.250', '2028-05-17T00:00:00.000', N'LOT1-M06', 50, 5000, 200, '2026-11-17T20:11:41.250', 6);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (12, 3500, '2026-11-17T20:11:41.251', '2029-05-17T00:00:00.000', N'LOT2-M06', 50, 5000, 150, '2026-11-17T20:11:41.251', 6);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (13, 3500, '2026-11-17T20:11:41.252', '2028-05-17T00:00:00.000', N'LOT1-M07', 50, 5000, 200, '2026-11-17T20:11:41.252', 7);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (14, 3500, '2026-11-17T20:11:41.253', '2029-05-17T00:00:00.000', N'LOT2-M07', 50, 5000, 150, '2026-11-17T20:11:41.253', 7);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (15, 3500, '2026-11-17T20:11:41.254', '2028-05-17T00:00:00.000', N'LOT1-M08', 50, 5000, 200, '2026-11-17T20:11:41.254', 8);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (16, 3500, '2026-11-17T20:11:41.256', '2029-05-17T00:00:00.000', N'LOT2-M08', 50, 5000, 150, '2026-11-17T20:11:41.256', 8);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (17, 3500, '2026-11-17T20:11:41.257', '2028-05-17T00:00:00.000', N'LOT1-M09', 50, 5000, 200, '2026-11-17T20:11:41.257', 9);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (18, 3500, '2026-11-17T20:11:41.258', '2029-05-17T00:00:00.000', N'LOT2-M09', 50, 5000, 150, '2026-11-17T20:11:41.258', 9);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (19, 3500, '2026-11-17T20:11:41.259', '2028-05-17T00:00:00.000', N'LOT1-M10', 50, 5000, 200, '2026-11-17T20:11:41.259', 10);
INSERT INTO [dbo].[drug_inventory] ([id], [cost_price], [created_at], [expiry_date], [lot_number], [reorder_level], [selling_price], [stock_quantity], [updated_at], [medication_id]) VALUES (20, 3500, '2026-11-17T20:11:41.260', '2029-05-17T00:00:00.000', N'LOT2-M10', 50, 5000, 150, '2026-11-17T20:11:41.260', 10);
SET IDENTITY_INSERT [dbo].[drug_inventory] OFF;
GO

-- Data for [dbo].[rooms] (12 rows)
SET IDENTITY_INSERT [dbo].[rooms] ON;
INSERT INTO [dbo].[rooms] ([id], [capacity], [code], [name], [status], [type], [department_id]) VALUES (1, 1, N'R101', N'Ph?ng R101', N'ACTIVE', N'EXAM', 1);
INSERT INTO [dbo].[rooms] ([id], [capacity], [code], [name], [status], [type], [department_id]) VALUES (2, 1, N'R102', N'Ph?ng R102', N'ACTIVE', N'EXAM', 1);
INSERT INTO [dbo].[rooms] ([id], [capacity], [code], [name], [status], [type], [department_id]) VALUES (3, 1, N'R201', N'Ph?ng R201', N'ACTIVE', N'EXAM', 2);
INSERT INTO [dbo].[rooms] ([id], [capacity], [code], [name], [status], [type], [department_id]) VALUES (4, 1, N'R202', N'Ph?ng R202', N'ACTIVE', N'EXAM', 2);
INSERT INTO [dbo].[rooms] ([id], [capacity], [code], [name], [status], [type], [department_id]) VALUES (5, 1, N'R301', N'Ph?ng R301', N'ACTIVE', N'EXAM', 3);
INSERT INTO [dbo].[rooms] ([id], [capacity], [code], [name], [status], [type], [department_id]) VALUES (6, 1, N'R302', N'Ph?ng R302', N'ACTIVE', N'EXAM', 3);
INSERT INTO [dbo].[rooms] ([id], [capacity], [code], [name], [status], [type], [department_id]) VALUES (7, 1, N'R401', N'Ph?ng R401', N'ACTIVE', N'EXAM', 4);
INSERT INTO [dbo].[rooms] ([id], [capacity], [code], [name], [status], [type], [department_id]) VALUES (8, 1, N'R402', N'Ph?ng R402', N'ACTIVE', N'EXAM', 4);
INSERT INTO [dbo].[rooms] ([id], [capacity], [code], [name], [status], [type], [department_id]) VALUES (9, 1, N'R501', N'Ph?ng R501', N'ACTIVE', N'EXAM', 5);
INSERT INTO [dbo].[rooms] ([id], [capacity], [code], [name], [status], [type], [department_id]) VALUES (10, 1, N'R502', N'Ph?ng R502', N'ACTIVE', N'EXAM', 5);
INSERT INTO [dbo].[rooms] ([id], [capacity], [code], [name], [status], [type], [department_id]) VALUES (11, 1, N'R601', N'Ph?ng R601', N'ACTIVE', N'EXAM', 6);
INSERT INTO [dbo].[rooms] ([id], [capacity], [code], [name], [status], [type], [department_id]) VALUES (12, 1, N'R602', N'Ph?ng R602', N'ACTIVE', N'EXAM', 6);
SET IDENTITY_INSERT [dbo].[rooms] OFF;
GO

-- Data for [dbo].[users] (19 rows)
SET IDENTITY_INSERT [dbo].[users] ON;
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (1, '2026-11-17T20:11:41.089', N'admin@hospital.local', 1, N'Admin User', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0900000000', N'ADMIN', '2026-11-17T20:11:41.089', N'admin');
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (2, '2026-11-17T20:11:41.097', N'doctor1@hospital.local', 1, N'BS. Nguy?n Văn An', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0910000001', N'DOCTOR', '2026-11-17T20:11:41.097', N'doctor1');
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (3, '2026-11-17T20:11:41.098', N'doctor2@hospital.local', 1, N'BS. Tr?n Th? B?nh', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0910000002', N'DOCTOR', '2026-11-17T20:11:41.099', N'doctor2');
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (4, '2026-11-17T20:11:41.100', N'doctor3@hospital.local', 1, N'BS. Lê Hoàng Cư?ng', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0910000003', N'DOCTOR', '2026-11-17T20:11:41.100', N'doctor3');
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (5, '2026-11-17T20:11:41.100', N'doctor4@hospital.local', 1, N'BS. Ph?m Minh Đ?c', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0910000004', N'DOCTOR', '2026-11-17T20:11:41.100', N'doctor4');
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (6, '2026-11-17T20:11:41.101', N'doctor5@hospital.local', 1, N'BS. V? Minh Khôi', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0910000005', N'DOCTOR', '2026-11-17T20:11:41.101', N'doctor5');
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (7, '2026-11-17T20:11:41.103', N'doctor6@hospital.local', 1, N'BS. Đ?ng Thu Th?o', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0910000006', N'DOCTOR', '2026-11-17T20:11:41.103', N'doctor6');
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (8, '2026-11-17T20:11:41.104', N'staff1@hospital.local', 1, N'Ngô Th? Hà', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0920000001', N'STAFF', '2026-11-17T20:11:41.104', N'staff1');
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (9, '2026-11-17T20:11:41.105', N'staff2@hospital.local', 1, N'Đ? Văn Phong', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0920000002', N'STAFF', '2026-11-17T20:11:41.105', N'staff2');
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (10, '2026-11-17T20:11:41.106', N'lab1@hospital.local', 1, N'V? Th? Lan', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0930000001', N'LAB_TECHNICIAN', '2026-11-17T20:11:41.106', N'lab1');
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (11, '2026-11-17T20:11:41.107', N'lab2@hospital.local', 1, N'Hoàng Văn Sơn', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0930000002', N'LAB_TECHNICIAN', '2026-11-17T20:11:41.107', N'lab2');
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (12, '2026-11-17T20:11:41.108', N'patient1@hospital.local', 1, N'Lê Th? Mai', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0940000001', N'PATIENT', '2026-11-17T20:11:41.108', N'patient1');
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (13, '2026-11-17T20:11:41.109', N'patient2@hospital.local', 1, N'Tr?n Văn Hùng', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0940000002', N'PATIENT', '2026-11-17T20:11:41.109', N'patient2');
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (14, '2026-11-17T20:11:41.111', N'patient3@hospital.local', 1, N'Nguy?n Th? Hoa', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0940000003', N'PATIENT', '2026-11-17T20:11:41.111', N'patient3');
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (15, '2026-11-17T20:11:41.112', N'patient4@hospital.local', 1, N'Ph?m Đ?c Anh', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0940000004', N'PATIENT', '2026-11-17T20:11:41.112', N'patient4');
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (16, '2026-11-17T20:11:41.114', N'patient5@hospital.local', 1, N'V? Th? Ng?c', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0940000005', N'PATIENT', '2026-11-17T20:11:41.114', N'patient5');
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (17, '2026-11-17T20:11:41.115', N'patient6@hospital.local', 1, N'Đ?ng Minh Tu?n', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0940000006', N'PATIENT', '2026-11-17T20:11:41.115', N'patient6');
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (18, '2026-11-17T20:11:41.116', N'patient7@hospital.local', 1, N'Bùi Th? Thanh', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0940000007', N'PATIENT', '2026-11-17T20:11:41.116', N'patient7');
INSERT INTO [dbo].[users] ([id], [created_at], [email], [enabled], [full_name], [password], [phone], [role], [updated_at], [username]) VALUES (19, '2026-11-17T20:11:41.118', N'patient8@hospital.local', 1, N'L? Văn Khoa', N'$2a$10$BA.e.Zwo1.c.V4qn6k475OKpa7HDfivD6GKvGDiQtCeZovSkBiZxy', N'0940000008', N'PATIENT', '2026-11-17T20:11:41.118', N'patient8');
SET IDENTITY_INSERT [dbo].[users] OFF;
GO

-- Data for [dbo].[doctors] (6 rows)
SET IDENTITY_INSERT [dbo].[doctors] ON;
INSERT INTO [dbo].[doctors] ([id], [created_at], [license_no], [specialization], [status], [department_id], [user_id]) VALUES (1, '2026-11-17T20:11:41.141', N'LIC001', N'N?i t?ng quát & Tim m?ch', N'ACTIVE', 1, 2);
INSERT INTO [dbo].[doctors] ([id], [created_at], [license_no], [specialization], [status], [department_id], [user_id]) VALUES (2, '2026-11-17T20:11:41.146', N'LIC002', N'Ngo?i t?ng quát & Ph?u thu?t', N'ACTIVE', 2, 3);
INSERT INTO [dbo].[doctors] ([id], [created_at], [license_no], [specialization], [status], [department_id], [user_id]) VALUES (3, '2026-11-17T20:11:41.147', N'LIC003', N'Tai M?i H?ng', N'ACTIVE', 3, 4);
INSERT INTO [dbo].[doctors] ([id], [created_at], [license_no], [specialization], [status], [department_id], [user_id]) VALUES (4, '2026-11-17T20:11:41.148', N'LIC004', N'Răng Hàm M?t', N'ACTIVE', 4, 5);
INSERT INTO [dbo].[doctors] ([id], [created_at], [license_no], [specialization], [status], [department_id], [user_id]) VALUES (5, '2026-11-17T20:11:41.149', N'LIC005', N'Nh?n khoa & Khúc x?', N'ACTIVE', 5, 6);
INSERT INTO [dbo].[doctors] ([id], [created_at], [license_no], [specialization], [status], [department_id], [user_id]) VALUES (6, '2026-11-17T20:11:41.150', N'LIC006', N'Da li?u & Th?m m? n?i khoa', N'ACTIVE', 6, 7);
SET IDENTITY_INSERT [dbo].[doctors] OFF;
GO

-- Data for [dbo].[doctor_schedules] (22 rows)
SET IDENTITY_INSERT [dbo].[doctor_schedules] ON;
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (1, 2, '2026-11-17T00:00:00.000', '12:00:00', 20, '08:00:00', 1, 1);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (2, 1, '2026-11-18T00:00:00.000', '12:00:00', 20, '08:00:00', 1, 1);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (3, 0, '2026-11-19T00:00:00.000', '12:00:00', 20, '08:00:00', 1, 1);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (4, 0, '2026-11-16T00:00:00.000', '12:00:00', 20, '08:00:00', 1, 1);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (5, 1, '2026-11-17T00:00:00.000', '12:00:00', 15, '08:00:00', 2, 3);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (6, 1, '2026-11-18T00:00:00.000', '12:00:00', 15, '08:00:00', 2, 3);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (7, 0, '2026-11-19T00:00:00.000', '12:00:00', 15, '08:00:00', 2, 3);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (8, 1, '2026-11-16T00:00:00.000', '12:00:00', 15, '08:00:00', 2, 3);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (9, 1, '2026-11-17T00:00:00.000', '17:00:00', 18, '13:00:00', 3, 5);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (10, 1, '2026-11-18T00:00:00.000', '17:00:00', 18, '13:00:00', 3, 5);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (11, 0, '2026-11-19T00:00:00.000', '17:00:00', 18, '13:00:00', 3, 5);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (12, 1, '2026-11-16T00:00:00.000', '17:00:00', 18, '13:00:00', 3, 5);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (13, 1, '2026-11-17T00:00:00.000', '12:00:00', 15, '08:00:00', 4, 7);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (14, 1, '2026-11-18T00:00:00.000', '12:00:00', 15, '08:00:00', 4, 7);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (15, 0, '2026-11-19T00:00:00.000', '12:00:00', 15, '08:00:00', 4, 7);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (16, 1, '2026-11-16T00:00:00.000', '12:00:00', 15, '08:00:00', 4, 7);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (17, 0, '2026-11-17T00:00:00.000', '12:00:00', 18, '08:00:00', 5, 9);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (18, 0, '2026-11-18T00:00:00.000', '12:00:00', 18, '08:00:00', 5, 9);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (19, 0, '2026-11-19T00:00:00.000', '12:00:00', 18, '08:00:00', 5, 9);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (20, 0, '2026-11-17T00:00:00.000', '17:00:00', 18, '13:00:00', 6, 11);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (21, 0, '2026-11-18T00:00:00.000', '17:00:00', 18, '13:00:00', 6, 11);
INSERT INTO [dbo].[doctor_schedules] ([id], [booked_slots], [date], [end_time], [max_slots], [start_time], [doctor_id], [room_id]) VALUES (22, 0, '2026-11-19T00:00:00.000', '17:00:00', 18, '13:00:00', 6, 11);
SET IDENTITY_INSERT [dbo].[doctor_schedules] OFF;
GO

-- Data for [dbo].[patients] (8 rows)
SET IDENTITY_INSERT [dbo].[patients] ON;
INSERT INTO [dbo].[patients] ([id], [address], [allergies], [blood_type], [created_at], [dob], [gender], [medical_history], [patient_code], [user_id]) VALUES (1, N'Hà N?i', N'Penicillin, D? ?ng h?i s?n', N'O+', '2026-11-17T20:11:41.153', '1990-05-15T00:00:00.000', N'FEMALE', N'Ti?n s? viêm loét d? dày tá tràng m?n tính', N'BN000001', 12);
INSERT INTO [dbo].[patients] ([id], [address], [allergies], [blood_type], [created_at], [dob], [gender], [medical_history], [patient_code], [user_id]) VALUES (2, N'TP.HCM', N'Aspirin, Nhóm NSAID', N'A+', '2026-11-17T20:11:41.157', '1985-08-22T00:00:00.000', N'MALE', N'Tăng huy?t áp vô căn, Hen ph? qu?n', N'BN000002', 13);
INSERT INTO [dbo].[patients] ([id], [address], [allergies], [blood_type], [created_at], [dob], [gender], [medical_history], [patient_code], [user_id]) VALUES (3, N'Đà N?ng', N'Paracetamol', N'B+', '2026-11-17T20:11:41.159', '1975-03-10T00:00:00.000', N'FEMALE', N'Đái tháo đư?ng Type 2', N'BN000003', 14);
INSERT INTO [dbo].[patients] ([id], [address], [allergies], [blood_type], [created_at], [dob], [gender], [medical_history], [patient_code], [user_id]) VALUES (4, N'Hà N?i', N'Không ghi nh?n d? ?ng', N'AB+', '2026-11-17T20:11:41.161', '2000-12-01T00:00:00.000', N'MALE', N'Chưa ghi nh?n b?nh l? n?n', N'BN000004', 15);
INSERT INTO [dbo].[patients] ([id], [address], [allergies], [blood_type], [created_at], [dob], [gender], [medical_history], [patient_code], [user_id]) VALUES (5, N'H?i Ph?ng', N'Không ghi nh?n d? ?ng', N'O+', '2026-11-17T20:11:41.162', '1995-07-18T00:00:00.000', N'FEMALE', N'Kh?e m?nh', N'BN000005', 16);
INSERT INTO [dbo].[patients] ([id], [address], [allergies], [blood_type], [created_at], [dob], [gender], [medical_history], [patient_code], [user_id]) VALUES (6, N'C?n Thơ', N'Không ghi nh?n d? ?ng', N'A+', '2026-11-17T20:11:41.163', '1988-11-25T00:00:00.000', N'MALE', N'Kh?e m?nh', N'BN000006', 17);
INSERT INTO [dbo].[patients] ([id], [address], [allergies], [blood_type], [created_at], [dob], [gender], [medical_history], [patient_code], [user_id]) VALUES (7, N'Hu?', N'Không ghi nh?n d? ?ng', N'B+', '2026-11-17T20:11:41.163', '1970-01-30T00:00:00.000', N'FEMALE', N'Kh?e m?nh', N'BN000007', 18);
INSERT INTO [dbo].[patients] ([id], [address], [allergies], [blood_type], [created_at], [dob], [gender], [medical_history], [patient_code], [user_id]) VALUES (8, N'Ngh? An', N'Không ghi nh?n d? ?ng', N'O+', '2026-11-17T20:11:41.165', '1998-09-05T00:00:00.000', N'MALE', N'Kh?e m?nh', N'BN000008', 19);
SET IDENTITY_INSERT [dbo].[patients] OFF;
GO

-- Data for [dbo].[appointments] (12 rows)
SET IDENTITY_INSERT [dbo].[appointments] ON;
INSERT INTO [dbo].[appointments] ([id], [appointment_date], [created_at], [notes], [reason], [start_time], [status], [updated_at], [doctor_id], [patient_id], [schedule_id]) VALUES (1, '2026-11-17T00:00:00.000', '2026-11-17T20:11:41.191', NULL, N'Khám t?ng quát', '08:30:00', N'CONFIRMED', '2026-11-17T20:11:41.191', 1, 1, 1);
INSERT INTO [dbo].[appointments] ([id], [appointment_date], [created_at], [notes], [reason], [start_time], [status], [updated_at], [doctor_id], [patient_id], [schedule_id]) VALUES (2, '2026-11-18T00:00:00.000', '2026-11-17T20:11:41.196', NULL, N'Đau d? dày', '09:00:00', N'PENDING', '2026-11-17T20:11:41.196', 2, 1, 6);
INSERT INTO [dbo].[appointments] ([id], [appointment_date], [created_at], [notes], [reason], [start_time], [status], [updated_at], [doctor_id], [patient_id], [schedule_id]) VALUES (3, '2026-11-16T00:00:00.000', '2026-11-17T20:11:41.197', NULL, N'Đau h?ng', '14:00:00', N'COMPLETED', '2026-11-17T20:11:41.197', 3, 1, 12);
INSERT INTO [dbo].[appointments] ([id], [appointment_date], [created_at], [notes], [reason], [start_time], [status], [updated_at], [doctor_id], [patient_id], [schedule_id]) VALUES (4, '2026-11-17T00:00:00.000', '2026-11-17T20:11:41.198', NULL, N'Khám ngo?i', '09:30:00', N'CONFIRMED', '2026-11-17T20:11:41.198', 2, 2, 5);
INSERT INTO [dbo].[appointments] ([id], [appointment_date], [created_at], [notes], [reason], [start_time], [status], [updated_at], [doctor_id], [patient_id], [schedule_id]) VALUES (5, '2026-11-18T00:00:00.000', '2026-11-17T20:11:41.199', NULL, N'Nh? răng', '10:00:00', N'PENDING', '2026-11-17T20:11:41.199', 4, 2, 14);
INSERT INTO [dbo].[appointments] ([id], [appointment_date], [created_at], [notes], [reason], [start_time], [status], [updated_at], [doctor_id], [patient_id], [schedule_id]) VALUES (6, '2026-11-17T00:00:00.000', '2026-11-17T20:11:41.201', NULL, N'Viêm xoang', '13:30:00', N'CONFIRMED', '2026-11-17T20:11:41.201', 3, 3, 9);
INSERT INTO [dbo].[appointments] ([id], [appointment_date], [created_at], [notes], [reason], [start_time], [status], [updated_at], [doctor_id], [patient_id], [schedule_id]) VALUES (7, '2026-11-18T00:00:00.000', '2026-11-17T20:11:41.202', NULL, N'Đau đ?u', '08:45:00', N'PENDING', '2026-11-17T20:11:41.202', 1, 3, 2);
INSERT INTO [dbo].[appointments] ([id], [appointment_date], [created_at], [notes], [reason], [start_time], [status], [updated_at], [doctor_id], [patient_id], [schedule_id]) VALUES (8, '2026-11-16T00:00:00.000', '2026-11-17T20:11:41.203', NULL, N'C?t ch?', '10:30:00', N'COMPLETED', '2026-11-17T20:11:41.203', 2, 3, 8);
INSERT INTO [dbo].[appointments] ([id], [appointment_date], [created_at], [notes], [reason], [start_time], [status], [updated_at], [doctor_id], [patient_id], [schedule_id]) VALUES (9, '2026-11-17T00:00:00.000', '2026-11-17T20:11:41.203', NULL, N'Trám răng', '08:15:00', N'CONFIRMED', '2026-11-17T20:11:41.204', 4, 4, 13);
INSERT INTO [dbo].[appointments] ([id], [appointment_date], [created_at], [notes], [reason], [start_time], [status], [updated_at], [doctor_id], [patient_id], [schedule_id]) VALUES (10, '2026-11-18T00:00:00.000', '2026-11-17T20:11:41.204', NULL, N'Ù tai', '14:30:00', N'PENDING', '2026-11-17T20:11:41.204', 3, 4, 10);
INSERT INTO [dbo].[appointments] ([id], [appointment_date], [created_at], [notes], [reason], [start_time], [status], [updated_at], [doctor_id], [patient_id], [schedule_id]) VALUES (11, '2026-11-17T00:00:00.000', '2026-11-17T20:11:41.205', NULL, N'M?t m?i', '10:00:00', N'CONFIRMED', '2026-11-17T20:11:41.205', 1, 5, 1);
INSERT INTO [dbo].[appointments] ([id], [appointment_date], [created_at], [notes], [reason], [start_time], [status], [updated_at], [doctor_id], [patient_id], [schedule_id]) VALUES (12, '2026-11-16T00:00:00.000', '2026-11-17T20:11:41.206', NULL, N'Khám đ?nh k?', '11:00:00', N'COMPLETED', '2026-11-17T20:11:41.207', 4, 5, 16);
SET IDENTITY_INSERT [dbo].[appointments] OFF;
GO

-- Data for [dbo].[check_ins] (2 rows)
SET IDENTITY_INSERT [dbo].[check_ins] ON;
INSERT INTO [dbo].[check_ins] ([id], [blood_pressure_diastolic], [blood_pressure_systolic], [checked_in_at], [heart_rate], [height], [method], [spo2], [status], [temperature], [triage_level], [triaged_at], [triaged_by_username], [weight], [appointment_id]) VALUES (1, 80, 120, '2026-11-17T08:15:41.308', 75, 160, N'COUNTER', 98, N'CHECKED_IN', 36.8, N'LEVEL_5_NON_URGENT', '2026-11-17T08:20:41.308', N'staff1', 52, 1);
INSERT INTO [dbo].[check_ins] ([id], [blood_pressure_diastolic], [blood_pressure_systolic], [checked_in_at], [heart_rate], [height], [method], [spo2], [status], [temperature], [triage_level], [triaged_at], [triaged_by_username], [weight], [appointment_id]) VALUES (2, 80, 120, '2026-11-16T13:50:41.333', 76, 160, N'COUNTER', 98, N'CHECKED_IN', 37.8, N'LEVEL_5_NON_URGENT', NULL, NULL, 52, 3);
SET IDENTITY_INSERT [dbo].[check_ins] OFF;
GO

-- Data for [dbo].[queue_tickets] (2 rows)
SET IDENTITY_INSERT [dbo].[queue_tickets] ON;
INSERT INTO [dbo].[queue_tickets] ([id], [called_at], [completed_at], [created_at], [estimated_wait_minutes], [is_return_patient], [is_walk_in], [last_priority_calc_at], [priority_score], [queue_date], [queue_number], [started_at], [status], [triage_level], [urgency_level], [check_in_id], [doctor_id], [room_id]) VALUES (1, NULL, NULL, '2026-11-17T20:11:41.313', 10, 0, 0, NULL, 10, '2026-11-17T00:00:00.000', N'A001', NULL, N'WAITING', N'LEVEL_5_NON_URGENT', 0, 1, 1, 1);
INSERT INTO [dbo].[queue_tickets] ([id], [called_at], [completed_at], [created_at], [estimated_wait_minutes], [is_return_patient], [is_walk_in], [last_priority_calc_at], [priority_score], [queue_date], [queue_number], [started_at], [status], [triage_level], [urgency_level], [check_in_id], [doctor_id], [room_id]) VALUES (2, '2026-11-16T14:00:41.339', '2026-11-16T14:30:41.339', '2026-11-17T20:11:41.339', NULL, 0, 0, NULL, 0, '2026-11-16T00:00:00.000', N'C001', '2026-11-16T14:05:41.339', N'COMPLETED', NULL, 0, 2, 3, 5);
SET IDENTITY_INSERT [dbo].[queue_tickets] OFF;
GO

-- Data for [dbo].[examinations] (1 rows)
SET IDENTITY_INSERT [dbo].[examinations] ON;
INSERT INTO [dbo].[examinations] ([id], [blood_pressure], [conclusion], [created_at], [diagnosis], [ended_at], [heart_rate], [height], [notes], [started_at], [symptoms], [temperature], [weight], [doctor_id], [patient_id], [queue_ticket_id]) VALUES (1, N'120/80', N'U?ng thu?c theo đơn đ? 5 ngày, súc h?ng nư?c mu?i sinh l? ?m, u?ng nhi?u nư?c ?m. Tái khám sau 5 ngày n?u không thuyên gi?m.', '2026-11-17T20:11:41.341', N'Viêm h?ng c?p tính do th?i ti?t (J02.9)', '2026-11-16T14:25:41.341', 76, 160, N'B?nh nhân có cơ đ?a d? ?ng Penicillin - TUY?T Đ?I KHÔNG dùng Beta-lactam. Ti?n s? đau d? dày - kê kèm Omeprazole b?o v? niêm m?c.', '2026-11-16T14:05:41.341', N'Đau rát h?ng khi nu?t, ho khan t?ng cơn, s?t nh? 37.8°C', 37.8, 52, 3, 1, 2);
SET IDENTITY_INSERT [dbo].[examinations] OFF;
GO

-- Data for [dbo].[invoices] (8 rows)
SET IDENTITY_INSERT [dbo].[invoices] ON;
INSERT INTO [dbo].[invoices] ([id], [consultation_fee], [created_at], [discount_amount], [invoice_number], [lab_fee], [medication_fee], [notes], [paid_amount], [paid_at], [payment_method], [status], [total_amount], [updated_at], [appointment_id], [examination_id], [patient_id]) VALUES (1, 150000, '2026-11-17T20:11:41.272', 0, N'INV-20261117-00001', 0, 0, NULL, 0, NULL, NULL, N'UNPAID', 150000, '2026-11-17T20:11:41.272', 1, NULL, 1);
INSERT INTO [dbo].[invoices] ([id], [consultation_fee], [created_at], [discount_amount], [invoice_number], [lab_fee], [medication_fee], [notes], [paid_amount], [paid_at], [payment_method], [status], [total_amount], [updated_at], [appointment_id], [examination_id], [patient_id]) VALUES (2, 150000, '2026-11-17T20:11:41.278', 0, N'INV-20261117-00002', 0, 0, NULL, 150000, NULL, NULL, N'PAID', 150000, '2026-11-17T20:11:41.278', 3, NULL, 1);
INSERT INTO [dbo].[invoices] ([id], [consultation_fee], [created_at], [discount_amount], [invoice_number], [lab_fee], [medication_fee], [notes], [paid_amount], [paid_at], [payment_method], [status], [total_amount], [updated_at], [appointment_id], [examination_id], [patient_id]) VALUES (3, 150000, '2026-11-17T20:11:41.280', 0, N'INV-20261117-00003', 0, 0, NULL, 0, NULL, NULL, N'UNPAID', 150000, '2026-11-17T20:11:41.280', 4, NULL, 2);
INSERT INTO [dbo].[invoices] ([id], [consultation_fee], [created_at], [discount_amount], [invoice_number], [lab_fee], [medication_fee], [notes], [paid_amount], [paid_at], [payment_method], [status], [total_amount], [updated_at], [appointment_id], [examination_id], [patient_id]) VALUES (4, 150000, '2026-11-17T20:11:41.281', 0, N'INV-20261117-00004', 0, 0, NULL, 0, NULL, NULL, N'UNPAID', 150000, '2026-11-17T20:11:41.281', 6, NULL, 3);
INSERT INTO [dbo].[invoices] ([id], [consultation_fee], [created_at], [discount_amount], [invoice_number], [lab_fee], [medication_fee], [notes], [paid_amount], [paid_at], [payment_method], [status], [total_amount], [updated_at], [appointment_id], [examination_id], [patient_id]) VALUES (5, 150000, '2026-11-17T20:11:41.284', 0, N'INV-20261117-00005', 0, 0, NULL, 150000, NULL, NULL, N'PAID', 150000, '2026-11-17T20:11:41.284', 8, NULL, 3);
INSERT INTO [dbo].[invoices] ([id], [consultation_fee], [created_at], [discount_amount], [invoice_number], [lab_fee], [medication_fee], [notes], [paid_amount], [paid_at], [payment_method], [status], [total_amount], [updated_at], [appointment_id], [examination_id], [patient_id]) VALUES (6, 150000, '2026-11-17T20:11:41.285', 0, N'INV-20261117-00006', 0, 0, NULL, 0, NULL, NULL, N'UNPAID', 150000, '2026-11-17T20:11:41.285', 9, NULL, 4);
INSERT INTO [dbo].[invoices] ([id], [consultation_fee], [created_at], [discount_amount], [invoice_number], [lab_fee], [medication_fee], [notes], [paid_amount], [paid_at], [payment_method], [status], [total_amount], [updated_at], [appointment_id], [examination_id], [patient_id]) VALUES (7, 150000, '2026-11-17T20:11:41.287', 0, N'INV-20261117-00007', 0, 0, NULL, 0, NULL, NULL, N'UNPAID', 150000, '2026-11-17T20:11:41.287', 11, NULL, 5);
INSERT INTO [dbo].[invoices] ([id], [consultation_fee], [created_at], [discount_amount], [invoice_number], [lab_fee], [medication_fee], [notes], [paid_amount], [paid_at], [payment_method], [status], [total_amount], [updated_at], [appointment_id], [examination_id], [patient_id]) VALUES (8, 150000, '2026-11-17T20:11:41.288', 0, N'INV-20261117-00008', 0, 0, NULL, 150000, NULL, NULL, N'PAID', 150000, '2026-11-17T20:11:41.288', 12, NULL, 5);
SET IDENTITY_INSERT [dbo].[invoices] OFF;
GO

-- Data for [dbo].[prescriptions] (1 rows)
SET IDENTITY_INSERT [dbo].[prescriptions] ON;
INSERT INTO [dbo].[prescriptions] ([id], [created_at], [diagnosis], [notes], [prescribed_at], [status], [doctor_id], [examination_id], [patient_id]) VALUES (1, '2026-11-17T20:11:41.347', N'Viêm h?ng c?p tính (J02.9)', N'U?ng sau khi ăn no. Tuy?t đ?i kiêng đ? u?ng đá l?nh và ch?t kích thích.', '2026-11-16T14:25:41.346', N'COMPLETED', 3, 1, 1);
SET IDENTITY_INSERT [dbo].[prescriptions] OFF;
GO

-- Data for [dbo].[prescription_items] (3 rows)
SET IDENTITY_INSERT [dbo].[prescription_items] ON;
INSERT INTO [dbo].[prescription_items] ([id], [created_at], [dosage], [duration], [frequency], [instruction], [quantity], [medication_id], [prescription_id]) VALUES (1, '2026-11-17T20:11:41.358', N'500mg', N'5 ngày', N'3 l?n/ngày', N'U?ng 1 viên sau ăn khi s?t > 38.5°C ho?c h?ng đau nhi?u', 15, 1, 1);
INSERT INTO [dbo].[prescription_items] ([id], [created_at], [dosage], [duration], [frequency], [instruction], [quantity], [medication_id], [prescription_id]) VALUES (2, '2026-11-17T20:11:41.362', N'10mg', N'5 ngày', N'1 l?n/ngày', N'U?ng 1 viên vào bu?i t?i trư?c khi đi ng?', 5, 6, 1);
INSERT INTO [dbo].[prescription_items] ([id], [created_at], [dosage], [duration], [frequency], [instruction], [quantity], [medication_id], [prescription_id]) VALUES (3, '2026-11-17T20:11:41.363', N'20mg', N'7 ngày', N'1 l?n/ngày', N'U?ng 1 viên trư?c b?a ăn sáng 30 phút đ? b?o v? d? dày', 7, 3, 1);
SET IDENTITY_INSERT [dbo].[prescription_items] OFF;
GO

