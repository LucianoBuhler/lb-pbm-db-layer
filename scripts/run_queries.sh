#!/bin/bash
# ============================================
# Run sample queries against PBM database
# ============================================

export PGPASSWORD=postgres

echo "1. List all patients:"
psql -U postgres -h localhost -d pbm_db -c "SELECT * FROM patients;"

echo "2. List all prescriptions (with patient info):"
psql -U postgres -h localhost -d pbm_db -c "
SELECT p.full_name, pr.drug_name, pr.dosage, pr.filled
FROM prescriptions pr
JOIN patients p ON pr.patient_id = p.id;
"

echo "3. Count prescriptions per patient:"
psql -U postgres -h localhost -d pbm_db -c "
SELECT p.full_name, COUNT(pr.id) AS total_prescriptions
FROM patients p
LEFT JOIN prescriptions pr ON p.id = pr.patient_id
GROUP BY p.id
ORDER BY total_prescriptions DESC;
"
