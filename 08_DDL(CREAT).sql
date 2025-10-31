/*
 * - 데이터 딕셔너리란?
 * 데이터베이스에 저장된 데이터구조, 메타데이터 정보를 포함하는
 * 데이터베이스 객체.
 *
 * 일반적으로 데이터베이스 시스템은 데이터 딕셔너리를 사용하여
 * 데이터베이스의 테이블, 뷰, 인덱스, 제약조건 등과 관련된 정보를 저장하고 관리함.
 *
 * * USER_TABLES : 계정이 소유한 객체 등에 관한 정보를 조회 할 수 있는 딕셔너리 뷰
 * * USER_CONSTRAINTS : 계정이 작성한 제약조건을 확인할 수 있는 딕셔너리 뷰
 * * USER_CONS_COLUMNS : 제약조건이 걸려있는 컬럼을 확인하는 딕셔너리 뷰
 * */




SELECT * FROM USER_TABLES;
SELECT * FROM USER_CONSTRAINTS;
SELECT * FROM USER_CONS_COLUMNS;


---------------------------------------------------------------------

-- DDL (DATA DEFINITION LANGUAGE) : 데이터 정의 언어
-- 객체(OBJECT)를 만들고(CREATE), 수정(ALTER)하고, 삭제(DROP) 등
-- 데이터의 전체 구조를 정의하는 언어로 주로 DB관리자, 설계자가 사용함.


-- 객체 : 테이블(TABLE), 뷰(VIEW), 시퀀스(SEQUENCE),
--        인덱스(INDEX), 사용자(USER),
--        패키지(PACKAGE), 트리거(TRIGGER)
--        프로시져(PROCEDURE), 함수(FUNCTION)
--        동의어(SYNONYM)..


----------------------------------------------------------------------


-- CREATE(생성)


-- 테이블이나 인덱스, 뷰 등 다양한 데이터베이스 객체를 생성하는 구문
-- 테이블로 생성된 객체는 DROP 구문을 통해 제거 할 수 있음
-- DROP TABLE MEMBER;


/*
 * -- 표현식
 *
 * CREATE TABLE 테이블명 (
 *    컬럼명 자료형(크기),
 *    컬럼명 자료형(크기),
 *    ...
 * );
 *
 * */


/*
 * 자료형
 *
 * NUMBER : 숫자형(정수, 실수)
 *
 * CHAR(크기) : 고정길이 문자형 (2000 BYTE) : 데이터베이스의 기본 문자 세트(UTF-8)로 인코딩
 *    --> 바이트 수 기준.
 *    --> 영어/숫자/기호 1BYTE, 한글 3BYTE
 *    --> CHAR(10) 컬럼에 'ABC' 3BYTE 문자열만 저장해도 10BYTE 저장공간 모두 사용(남은 공간 공백으로 채움 -> 낭비)
 *
 * VARCHAR2(크기) : 가변길이 문자형 (최대 4000 BYTE) : 데이터베이스의 기본 문자 세트(UTF-8)로 인코딩
 *    --> 바이트 수 기준.
 *    --> 영어/숫자/기호 1BYTE, 한글 3BYTE
 *    --> VARCHAR2(10) 컬럼에 'ABC' 3BYTE 문자열만 저장하면 나머지 7BYTE 남은 공간 반환
 *
 * NVARCHAR2(문자수) : 가변길이 문자형 (최대 4000 BYTE -> 2000글자) : UTF-16로 인코딩
 *    --> 문자길이 수 기준.
 *    --> 모든문자 2BYTE
 *    --> NVARCHAR2(10) 컬럼에 10 글자길이 아무글자(영어,숫자,한글 등) 가능
 *    --> NVARCHAR2(10) 컬럼에 '안녕'과 같은 2글자(유니코드 문자)를 입력했을 때,
 *      나머지 8개의 문자 남은 공간 반환
 *
 * DATE : 날짜 타입
 * BLOB : 대용량 이진 데이터 (4GB)
 * CLOB : 대용량 문자 데이터 (4GB)
 *
 * */

--MEMBER테이블생성
CREATE TABLE MEMBER (
	MEMBER_ID VARCHAR(20),
	MEMBER_PWD VARCHAR(20),
	MEMBER_NAME VARCHAR(30),
	MEMBER_SSN CHAR(14),
	ENROLL_DATE DATE DEFAULT SYSDATE
); 

SELECT * FROM MEMBER;

