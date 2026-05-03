Bu Bot ${name} kichik biznes loyihalar uchun Telegram bot orqali CRM sistemasi uchun qurilmoqda

Bot ning DB arxitekturasi:
1. Userlar (foydalanuvchilar ya'ni Admin Panel dan kirib ko'radigan insonlar)
2. Customerlar (Bot ga buyum xarid qilsh uchun yozadigan insonlar)
3. Messagelar (User va Customer o'rtasida bo'lib o'tadigan dialog messagelar barchasi)
4. Subscription lar (Pullik Ta'riflar)
5. UserSubscription lar (User ning Obunasini bog'lab turadigan table)




drop table if exists admins cascade;
create table if not exists admins(
    admin_id uuid DEFAULT uuid_generate_v4 (),
    admin_chat_id varchar(20) not null,
    admin_username varchar(32) not null unique,
    admin_first_name varchar(64) not null,
    admin_last_name varchar(64),
    admin_is_deleted boolean default false,
    admin_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

drop table if exists customers cascade;
create table if not exists customers (
    customer_id uuid DEFAULT uuid_generate_v4 (),
    customer_chat_id varchar(20) not null,
    customer_username varchar(32) not null unique,
    customer_first_name varchar(64) not null,
    customer_last_name varchar(64),
    customer_is_deleted boolean default false,
    customer_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);