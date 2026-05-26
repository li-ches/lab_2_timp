--ФУНКЦИИ

-- 1)
CREATE OR REPLACE FUNCTION fn_avg_incident_response_time(
    p_start_date DATE, 
    p_end_date DATE
) RETURNS NUMERIC(5,2) AS $$
BEGIN
    RETURN COALESCE(
        (SELECT AVG(closed_at - registered_at)
         FROM incident
         WHERE closed_at BETWEEN p_start_date AND p_end_date
           AND closed_at IS NOT NULL),
        0.00
    );
END;
$$ LANGUAGE plpgsql STABLE;


--проверка
SELECT fn_avg_incident_response_time('2024-01-01', '2024-12-31') AS avg_response_time;

-- 2)
CREATE OR REPLACE FUNCTION fn_count_incidents_in_period(
    p_start_date DATE, 
    p_end_date DATE
) RETURNS INTEGER AS $$
BEGIN
    RETURN (
        SELECT COUNT(*)
        FROM incident
        WHERE registered_at BETWEEN p_start_date AND p_end_date
    );
END;
$$ LANGUAGE plpgsql STABLE;

--проверка
SELECT fn_count_incidents_in_period('2024-01-01', '2024-12-31') AS total_incidents;

-- 3)
CREATE OR REPLACE FUNCTION fn_count_vulns_by_criticality(
    p_criticality_name VARCHAR
) RETURNS INTEGER AS $$
BEGIN
    RETURN (
        SELECT COUNT(*)
        FROM vulnerability v
        JOIN criticality_level cl ON v.criticality_id = cl.criticality_id
        WHERE cl.name = p_criticality_name
    );
END;
$$ LANGUAGE plpgsql STABLE;

--проверка
SELECT fn_count_vulns_by_criticality('Критический') AS critical_vulns;
SELECT fn_count_vulns_by_criticality('Высокий') AS high_vulns;

-- 4)
CREATE OR REPLACE FUNCTION fn_has_risk_info_for_incident(
    p_incident_id INTEGER
) RETURNS BOOLEAN AS $$
DECLARE
    v_has_risk BOOLEAN;
BEGIN
    SELECT EXISTS (
        SELECT 1
        FROM incident_vulnerability iv
        JOIN vulnerability_risk vr ON iv.vulnerability_id = vr.vulnerability_id
        WHERE iv.incident_id = p_incident_id
    ) INTO v_has_risk;
    
    RETURN v_has_risk;
END;
$$ LANGUAGE plpgsql STABLE;


--5
CREATE OR REPLACE FUNCTION fn_most_frequent_threat_type(
    p_start_date DATE, 
    p_end_date DATE
) RETURNS VARCHAR(100) AS $$
DECLARE
    v_threat_type VARCHAR(100);
BEGIN
    SELECT t.threat_type INTO v_threat_type
    FROM threat t
    JOIN threat_risk tr ON t.threat_id = tr.threat_id
    JOIN vulnerability_risk vr ON tr.risk_id = vr.risk_id
    JOIN incident_vulnerability iv ON vr.vulnerability_id = iv.vulnerability_id
    JOIN incident i ON iv.incident_id = i.incident_id
    WHERE i.registered_at BETWEEN p_start_date AND p_end_date
    GROUP BY t.threat_type
    ORDER BY COUNT(*) DESC
    LIMIT 1;
    
    RETURN v_threat_type;
END;
$$ LANGUAGE plpgsql STABLE;

--проверка
SELECT fn_most_frequent_threat_type('2024-01-01', '2024-12-31') AS most_frequent_threat;


--6
CREATE OR REPLACE FUNCTION fn_count_incidents_by_employee(
    p_employee_id INTEGER
) RETURNS INTEGER AS $$
BEGIN
    RETURN (
        SELECT COUNT(*)
        FROM incident
        WHERE employee_id = p_employee_id
    );
END;
$$ LANGUAGE plpgsql STABLE;

--проверка
SELECT fn_count_incidents_by_employee(1) AS incidents_handled;

