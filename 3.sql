
CREATE OR REPLACE FUNCTION adjust_salary(p_emp_id INT, OUT p_new_salary NUMERIC)
RETURNS NUMERIC AS $$
DECLARE
    current_salary NUMERIC;
    job_lvl INT;
BEGIN
    SELECT salary, job_level INTO current_salary, job_lvl
    FROM employees
    WHERE emp_id = p_emp_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Không tìm thấy nhân viên với ID %', p_emp_id;
    END IF;

    IF job_lvl = 1 THEN
        p_new_salary := current_salary * 1.05;
    ELSIF job_lvl = 2 THEN
        p_new_salary := current_salary * 1.10; 
    ELSIF job_lvl = 3 THEN
        p_new_salary := current_salary * 1.15; 
    ELSE
        RAISE EXCEPTION 'job_level không hợp lệ';
    END IF;

    UPDATE employees
    SET salary = p_new_salary
    WHERE emp_id = p_emp_id;
END;
$$ LANGUAGE plpgsql;

CALL adjust_salary(3, p_new_salary);
SELECT p_new_salary;
