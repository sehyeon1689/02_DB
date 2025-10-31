/* VIEW
 * 
 * 	- 논리적 가상 테이블
 * 	-> 테이블 모양을 하고는 있지만, 실제로 값을 저장하고 있진 않음.
 * 
 *  - SELECT문의 실행 결과(RESULT SET)를 저장하는 객체
 * 
 * 
 * ** VIEW 사용 목적 **
 *  1) 복잡한 SELECT문을 쉽게 재사용하기 위해.
 *  2) 테이블의 진짜 모습을 감출 수 있어 보안상 유리.
 * 
 * ** VIEW 사용 시 주의 사항 **
 * 	1) 가상의 테이블(실체 X)이기 때문에 ALTER 구문 사용 불가.
 * 	2) VIEW를 이용한 DML(INSERT,UPDATE,DELETE)이 가능한 경우도 있지만
 *     제약이 많이 따르기 때문에 조회(SELECT) 용도로 대부분 사용.
 * 
 * 
 *  ** VIEW 작성법 **
 *  CREATE [OR REPLACE] [FORCE | NOFORCE] VIEW 뷰이름 [컬럼 별칭]
 *  AS 서브쿼리(SELECT문)
 *  [WITH CHECK OPTION]
 *  [WITH READ OLNY];
 * 
 * 
 * 
 *  1) OR REPLACE 옵션 : 
 * 		기존에 동일한 이름의 VIEW가 존재하면 이를 변경
 * 		없으면 새로 생성 /덥어씌기
 * 
 *  2) FORCE | NOFORCE 옵션 : 
 *    FORCE : 서브쿼리에 사용된 테이블이 존재하지 않아도 뷰 생성
 *    NOFORCE(기본값): 서브쿼리에 사용된 테이블이 존재해야만 뷰 생성
 *    
 *  3) 컬럼 별칭 옵션 : 조회되는 VIEW의 컬럼명을 지정
 * 
 *  4) WITH CHECK OPTION 옵션 : 
 * 		옵션을 지정한 컬럼의 값을 수정 불가능하게 함.
 * 
 *  5) WITH READ OLNY 옵션 :
 * 		뷰에 대해 SELECT만 가능하도록 지정.
 * */

-- (SYS 관리자 계정 접속)
ALTER SESSION SET "_ORACLE_SCRIPT" = TRUE;
--> 계정명이 언급되는 상황에서는 이 구문 필수적으로 진행!

-- VIEW 생성 권한 부여
GRANT CREATE VIEW TO kh_psh;

-- ORA-01031: 권한이 불충분합니다
-- kh 계정으로 접속
-- VIEW 구문 실행
CREATE VIEW V_EMP
AS SELECT * FROM EMPLOYEE;
--> VIEW 생성 구문 기초 문법.

SELECT * FROM V_EMP;

-- 사번, 이름, 부서명, 직급명 조회하기 위한 VIEW 생성
--> OR REPLACE 옵션을 사용

CREATE OR REPLACE VIEW V_EMP  AS 
SELECT EMP_ID "사번", EMP_NAME "이름", DEPT_TITLE "부서명", JOB_NAME "직급명"
FROM EMPLOYEE
JOIN JOB USING (JOB_CODE)
JOIN DEPARTMENT ON (DEPT_CODE = DEPT_ID);



-- V_EMP에서 대리 직원들을 이름 오름차순으로 조회
-- VIEW 조회 결과로 보이는 컬럼명을 이용해야한다!
SELECT *
FROM V_EMP
WHERE 직급명 = '대리'
ORDER BY 이름;

-------------------------------------------

/* VIEW를 이용해서 DML 사용하기 + 문제점 확인 */

-- DEPARTMENT 테이블을 복사한 DEPT_COPY2 생성(테이블로 생성)


-- DEPT_COPY2 테이블에서 DEPT_ID, LOCATION_ID 컬럼만 이용해서
-- V_DCOPY2 VIEW 생성





UPDATE TB_TEST SET FROM TEST_NO = SEQ_TEST_NO.NEXTVAL
WHERE TEST_NAME = '짱구';


SELECT * FROM TB_TEST;




-----

/* SEQUENCE(순서, 연속)
 * - 순차적으로 일정한 간격의 숫자(번호)를 발생시키는 객체
 *   (번호 생성기)
 * 
 * *** SEQUENCE 왜 사용할까?? ***
 * PRIMARY KEY(기본키) : 테이블 내 각 행을 구별하는 식별자 역할
 * 						 NOT NULL + UNIQUE의 의미를 가짐
 * 
 * PK가 지정된 컬럼에 삽입될 값을 생성할 때 SEQUENCE를 이용하면 좋다!
 * 
 *   [작성법]
  CREATE SEQUENCE 시퀀스이름
  [STRAT WITH 숫자] -- 처음 발생시킬 시작값 지정, 생략하면 1이 기본
  [INCREMENT BY 숫자] -- 다음 값에 대한 증가치, 생략하면 1이 기본
  [MAXVALUE 숫자 | NOMAXVALUE] -- 발생시킬 최대값 지정, 생략하면 기본값은 10^27 - 1 (즉, 매우 큰 값)입니다 / NOMAXVALUE를 사용하면 최대값 제한이 없음을 의미
  [MINVALUE 숫자 | NOMINVALUE] -- 최소값 지정 , 기본값은 -10^26 /  NOMINVALUE를 사용하면 최소값 제한이 없음을 의미
  [CYCLE | NOCYCLE] -- 값 순환 여부 지정 , 기본값은 NOCYCLE
		-- CYCLE: 값이 최대값에 도달하면 다시 최소값부터 순환
		-- NOCYCLE: 값을 순환하지 않고, 최대값에 도달하면 오류를 발생시킴
  
  [CACHE 시퀀스개수 | NOCACHE] -- 기본값은 20
	-- 시퀀스의 캐시 메모리는 할당된 크기만큼 미리 다음 값들을 생성해 저장해둠
	--> 시퀀스 호출 시 미리 저장되어진 값들을 가져와 반환하므로 
	--  매번 시퀀스를 생성해서 반환하는 것보다 DB속도가 향상됨.
 * 
 * 
 * ** 사용법 **
 * 
 * 1) 시퀀스명.NEXTVAL : 다음 시퀀스 번호를 얻어옴.
 * 						 (INCREMENT BY 만큼 증가된 수)
 * 						 단, 생성 후 처음 호출된 시퀀스인 경우
 * 						 START WITH에 작성된 값이 반환됨.
 * 
 * 2) 시퀀스명.CURRVAL : 현재 시퀀스 번호를 얻어옴.
 * 						 단, 시퀀스가 생성 되자마자 호출할 경우 오류 발생.
 * 						== 마지막으로 호출한 NEXTVAL 값을 반환
 * */