--7
CREATE OR REPLACE FUNCTION fn_get_assets_with_vulnerabilities()
RETURNS TABLE(
    asset_id INTEGER,
    asset_name VARCHAR,
    asset_type VARCHAR,
    vulnerability_count BIGINT
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        ia.asset_id,
        ia.name::VARCHAR,
        ia.asset_type::VARCHAR,
        COUNT(av.vulnerability_id) AS vulnerability_count
    FROM information_asset ia
    JOIN asset_vulnerability av ON ia.asset_id = av.asset_id
    GROUP BY ia.asset_id, ia.name, ia.asset_type
    ORDER BY vulnerability_count DESC;
END;
$$ LANGUAGE plpgsql STABLE;

--проверка
SELECT * FROM fn_get_assets_with_vulnerabilities();

--8
CREATE OR REPLACE FUNCTION fn_count_open_incidents()
RETURNS INTEGER AS $$
BEGIN
    RETURN (
        SELECT COUNT(*)
        FROM incident
        WHERE closed_at IS NULL
    );
END;
$$ LANGUAGE plpgsql STABLE;

--проверка
SELECT fn_count_open_incidents() AS open_incidents;

--9
CREATE OR REPLACE FUNCTION fn_avg_vulnerabilities_per_asset()
RETURNS NUMERIC(10,2) AS $$
DECLARE
    v_avg NUMERIC(10,2);
BEGIN
    SELECT COALESCE(AVG(vuln_count), 0) INTO v_avg
    FROM (
        SELECT COUNT(*) AS vuln_count
        FROM asset_vulnerability
        GROUP BY asset_id
    ) AS asset_vulns;
    
    RETURN v_avg;
END;
$$ LANGUAGE plpgsql STABLE;

--проверка
SELECT fn_avg_vulnerabilities_per_asset() AS avg_vulns_per_asset;


--10
CREATE OR REPLACE FUNCTION fn_get_employees_for_critical_incidents()
RETURNS TABLE(
    employee_id INTEGER,
    full_name TEXT,
    emp_position VARCHAR,
    critical_incidents_count BIGINT
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        e.employee_id,
        (e.last_name || ' ' || e.first_name)::TEXT AS full_name,
        e.position::VARCHAR AS emp_position,
        COUNT(DISTINCT i.incident_id) AS critical_incidents_count
    FROM employee e
    JOIN incident i ON e.employee_id = i.employee_id
    JOIN incident_vulnerability iv ON i.incident_id = iv.incident_id
    JOIN vulnerability v ON iv.vulnerability_id = v.vulnerability_id
    JOIN criticality_level cl ON v.criticality_id = cl.criticality_id
    WHERE cl.name = 'Критический' OR cl.score >= 4
    GROUP BY e.employee_id, e.last_name, e.first_name, e.position
    ORDER BY critical_incidents_count DESC;
END;
$$ LANGUAGE plpgsql STABLE;

--проверка
SELECT * FROM fn_get_employees_for_critical_incidents();












--  Триггеры

Триггер 1

Автоматическая установка даты регистрации инцидента при добавлении новой записи.


-- Удаление старых объектов
DROP TRIGGER IF EXISTS trg_auto_registered_at ON incident;
DROP FUNCTION IF EXISTS fn_set_incident_registered_at CASCADE;

-- Функция
CREATE OR REPLACE FUNCTION fn_set_incident_registered_at()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.registered_at IS NULL THEN
        NEW.registered_at := CURRENT_DATE;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Триггер
CREATE TRIGGER trg_auto_registered_at
BEFORE INSERT ON incident
FOR EACH ROW
EXECUTE FUNCTION fn_set_incident_registered_at();

-- Проверка
INSERT INTO incident (incident_id, employee_id, name, status, description, detection_source)
VALUES (1001, 1, 'Тест триггера 1', 'Новый', 'Проверка автоустановки даты', 'SIEM')
RETURNING incident_id, name, registered_at;

DELETE FROM incident WHERE incident_id = 1001;

Триггер 2

Проверка корректности уровня критичности уязвимости при вставке или обновлении записи.


-- Удаление старых объектов
DROP TRIGGER IF EXISTS trg_validate_criticality ON vulnerability;
DROP FUNCTION IF EXISTS fn_validate_criticality CASCADE;

-- Функция
CREATE OR REPLACE FUNCTION fn_validate_criticality()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.criticality_id IS NULL OR NOT EXISTS (
        SELECT 1 FROM criticality_level WHERE criticality_id = NEW.criticality_id
    ) THEN
        RAISE EXCEPTION 'Недопустимый уровень критичности: ID % отсутствует в справочнике.', NEW.criticality_id;
    END IF;
    
    IF TG_OP = 'UPDATE' AND OLD.resolved_at IS NOT NULL THEN
        RAISE EXCEPTION 'Нельзя изменить критичность уже закрытой уязвимости (ID %).', NEW.vulnerability_id;
    END IF;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Триггер
CREATE TRIGGER trg_validate_criticality
BEFORE INSERT OR UPDATE ON vulnerability
FOR EACH ROW
EXECUTE FUNCTION fn_validate_criticality();

-- Проверка (должна вызвать ошибку)
INSERT INTO vulnerability (vulnerability_id, category_id, criticality_id, name, detected_at)
VALUES (1001, 1, 999, 'Тест', CURRENT_DATE);

DELETE FROM vulnerability WHERE vulnerability_id = 1001;

Триггер 3

Запрет добавления инцидента без указания источника возникновения.


-- Удаление старых объектов
DROP TRIGGER IF EXISTS trg_require_detection_source ON incident;
DROP FUNCTION IF EXISTS fn_check_detection_source CASCADE;

-- Функция
CREATE OR REPLACE FUNCTION fn_check_detection_source()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.detection_source IS NULL OR TRIM(NEW.detection_source) = '' THEN
        RAISE EXCEPTION 'Создание инцидента невозможно: не указан источник обнаружения.';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Триггер
CREATE TRIGGER trg_require_detection_source
BEFORE INSERT ON incident
FOR EACH ROW
EXECUTE FUNCTION fn_check_detection_source();

-- Проверка (должна вызвать ошибку)
INSERT INTO incident (incident_id, employee_id, name, status, description, detection_source)
VALUES (1002, 1, 'Тест без источника', 'Новый', 'Проверка', NULL);

DELETE FROM incident WHERE incident_id = 1002;

Триггер 4

Автоматическое изменение статуса инцидента на «устранен» после выполнения всех мероприятий по устранению.


-- Удаление старых объектов
DROP TRIGGER IF EXISTS trg_cascade_close_incident ON remediation;
DROP FUNCTION IF EXISTS fn_check_all_incident_remediations_done CASCADE;
DROP FUNCTION IF EXISTS fn_trg_cascade_close_incident CASCADE;

-- Вспомогательная функция
CREATE OR REPLACE FUNCTION fn_check_all_incident_remediations_done(
    p_incident_id INTEGER
) RETURNS BOOLEAN AS $$
DECLARE
    v_all_done BOOLEAN;
BEGIN
    SELECT NOT EXISTS (
        SELECT 1
        FROM incident_vulnerability iv
        JOIN remediation r ON iv.vulnerability_id = r.vulnerability_id
        WHERE iv.incident_id = p_incident_id
          AND r.status != 'Выполнено'
    ) INTO v_all_done;
    RETURN v_all_done;
END;
$$ LANGUAGE plpgsql STABLE;

-- Функция триггера
CREATE OR REPLACE FUNCTION fn_trg_cascade_close_incident()
RETURNS TRIGGER AS $$
DECLARE
    v_incident_record RECORD;
BEGIN
    IF NEW.status = 'Выполнено' AND OLD.status != 'Выполнено' THEN
        NEW.completed_at := CURRENT_DATE;
        
        FOR v_incident_record IN 
            SELECT incident_id 
            FROM incident_vulnerability 
            WHERE vulnerability_id = NEW.vulnerability_id
        LOOP
            IF fn_check_all_incident_remediations_done(v_incident_record.incident_id) THEN
                UPDATE incident
                SET status = 'Закрыт', closed_at = CURRENT_DATE
                WHERE incident_id = v_incident_record.incident_id AND closed_at IS NULL;
            END IF;
        END LOOP;
    END IF;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Триггер
CREATE TRIGGER trg_cascade_close_incident
BEFORE UPDATE OF status ON remediation
FOR EACH ROW
EXECUTE FUNCTION fn_trg_cascade_close_incident();

-- Проверка
SELECT incident_id, status, closed_at FROM incident WHERE incident_id = 1;
UPDATE remediation SET status = 'Выполнено' WHERE vulnerability_id = 1 AND status != 'Выполнено' LIMIT 1;
SELECT incident_id, status, closed_at FROM incident WHERE incident_id = 1;

Триггер 5

Контроль срока устранения уязвимости и фиксация превышения допустимого времени обработки.


-- Удаление старых объектов
DROP TRIGGER IF EXISTS trg_check_vuln_deadline ON vulnerability;
DROP FUNCTION IF EXISTS fn_check_vulnerability_deadline CASCADE;

-- Функция
CREATE OR REPLACE FUNCTION fn_check_vulnerability_deadline()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.deadline IS NOT NULL AND NEW.deadline < CURRENT_DATE AND NEW.resolved_at IS NULL THEN
        RAISE WARNING 'ВНИМАНИЕ: Уязвимость ID % имеет просроченный срок устранения (deadline: %)', 
                      NEW.vulnerability_id, NEW.deadline;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Триггер
CREATE TRIGGER trg_check_vuln_deadline
AFTER INSERT OR UPDATE ON vulnerability
FOR EACH ROW
EXECUTE FUNCTION fn_check_vulnerability_deadline();

-- Проверка (должна показать предупреждение)
INSERT INTO vulnerability (vulnerability_id, category_id, criticality_id, name, detected_at, deadline)
VALUES (1003, 1, 1, 'Тест просрочки', '2024-01-01', '2024-01-02');

DELETE FROM vulnerability WHERE vulnerability_id = 1003;

Триггер 6

Автоматическое назначение статуса «новый» для инцидента при его первоначальном создании.


-- Удаление старых объектов
DROP TRIGGER IF EXISTS trg_default_incident_status ON incident;
DROP FUNCTION IF EXISTS fn_set_default_incident_status CASCADE;

-- Функция
CREATE OR REPLACE FUNCTION fn_set_default_incident_status()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.status IS NULL OR TRIM(NEW.status) = '' THEN
        NEW.status := 'Новый';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Триггер
CREATE TRIGGER trg_default_incident_status
BEFORE INSERT ON incident
FOR EACH ROW
EXECUTE FUNCTION fn_set_default_incident_status();

-- Проверка
INSERT INTO incident (incident_id, employee_id, name, description, detection_source)
VALUES (1003, 1, 'Тест триггера 6', 'Проверка статуса по умолчанию', 'SIEM')
RETURNING incident_id, name, status;

DELETE FROM incident WHERE incident_id = 1003;

Триггер 7

Запрет удаления записи об уязвимости, если она связана хотя бы с одним зарегистрированным инцидентом.


-- Удаление старых объектов
DROP TRIGGER IF EXISTS trg_prevent_vuln_deletion ON vulnerability;
DROP FUNCTION IF EXISTS fn_prevent_vulnerability_deletion_if_linked CASCADE;

-- Функция
CREATE OR REPLACE FUNCTION fn_prevent_vulnerability_deletion_if_linked()
RETURNS TRIGGER AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM incident_vulnerability WHERE vulnerability_id = OLD.vulnerability_id) THEN
        RAISE EXCEPTION 'Невозможно удалить уязвимость ID %, так как она связана с зарегистрированными инцидентами.', 
                        OLD.vulnerability_id;
    END IF;
    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

-- Триггер
CREATE TRIGGER trg_prevent_vuln_deletion
BEFORE DELETE ON vulnerability
FOR EACH ROW
EXECUTE FUNCTION fn_prevent_vulnerability_deletion_if_linked();

-- Проверка (должна вызвать ошибку, так как vulnerability_id=1 связан с инцидентами)
DELETE FROM vulnerability WHERE vulnerability_id = 1;

Триггер 8

Автоматическое обновление количества связанных инцидентов у информационного актива.


-- Удаление старых объектов
DROP TRIGGER IF EXISTS trg_update_asset_incident_count ON incident_vulnerability;
DROP FUNCTION IF EXISTS fn_update_asset_incident_count CASCADE;

-- Создание таблицы для хранения количества инцидентов на актив
CREATE TABLE IF NOT EXISTS asset_incident_stats (
    asset_id INTEGER PRIMARY KEY REFERENCES information_asset(asset_id) ON DELETE CASCADE,
    incident_count INTEGER DEFAULT 0
);

-- Функция
CREATE OR REPLACE FUNCTION fn_update_asset_incident_count()
RETURNS TRIGGER AS $$
DECLARE
    v_asset_id INTEGER;
BEGIN
    IF TG_OP = 'INSERT' THEN
        FOR v_asset_id IN 
            SELECT DISTINCT asset_id FROM asset_vulnerability WHERE vulnerability_id = NEW.vulnerability_id
        LOOP
            INSERT INTO asset_incident_stats (asset_id, incident_count) 
            VALUES (v_asset_id, 1)
            ON CONFLICT (asset_id) DO UPDATE SET incident_count = asset_incident_stats.incident_count + 1;
        END LOOP;
    ELSIF TG_OP = 'DELETE' THEN
        FOR v_asset_id IN 
            SELECT DISTINCT asset_id FROM asset_vulnerability WHERE vulnerability_id = OLD.vulnerability_id
        LOOP
            UPDATE asset_incident_stats 
            SET incident_count = incident_count - 1 
            WHERE asset_id = v_asset_id;
        END LOOP;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Триггер
CREATE TRIGGER trg_update_asset_incident_count
AFTER INSERT OR DELETE ON incident_vulnerability
FOR EACH ROW
EXECUTE FUNCTION fn_update_asset_incident_count();

-- Проверка
SELECT * FROM asset_incident_stats WHERE asset_id = 1;
INSERT INTO incident_vulnerability (incident_id, vulnerability_id) VALUES (100, 1);
SELECT * FROM asset_incident_stats WHERE asset_id = 1;
DELETE FROM incident_vulnerability WHERE incident_id = 100 AND vulnerability_id = 1;
SELECT * FROM asset_incident_stats WHERE asset_id = 1;

Триггер 9

Проверка наличия ответственного сотрудника перед переводом инцидента в статус «в работе».


-- Удаление старых объектов
DROP TRIGGER IF EXISTS trg_require_employee_for_in_progress ON incident;
DROP FUNCTION IF EXISTS fn_require_employee_for_in_progress CASCADE;

-- Функция
CREATE OR REPLACE FUNCTION fn_require_employee_for_in_progress()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.status = 'В работе' AND NEW.employee_id IS NULL THEN
        RAISE EXCEPTION 'Для перевода инцидента в статус "В работе" необходимо назначить ответственного сотрудника.';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Триггер
CREATE TRIGGER trg_require_employee_for_in_progress
BEFORE UPDATE OF status ON incident
FOR EACH ROW
WHEN (NEW.status = 'В работе')
EXECUTE FUNCTION fn_require_employee_for_in_progress();

-- Проверка (должна вызвать ошибку)
INSERT INTO incident (incident_id, employee_id, name, status, detection_source)
VALUES (1004, NULL, 'Тест триггера 9', 'Новый', 'SIEM');

UPDATE incident SET status = 'В работе' WHERE incident_id = 1004;

DELETE FROM incident WHERE incident_id = 1004;

Триггер 10

Автоматическая запись даты завершения обработки инцидента при изменении статуса на «закрыт».


-- Удаление старых объектов
DROP TRIGGER IF EXISTS trg_auto_set_incident_closed_at ON incident;
DROP FUNCTION IF EXISTS fn_auto_set_incident_closed_at CASCADE;

-- Функция
CREATE OR REPLACE FUNCTION fn_auto_set_incident_closed_at()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.status = 'Закрыт' AND OLD.status != 'Закрыт' AND NEW.closed_at IS NULL THEN
        NEW.closed_at := CURRENT_DATE;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Триггер
CREATE TRIGGER trg_auto_set_incident_closed_at
BEFORE UPDATE OF status ON incident
FOR EACH ROW
WHEN (NEW.status = 'Закрыт')
EXECUTE FUNCTION fn_auto_set_incident_closed_at();

-- Проверка

-- Вставляем новый инцидент со статусом "Новый"
INSERT INTO incident (incident_id, employee_id, name, status, description, detection_source)
VALUES (2002, 1, 'Тест триггера 10', 'Новый', 'Проверка автоустановки даты закрытия', 'SIEM')
RETURNING incident_id, name, status, registered_at, closed_at;

-- Переводим инцидент в статус "Закрыт"
UPDATE incident 
SET status = 'Закрыт' 
WHERE incident_id = 2002
RETURNING incident_id, status, closed_at;


-- SQL запросы

--1
SELECT 
    v.vulnerability_id,
    v.name,
    v.description,
    cl.name AS criticality_level,
    cl.score
FROM vulnerability v
JOIN criticality_level cl ON v.criticality_id = cl.criticality_id
WHERE cl.name = 'Высокий';

-- 2)
SELECT 
    asset_id,
    name,
    asset_type,
    ip_address,
    location,
    business_criticality
