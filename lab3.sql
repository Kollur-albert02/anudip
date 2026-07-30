
mysql> create database university;
Query OK, 1 row affected (0.02 sec)

mysql> show databases;
+--------------------+
| Database           |
+--------------------+
| business           |
| ecommerce          |
| information_schema |
| mysql              |
| performance_schema |
| school             |
| sys                |
| university         |
+--------------------+
8 rows in set (0.00 sec)

mysql> use university;
Database changed
mysql> show table;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '' at line 1
mysql> show tables;
Empty set (0.05 sec)

mysql> create table student(stud_id varchar(10) primary key not null,first_name varchar(10) not null, last_name varchar(10) not null, DOB date not null);
Query OK, 0 rows affected (0.07 sec)

mysql> desc student;
+------------+-------------+------+-----+---------+-------+
| Field      | Type        | Null | Key | Default | Extra |
+------------+-------------+------+-----+---------+-------+
| stud_id    | varchar(10) | NO   | PRI | NULL    |       |
| first_name | varchar(10) | NO   |     | NULL    |       |
| last_name  | varchar(10) | NO   |     | NULL    |       |
| DOB        | date        | NO   |     | NULL    |       |
+------------+-------------+------+-----+---------+-------+
4 rows in set (0.04 sec)

mysql> create table enrollment(en_id varchar(10) primary key not null,stud_id varchar(10) not null,course_id varchar(10) not null,en_date date not null);
Query OK, 0 rows affected (0.06 sec)

mysql> desc enrollment;
+-----------+-------------+------+-----+---------+-------+
| Field     | Type        | Null | Key | Default | Extra |
+-----------+-------------+------+-----+---------+-------+
| en_id     | varchar(10) | NO   | PRI | NULL    |       |
| stud_id   | varchar(10) | NO   |     | NULL    |       |
| course_id | varchar(10) | NO   |     | NULL    |       |
| en_date   | date        | NO   |     | NULL    |       |
+-----------+-------------+------+-----+---------+-------+
4 rows in set (0.00 sec)

mysql> insert into student(stud_id,first_name,last_name,DOB) values ("s201","Suresh","Jaiswal",'2005-04-03');
Query OK, 1 row affected (0.01 sec)

mysql> insert into student values("s202","Rajesh","Mhatre",'2004-12-09'),("s203","Zahid","Momin",'2005-09-30'),("s204","Albert","Kollur",'2005-11-02'),("s205","Sujit","More",'2006-01-07');
Query OK, 4 rows affected (0.05 sec)
Records: 4  Duplicates: 0  Warnings: 0

mysql> select * from student;
+---------+------------+-----------+------------+
| stud_id | first_name | last_name | DOB        |
+---------+------------+-----------+------------+
| s201    | Suresh     | Jaiswal   | 2005-04-03 |
| s202    | Rajesh     | Mhatre    | 2004-12-09 |
| s203    | Zahid      | Momin     | 2005-09-30 |
| s204    | Albert     | Kollur    | 2005-11-02 |
| s205    | Sujit      | More      | 2006-01-07 |
+---------+------------+-----------+------------+
5 rows in set (0.04 sec)

