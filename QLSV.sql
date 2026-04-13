CREATE TABLE INSTRUCTOR (
  InstructorID  NUMBER(8)    CONSTRAINT instructor_id_pk PRIMARY KEY,
  Salutation    VARCHAR2(5),
  FirstName     VARCHAR2(25),
  LastName      VARCHAR2(25),
  Address       VARCHAR2(50),
  Phone         VARCHAR2(15),
  CreatedBy     VARCHAR2(30) NOT NULL,
  CreatedDate   DATE         NOT NULL,
  ModifiedBy    VARCHAR2(30) NOT NULL,
  ModifiedDate  DATE         NOT NULL
);

CREATE TABLE COURSE (
  CourseNo      NUMBER(8)    CONSTRAINT course_no_pk PRIMARY KEY,
  Description   VARCHAR2(50),
  Cost          NUMBER(9,2),
  Prerequisite  NUMBER(8),
  CreatedBy     VARCHAR2(30) NOT NULL,
  CreatedDate   DATE         NOT NULL,
  ModifiedBy    VARCHAR2(30) NOT NULL,
  ModifiedDate  DATE         NOT NULL
);

CREATE TABLE CLASS (
  ClassID       NUMBER(8)    CONSTRAINT class_id_pk PRIMARY KEY,
  CourseNo      NUMBER(8)    NOT NULL REFERENCES COURSE(CourseNo),
  ClassNo       NUMBER(3)    NOT NULL,
  StartDateTime DATE,
  Location      VARCHAR2(50),
  InstructorID  NUMBER(8)    NOT NULL REFERENCES INSTRUCTOR(InstructorID),
  Capacity      NUMBER(3),
  CreatedBy     VARCHAR2(30) NOT NULL,
  CreatedDate   DATE         NOT NULL,
  ModifiedBy    VARCHAR2(30) NOT NULL,
  ModifiedDate  DATE         NOT NULL
);

CREATE TABLE STUDENT (
  StudentID        NUMBER(8)    CONSTRAINT student_id_pk PRIMARY KEY,
  Salutation       VARCHAR2(5),
  FirstName        VARCHAR2(25),
  LastName         VARCHAR2(25) NOT NULL,
  Address          VARCHAR2(50),
  Phone            VARCHAR2(15),
  Employer         VARCHAR2(50),
  RegistrationDate DATE         NOT NULL,
  CreatedBy        VARCHAR2(30) NOT NULL,
  CreatedDate      DATE         NOT NULL,
  ModifiedBy       VARCHAR2(30) NOT NULL,
  ModifiedDate     DATE         NOT NULL
);

CREATE TABLE ENROLLMENT (
  StudentID        NUMBER(8)    NOT NULL REFERENCES STUDENT(StudentID),
  ClassID          NUMBER(8)    NOT NULL REFERENCES CLASS(ClassID),
  EnrollDate       DATE         NOT NULL,
  FinalGrade       NUMBER(3),
  RegistrationDate DATE         NOT NULL,
  CreatedBy        VARCHAR2(30) NOT NULL,
  CreatedDate      DATE         NOT NULL,
  ModifiedBy       VARCHAR2(30) NOT NULL,
  ModifiedDate     DATE         NOT NULL,
  CONSTRAINT enrollment_pk PRIMARY KEY (StudentID, ClassID)
);

CREATE TABLE GRADE (
  StudentID    NUMBER(8)    NOT NULL REFERENCES STUDENT(StudentID),
  ClassID      NUMBER(8)    NOT NULL REFERENCES CLASS(ClassID),
  Grade        NUMBER(3)    NOT NULL,
  Comments     VARCHAR2(2000),
  CreatedBy    VARCHAR2(30) NOT NULL,
  CreatedDate  DATE         NOT NULL,
  ModifiedBy   VARCHAR2(30) NOT NULL,
  ModifiedDate DATE         NOT NULL,
  CONSTRAINT grade_pk PRIMARY KEY (StudentID, ClassID)
);