FROM information_asset
WHERE asset_type = 'Сервер';

-- 3)
SELECT 
    e.employee_id,
    e.last_name || ' ' || e.first_name || ' ' || COALESCE(e.middle_name, '') AS full_name,
    e.position,
    e.email
FROM employee e
JOIN department d ON e.department_id = d.department_id
WHERE d.name = 'Отдел информационной безопасности';

-- 4)
SELECT 
    incident_id,
    name,
    status,
    registered_at,
    description,
    detection_source
FROM incident
WHERE closed_at IS NULL;

-- 5)
SELECT 
    remediation_id,
    name,
    description,
    started_at,
    completed_at,
    status
FROM remediation
WHERE completed_at > '2024-03-01'
  AND completed_at IS NOT NULL
ORDER BY completed_at DESC;

-- 6)
SELECT 
    v.vulnerability_id,
    v.name,
    v.description,
    av.linked_at,
    av.note
FROM vulnerability v
JOIN asset_vulnerability av ON v.vulnerability_id = av.vulnerability_id
JOIN information_asset ia ON av.asset_id = ia.asset_id
WHERE ia.name = 'Основной веб-сервер (nginx)'; -- или ia.asset_id = 1

-- 7)
SELECT DISTINCT
    t.threat_id,
    t.name,
    t.threat_type,
    r.total_score,
    r.description AS risk_description
