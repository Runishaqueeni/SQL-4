create database resume_analyzer;
use resume_analyzer;

create table resumes(
resume_id int primary key,
candidate_name varchar(100),
content text);

create table job_keywords(
keyword_id int primary key,
keyword varchar(50));

insert into resumes values
(1,'Alice','SQL python exxel data analysis'),
(2,'Bob','C++ java machine learning SQL'),
(3,'Charlie','HTML CSS javascript react');

insert into job_keywords values
(1,'SQL'),
(2,'Python'),
(3,'Data analysis');

select * from resumes;
select * from job_keywords;

select r.resume_id,r.candidate_name,k.keyword  #find all resumes thatcontain atleast on keyword.
from resumes r join job_keywords k
on instr(lower(r.content),lower(k.keyword))>0;

SELECT r.resume_id, r.candidate_name, k.keyword  #list keywords not present in each resume.
FROM resumes r
JOIN job_keywords k 
ON INSTR(LOWER(r.content), LOWER(k.keyword)) = 0;

SELECT r.resume_id, r.candidate_name, k.keyword  #list keywords matched in each resume. 
FROM resumes r
JOIN job_keywords k 
  ON INSTR(LOWER(r.content), LOWER(k.keyword)) > 0
ORDER BY r.resume_id;