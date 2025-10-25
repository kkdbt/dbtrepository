{{
    config(
        materialized='table',
        transient=false
    )
}}
select first_name, order_date, amount,p.status,paymentmethod 
From hdfc_db.hdfc_schema.customers c 
inner join hdfc_db.hdfc_schema.orders o on o.customer_id=c.customer_id
inner join hdfc_db.hdfc_schema.payment p on p.ORDERID=o.order_id
where c.customer_id=1