FROM threat t
JOIN threat_risk tr ON t.threat_id = tr.threat_id
JOIN risk r ON tr.risk_id = r.risk_id
WHERE r.total_score > 2.5;

-- 8)
SELECT 
    i.incident_id,
    i.name,
    i.status,
    i.registered_at,
    e.last_name || ' ' || e.first_name AS responder
FROM incident i
JOIN employee e ON i.employee_id = e.employee_id
WHERE e.employee_id = 1; -- Пример: ID Евгения Касперского

-- 9)
SELECT 
    asset_id,
    name,
    asset_type,
    commissioned_at,
    location
FROM information_asset
WHERE commissioned_at > '2022-01-01'
ORDER BY commissioned_at ASC;

-- 10)
SELECT 
    v.vulnerability_id,
    v.name,
    v.description,
    v.detected_at
FROM vulnerability v
WHERE NOT EXISTS (
    SELECT 1 
    FROM remediation r 
    WHERE r.vulnerability_id = v.vulnerability_id 
    AND r.employee_id IS NOT NULL
); 


--11)
SELECT 
    v.vulnerability_id,
    v.name,
    v.description,
    cl.name AS criticality_level,
    cl.score
FROM vulnerability v
JOIN criticality_level cl 
    ON v.criticality_id = cl.criticality_id