-- insert dữ liệu
-- INSTRUCTOR
INSERT INTO INSTRUCTOR VALUES (1,'Ong','Nguyen Van','An','123 Le Loi','090-1111','ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO INSTRUCTOR VALUES (2,'Ba','Tran Thi','Binh','456 Nguyen Hue','090-2222','ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO INSTRUCTOR VALUES (3,'Ong','Le Van','Cuong','789 Hai Ba Trung','090-3333','ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO INSTRUCTOR VALUES (4,'Ba','Pham Thi','Dung','321 Dong Khoi','090-4444','ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO INSTRUCTOR VALUES (5,'Ong','Hoang Van','Em','654 Nam Ky Khoi Nghia','090-5555','ADMIN',SYSDATE,'ADMIN',SYSDATE);
COMMIT;

-- COURSE
INSERT INTO COURSE VALUES (10,'Tong Quan He Thong',1200,NULL,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO COURSE VALUES (20,'Nhap Mon May Tinh',1500,NULL,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO COURSE VALUES (30,'Lap Trinh Java',2000,20,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO COURSE VALUES (40,'Thiet Ke Co So Du Lieu',1800,10,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO COURSE VALUES (50,'Phat Trien Web',2200,20,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
COMMIT;

-- CLASS
INSERT INTO CLASS VALUES (1,10,1,TO_DATE('01/01/2024','DD/MM/YYYY'),'Phong A',1,30,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO CLASS VALUES (2,10,2,TO_DATE('01/02/2024','DD/MM/YYYY'),'Phong B',2,25,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO CLASS VALUES (3,20,1,TO_DATE('15/01/2024','DD/MM/YYYY'),'Phong C',1,30,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO CLASS VALUES (4,20,2,TO_DATE('15/02/2024','DD/MM/YYYY'),'Phong D',3,25,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO CLASS VALUES (5,30,1,TO_DATE('01/03/2024','DD/MM/YYYY'),'Phong A',2,20,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO CLASS VALUES (6,40,1,TO_DATE('15/03/2024','DD/MM/YYYY'),'Phong B',4,25,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO CLASS VALUES (7,50,1,TO_DATE('01/04/2024','DD/MM/YYYY'),'Phong C',5,20,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO CLASS VALUES (8,50,2,TO_DATE('01/05/2024','DD/MM/YYYY'),'Phong D',3,20,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
COMMIT;

-- STUDENT
INSERT INTO STUDENT VALUES (1,'Anh','Tuan','Nguyen','111 Le Loi','090-0001','Cong Ty A',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (2,'Chi','Lan','Tran','222 Nguyen Hue','090-0002','Cong Ty B',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (3,'Anh','Minh','Le','333 Hai Ba Trung','090-0003','Cong Ty C',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (4,'Chi','Hoa','Pham','444 Dong Khoi','090-0004','Cong Ty D',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (5,'Anh','Hung','Hoang','555 Nam Ky','090-0005','Cong Ty E',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (6,'Chi','Mai','Vu','666 Tran Hung Dao','090-0006','Cong Ty F',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (7,'Anh','Khoa','Do','777 Ly Thuong Kiet','090-0007','Cong Ty G',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (8,'Chi','Thu','Bui','888 Pasteur','090-0008','Cong Ty H',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (9,'Anh','Long','Ngo','999 Dien Bien Phu','090-0009','Cong Ty I',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (10,'Chi','Nga','Dinh','000 Vo Thi Sau','090-0010','Cong Ty J',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (11,'Anh','An','Nguyen11','111 A','090-0011','Cty A',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (12,'Chi','Binh','Tran12','112 B','090-0012','Cty B',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (13,'Anh','Cuong','Le13','113 C','090-0013','Cty C',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (14,'Chi','Dung','Pham14','114 D','090-0014','Cty D',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (15,'Anh','Em','Hoang15','115 E','090-0015','Cty E',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (16,'Chi','Phuong','Vu16','116 F','090-0016','Cty F',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (17,'Anh','Quan','Do17','117 G','090-0017','Cty G',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (18,'Chi','Hien','Bui18','118 H','090-0018','Cty H',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (19,'Anh','Duc','Ngo19','119 I','090-0019','Cty I',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
INSERT INTO STUDENT VALUES (20,'Chi','Linh','Dinh20','120 J','090-0020','Cty J',SYSDATE,'ADMIN',SYSDATE,'ADMIN',SYSDATE);
COMMIT;

-- ENROLLMENT
INSERT INTO ENROLLMENT VALUES (1, 3, SYSDATE, 85, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (2, 3, SYSDATE, 90, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (3, 3, SYSDATE, 78, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (4, 3, SYSDATE, 92, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (5, 3, SYSDATE, 70, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (6, 3, SYSDATE, 88, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (7, 3, SYSDATE, 75, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (8, 3, SYSDATE, 80, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (9, 3, SYSDATE, 65, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (10,3, SYSDATE, 72, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (11,4, SYSDATE, 85, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (12,4, SYSDATE, 90, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (13,4, SYSDATE, 78, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (14,4, SYSDATE, 92, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (15,4, SYSDATE, 70, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (16,4, SYSDATE, 88, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (17,4, SYSDATE, 75, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (18,4, SYSDATE, 80, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (19,4, SYSDATE, 65, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (20,4, SYSDATE, 72, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
COMMIT;

-- GRADE
INSERT INTO GRADE VALUES (1, 3, 85, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (2, 3, 90, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (3, 3, 78, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (4, 3, 92, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (5, 3, 70, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (6, 3, 88, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (7, 3, 75, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (8, 3, 80, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (9, 3, 65, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (10,3, 72, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (11,4, 85, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (12,4, 90, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (13,4, 78, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (14,4, 92, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (15,4, 70, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (16,4, 88, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (17,4, 75, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (18,4, 80, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (19,4, 65, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO GRADE VALUES (20,4, 72, NULL, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
COMMIT;

-- câu 1
CREATE TABLE Cau1 (
  ID   NUMBER,
  NAME VARCHAR2(20)
);
-- câu 2
CREATE SEQUENCE Cau1Seq
  START WITH 1
  INCREMENT BY 5;
SET SERVEROUTPUT ON;
-- c-j
DECLARE
  v_name VARCHAR2(50);
  v_id   NUMBER;
BEGIN
  -- [d] Them sinh vien dang ki nhieu mon nhat
  SELECT firstname || ' ' || lastname
  INTO v_name
  FROM student
  WHERE studentid = (
    SELECT studentid FROM enrollment
    GROUP BY studentid
    HAVING COUNT(*) = (SELECT MAX(COUNT(*)) FROM enrollment GROUP BY studentid)
    FETCH FIRST 1 ROWS ONLY
  );
  INSERT INTO Cau1 (ID, NAME) VALUES (Cau1Seq.NEXTVAL, v_name);
  SAVEPOINT sp_a;

  -- [e] Them sinh vien dang ki it mon nhat
  SELECT firstname || ' ' || lastname
  INTO v_name
  FROM student
  WHERE studentid = (
    SELECT studentid FROM enrollment
    GROUP BY studentid
    HAVING COUNT(*) = (SELECT MIN(COUNT(*)) FROM enrollment GROUP BY studentid)
    FETCH FIRST 1 ROWS ONLY
  );
  INSERT INTO Cau1 (ID, NAME) VALUES (Cau1Seq.NEXTVAL, v_name);
  SAVEPOINT sp_b;

  -- [f] Them giao vien day nhieu lop nhat
  SELECT i.firstname || ' ' || i.lastname
  INTO v_name
  FROM instructor i
  WHERE i.instructorid = (
    SELECT instructorid FROM class
    GROUP BY instructorid
    HAVING COUNT(*) = (SELECT MAX(COUNT(*)) FROM class GROUP BY instructorid)
    FETCH FIRST 1 ROWS ONLY
  );
  INSERT INTO Cau1 (ID, NAME) VALUES (Cau1Seq.NEXTVAL, v_name);
  SAVEPOINT sp_c;

  -- [g] SELECT INTO: lay ID cua giao vien vua them vao bien v_id
  SELECT ID INTO v_id FROM Cau1 WHERE NAME = v_name;
  DBMS_OUTPUT.PUT_LINE('ID giao vien nhieu lop: ' || v_id);

  -- [h] Rollback giao vien nhieu lop (ve Savepoint B)
  ROLLBACK TO sp_b;

  -- [i] Them giao vien it lop nhat, dung v_id da luu
  SELECT i.firstname || ' ' || i.lastname
  INTO v_name
  FROM instructor i
  WHERE i.instructorid = (
    SELECT instructorid FROM class
    GROUP BY instructorid
    HAVING COUNT(*) = (SELECT MIN(COUNT(*)) FROM class GROUP BY instructorid)
    FETCH FIRST 1 ROWS ONLY
  );
  INSERT INTO Cau1 (ID, NAME) VALUES (v_id, v_name);

  -- [j] Them lai giao vien nhieu lop, dung sequence
  SELECT i.firstname || ' ' || i.lastname
  INTO v_name
  FROM instructor i
  WHERE i.instructorid = (
    SELECT instructorid FROM class
    GROUP BY instructorid
    HAVING COUNT(*) = (SELECT MAX(COUNT(*)) FROM class GROUP BY instructorid)
    FETCH FIRST 1 ROWS ONLY
  );
  INSERT INTO Cau1 (ID, NAME) VALUES (Cau1Seq.NEXTVAL, v_name);

  COMMIT;
  DBMS_OUTPUT.PUT_LINE('Hoan tat! Kiem tra: SELECT * FROM Cau1;');

EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('Loi: Khong tim thay du lieu!');
    ROLLBACK;
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Loi: ' || SQLERRM);
    ROLLBACK;
END;
/
-- bài 1 câu 2
SET SERVEROUTPUT ON;

DECLARE
  v_sid    NUMBER := &ma_sinh_vien;
  v_fname  VARCHAR2(25) := '&ho_sinh_vien';
  v_lname  VARCHAR2(25) := '&ten_sinh_vien';
  v_addr   VARCHAR2(50) := '&dia_chi';
  v_found  VARCHAR2(50);
  v_classes NUMBER;
BEGIN
  SELECT firstname || ' ' || lastname
  INTO v_found
  FROM student
  WHERE studentid = v_sid;

  SELECT COUNT(*) INTO v_classes
  FROM enrollment
  WHERE studentid = v_sid;

  DBMS_OUTPUT.PUT_LINE('Ho ten: ' || v_found);
  DBMS_OUTPUT.PUT_LINE('So lop dang hoc: ' || v_classes);

EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('Sinh vien chua ton tai. Dang them moi...');
    INSERT INTO student (studentid, firstname, lastname, address,
      registrationdate, createdby, createddate, modifiedby, modifieddate)
    VALUES (v_sid, v_fname, v_lname, v_addr,
      SYSDATE, USER, SYSDATE, USER, SYSDATE);
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Da them sinh vien moi: ' || v_fname || ' ' || v_lname);
END;
/
-- Bài 2
SET SERVEROUTPUT ON;

DECLARE
  v_instructor_id NUMBER := &ma_giao_vien;
  v_so_lop        NUMBER;
BEGIN
  SELECT COUNT(*)
  INTO v_so_lop
  FROM class
  WHERE instructorid = v_instructor_id;

  IF v_so_lop >= 5 THEN
    DBMS_OUTPUT.PUT_LINE('Giao vien nay nen nghi ngoi!');
  ELSE
    DBMS_OUTPUT.PUT_LINE('So lop giao vien dang day: ' || v_so_lop);
  END IF;

EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('Khong tim thay giao vien co ma: ' || v_instructor_id);
END;
/

-- Bài 2.2
SET SERVEROUTPUT ON;

DECLARE
  v_sid    NUMBER := &ma_sinh_vien;
  v_cid    NUMBER := &ma_lop;
  v_score  NUMBER;
  v_grade  VARCHAR2(2);
  v_check  NUMBER;
BEGIN
  -- Kiem tra sinh vien ton tai
  SELECT COUNT(*) INTO v_check
  FROM student WHERE studentid = v_sid;

  IF v_check = 0 THEN
    DBMS_OUTPUT.PUT_LINE('Loi: Ma sinh vien ' || v_sid || ' khong ton tai!');
    RETURN;
  END IF;

  -- Kiem tra lop ton tai
  SELECT COUNT(*) INTO v_check
  FROM class WHERE classid = v_cid;

  IF v_check = 0 THEN
    DBMS_OUTPUT.PUT_LINE('Loi: Ma lop ' || v_cid || ' khong ton tai!');
    RETURN;
  END IF;

  -- Lay diem
  SELECT finalgrade INTO v_score
  FROM enrollment
  WHERE studentid = v_sid AND classid = v_cid;

  -- Quy doi diem chu bang CASE
  CASE
    WHEN v_score >= 90 THEN v_grade := 'A';
    WHEN v_score >= 80 THEN v_grade := 'B';
    WHEN v_score >= 70 THEN v_grade := 'C';
    WHEN v_score >= 50 THEN v_grade := 'D';
    ELSE v_grade := 'F';
  END CASE;

  DBMS_OUTPUT.PUT_LINE('Diem so: ' || v_score || ' -> Diem chu: ' || v_grade);

EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('Sinh vien chua dang ky lop nay hoac chua co diem!');
END;
/
-- câu 3
SET SERVEROUTPUT ON;

DECLARE
  -- Cursor 1: Duyet tung mon hoc
  CURSOR cur_course IS
    SELECT courseno, description
    FROM course
    ORDER BY courseno;

  -- Cursor 2: Lay lop hoc cua mot mon (co doi so)
  CURSOR cur_class (p_courseno NUMBER) IS
    SELECT c.classno,
           COUNT(e.studentid) AS so_sv
    FROM class c
    LEFT JOIN enrollment e ON c.classid = e.classid
    WHERE c.courseno = p_courseno
    GROUP BY c.classno
    ORDER BY c.classno;

  v_courseno course.courseno%TYPE;
  v_desc     course.description%TYPE;
  v_classno  class.classno%TYPE;
  v_count    NUMBER;

BEGIN
  -- Duyet cursor ngoai: tung mon hoc
  OPEN cur_course;
  LOOP
    FETCH cur_course INTO v_courseno, v_desc;
    EXIT WHEN cur_course%NOTFOUND;

    -- In ten mon hoc
    DBMS_OUTPUT.PUT_LINE(v_courseno || ' ' || v_desc);

    -- Mo cursor trong voi doi so la ma mon hoc hien tai
    OPEN cur_class(v_courseno);
    LOOP
      FETCH cur_class INTO v_classno, v_count;
      EXIT WHEN cur_class%NOTFOUND;
      DBMS_OUTPUT.PUT_LINE('Lop: ' || v_classno ||
                           ' co so luong sinh vien dang ki: ' || v_count);
    END LOOP;
    CLOSE cur_class;

  END LOOP;
  CLOSE cur_course;

EXCEPTION
  WHEN OTHERS THEN
    IF cur_course%ISOPEN THEN CLOSE cur_course; END IF;
    IF cur_class%ISOPEN THEN CLOSE cur_class; END IF;
    DBMS_OUTPUT.PUT_LINE('Loi: ' || SQLERRM);
END;
/

-- câu 4 1.a
CREATE OR REPLACE PROCEDURE find_sname
  (i_student_id IN  student.studentid%TYPE,
   o_first_name OUT student.firstname%TYPE,
   o_last_name  OUT student.lastname%TYPE)
IS
BEGIN
  SELECT firstname, lastname
  INTO o_first_name, o_last_name
  FROM student
  WHERE studentid = i_student_id;
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    o_first_name := NULL;
    o_last_name  := NULL;
    DBMS_OUTPUT.PUT_LINE('Khong tim thay sinh vien ID: ' || i_student_id);
END find_sname;
/
-- câu 4 bài1.b
CREATE OR REPLACE PROCEDURE print_student_name
  (i_student_id IN student.studentid%TYPE)
IS
  v_first student.firstname%TYPE;
  v_last  student.lastname%TYPE;
BEGIN
  find_sname(i_student_id, v_first, v_last);
  IF v_first IS NOT NULL OR v_last IS NOT NULL THEN
    DBMS_OUTPUT.PUT_LINE('Ho ten sinh vien: ' || v_first || ' ' || v_last);
  END IF;
END print_student_name;
/


SET SERVEROUTPUT ON;
BEGIN
  print_student_name(1);   
  print_student_name(98);  
/
-- BÀI 4 CÂU 2
CREATE OR REPLACE PROCEDURE Discount
IS
BEGIN
  FOR rec IN (
    SELECT c.courseno, c.description, c.cost
    FROM course c
    WHERE (SELECT COUNT(*) FROM enrollment e
           JOIN class cl ON e.classid = cl.classid
           WHERE cl.courseno = c.courseno) > 15
  ) LOOP
    UPDATE course
    SET cost = cost * 0.95
    WHERE courseno = rec.courseno;

    DBMS_OUTPUT.PUT_LINE('Da giam gia mon hoc: ' || rec.description ||
                         ' | Gia cu: ' || rec.cost ||
                         ' | Gia moi: ' || ROUND(rec.cost * 0.95, 2));
  END LOOP;
  COMMIT;
  DBMS_OUTPUT.PUT_LINE('Hoan tat giam gia.');
EXCEPTION
  WHEN OTHERS THEN
    ROLLBACK;
    DBMS_OUTPUT.PUT_LINE('Loi: ' || SQLERRM);
END Discount;
/
--
SELECT cl.courseno, co.description, COUNT(*) AS so_sv
FROM enrollment e
JOIN class cl ON e.classid = cl.classid
JOIN course co ON cl.courseno = co.courseno
GROUP BY cl.courseno, co.description
HAVING COUNT(*) > 15;
--
SET SERVEROUTPUT ON;
BEGIN
  Discount;
END;
/

--
SELECT courseno, description, cost FROM course;

-- câu 4.3
CREATE OR REPLACE FUNCTION Total_cost_for_student
  (p_student_id IN student.studentid%TYPE)
RETURN NUMBER
IS
  v_total NUMBER;
  v_check NUMBER;
BEGIN
  -- Kiem tra sinh vien co ton tai khong
  SELECT COUNT(*) INTO v_check
  FROM student WHERE studentid = p_student_id;

  IF v_check = 0 THEN
    RETURN NULL; -- Sinh vien khong ton tai
  END IF;

  -- Tinh tong chi phi: sum(cost cua tung mon da dang ky)
  SELECT NVL(SUM(co.cost), 0)
  INTO v_total
  FROM enrollment e
  JOIN class cl ON e.classid = cl.classid
  JOIN course co ON cl.courseno = co.courseno
  WHERE e.studentid = p_student_id;

  RETURN v_total;

EXCEPTION
  WHEN OTHERS THEN
    RETURN NULL;
END Total_cost_for_student;
/

-- test 
SET SERVEROUTPUT ON;

-- Test sinh vien ton tai (ID = 1)
SELECT Total_cost_for_student(1) AS "Tong chi phi" FROM DUAL;

-- Test trong PL/SQL block
BEGIN
  DBMS_OUTPUT.PUT_LINE('Tong chi phi SV 1: ' || Total_cost_for_student(1));
  DBMS_OUTPUT.PUT_LINE('Tong chi phi SV 2: ' || Total_cost_for_student(2));
END;
/

-- Test sinh vien khong ton tai 
SELECT Total_cost_for_student(101) AS "Tong chi phi" FROM DUAL;

-- bài 5.1 trigger

-- COURSE
CREATE OR REPLACE TRIGGER trg_course_audit
BEFORE INSERT OR UPDATE ON course
FOR EACH ROW
BEGIN
  IF INSERTING THEN
    :NEW.createdby := USER;
    :NEW.createddate := SYSDATE;
  END IF;
  :NEW.modifiedby := USER;
  :NEW.modifieddate := SYSDATE;
END trg_course_audit;
/

-- CLASS
CREATE OR REPLACE TRIGGER trg_class_audit
BEFORE INSERT OR UPDATE ON class
FOR EACH ROW
BEGIN
  IF INSERTING THEN
    :NEW.createdby := USER;
    :NEW.createddate := SYSDATE;
  END IF;
  :NEW.modifiedby := USER;
  :NEW.modifieddate := SYSDATE;
END trg_class_audit;
/

-- STUDENT
CREATE OR REPLACE TRIGGER trg_student_audit
BEFORE INSERT OR UPDATE ON student
FOR EACH ROW
BEGIN
  IF INSERTING THEN
    :NEW.createdby := USER;
    :NEW.createddate := SYSDATE;
  END IF;
  :NEW.modifiedby := USER;
  :NEW.modifieddate := SYSDATE;
END trg_student_audit;
/

-- ENROLLMENT
CREATE OR REPLACE TRIGGER trg_enrollment_audit
BEFORE INSERT OR UPDATE ON enrollment
FOR EACH ROW
BEGIN
  IF INSERTING THEN
    :NEW.createdby := USER;
    :NEW.createddate := SYSDATE;
  END IF;
  :NEW.modifiedby := USER;
  :NEW.modifieddate := SYSDATE;
END trg_enrollment_audit;
/

-- INSTRUCTOR
CREATE OR REPLACE TRIGGER trg_instructor_audit
BEFORE INSERT OR UPDATE ON instructor
FOR EACH ROW
BEGIN
  IF INSERTING THEN
    :NEW.createdby := USER;
    :NEW.createddate := SYSDATE;
  END IF;
  :NEW.modifiedby := USER;
  :NEW.modifieddate := SYSDATE;
END trg_instructor_audit;
/

-- GRADE
CREATE OR REPLACE TRIGGER trg_grade_audit
BEFORE INSERT OR UPDATE ON grade
FOR EACH ROW
BEGIN
  IF INSERTING THEN
    :NEW.createdby := USER;
    :NEW.createddate := SYSDATE;
  END IF;
  :NEW.modifiedby := USER;
  :NEW.modifieddate := SYSDATE;
END trg_grade_audit;
/

-- test
INSERT INTO STUDENT (studentid, lastname, registrationdate, createdby, createddate, modifiedby, modifieddate)
VALUES (21, 'TestTrigger', SYSDATE, 'XXXXX', SYSDATE, 'XXXXX', SYSDATE);

SELECT studentid, lastname, createdby, createddate, modifiedby, modifieddate
FROM student WHERE studentid = 21;

-- Bài 5 câu 2

CREATE OR REPLACE TRIGGER trg_max_enrollment
BEFORE INSERT ON enrollment
FOR EACH ROW
DECLARE
  v_so_lop NUMBER;
BEGIN
  SELECT COUNT(*)
  INTO v_so_lop
  FROM enrollment
  WHERE studentid = :NEW.studentid;

  IF v_so_lop >= 3 THEN
    RAISE_APPLICATION_ERROR(
      -20001,
      'Sinh vien ' || :NEW.studentid ||
      ' da dang ky du 3 lop! Khong the dang ky them.'
    );
  END IF;
END trg_max_enrollment;
/

-- SV 21 hiện chưa có lớp nào
INSERT INTO ENROLLMENT VALUES (21, 3, SYSDATE, 80, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (21, 4, SYSDATE, 75, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (21, 5, SYSDATE, 70, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);
INSERT INTO ENROLLMENT VALUES (21, 6, SYSDATE, 65, SYSDATE, 'ADMIN', SYSDATE, 'ADMIN', SYSDATE);



SET SERVEROUTPUT ON;
SET TIMING ON;

DECLARE
  v_count NUMBER := 0;
BEGIN
  FOR i IN 1..10000 LOOP
    v_count := v_count + i;
  END LOOP;
  DBMS_OUTPUT.PUT_LINE('Ket qua: ' || v_count);
END;
/