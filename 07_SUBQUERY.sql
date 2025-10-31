SELECT * FROM LOCATION;

SELECT LOCALCODE
FROM LOCATION
WHERE  NATIONAL_CODE = 'KO';

SELECT DEPT_ID 
FROM DEPARTMENT
WHERE LOCATION_ID = (SELECT LOCAL_CODE
					FROM LOCATION
					WHERE  NATIONAL_CODE = 'KO');

SELECT EMP_NAME, DEPT_CODE
FROM EMPLOYEE 
WHERE DEPT_CODE IN (SELECT DEPT_ID 
					FROM DEPARTMENT
					WHERE LOCATION_ID = (SELECT LOCAL_CODE
										FROM LOCATION
									WHERE  NATIONAL_CODE = 'KO'));
--//다중행일땐 IN


--단일행)다중열 
--서버퀄 SELEC절에 컬럼수가 여러개

--퇴사한 여직원의 같은 부서 , 같은 직급의 사원 이름, 긱급코드, 부서코드, 입사일

--1퇴사한 여직원
SELECT DEPT_CODE, JOB_CODE
FROM EMPLOYEE 
WHERE ENT_YN = 'Y'
AND SUBSTR(EMP_NO, 8, 1) = '2';

--2퇴사한 여직원과 , 같은 부서, 직급 조회
--단일행 쿼리
SELECT EMP_NAME, JOB_CODE,DEPT_CODE
FROM EMPLOYEE
WHERE DEPT_CODE = (SELECT DEPT_CODE
					FROM EMPLOYEE 
					WHERE ENT_YN = 'Y'
					AND SUBSTR(EMP_NO, 8, 1) = '2')
AND JOB_CODE = (SELECT JOB_CODE
FROM EMPLOYEE 
WHERE ENT_YN = 'Y'
AND SUBSTR(EMP_NO, 8, 1) = '2');

--다중열 쿼리- WHERE절의 컬ㄹ럼순이 중요
SELECT EMP_NAME, JOB_CODE,DEPT_CODE
FROM EMPLOYEE
WHERE (DEPT_CODE, JOB_CODE )=
(SELECT DEPT_CODE, JOB_CODE
 FROM EMPLOYEE 
 WHERE ENT_YN = 'Y'
 AND SUBSTR(EMP_NO, 8, 1) = '2');

-- 연습문제 
--1. 노옹철과 같은 부서, 직급인 사원을 조회(단, 노옹철 제외)
	--사번, 이름, 부서코드, 직급코드, 부서명, 직급명 조회


SELECT EMP_ID,EMP_NAME,DEPT_CODE,JOB_CODE,JOB_NAME
FROM EMPLOYEE
JOIN JOB USING (JOB_CODE)
WHERE (DEPT_CODE, JOB_CODE) = 
( SELECT DEPT_CODE,JOB_CODE 
  FROM EMPLOYEE 
  WHERE EMP_NAME = '노옹철'
)
AND EMP_NAME != '노옹철';

SELECT * FROM DEPARTMENT;
SELECT * FROM EMPLOYEE; 

--다중행 다중열 서브쿼리

----------------------------------------------------------------------
-- 5. 상[호연]관 서브쿼리                        
-- 상관 쿼리는 메인쿼리가 사용하는 테이블값을 서브쿼리가 이용해서 결과를 만듦
-- 메인쿼리의 테이블값이 변경되면 서브쿼리의 결과값도 바뀌게 되는 구조


-- 상관쿼리는 먼저 메인쿼리 한 행을 조회하고
-- 해당 행이 서브쿼리의 조건을 충족하는지 확인하여 SELECT를 진행함


-- ** 해석순서가 기존 서브쿼리와 다르게
-- 메인쿼리 1행 -> 1행에 대한 서브쿼리 수행
-- 메인쿼리 2행 -> 2행에 대한 서브쿼리 수행
-- ...
-- 메인쿼리의 행의 수 만큼 서브쿼리가 생성되어 진행됨

---------------------------------------------------


-- 1. 전지연 사원이 속해있는 부서원들을 조회하시오 (단, 전지연은 제외)
-- 사번, 사원명, 전화번호, 고용일, 부서명
SELECT EMP_NAME
FROM EMPLOYEE
WHERE DEPT_CODE  
IN (SELECT DEPT_CODE 
	FROM EMPLOYEE
	WHERE EMP_NAME = '전지연'	
);

SELECT * FROM EMPLOYEE;

SELECT EMP_ID , EMP_NAME , PHONE , TO_CHAR(HIRE_DATE,'RR/MM/DD') , DEPT_TITLE 
FROM  EMPLOYEE
JOIN DEPARTMENT ON ( DEPT_CODE = DEPT_ID )
WHERE EMP_NAME 
IN (SELECT EMP_NAME
	FROM EMPLOYEE	
	WHERE DEPT_CODE  
	IN (SELECT DEPT_CODE 
		FROM EMPLOYEE
		WHERE EMP_NAME = '전지연'	
)
AND EMP_NAME != '전지연'
);

-- 2. 고용일이 2000년도 이후인 사원들 중 급여가 가장 높은 사원의
-- 사번, 사원명, 전화번호, 급여, 직급명을 조회하시오.
SELECT * FROM EMPLOYEE;

SELECT EMP_NAME
FROM EMPLOYEE
WHERE SALARY > ANY (SELECT SALARY FROM EMPLOYEE )
AND HIRE_DATE >='20000101';

SELECT EMP_ID ,EMP_NAME , PHONE , SALARY , JOB_NAME
FROM EMPLOYEE 
JOIN JOB USING(JOB_CODE)
WHERE EMP_NAME 
IN (SELECT EMP_NAME
	FROM EMPLOYEE
	WHERE SALARY > ANY (SELECT SALARY FROM EMPLOYEE )
	AND HIRE_DATE >='20000101');

SELECT SALARY * (1+ NVL()













