use job_crm;
insert into users(full_name,email,password_hash)
values('Pranay','pranay@example.com','hashed_pass_123');
select * from users;
insert into applications(user_id,company_name,role_title,status,resume_version)
values(1,'google','swe intern','applied','resume_swe_v1.pdf'),
(1,'microsoft','software eng intern','wishlist','resume_Swe_v2.pdf');
select * from applications;