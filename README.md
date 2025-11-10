# Advanced PostgreSQL PBM Database

## Overview
This project contains an advanced PostgreSQL database setup for a Pharmacy Benefit Management (PBM) system.  
It includes:
- Dockerized PostgreSQL
- Schema with patients and prescriptions
- Sample seed data
- Sample queries
- Indexes and comments for learning

---

## Setup

### 1. Clone the repository
```bash
git clone <repo-url>
cd advanced-postgres
```

### 2. Start PostgreSQL with Docker
```bash
docker-compose up -d
```

* Database will be available on localhost:5432
* Database name: pbm_db
* User: postgres
* Password: postgres

### 3. Run sample queries
```bash
./scripts/run_queries.sh
```

Expected outputs:
1. List of all patients
2. List of prescriptions with patient names
3. Count of prescriptions per patient

## Notes
* Schema and seed data are for educational purposes
* Indexes are created for performance on common queries
* Comments in init-db/schema.sql explain each table and index
