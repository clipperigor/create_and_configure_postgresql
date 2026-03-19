-- sh.customers definition

-- Drop table

-- DROP TABLE sh.customers;

CREATE TABLE sh.customers (
	cust_id numeric NOT NULL,
	cust_first_name text NOT NULL,
	cust_last_name text NOT NULL,
	cust_gender bpchar(1) NOT NULL,
	cust_year_of_birth numeric(4) NOT NULL,
	cust_marital_status text NULL,
	cust_street_addresses text NOT NULL,
	cust_post_code text NOT NULL,
	cust_city text NOT NULL,
	cust_city_id numeric NOT NULL,
	cust_state_province text NOT NULL,
	cust_state_province_id numeric NOT NULL,
	country_id numeric NOT NULL,
	cust_main_phone_number text NOT NULL,
	cust_income_level text NULL,
	cust_credit_limit numeric NULL,
	cust_email text NULL,
	cust_total text NOT NULL,
	cust_total_id numeric NOT NULL,
	cust_src_id numeric NULL,
	cust_eff_from date NULL,
	cust_eff_to date NULL,
	cust_valid text NULL
)
TABLESPACE users
;


-- sh.products definition

-- Drop table

-- DROP TABLE sh.products;

CREATE TABLE sh.products (
	prod_id numeric NOT NULL,
	prod_name text NOT NULL,
	prod_desc text NOT NULL,
	prod_subcategory text NOT NULL,
	prod_subcategory_id numeric NOT NULL,
	prod_subcategory_desc text NOT NULL,
	prod_category text NOT NULL,
	prod_category_id numeric NOT NULL,
	prod_category_desc text NOT NULL,
	prod_wegth_class numeric NOT NULL,
	prod_category_unit_of_measure text NULL,
	prod_pack_size text NOT NULL,
	supled_id numeric NULL,
	prod_status text NOT NULL,
	prod_last_price numeric NOT NULL,
	prod_min_price numeric NOT NULL,
	prod_total text NOT NULL,
	prod_total_id numeric NOT NULL,
	prod_src_id numeric NULL,
	prod_eff_from date NULL,
	prod_eff_to date NULL,
	prod_valid text NULL
)
TABLESPACE users
;


-- sh.sales definition

-- Drop table

-- DROP TABLE sh.sales;

CREATE TABLE sh.sales (
	time_id date NULL,
	prod_id numeric NULL,
	cust_id numeric NULL,
	promo_id numeric NULL,
	channel_id numeric NULL,
	quantity_sold numeric NULL,
	amount_sold numeric NULL
)
TABLESPACE users
;


-- sh.times definition

-- Drop table

-- DROP TABLE sh.times;

CREATE TABLE sh.times (
	time_id date NOT NULL,
	day_name text NOT NULL,
	day_number_in_week numeric NOT NULL,
	day_number_in_month numeric NOT NULL,
	calendar_week_number numeric NOT NULL,
	fiscal_week_number numeric NOT NULL,
	week_ending_day date NOT NULL,
	week_ending_day_id numeric NOT NULL,
	calendar_month_number numeric NOT NULL,
	fiscal_month_number numeric NOT NULL,
	calendar_month_desc text NOT NULL,
	calendar_month_id numeric NOT NULL,
	fiscal_month_desc text NOT NULL,
	fiscal_month_id numeric NOT NULL,
	days_in_cal_month numeric NOT NULL,
	days_in_fis_month numeric NOT NULL,
	end_of_cal_month date NOT NULL,
	end_of_fis_month date NOT NULL,
	calendar_month_name text NOT NULL,
	fiscal_month_name text NOT NULL,
	calendar_quarter_desc bpchar(7) NOT NULL,
	calendar_quarter_id numeric NOT NULL,
	fiscal_quarter_desc bpchar(7) NOT NULL,
	fiscal_quarter_id numeric NOT NULL,
	days_in_cal_quarter numeric NOT NULL,
	days_in_fis_quarter numeric NOT NULL,
	end_of_cal_quarter date NOT NULL,
	end_of_fis_quarter date NOT NULL,
	calendar_quarter_number numeric NOT NULL,
	fiscal_quarter_number numeric NOT NULL,
	calendar_year numeric NOT NULL,
	calendar_year_id numeric NOT NULL,
	fiscal_year numeric NOT NULL,
	fiscal_year_id numeric NOT NULL,
	days_in_cal_year numeric NOT NULL,
	days_in_fis_year numeric NOT NULL,
	end_of_cal_year date NOT NULL,
	end_of_fis_year date NOT NULL
)
TABLESPACE users
;