--2.컬럼에 주석 달기
--COMMENT ON COLUMN 테이블명.컬럼명 IS'주석내용';
COMMENT ON COLUMN MEMBER.MEMBER_ID IS '회원 아이디';
COMMENT ON COLUMN MEMBER.MEMBER_PWD IS '회원 비밀번호';
COMMENT ON COLUMN MEMBER.MEMBER_NAME IS '회원 이름';
COMMENT ON COLUMN MEMBER.MEMBER_SSN IS '회원 주민등록번호';
COMMENT ON COLUMN MEMBER.ENROLL_DATE IS '회원 가입일';

--MEMBER 테이브에 샘플 데이터 삽입
INSERT INTO MEMBER VALUES('MEM01','123ABC','홍길동','991213-1234567',
DEFAULT);

COMMIT;

INSERT INTO MEMBER VALUES('MEM02','QWER1234','김영희','00123-1234567',
SYSDATE);

INSERT INTO MEMBER (MEMBER_ID,MEMBER_PWD,MEMBER_NAME)
VALUES('MEM03','QWER1234','이지연');

SELECT * FROM MEMBER;

COMMIT;

--**NUMBER 유의사항

CREATE TABLE MEMBER2 ( 
	MEMBER_ID VARCHAR(20),
	MEMBER_PWD VARCHAR(20),
	MEMBER_NAME VARCHAR(30),
	MEMBER_TEL NUMBER
);

INSERT INTO MEMBER2 VALUES('MEM01','PASS01','고길동',01012345678);

SELECT * FROM MEMBER2;
--NUMBER사용시 0으로 시작 할때는 CHAR,VARCHAR사용

-----------------------------------------------------------------

-- 1. NOT NULL
-- 해당 컬럼에 반드시 값이 기록되어야 하는 경우 사용
-- 삽입/수정 시 NULL 값을 허용하지 않도록 컬럼레벨에서 제한

-- * 컬럼레벨 : 테이블 생성 시 컬럼을 정의하는 부분에 작성하는 것

CREATE TABLE USER_USED_NN (
	USER_NO NUMBER NOT NULL, -- 사용자번호(모든 사용자는 사용자 번호가 있어야한다!)
														-- 컬럼 레벨 제약조건 설정
	USER_ID VARCHAR2(20),
	USER_PWD VARCHAR2(20),
	USER_NAME VARCHAR2(30),
	GENDER VARCHAR2(10),
	PHONE VARCHAR2(30),
	EMAIL VARCHAR2(50)--컬럼레벨
	-- 테이블 레벨
);

SELECT * FROM USER_USED_NN;

INSERT INTO USER_USED_NN VALUES
(1, 'USER01','PASS01','홍길동','남자', '010-1234-5678','hong@or.kr');

INSERT INTO USER_USED_NN VALUES
(NULL, 'USER01','PASS01','홍길동','남자', '010-1234-5678','hong@or.kr');

-------------------------------------------------------------------------
-- 2. UNIQUE 제약조건
-- 컬럼에 입력값에 대해서 중복을 제한하는 제약조건
-- 컬럼 레벨에서 설정가능, 테이블 레벨에서 설정가능
-- 단, UNIQUE 제약조건이 설정된 컬럼에 NULL 값은 중복 삽입 가능.


-- * 테이블 레벨 : 테이블 생성 시 컬럼 정의가 끝난 후 마지막에 작성


-- * 제약조건 지정 방법
-- 1) 컬럼 레벨   : [CONSTRAINT 제약조건명] 제약조건
-- 2) 테이블 레벨 : [CONSTRAINT 제약조건명] 제약조건(컬럼명)

-- UNIQUE 제약조건 테이블 생성
CREATE TABLE USER_USED_UK (
	USER_NO NUMBER NOT NULL, 
	--USER_ID VARCHAR2(20) UNIQUE, -- 컬럼레벨 (제약조건명 미지정)
	--USER_ID VARCHAR2(20) CONSTRAINT USER_ID_U UNIQUE -- 컬럼레벨 (제약조건명 지정)
	USER_ID VARCHAR2(20),
	USER_PWD VARCHAR2(20),
	USER_NAME VARCHAR2(30),
	GENDER VARCHAR2(10),
	PHONE VARCHAR2(30),
	EMAIL VARCHAR2(50),
	-- 테이블 레벨
	--UNIQUE(USER_ID) -- 테이블 레벨(제약조건명 미지정)
	CONSTRAINT USER_ID_U UNIQUE(USER_ID) -- 테이블레벨(제약조건명 지정)
);