WHERE cl.score > (
    SELECT AVG(cl2.score)
    FROM vulnerability v2
    JOIN criticality_level cl2 
        ON v2.criticality_id = cl2.criticality_id
);

-- 12)
SELECT 
    e.employee_id,
    e.last_name || ' ' || e.first_name || ' ' || COALESCE(e.middle_name, '') AS full_name,
    COUNT(i.incident_id) AS incident_count
FROM employee e
JOIN incident i 
    ON e.employee_id = i.employee_id
GROUP BY 
    e.employee_id,
    e.last_name,
    e.first_name,
    e.middle_name
HAVING COUNT(i.incident_id) > (
    SELECT AVG(employee_incidents)
    FROM (
        SELECT COUNT(*) AS employee_incidents
        FROM incident
        WHERE employee_id IS NOT NULL
        GROUP BY employee_id
    ) sub
);

-- 13)
SELECT 
    ia.asset_id,
    ia.name,
    ia.asset_type,
    COUNT(DISTINCT iv.incident_id) AS incident_count
FROM information_asset ia
JOIN asset_vulnerability av 
    ON ia.asset_id = av.asset_id
JOIN incident_vulnerability iv 
    ON av.vulnerability_id = iv.vulnerability_id
GROUP BY 
    ia.asset_id,
    ia.name,
    ia.asset_type
