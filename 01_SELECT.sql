/*
 * SELECT란 DML 또는 DQL : 조회
 * 
 * -데이터를 조회하면 조건에 맞는 행들이 조회됨
 * 이 항들의 집합이 
 * 
 * SELECT 컬럼명  FFROM 테이ㅡㄹ명;
 * ->테이블에 특정 컬럼을 조회하겠다.
 * 
 * */

SELECT * FROM EMPLOYEE;
--별은 모든이라는 뜻
-->임플로이의 모든 값을 조회함

SELECT EMP_ID, EMP_NAME, PHONE FROM EMPLOYEE;


--------------------------------------------------
--칼럼값 연산 = 데이터 연산

--사번, 이름, 급여, 연봉 조회

SELECT EMP_ID, EMP_NAME, SALARY*12 FROM EMPLOYEE;

SELECT EML_NAME + 10 FROM EMPLOYEE;

SELECT '같음' 
FROM DUAL --더미 테이블 (가짜 데이블임)DUmmy tAbLe
WHERE 1='1';--조건: 숫자일과 문자일이 같으면 

SELECT EMP_ID + 10 FROM EMPLOYEE;
-- 문자 숫자 연산 따로 변환 작업 없이 연산 가능
--자동형 변환됨. 편하다아....

-----------------------------------------------

--날짜(DATE)타입조회

SELECT EMP_NAME, HIRE_DATE, SYSDATE FROM EMPLOYEE;
--SYSDATE : 시스템상 현재 날짜시간

SELECT SYSDATE FROM DUAL;

--날짜 산술 연산
SELECT SYSDATE -1, SYSDATE, SYSDATE +1 FROM DUAL;
--덧뺄셈 일(날짜에서 일) 단위로

----------------------------------------------

 --컬럼 별칭 지정
SELECT SYSDATE -1 "하루 전", SYSDATE 현재시간, SYSDATE +1 "내일"FROM DUAL;

----------------------------------------------
--JAVA리터널 : 값 자체를 의미 
--DB리터널 : ??? 뭔
--' '마치 있는 값처럼 이용

----------------------------------------
--DISTINCT  : 조회 시 컬럼에 포함도니 중복 값을 한번만 표기
--SELECT 제일 앞에 작성되어, 한번씩만 작성 가능

SELECT DISTINCT  DEPT_CODE,JOB_CODE FROM EMPLOYEE;
----------------------------------------
--해석순서
--3.SELECT 절: SELEC 컬럼명
--1.FROM절
--2.WHERE절
--4.ORDER BY절

SELECT EMP_ID , EMP_NAME , DEPT_CODE
FROM EMPLOYEE 
WHERE SALARY > 3000000;

--대입연산 -> :=

SELECT DEPT_CODE, JOB_CODE
FROM EMPLOYEE
WHERE DEPT_CODE = 'D9';

--------------------------------------------

--논리 AND, OR
SELECT EMP_ID , EMP_NAME , SALARY , PHONE 
FROM EMPLOYEE
WHERE SALARY < 3000000 OR SALARY >= 5000000;

SELECT EMP_ID , EMP_NAME , SALARY , PHONE 
FROM EMPLOYEE
WHERE SALARY >= 3000000 AND SALARY < 5000000;

--BETWEEN A AND B : A이상 B이하

SELECT EMP_ID , EMP_NAME , SALARY , PHONE 
FROM EMPLOYEE
WHERE SALARY BETWEEN 3000000 AND 5000000;

--NOT연산자
SELECT EMP_ID , EMP_NAME , SALARY , PHONE 
FROM EMPLOYEE
WHERE SALARY NOT BETWEEN 3000000 AND 5000000;

SELECT EMP_NAME , HIRE_DATE 
FROM EMPLOYEE
WHERE HIRE_DATE BETWEEN '1990-01-01' AND '1999-12-31';

---------------------------------------

--LIKE : 비교하려는 값이 특정한 패턴을 만족시키면 조회하는 연산자

--WHERE 컬럼명 LIKE '패턴이 적용된 값'
-- % 포함      _ 글자수

--ESCAPE문자 #,^

SELECT * FROM EMPLOYEE;

SELECT EMP_ID,EMP_NAME,EMAIL,DEPT_CODE,HIRE_DATE,SALARY
FROM EMPLOYEE 
WHERE EMAIL LIKE '____#_%'ESCAPE '#'
AND (DEPT_CODE = 'D9' OR JOB_CODE = 'D6')
AND HIRE_DATE BETWEEN '1990-01-01'AND'2000-12-31'
AND SALARY >= 2700000;

/*연산자 우선순위
 * 
 * 1. 산술연산자
 * 2. 연결여산자 
 * 3.비교연산사
 * 4. IS NULL / IS NOT NULL, LIKE. IN / NOT IN
 * 5. BETWEEN AND / NOT BETWEEN AND 
 * 6. NOT연산자
 * 7. AND
 * 8. OR
 * */

--IN연산자(OR로 대체 가능)

SELECT EMP_ID,EMP_NAME,DEPT_CODE
FROM EMPLOYEE 
WHERE DEPT_CODE IN ('D1','D6','D9');
--지정된 값을 찾겠다.
--NOT IN 뷁 
SELECT EMP_ID,EMP_NAME,DEPT_CODE
FROM EMPLOYEE 
WHERE DEPT_CODE NOT IN ('D1','D6','D9');
OR DEPT_CODE IS NULL;--NULL 값까지 포함 해줌

-------------------------------------------
/*IS NULL / IS NOT NULL
 * 
 * NULL인 경우와 아닌 경수
 * */

SELECT EMP_NAME, BONUS
FROM EMPLOYEE 
WHERE BONUS IS NOT NULL;

SELECT EMP_NAME, BONUS
FROM EMPLOYEE 
WHERE BONUS IS NULL;

SELECT *
FROM EMPLOYEE;
-------------------------------------------

/*ORDER BY
 * 
 * 조회결과 정렬할 때 사용 
 * SELECT문 가장 마지막 해석
 * 
 * */

--ASC:오름차순(생략가능 기본값)
--DESC:내림차순

SELECT EMP_ID,EMP_NAME, SALARY 
FROM EMPLOYEE 
ORDER BY SALARY ASC;

SELECT EMP_ID,EMP_NAME, SALARY 
FROM EMPLOYEE 
ORDER BY SALARY DESC;

SELECT EMP_ID,EMP_NAME, SALARY 
FROM EMPLOYEE 
WHERE SALARY = 2000000
ORDER BY 3 DESC;--칼럼순 가능

SELECT EMP_NAME " 이름 ", HIRE_DATE "입사일"
FROM EMPLOYEE 
ORDER BY "입사일" ;

--해석순서
--3.SELECT 절: SELEC 컬럼명
--1.FROM절
--2.WHERE절
--4.ORDER BY절

--정렬 중첩 : 대분류 정렬 후 소분류 정렬
-- 부서 코드 오름차순 정렬 후 금여 내림차순 정렬
SELECT EMP_NAME, SALARY 

----------------------------------------------

































