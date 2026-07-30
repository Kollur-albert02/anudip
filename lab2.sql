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
+--------------------+
7 rows in set (0.10 sec)

mysql> use mysql;
Database changed
mysql> create table BankAccount(acc_id INT(10) PRIMARY KEY , acc_holder_name VARCHAR(20) NOT NULL ,acc_balance INT(20) NOT NULL);
Query OK, 0 rows affected, 2 warnings (0.12 sec)

mysql> desc BankAccount;
+-----------------+-------------+------+-----+---------+-------+
| Field           | Type        | Null | Key | Default | Extra |
+-----------------+-------------+------+-----+---------+-------+
| acc_id          | int         | NO   | PRI | NULL    |       |
| acc_holder_name | varchar(20) | NO   |     | NULL    |       |
| acc_balance     | int         | NO   |     | NULL    |       |
+-----------------+-------------+------+-----+---------+-------+
3 rows in set (0.06 sec)

mysql> Insert into BankAccount (acc_id,acc_holder_name,acc_balance) values (101,"Mahesh",20000);
Query OK, 1 row affected (0.01 sec)

mysql> insert into BankAccount values (102,"Ramesh",25000),(103,"Suresh",30000);
Query OK, 2 rows affected (0.04 sec)
Records: 2  Duplicates: 0  Warnings: 0

mysql> select * from BankAccount;
+--------+-----------------+-------------+
| acc_id | acc_holder_name | acc_balance |
+--------+-----------------+-------------+
|    101 | Mahesh          |       20000 |
|    102 | Ramesh          |       25000 |
|    103 | Suresh          |       30000 |
+--------+-----------------+-------------+
3 rows in set (0.00 sec)

mysql> select acc_holder_name,acc_balance from BankAccount;
+-----------------+-------------+
| acc_holder_name | acc_balance |
+-----------------+-------------+
| Mahesh          |       20000 |
| Ramesh          |       25000 |
| Suresh          |       30000 |
+-----------------+-------------+
3 rows in set (0.00 sec)

mysql> insert into BankAccount values (104,"Rajesh",35000);
Query OK, 1 row affected (0.02 sec)

mysql> select acc_holder_name ,acc_balance from BankAccount where acc_balance > 30000;
+-----------------+-------------+
| acc_holder_name | acc_balance |
+-----------------+-------------+
| Rajesh          |       35000 |
+-----------------+-------------+
1 row in set (0.01 sec)

mysql> update BankAccount set acc_balance = 40000 where acc_id=101;
Query OK, 1 row affected (0.05 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> select * from BankAccount where acc_id=101;
+--------+-----------------+-------------+
| acc_id | acc_holder_name | acc_balance |
+--------+-----------------+-------------+
|    101 | Mahesh          |       40000 |
+--------+---------------