HAVING COUNT(DISTINCT iv.incident_id) > (
    SELECT AVG(asset_incidents)
    FROM (
        SELECT COUNT(DISTINCT iv2.incident_id) AS asset_incidents
        FROM information_asset ia2
        JOIN asset_vulnerability av2 
            ON ia2.asset_id = av2.asset_id
        JOIN incident_vulnerability iv2 
            ON av2.vulnerability_id = iv2.vulnerability_id
        GROUP BY ia2.asset_id
    ) sub
);

-- 14)
SELECT 
    threat_type,
    COUNT(*) AS threat_count
FROM threat
GROUP BY threat_type
HAVING COUNT(*) > (
    SELECT AVG(type_count)
    FROM (
        SELECT COUNT(*) AS type_count
        FROM threat
        GROUP BY threat_type
    ) sub
);

-- 15)
SELECT DISTINCT
    i.incident_id,
    i.name,
    i.status,
    i.registered_at
FROM incident i
JOIN incident_vulnerability iv 
    ON i.incident_id = iv.incident_id
JOIN vulnerability v 
    ON iv.vulnerability_id = v.vulnerability_id
JOIN criticality_level cl 
    ON v.criticality_id = cl.criticality_id
WHERE cl.score = (
    SELECT MAX(cl2.score)
    FROM criticality_level cl2
);