--SEQUENCE ㅂㄴ경 ( ALER )
-- START WITH 빼고 모두 변경 가능 

DROP VIEW V_DCOPY2;
DROP SEQUENCE SEQ_TAEST_NO;

----
--INDEX
/* INDEX(색인)
 * - SQL 구문 중 SELECT 처리 속도를 향상 시키기 위해 
 *   컬럼에 대하여 생성하는 객체
 * 
 * - 인덱스 내부 구조는 B* 트리(B-star tree) 형식으로 되어있음.
 * 
 *  
 * 
 * ** INDEX의 장점 **
 * - 이진 트리 형식으로 구성되어 자동 정렬 및 검색 속도 증가.
 * 
 * - 조회 시 테이블의 전체 내용을 확인하며 조회하는 것이 아닌
 *   인덱스가 지정된 컬럼만을 이용해서 조회하기 때문에
 *   시스템의 부하가 낮아짐.
 * 
 * 
 * ** 인덱스의 단점 **
 * - 데이터 변경(INSERT,UPDATE,DELETE) 작업 시 
 * 	 이진 트리 구조에 변형이 일어남
 *    -> DML 작업이 빈번한 경우 시스템 부하가 늘어 성능이 저하됨.
 * 
 * - 인덱스도 하나의 객체이다 보니 별도 저장공간이 필요(메모리 소비)
 * 
 * - 인덱스 생성 시간이 필요함.
 * 
 * 
 * 
 *  [작성법]
 *  CREATE [UNIQUE] INDEX 인덱스명
 *  ON 테이블명 (컬럼명[, 컬럼명 | 함수명]);
 * 
 *  DROP INDEX 인덱스명;
 * 
 * 
 *  ** 인덱스가 자동 생성되는 경우 **

 *  -> PK 또는 UNIQUE 제약조건이 설정된 컬럼에 대해 
 *    UNIQUE INDEX가 자동 생성된다. 

 * PK에 자동 생성되는 이유 : 기본 키는 중복을 허용하지 않고, NOT NULL이어야 하기 때문이다.
 * UNIQUE 제약조건 설정 컬럼에서 자동생성 되는 이유 : 중복을 허용하지 않는 고유 값을 보장해야하기 때문이다.
 * */


SELECT ROWID, EMP_ID, EMP_NAME
FROM EMPLOYEE;

--ROWID란 오라클에서 각 행으ㅐ 고우ㅠ한 주소를 나타내는 가상 컬럼

/*ROWID와 INDEX 무슨 관계?
 * 인덱스가 ROWID르르 저장함.
 * 인덱스를  컬럼의 값과 해당 행의 ROWID를 매핑해서 저장함.
 * 즉, 인덱스의 핵심 역할은 컬럼값을 해댱 
 * 
 * 
 * */

--현재 상용자의 생성된 인덱스 목록 조회
SELECT INDEX_NAME, TABLE_NAME, UNIQUENESS,STATUS
FROM USER_INDEXES;
/*INDEX_NAME 인데그 이름
 * TABLE_NME 인덱승가 적용된 테이즐녕
 * UNIQUENESS 유닉크 여부
 * STATUS VALID정상/UNUSABLE비활성화
 * */

--인덱스 성능 획인용 테이블
CREATE TABLE TB_IDX_TEST(
TEST_NO NUMBER PRIMARY KEY,--자동으로 UNIQUE INDEX 생성됨.
TEST_ID VARCHAR2(20) NOT NULL
);

--TB_IDX_TEST 테이블에 샘플 데이터 100만개 삽입(PL/ SQL 사용)
--조건문 , 반복문 ....

BEGIN
	FOR I IN 1..1000000 -- I는 1부터 100만까지 반복
	LOOP
		INSERT INTO TB_IDX_TEST
		VALUES(I, 'TEST' || I);
	END LOOP;
	
	COMMIT;

END;

SELECT COUNT(*) FROM TB_IDX_TEST;

--인덱스 검색
--WHERE절에 INDEX언급하기

--인덱스를 사용하지 않았을때
--TEST_
SELECT * FROM TB_IDX_TEST
WHERE TEST_ID = 'TEST500000';--0.0s

--인덱스 O
SELECT * FROM TB_IDX_TEST
WHERE TEST_NO = 500000;--0.0s
























