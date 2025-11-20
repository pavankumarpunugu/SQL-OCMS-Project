-- Trigger to update status on payment

CREATE TRIGGER update_status_on_payment
AFTER INSERT ON payments
FOR EACH ROW
UPDATE enrollments
SET status = 'Paid'
WHERE student_id = NEW.student_id
AND course_id = NEW.course_id;
