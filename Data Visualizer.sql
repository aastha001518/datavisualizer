create database contactssss;
use contactssss;

-- TABLE
create table  contactss (
    contact_id int auto_increment primary key,
    customer_name varchar(100),
    phone varchar(70),
    email varchar(100),
    city varchar(50)
);

-- 1. ADD CONTACT
DELIMITER $$

create procedure add_contact(
    IN p_name varchar (100),
    IN p_phone varchar(70),
    IN p_email  varchar(100),
    IN p_city varchar(50)
)
BEGIN
    if  p_name is null or  p_name = '' or p_phone is null or  p_phone = '' then 
        select  'ERROR: Name and phone cannot be empty' as message;
    else
        insert into  contactss(customer_name, phone, email, city) values (p_name, p_phone, p_email, p_city);
select LAST_INSERT_ID() as contact_id,
               'Contact added successfully' as  message;
    END IF;
END $$

DELIMITER ;
CALL add_contact('Ram Sharma','9874526649','ram@gmail.com','Chitwan');
CALL add_contact('Ramesh Karki','972636374','ramesh@gmail.com','Pokhara');
CALL add_contact('Bikram Thapa','9873516293','bikram@gmail.com','Kathmandu');


-- 2. SEARCH CONTACT
DELIMITER $$

create procedure search_contact(
    in p_keyword varchar(100)
)
BEGIN
    SELECT *FROM contactss WHERE customer_name LIKE CONCAT('%', p_keyword, '%');
END $$

DELIMITER ;

CALL search_contact('Ram');



-- 3. UPDATE PHONE
DELIMITER $$

create procedure update_phone(
    in p_contact_id int ,
    in p_new_phone varchar(20)
)
BEGIN
    declare total int;
    select  COUNT(*) intototal from contactss where contact_id = p_contact_id;
    if total = 0 then 
        select  'ERROR: Contact does not exist' as message;
    else
        update contactss
        set phone = p_new_phone
        where contact_id = p_contact_id;

        select 'Phone number updated successfully' as message;
    END IF;
END $$

DELIMITER ;

CALL update_phone(1, '9853777495');



-- 4. DELETE CONTACT
DELIMITER $$

create procedure delete_contact(
    in p_contact_id int
)
BEGIN
    declare  total int;

    SELECT COUNT(*) INTO total
    FROM contactss
    WHERE contact_id = p_contact_id;

    if total = 0 then 
        select  'ERROR: Contact does not exist' as message;
    else
        delete from contactss
        where  contact_id = p_contact_id;

        select  'Contact deleted successfully' as message;
    END IF;
END $$

DELIMITER ;

CALL delete_contact(2);

SELECT * FROM contactss;