mysql> insert into enrollment values("e101","s201","py345",'2026-01-07'),("e102","s202","jvm567",'2026-02-11'),("e103","s203","aiml222",'2025-12-02'),("e104","s204","ds111",'2025-12-10'),("e105","s205","oops78",'2026-01-20');
Query OK, 5 rows affected (0.04 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> select * from enrollment;
+-------+---------+-----------+------------+
| en_id | stud_id | course_id | en_date    |
+-------+---------+-----------+------------+
| e101  | s201    | py345     | 2026-01-07 |
| e102  | s202    | jvm567    | 2026-02-11 |
| e103  | s203    | aiml222   | 2025-12-02 |
| e104  | s204    | ds111     | 2025-12-10 |
| e105  | s205    | oops78    | 2026-01-20 |
+-------+---------+-----------+------------+
5 rows in set (0.02 sec)

--INNER JOIN--
mysql> select student.stud_id,student.first_name,student.last_name,enrollment.en_id,enrollment.course_id from student inner join enrollment on student.stud_id=enrollment.stud_id;
+---------+------------+-----------+-------+-----------+
| stud_id | first_name | last_name | en_id | course_id |
+---------+------------+-----------+-------+-----------+
| s201    | Suresh     | Jaiswal   | e101  | py345     |
| s202    | Rajesh     | Mhatre    | e102  | jvm567    |
| s203    | Zahid      | Momin     | e103  | aiml222   |
| s204    | Albert     | Kollur    | e104  | ds111     |
| s205    | Sujit      | More      | e105  | oops78    |
+---------+------------+-----------+-------+-----------+
5 rows in set (0.05 sec)

--LEFT JOIN--
mysql> select student.stud_id,student.first_name,student.last_name,enrollment.course_id from student left join enrollment on student.stud_id=enrollment.stud_id;
+---------+------------+-----------+-----------+
| stud_id | first_name | last_name | course_id |
+---------+------------+-----------+-----------+
| s201    | Suresh     | Jaiswal   | py345     |
| s202    | Rajesh     | Mhatre    | jvm567    |
| s203    | Zahid      | Momin     | aiml222   |
| s204    | Albert     | Kollur    | ds111     |
| s205    | Sujit      | More      | oops78    |
+---------+------------+-----------+-----------+
5 rows in set (0.00 sec)

--RIGHT JOIN--
mysql> select student.stud_id,student.first_name,student.last_name,enrollment.course_id from student right join enrollment on student.stud_id=enrollment.stud_id;
+---------+------------+-----------+-----------+
| stud_id | first_name | last_name | course_id |
+---------+------------+-----------+-----------+
| s201    | Suresh     | Jaiswal   | py345     |
| s202    | Rajesh     | Mhatre    | jvm567    |
| s203    | Zahid      | Momin     | aiml222   |
| s204    | Albert     | Kollur    | ds111     |
| s205    | Sujit      | More      | oops78    |
+---------+------------+-----------+-----------+
5 rows in set (0.00 sec)

--FULL OUTER JOIN--
mysql> select student.stud_id,student.first_name,student.last_name,enrollment.course_id,enrollment.en_date from student left join enrollment on student.stud_id=enrollment.stud_id union select student.stud_id,student.first_name,student.last_name,enrollment.course_id,enrollment.en_date from right join enrollment on student.stud_id=enrollment.stud_id;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'right join enrollment on student.stud_id=enrollment.stud_id' at line 1
mysql> select student.stud_id,student.first_name,student.last_name,enrollment.course_id,enrollment.en_date from student left join enrollment on student.stud_id=enrollment.stud_id union select student.stud_id,student.first_name,student.last_name,enrollment.course_id,enrollment.en_date from student right join enrollment on student.stud_id=enrollment.stud_id;
+---------+------------+-----------+-----------+------------+
| stud_id | first_name | last_name | course_id | en_date    |
+---------+------------+-----------+-----------+------------+
| s201    | Suresh     | Jaiswal   | py345     | 2026-01-07 |
| s202    | Rajesh     | Mhatre    | jvm567    | 2026-02-11 |
| s203    | Zahid      | Momin     | aiml222   | 2025-12-02 |
| s204    | Albert     | Kollur    | ds111     | 2025-12-10 |
| s205    | Sujit      | More      | oops78    | 2026-01-20 |
+---------+------------+-----------+-----------+------------+
5 rows in set (0.01 sec)

--CROSS JOIN--
mysql> select student.stud_id,student.first_name,student.last_name,enrollment.course_id from student cross join enrollment;
+---------+------------+-----------+-----------+
| stud_id | first_name | last_name | course_id |
+---------+------------+-----------+-----------+
| s205    | Sujit      | More      | py345     |
| s204    | Albert     | Kollur    | py345     |
| s203    | Zahid      | Momin     | py345     |
| s202    | Rajesh     | Mhatre    | py345     |
| s201    | Suresh     | Jaiswal   | py345     |
| s205    | Sujit      | More      | jvm567    |
| s204    | Albert     | Kollur    | jvm567    |
| s203    | Zahid      | Momin     | jvm567    |
| s202    | Rajesh     | Mhatre    | jvm567    |
| s201    | Suresh     | Jaiswal   | jvm567    |
| s205    | Sujit      | More      | aiml222   |
| s204    | Albert     | Kollur    | aiml222   |
| s203    | Zahid      | Momin     | aiml222   |
| s202    | Rajesh     | Mhatre    | aiml222   |
| s201    | Suresh     | Jaiswal   | aiml222   |
| s205    | Sujit      | More      | ds111     |
| s204    | Albert     | Kollur    | ds111     |
| s203    | Zahid      | Momin     | ds111     |
| s202    | Rajesh     | Mhatre    | ds111     |
| s201    | Suresh     | Jaiswal   | ds111     |
| s205    | Sujit      | More      | oops78    |
| s204    | Albert     | Kollur    | oops78    |
| s203    | Zahid      | Momin     | oops78    |
| s202    | Rajesh     | Mhatre    | oops78    |
| s201    | Suresh     | Jaiswal   | oops78    |
+---------+------------+-----------+-----------+
25 rows in set (0.00 sec)

mysql>