SELECT * FROM USER_USED_UK;

INSERT INTO USER_USED_UK VALUES
(1, 'USER01','PASS01','홍길동','남자', '010-1234-5678','hong@or.kr');

INSERT INTO USER_USED_UK VALUES
(1, 'USER01','PASS01','홍길동','남자', '010-1234-5678','hong@or.kr');
-- ORA-00001: 무결성 제약 조건(KH_PSH.USER_ID_U)에 위배됩니다.

INSERT INTO USER_USED_UK VALUES
(1, NULL,'PASS01','홍길동','남자', '010-1234-5678','hong@or.kr');
--NULL값 허용

INSERT INTO USER_USED_UK VALUES
(1, NULL,'PASS01','홍길동','남자', '010-1234-5678','hong@or.kr');
--NULL중복 허용

--------------------------------------------

-- UNIQUE 복합키
-- 두 개 이상의 컬럼을 묶어서 하나의 UNIQUE 제약조건을 설정함

-- * 복합키 지정은 테이블 레벨만 가능하다! *
-- * 복합키는 지정된 모든 컬럼의 값이 같을 때 위배된다! *

CREATE TABLE USER_USED_UK2 (
	USER_NO NUMBER NOT NULL,
	USER_ID VARCHAR2(20),
	USER_PWD VARCHAR2(20),
	USER_NAME VARCHAR2(30),
	GENDER VARCHAR2(10),
	PHONE VARCHAR2(30),
	EMAIL VARCHAR2(50),
	-- 테이블 레벨 UNIQUE 복합키 지정
	CONSTRAINT USER_ID_NAME_U UNIQUE(USER_ID, USER_NAME)
);

INSERT INTO USER_USED_UK2 VALUES (
1, 'USER01', 'PASS01', '홍길동', '남자', 
'010-1234-5678', 'hong_gd@or.kr');

INSERT INTO USER_USED_UK2 VALUES (
1, 'USER02', 'PASS01', '홍길동', '남자', 
'010-1234-5678', 'hong_gd@or.kr');

INSERT INTO USER_USED_UK2 VALUES (
1, 'USER01', 'PASS01', '고길동', '남자', 
'010-1234-5678', 'hong_gd@or.kr');

INSERT INTO USER_USED_UK2 VALUES (
1, 'USER01', 'PASS01', '홍길동', '남자', 
'010-1234-5678', 'hong_gd@or.kr');

-- ORA-00001: 무결성 제약 조건(KH.USER_ID_NAME_U)에 위배됩니다
-- 복합키로 지정된 컬럼값 중 하나라도 다르면 위배되지 않음
--> 모든 컬럼의 값이 중복되면 위배된다!


SELECT * FROM USER_USED_UK2;

-------------------------------------------------------
-- 3. PRIMARY KEY (기본키) 제약조건

-- 테이블에서 한 행의 정보를 찾기위해 사용할 컬럼을 의미함.
-- 테이블에 대한 식별자(사용자번호, 학번..) 역할을 함

-- NOT NULL + UNIQUE 제약조건의 의미 -> 중복되지 않는 값이 필수로 존재해야함.


-- 한 테이블당 한 개만 설정할 수 있음
-- 컬럼레벨, 테이블레벨 둘다 설정 가능
-- 한 개 컬럼에 설정할 수 있고, 
-- 여러개의 컬럼을 묶어서 설정할 수 있음(== PRIMARY 복합키)


CREATE TABLE USER_USED_PK (
	USER_NO NUMBER CONSTRAINT USER_NO_PK PRIMARY KEY, -- 컬럼레벨(제약조건명 지정)
	USER_ID VARCHAR2(20),
	USER_PWD VARCHAR2(20),
	USER_NAME VARCHAR2(30),
	GENDER VARCHAR2(10),
	PHONE VARCHAR2(30),
	EMAIL VARCHAR2(50)
	-- 테이블레벨
	--, CONSTRAINT USER_NO_PK PRIMARY KEY(USER_NO)
);

INSERT INTO USER_USED_PK VALUES (
1, 'USER01', 'PASS01', '홍길동', '남자', 
'010-1234-5678', 'hong_gd@or.kr');



INSERT INTO USER_USED_PK VALUES (
1, 'USER02', 'PASS02', '이순신', '남자', 
'010-2222-2222', 'lee_ss@or.kr');
-- ORA-00001: 무결성 제약 조건(KH.USER_NO_PK)에 위배됩니다
--> 기본키 중복 오류!


