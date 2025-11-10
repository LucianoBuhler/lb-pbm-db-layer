-- ============================================
-- Seed data for PBM database
-- ============================================

INSERT INTO patients (full_name, birth_date, insurance_id)
VALUES 
('Alice Johnson', '1980-05-12', 'INS-1001'),
('Bob Smith', '1975-09-20', 'INS-1002'),
('Carol White', '1990-01-15', 'INS-1003');

INSERT INTO prescriptions (patient_id, drug_name, dosage, filled)
VALUES
(1, 'Atorvastatin', '10mg', TRUE),
(1, 'Metformin', '500mg', FALSE),
(2, 'Lisinopril', '20mg', TRUE),
(3, 'Omeprazole', '20mg', FALSE);