-- 16)
SELECT 
    e.employee_id,
    e.last_name || ' ' || e.first_name AS full_name,
    COUNT(r.remediation_id) AS remediation_count
FROM employee e
JOIN remediation r 
    ON e.employee_id = r.employee_id
GROUP BY 
    e.employee_id,
    e.last_name,
    e.first_name
HAVING COUNT(r.remediation_id) > ANY (
    SELECT COUNT(r2.remediation_id)
    FROM employee e2
    JOIN remediation r2 
        ON e2.employee_id = r2.employee_id
    JOIN department d 
        ON e2.department_id = d.department_id
    WHERE d.name = 'Backend-разработка'
    GROUP BY e2.employee_id
);

-- 17)
SELECT DISTINCT
    v.vulnerability_id,
    v.name,
    v.description
FROM vulnerability v
JOIN asset_vulnerability av 
    ON v.vulnerability_id = av.vulnerability_id
WHERE av.asset_id IN (
    SELECT DISTINCT av2.asset_id
    FROM asset_vulnerability av2
    JOIN incident_vulnerability iv 
        ON av2.vulnerability_id = iv.vulnerability_id
    JOIN incident i 
        ON iv.incident_id = i.incident_id
    WHERE LOWER(i.status) = 'в работе'
);

-- 18)
SELECT 
    ia.asset_id,
    ia.name,
    ia.asset_type,
    COUNT(av.vulnerability_id) AS vulnerability_count
FROM information_asset ia
JOIN asset_vulnerability av 
    ON ia.asset_id = av.asset_id
GROUP BY 
    ia.asset_id,
    ia.name,
    ia.asset_type
HAVING COUNT(av.vulnerability_id) > (
    SELECT AVG(vuln_count)
    FROM (
        SELECT COUNT(*) AS vuln_count
        FROM asset_vulnerability
        GROUP BY asset_id
    ) sub
);

-- 19)
SELECT 
    incident_id,
    name,
    status,
    registered_at
FROM incident
WHERE registered_at > (
    SELECT TO_TIMESTAMP(
        AVG(EXTRACT(EPOCH FROM registered_at::timestamp))
    )::date
    FROM incident
    WHERE registered_at 
        BETWEEN '2024-01-01' AND '2024-04-30'
)
AND registered_at 
    BETWEEN '2024-01-01' AND '2024-04-30';

--20)
SELECT DISTINCT
    e.employee_id,
    e.last_name || ' ' || e.first_name AS full_name,
    e.position
FROM employee e
JOIN incident i 
    ON e.employee_id = i.employee_id
JOIN incident_vulnerability iv 
    ON i.incident_id = iv.incident_id
JOIN vulnerability_risk vr 
    ON iv.vulnerability_id = vr.vulnerability_id
JOIN threat_risk tr 
    ON vr.risk_id = tr.risk_id
WHERE tr.threat_id IN (
    SELECT tr2.threat_id
    FROM threat_risk tr2
    GROUP BY tr2.threat_id
    HAVING COUNT(*) = (
        SELECT MAX(threat_count)
        FROM (
            SELECT COUNT(*) AS threat_count
            FROM threat_risk
            GROUP BY threat_id
        ) sub
    )
);

--21
SELECT 
    v.vulnerability_id,
    v.name,
    v.description,
    cl.name AS criticality_level,
    cl.score
FROM vulnerability v
JOIN criticality_level cl ON v.criticality_id = cl.criticality_id
WHERE cl.score > (
    SELECT AVG(cl2.score)
    FROM vulnerability v2
    JOIN criticality_level cl2 ON v2.criticality_id = cl2.criticality_id
);

--22
SELECT 
    e.employee_id,
    e.last_name || ' ' || e.first_name || ' ' || COALESCE(e.middle_name, '') AS full_name,
    e.position,
    COUNT(i.incident_id) AS incident_count
FROM employee e
JOIN incident i ON e.employee_id = i.employee_id
GROUP BY e.employee_id, e.last_name, e.first_name, e.middle_name, e.position
HAVING COUNT(i.incident_id) > (
    SELECT AVG(employee_incidents)
    FROM (
        SELECT COUNT(*) AS employee_incidents
        FROM incident
        WHERE employee_id IS NOT NULL
        GROUP BY employee_id
    ) sub
);

