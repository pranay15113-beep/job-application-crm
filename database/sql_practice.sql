select users.full_name,applications.company_name,applications.role_title,applications.status
from users
inner join applications on users.id = applications.user_id ;
select users.full_name,applications.company_name,applications.role_title,applications.status
from users
inner join applications on users.id = applications.user_id 
where applications.status ='APPLIED';
select status, count(*)
from applications
group by status;	
select users.id,users.full_name,applications.company_name,applications.role_title,applications.updated_at 
from users
inner join applications on applications.id = users.id;