INSERT INTO USER_USED_PK VALUES (
NULL, 'USER02', 'PASS02', '이순신', '남자', 
'010-2222-2222', 'lee_ss@or.kr');
-- ORA-01400: NULL을 ("KH"."USER_USED_PK"."USER_NO") 안에 삽입할 수 없습니다
--> 기본키 NULL 이므로 오류!

INSERT INTO USER_USED_PK VALUES (
2, 'USER02', 'PASS02', '이순신', '남자', 
'010-2222-2222', 'lee_ss@or.kr');

SELECT * FROM USER_USED_PK;

---------------------------------------------------
--부모 테이블 / 레퍼런스
CREATE TABLE USER_GRADE (
	GRADE_CODE NUMBER PRIMARY KEY, -- 등급 번호
	GRADE_NAME VARCHAR2(30) NOT NULL -- 등급명
);

INSERT INTO USER_GRADE VALUES(10, '일반회원');
INSERT INTO USER_GRADE VALUES(20, '우수회원');
INSERT INTO USER_GRADE VALUES(30, '특별회원');

SELECT * FROM USER_GRADE;

--자식 테이블
CREATE TABLE USER_USED_FK( 
	USER_NO NUMBER PRIMARY KEY, -- 사용자 번호
	USER_ID VARCHAR2(20) UNIQUE,
	USER_PWD VARCHAR2(20) NOT NULL,
	USER_NAME VARCHAR2(30),
	GENDER VARCHAR2(10),
	PHONE VARCHAR2(30),
	EMAIL VARCHAR2(50),
	GRADE_CODE NUMBER CONSTRAINT GRADE_CODE_FK REFERENCES USER_GRADE (GRADE_CODE)
	--,CONSTRAINT GRADE_CODE_FK FOREIGN KEY (GRADE_CODE) REFERENCES USER_GRADE	
);

INSERT INTO USER_USED_FK VALUES (
1, 'USER01', 'PASS01', '홍길동', '남자', 
'010-1234-5678', 'hong_gd@or.kr', 10);

INSERT INTO USER_USED_FK VALUES (
2, 'USER02', 'PASS02', '이순신', '남자', 
'010-3333-4444', 'lee@or.kr', 10);

SELECT * FROM USER_USED_FK;



-------------------------------------------------------
CREATE TABLE USER_GRADE2 (
	GRADE_CODE NUMBER PRIMARY KEY, -- 등급 번호
	GRADE_NAME VARCHAR2(30) NOT NULL -- 등급명
);

INSERT INTO USER_GRADE2 VALUES(10, '일반회원');
INSERT INTO USER_GRADE2 VALUES(20, '우수회원');
INSERT INTO USER_GRADE2 VALUES(30, '특별회원');


SELECT * FROM USER_GRADE2;


-- ON DELETE SET NULL 삭제옵션이 적용된 자식 테이블
CREATE TABLE USER_USED_FK2 (
	USER_NO NUMBER PRIMARY KEY,  
	USER_ID VARCHAR2(20) UNIQUE,
	USER_PWD VARCHAR2(20) NOT NULL,
	USER_NAME VARCHAR2(30),
	GENDER VARCHAR2(10),
	PHONE VARCHAR2(30),
	EMAIL VARCHAR2(50),
	GRADE_CODE NUMBER CONSTRAINT GRADE_CODE_FK2 
	REFERENCES USER_GRADE2 ON DELETE SET NULL
														/* 삭제옵션(삭제룰) */
);

INSERT INTO USER_USED_FK2 VALUES (
1, 'USER01', 'PASS01', '홍길동', '남자', 
'010-1234-5678', 'hong_gd@or.kr', 10);


INSERT INTO USER_USED_FK2 VALUES (
2, 'USER02', 'PASS02', '이순신', '남자', 
'010-5678-1234', 'lee_gd@or.kr', 10);


INSERT INTO USER_USED_FK2 VALUES (
3, 'USER03', 'PASS03', '유관순', '여자', 
'010-3333-1111', 'yoo_ks@or.kr', 30);



INSERT INTO USER_USED_FK2 VALUES (
4, 'USER04', 'PASS04', '안중근', '남자', 
'010-2222-5555', 'ahn_jk@or.kr', NULL);

COMMIT;

SELECT * FROM USER_GRADE2;
SELECT * FROM USER_USED_FK2;



































