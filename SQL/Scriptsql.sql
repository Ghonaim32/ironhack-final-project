
USE imf_debt_colonization;

CREATE TABLE country (
`ISO_code` char(3) PRIMARY KEY,
`country_name` char(50) UNIQUE,
`region` char(40),
`income_level` char(4)
);

CREATE TABLE colonization_history (
`ISO_code` char(3),
`count_of_colonizers` INT,
`years_of_colonization` INT,
PRIMARY KEY (`ISO_code`),
FOREIGN KEY (`ISO_code`) REFERENCES Country(`ISO_code`)
);

CREATE TABLE imf_debt (
`ISO_code` char(3),
`imf_debt` FLOAT,
PRIMARY KEY (`ISO_code`),
FOREIGN KEY (`ISO_code`) REFERENCES Country(`ISO_code`)
);

CREATE TABLE corruption_level (
`ISO_code` char(3),
`cpi_level` FLOAT,
PRIMARY KEY (`ISO_code`),
FOREIGN KEY (`ISO_code`) REFERENCES Country(`ISO_code`)
);

CREATE TABLE gini_coeff (
`ISO_code` char(3),
`gini_coefficient` FLOAT,
PRIMARY KEY (`ISO_code`),
FOREIGN KEY (`ISO_code`) REFERENCES Country(`ISO_code`)
);

CREATE TABLE labour_indicators (
`ISO_code` char(3),
`lf_participation_female` FLOAT,
`lf_participation_male` FLOAT,
`lf_participation_total` FLOAT,
`emp_female` FLOAT,
`emp_male` FLOAT,
`emp_total` FLOAT,
`unemp_female` FLOAT,
`unemp_male` FLOAT,
`unemp_total` FLOAT,
`in_poverty_work` FLOAT,
PRIMARY KEY (`ISO_code`),
FOREIGN KEY (`ISO_code`) REFERENCES Country(`ISO_code`)
);

CREATE TABLE social_protection (
`ISO_code` char(3),
`sp_coverage_total` FLOAT, 
PRIMARY KEY (`ISO_code`),
FOREIGN KEY (`ISO_code`) REFERENCES Country(`ISO_code`)
);