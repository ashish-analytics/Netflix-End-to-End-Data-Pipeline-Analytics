use netflix_db;
select * from raw_netflix_titles limit 1000;
create table if not exists dim_genres(show_id varchar(15),genre varchar(255));

select * from dim_genres;
insert into dim_genres(show_id,genre) 
	select show_id,trim(substring_index(listed_in,',',1)) from raw_netflix_titles;
select * from dim_genres limit 10;

insert into dim_genres(show_id,genre)
	select show_id,trim(substring_index(substring_index(listed_in,',',2),',',-1))
    from raw_netflix_titles 
    where char_length(listed_in) -
    char_length(replace(listed_in,',',''))>=1;
    
insert into dim_genres(show_id,genre)
	select show_id,trim(substring_index(substring_index(listed_in,',',3),',',-1))  
    from raw_netflix_titles 
    where char_length(listed_in) -
    char_length(replace(listed_in,',',''))>=2;
select * from dim_genres order by show_id limit 20;

create table if not exists dim_cast(show_id varchar(50),actor_name varchar(255));  

select * from dim_cast;
insert into dim_cast(show_id,actor_name) 
	select show_id,trim(substring_index(`cast`,',',1)) from raw_netflix_titles;
select * from dim_cast;  

insert into dim_cast(show_id,actor_name)
	select show_id,trim(substring_index(substring_index(`cast`,',',2),',',-1))
    from raw_netflix_titles 
    where char_length(`cast`) -
    char_length(replace(`cast`,',',''))>=1;
select * from dim_cast;


insert into dim_cast(show_id,actor_name)
	select show_id,trim(substring_index(substring_index(`cast`,',',3),',',-1))  
    from raw_netflix_titles 
    where char_length(`cast`) -
    char_length(replace(`cast`,',',''))>=2;
select * from dim_cast order by show_id limit 20; 


create table fact_netflix_titles as 
	select show_id,`type`,title,director,country,date_added_clean as date_added,release_year,rating,duration
    from raw_netflix_titles;
    
select* from fact_netflix_titles limit 20;


    
 
    
    
    