--23
SELECT 
    ia.asset_id,
    ia.name,
    ia.asset_type,
    COUNT(DISTINCT i.incident_id) AS incident_count
FROM information_asset ia
JOIN asset_vulnerability av ON ia.asset_id = av.asset_id
JOIN incident_vulnerability iv ON av.vulnerability_id = iv.vulnerability_id
JOIN incident i ON iv.incident_id = i.incident_id
GROUP BY ia.asset_id, ia.name, ia.asset_type
HAVING COUNT(DISTINCT i.incident_id) = (
    SELECT MAX(incident_count)
    FROM (
        SELECT COUNT(DISTINCT i2.incident_id) AS incident_count
        FROM information_asset ia2
        JOIN asset_vulnerability av2 ON ia2.asset_id = av2.asset_id
        JOIN incident_vulnerability iv2 ON av2.vulnerability_id = iv2.vulnerability_id
        JOIN incident i2 ON iv2.incident_id = i2.incident_id
        GROUP BY ia2.asset_id
    ) sub
);

--24
SELECT 
    threat_type,
    COUNT(*) AS threat_count
FROM threat
GROUP BY threat_type
HAVING COUNT(*) > (
    SELECT AVG(type_count)
    FROM (
        SELECT COUNT(*) AS type_count
        FROM threat
        GROUP BY threat_type
    ) sub
);

--25
SELECT DISTINCT
    i.incident_id,
    i.name,
    i.status,
    i.registered_at,
    i.detection_source
FROM incident i
JOIN incident_vulnerability iv ON i.incident_id = iv.incident_id
JOIN vulnerability v ON iv.vulnerability_id = v.vulnerability_id
WHERE v.criticality_id = (
    SELECT criticality_id 
    FROM criticality_level 
    ORDER BY score DESC 
    LIMIT 1
);

--26
SELECT 
    e.employee_id,
    e.last_name || ' ' || e.first_name AS full_name,
    e.position,
    COUNT(r.remediation_id) AS remediation_count
FROM employee e
JOIN remediation r ON e.employee_id = r.employee_id
GROUP BY e.employee_id, e.last_name, e.first_name, e.position
HAVING COUNT(r.remediation_id) > (
    SELECT AVG(remediation_count)
    FROM (
        SELECT COUNT(*) AS remediation_count
        FROM remediation
        WHERE employee_id IS NOT NULL
        GROUP BY employee_id
    ) sub
);

--27
SELECT 
    ia.asset_id,
    ia.name,
    ia.asset_type,
    ia.business_criticality,
    COUNT(av.vulnerability_id) AS vulnerability_count
FROM information_asset ia
JOIN asset_vulnerability av ON ia.asset_id = av.asset_id
GROUP BY ia.asset_id, ia.name, ia.asset_type, ia.business_criticality
HAVING COUNT(av.vulnerability_id) > (
    SELECT AVG(vuln_count)
    FROM (
        SELECT COUNT(*) AS vuln_count
        FROM asset_vulnerability
        GROUP BY asset_id
    ) sub
);

--28
SELECT DISTINCT
    t.threat_id,
    t.name,
    t.threat_type,
    t.description
FROM threat t
JOIN threat_risk tr ON t.threat_id = tr.threat_id
JOIN vulnerability_risk vr ON tr.risk_id = vr.risk_id
JOIN incident_vulnerability iv ON vr.vulnerability_id = iv.vulnerability_id
JOIN incident i ON iv.incident_id = i.incident_id
WHERE i.registered_at > (
    SELECT (MIN(registered_at) + (MAX(registered_at) - MIN(registered_at)) / 2)
    FROM incident
    WHERE registered_at BETWEEN '2024-01-01' AND '2024-12-31'
);

--29
SELECT DISTINCT
    e.employee_id,
    e.last_name || ' ' || e.first_name AS full_name,
    e.position,
    e.department_id
FROM employee e
JOIN incident i ON e.employee_id = i.employee_id
JOIN incident_vulnerability iv ON i.incident_id = iv.incident_id
WHERE iv.vulnerability_id IN (
    SELECT vulnerability_id
    FROM incident_vulnerability
    GROUP BY vulnerability_id
    HAVING COUNT(*) = (
        SELECT MAX(vuln_count)
        FROM (
            SELECT COUNT(*) AS vuln_count
            FROM incident_vulnerability
            GROUP BY vulnerability_id
        ) sub
    )
);