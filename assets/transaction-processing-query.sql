SELECT
  transaction_date,
  transaction_number,
  contract_number,
  underwriting_year,
  transaction_code,
  transaction_label,
  CASE
    WHEN message_id IS NOT NULL THEN 'Electronic Processing'
    WHEN update_user IN ('AUTO', 'BATCH') THEN 'Batch'
    ELSE 'Manual'
  END AS transaction_origin,
  contract_type,
  message_status,
  business_activity,
  subsidiary_name,
  original_currency_amount,
  original_currency
FROM accounting_transactions acc
LEFT JOIN contract_data ctr
  ON acc.contract_id = ctr.contract_id
LEFT JOIN message_data msg
  ON acc.message_id = msg.message_id
WHERE transaction_date >= DATE('2024-01-01');