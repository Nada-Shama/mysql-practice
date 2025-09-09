create database friendsDB;
use friendsDB;

create table users( id int NOT NULL auto_increment primary key, first_name varchar(25) NOT NULL, last_name varchar(25) NOT NULL, created_at timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP , updated_at timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP);
create table friendships( id int NOT NULL auto_increment primary key, user_id int, friend_id int, created_at timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP , updated_at timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, foreign key(user_id) references users(id), foreign key(friend_id) references users(id) );

insert into users(first_name, last_name) values('Amy', 'Giver'),('Eli', 'Byers'),('Marky', 'Mark'),('Big', 'Bird'),('Kermit', 'The Frog'),('Sandy', 'Smith');

insert into friendships(user_id, friend_id) values (1,2) , (1,4),(1,6);
insert into friendships(user_id, friend_id) values (2,3) , (2,5);
insert into friendships(user_id, friend_id) values (3,5);
insert into friendships(user_id, friend_id) values (4,3);
insert into friendships(user_id, friend_id) values (5,1) , (5,6);
insert into friendships(user_id, friend_id) values (6,2) , (6,3);

SELECT users.first_name, users.last_name , user2.first_name as friend_first_name ,user2.last_name as friend_last_name  FROM users JOIN friendships ON users.id= friendships.user_id LEFT JOIN users as user2 ON user2.id = friendships.friend_id;

select user2.first_name as friend_first_name ,user2.last_name as friend_last_name  from users join friendships on users.id = friendships.user_id LEFT JOIN users as user2 ON user2.id = friendships.friend_id where friendships.user_id =1 union select users.first_name ,users.last_name  from users join friendships on users.id = friendships.user_id JOIN users as user2 ON user2.id = friendships.friend_id where friendships.friend_id =1 ;

select count(user_id) as friendships_num from friendships;

select  max(friendships_num) as most_friends from (select user_id, count(friend_id) as friendships_num from friendships group by(user_id)) as countQuery; 

select users.first_name ,users.last_name  from users join friendships on users.id = friendships.user_id JOIN users as user2 ON user2.id = friendships.friend_id where friendships.friend_id =3  union select user2.first_name ,user2.last_name  from users join friendships on users.id = friendships.user_id JOIN users as user2 ON user2.id = friendships.friend_id where friendships.user_id =3 order by first_name ;
