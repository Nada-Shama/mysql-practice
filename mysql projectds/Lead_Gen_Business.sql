use lead_gen_business;
show tables in lead_gen_business;
describe billing;
describe clients;
describe leads;
describe sites;

select 'March' as month, sum(amount) as revenue from billing where charged_datetime >= '2012-03-01 00:00' and charged_datetime <= '2012-04-01 00:00';

select client_id , sum(amount) as revenue from billing where client_id =2;

select domain_name , client_id from sites where client_id = 10;

select client_id, count(site_id) as number_of_websites , monthname(created_datetime) as month, year(created_datetime) as year from sites  where client_id = 1 group by month, year; 

select client_id, count(site_id) as number_of_websites , monthname(created_datetime) as month, year(created_datetime) as year from sites  where client_id = 20 group by month, year;  

select sites.domain_name, count(sites.site_id) as num_leads from sites join leads on sites.site_id = leads.site_id  where registered_datetime >= '2011-01-01 00:00' and registered_datetime <='2011-02-15 00:00' group by domain_name;

select concat(clients.first_name," ",clients.last_name) as client_name, count(sites.site_id) as num_leads from clients join sites on sites.client_id = clients.client_id join leads on sites.site_id = leads.site_id  where registered_datetime >= '2011-01-01 00:00' and registered_datetime <='2011-12-31 00:00' group by clients.client_id;

select concat(clients.first_name," ",clients.last_name) as client_name, count(sites.site_id) as num_leads , monthname(leads.registered_datetime) as month from clients join sites on sites.client_id = clients.client_id join leads on sites.site_id = leads.site_id  where registered_datetime >= '2011-01-01 00:00' and registered_datetime <='2011-06-30 00:00' group by clients.client_id,month ;

select concat(clients.first_name," ",clients.last_name) as client_name,sites.domain_name as website_name,count(leads.leads_id) as num_leads from clients join sites on sites.client_id = clients.client_id join leads on sites.site_id = leads.site_id  where leads.registered_datetime >= '2011-01-01 00:00' and leads.registered_datetime <='2011-12-31 23:59' group by clients.client_id, website_name order by clients.client_id ;

select concat(clients.first_name," ",clients.last_name) as client_name, sites.domain_name as website_name, count(leads.leads_id) as total_leads from clients join sites on sites.client_id = clients.client_id join leads on leads.site_id = sites.site_id group by clients.client_id, sites.site_id order by clients.client_id, sites.site_id;

select concat(clients.first_name," ",clients.last_name) as client_name, sum(billing.amount) as total_revenue, month(billing.charged_datetime) as month, year(billing.charged_datetime) as year from clients join billing on clients.client_id = billing.client_id group by clients.client_id, month, year order by clients.client_id, year(billing.charged_datetime), month;

select concat(clients.first_name," ",clients.last_name) as client_name, sum(billing.amount) as total_revenue, monthname(billing.charged_datetime) as month, year(billing.charged_datetime) as year from clients join billing on clients.client_id = billing.client_id group by clients.client_id, clients.first_name, clients.last_name, year, month(billing.charged_datetime), month order by clients.client_id, year(billing.charged_datetime), month(billing.charged_datetime);

select concat(clients.first_name," ",clients.last_name) as client_name, group_concat(sites.domain_name separator ', ') as sites from clients join sites on clients.client_id = sites.client_id group by clients.client_id;
