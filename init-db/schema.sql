-- ============================================
-- Schema for PBM Database
-- Author: Luciano Bühler
-- Description: Basic schema for patients, prescriptions and orders
-- ============================================

-- Drop tables if exist (for development)
DROP TABLE IF EXISTS prescriptions;
DROP TABLE IF EXISTS patients;

-- Patients table
CREATE TABLE patients (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE NOT NULL,
    insurance_id VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Prescriptions table
CREATE TABLE prescriptions (
    id SERIAL PRIMARY KEY,
    patient_id INT NOT NULL REFERENCES patients(id),
    drug_name VARCHAR(100) NOT NULL,
    dosage VARCHAR(50),
    filled BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT NOW()
);

-- ============================================
-- Indexes for performance
-- ============================================

CREATE INDEX idx_prescriptions_drug_name ON prescriptions(drug_name);
CREATE INDEX idx_patients_insurance_id ON patients(insurance_id);
