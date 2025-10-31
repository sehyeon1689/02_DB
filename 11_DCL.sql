/*
 * DCL (Data Control Language) : 데이터를 다루기 위한 권한을 다루는 언어
 * 
 * - 계정에 DB, DB객체에 대한 접근 권한을
 * 	 부여(GRANT)하고 회수(REVOKE)하는 언어
 * 
 * * 권한의 종류
 * 
 * 1) 시스템 권한 : DB접속, 객체 생성 권한
 * 		
 * 		CREATE SESSION   : 데이터베이스 접속 권한
 * 		CREATE TABLE     : 테이블 생성 권한
 * 		CREATE VIEW      : 뷰 생성 권한
 *    	CREATE SEQUENCE  : 시퀀스 생성권한
 * 		CREATE PROCEDURE : 함수(프로시져) 생성 권한
 * 		CREATE USER		 : 사용자(계정) 생성 권한
 * 		
 * 		DROP USER 		 : 사용자(계정) 삭제 권한
 * 
 * 2) 객체 권한 : 특정 객체를 조작할 수 있는 권한
 * 
 * 		권한 종류 			설정 객체
 * 
 * 		SELECT           TABLE, VIEW, SEQUENCE
 *    	INSERT           TABLE, VIEW
 * 		UPDATE			 TABLE, VIEW
 * 		DELETE			 TABLE, VIEW
 * 		ALTER			 TABLE, SEQUENCE
 * 		REFERENCES 		 TABLE
 * 		INDEX			 TABLE
 * 		EXECUTE			 PROCEDURE
 * 
 * */


/*
 * USER - 계정 (사용자)
 * 
 * * 관리자 계정 : 데이터베이스의 생성과 관리를 담당하는 계정.
 * 					모든 권한과 책임을 가지는 계정.
 * 					ex) sys(최고관리자), system(sys에서 권한 몇개가 제외된 관리자)
 * 
 * 
 * * 사용자 계정 : 데이터베이스에 대하여 질의, 갱신, 보고서 작성 등의
 * 					작업을 수행할 수 있는 계정으로
 * 					업무에 필요한 최소한의 권한만을 가지는것을 원칙으로 한다.
 * 					ex) kh, workbook 등
 
 * 
 * */

--1.(SYS) 사용자 계정을 생성
ALTER SESSION SET "_ORACLE_SCRIPT" = TRUE;
--> 계정명을 간단히 작성 가능

--새로운 사용자 생성자 작성법
--CREATE YSER 사용자명 IDENTIFIED BY 비밀번호;
CREATE USER psh_smaple BY sample1234;


--2. 새 연결 (접속)추가 

--3. 접속권한 부여( sys -> 사용자계정)
--[권한부여작성법]
--GRAT 권한,.... TO  사용자명;
GRANT CREATE SESSION TO psh_sample; ----????????????????????

--4. 다시 연결 성공

--5. (sample ) 테이블 생성

CREATE  TABLE TB_TEST()

--6. (SYS)
GRANT CREATE TABLE TO psh_saple;

ALTER USER  psh_sample DEFAULT TABLESPACE SYSTEM QUOTA UNLIMITED ON SYSTEM;
--SYSTEM 테이블스페이스를 사용자의  무제한 저장소 권한 부여 명령어

--7.(sample) 테이블 다시 생성


--ROLE(역할):권한 묶음
--> 묶어둔 권한을 특정 계정에 부여 , 트겅 권한을 가지게 됨

--(SYS) sample 계정에 CONECT



GRANT CONNECT,RESOUCE TO psh_sample:
--CONECT : 접속권한 =을 묶어둠.
--RESOURCE : 사용을 위한 기본 객체생성 권한

SELECT * FROM ROLE_SYS_PRIVS  WHERE ROLE = 'CONNECT';
SELECT * FROM ROLE_SYS_PRIVS  WHERE ROLE = 'RESOURCE';



-------------------------------------------------------------------
--객체 권한

--계정끼리 접근 권한 부여

--1.샘플계정에 임플로이 조회
SELECT * FROM kh_psh.EMPLOYEE;
-->아직 권한이 없어 접근 불가

--2. 샘플계 저에 이플로이 데이블 조회 권한 부여
--객체 권한 부여 방법
--GRANT 객체권한 ON 객체몀 TO 사용ㅇ자명;
GRANT SELECT ON EMPLOYEE TO psh_sample;

--3. 샘플 다시 조회
SELECT * FROM kh_psh.EMPLOYEE;

--4. 권한 뺐기
REVOKE SELECT ON EMPLOYEE FROM psh_sample;

--5. 조회 불가능 확인 
SELECT * FROM kh_psh.EMPLOYEE;





