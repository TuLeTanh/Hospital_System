CREATE ROLE hospital_api_readonly WITH LOGIN PASSWORD 'readonly_pass';
GRANT CONNECT ON DATABASE hospital TO hospital_api_readonly;
GRANT USAGE ON SCHEMA public TO hospital_api_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO hospital_api_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO hospital_api_readonly;
