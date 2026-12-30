CREATE DATABASE atmmanagementsystem;
USE atmmanagementsystem;

CREATE TABLE signup (
    formno VARCHAR(20), name VARCHAR(100), father_name VARCHAR(100), dob VARCHAR(30),
    gender VARCHAR(10), email VARCHAR(100), marital_status VARCHAR(10),
    address VARCHAR(200), city VARCHAR(50), pincode VARCHAR(20)
);

CREATE TABLE signuptwo (
    formno VARCHAR(20), religion VARCHAR(20), income VARCHAR(30), education VARCHAR(30),
    occupation VARCHAR(30), nid VARCHAR(30), senior_citizen VARCHAR(5),
    existing_account VARCHAR(5)
);

CREATE TABLE signupthree (
    formno VARCHAR(20), account_type VARCHAR(40), cardnumber VARCHAR(20),
    pin VARCHAR(10), facility VARCHAR(100)
);

CREATE TABLE login (
    formno VARCHAR(20), cardnumber VARCHAR(20), pin VARCHAR(10)
);

CREATE TABLE bank (
    pin VARCHAR(10), date VARCHAR(50), type VARCHAR(20), amount VARCHAR(20)
);
