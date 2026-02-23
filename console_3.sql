SELECT s.resource_type AS type,
       s.request_mode AS mode,
       s.request_status AS status,
       s.request_session_id AS session_id
FROM sys.dm_tran_locks s
WHERE s.request_type = 'LOCK'
  AND s.request_session_id IN (83, 84) -- ВПИШИТЕ ВАШИ НОМЕРА СЕССИЙ СЮДА
ORDER BY session_id, type;