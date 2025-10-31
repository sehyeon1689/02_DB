/*
[JOIN 용어 정리]
  오라클                         SQL : 1999표준(ANSI)
----------------------------------------------------------------------------------------------------------------
등가 조인                내부 조인(INNER JOIN), JOIN USING / ON
                               + 자연 조인(NATURAL JOIN, 등가 조인 방법 중 하나)
----------------------------------------------------------------------------------------------------------------
포괄 조인              왼쪽 외부 조인(LEFT OUTER), 오른쪽 외부 조인(RIGHT OUTER)
                           + 전체 외부 조인(FULL OUTER, 오라클 구문으로는 사용 못함)
---------------------------------------------------------------------------------------------------------------
자체 조인, 비등가 조인                   JOIN ON
----------------------------------------------------------------------------------------------------------------
카테시안(카티션) 곱                교차 조인(CROSS JOIN)
CARTESIAN PRODUCT


- 미국 국립 표준 협회(American National Standards Institute, ANSI) 미국의 산업 표준을 제정하는 민간단체.
- 국제표준화기구 ISO에 가입되어 있음.
*/
-----------------------------------------------------------------------------------------------------------------------------------------------------
-- JOIN
-- 하나 이상의 테이블에서 데이터를 조회하기 위해 사용.
-- 수행 결과는 하나의 Result Set으로 나옴.


-- (참고) JOIN은 서로 다른 테이블의 행을 하나씩 이어 붙이기 때문에
--       시간이 오래 걸리는 단점이 있다!


/*
- 관계형 데이터베이스에서 SQL을 이용해 테이블간 '관계'를 맺는 방법.


- 관계형 데이터베이스는 최소한의 데이터를 테이블에 담고 있어
  원하는 정보를 테이블에서 조회하려면 한 개 이상의 테이블에서
  데이터를 읽어와야 되는 경우가 많다.
  이 때, 테이블간 관계를 맺기 위한 연결고리 역할이 필요한데,
  두 테이블에서 같은 데이터를 저장하는 컬럼이 연결고리가됨.  
*/


------------------------------------------------------------------------------------





--사번,이름,부서코드,부서명을 조회
SELECT EMP_ID, EMP_NAME, DEPT_CODE, DEPT_CODE
FROM EMPLOYEE;

SELECT DEPT_TITLE FROM DEPARTMENT;

--내부조인 (등가조인)
-->연결되는 컬럼의 값이 일치하는 행들만 조인됨,그렇지 안흥 ㄴ행은 제외됨

--UNING과 ON을 쓸수 있다.

----------------------------------------------------------
--------------------------------------1.내부 조인 INNER JOIN ( ANSI 구문 ) 
SELECT EMP_ID, EMP_NAME, DEPT_CODE, DEPT_CODE, DEPT_TITLE
FROM EMPLOYEE
JOIN DEPARTMENT ON(DEPT_CODE = DEPT_ID);


-----------------------------------------1)두 칼럼명이 다른 경우 --> ON
-->연결에 사용할(값은 같은 경우)
SELECT * FROM DEPARTMENT;--> LOCATION_ID
SELECT * FROM LOCATION;--> LOCAL_CODE

SELECT DEPT_TITLE, LOCAL_NAME
FROM DEPARTMENT
JOIN LOCATION ON (LOCATION_ID = LOCAL_CODE);

------------------오라클구문(등가조인)
SELECT EMP_ID, EMP_NAME, DEPT_CODE, DEPT_CODE, DEPT_TITLE
FROM EMPLOYEE, DEPARTMENT
WHERE DEPT_CODE = DEPT_ID;

------------------------------------------2)같은 경우-->USING
SELECT * FROM EMPLOYEE;--> JOB_CODE
SELECT * FROM JOB;--> JOB_CODE

SELECT EMP_ID, EMP_NAME, JOB_CODE, JOB_NAME
FROM EMPLOYEE
JOIN JOB USING(JOB_CODE);

-----------오라클구문(등가조인)
--별칭을 준다.그리고 잘안쓴다..
SELECT EMP_ID, EMP_NAME, E.JOB_CODE, JOB_NAME
FROM EMPLOYEE E, JOB J
WHERE E.JOB_CODE = J.JOB_CODE; 

-----------------------------------------------------------
----------------------------------------2.외부조인(OUTER JOIN)
--두테이블의 지정하는 컬럼값이 일치하지 압ㅎ는 행도 조인에 포함 시킴.
--INNER는 INNER가 생략가능하지만 ,OUTER도 생략 가능.

----------------------------------------1)LEFT [OUTER] JOIN 
-->왼편의 기술된 ㅌ이블의 컬럼수를 기준으로 조인, 조인이 안되는 행도 결과에 포함됨
-->왼편의 데이블이 다 결광 포함된다,,,

SELECT EMP_NAME, DEPT_TITLE
FROM EMPLOYEE  LEFT OUTER JOIN DEPARTMENT 
ON (DEPT_CODE = DEPT_ID);

------------오라클 구문(등가조인)
SELECT EMP_NAME, DEPT_TITLE
FROM EMPLOYEE,DEPARTMENT
WHERE DEPT_CODE = DEPT_ID(+);

---------------------------------------2)RIGHT [OUTER] JION 
--> 오른편 중심으로
SELECT EMP_NAME, DEPT_TITLE
FROM EMPLOYEE  RIGHT OUTER JOIN DEPARTMENT 
ON (DEPT_CODE = DEPT_ID);

-------오라클 구문(등가조인)
SELECT EMP_NAME, DEPT_TITLE
FROM EMPLOYEE,DEPARTMENT
WHERE DEPT_CODE(+) = DEPT_ID;

---------------------------------------3) FULL [OUTER] JION 
--> 둘 다 나옴, 오라클 구문 없음***
SELECT EMP_NAME, DEPT_TITLE
FROM EMPLOYEE  FULL JOIN DEPARTMENT 
ON (DEPT_CODE = DEPT_ID);

-----------------------------------------------------------
--------------------------------------------------3.교차 조인
--두 테이블의 각 행이 모두 매핑된 데이터
SELECT EMP_NAME, DEPT_TITLE
FROM EMPLOYEE
CROSS JOIN DEPARTMENT;

-----------------------------------------------------------
-------------------------------------------------4.비등가 조인
-->등호를 사용하자 않음, 범위에 포함된 행들을 연결하는 방식

SELECT * FROM SAL_GRADE;

SELECT EMP_NAME, SALARY, S.SAL_LEVEL
FROM EMPLOYEE
JOIN SAL_GRADE S
ON ( SALARY BETWEEN MIN_SAL AND MAX_SAL);

-----------------------------------------------------------
--------------------------------------------------5.자체조인(SELF JOIN)
--> 같은 테이블의 조인, 자기 자신과 조인, 
--같은 테이블이 2개있는 꼴, 테이블마다 별칭을 명시해야함

SELECT E1.EMP_ID 사번,E1.EMP_NAME 사원이름 ,
NVL( E1.MANAGER_ID,'없음' )"사수의 사번",NVL ( E2.EMP_NAME ,'-') "사수의 이름"
FROM EMPLOYEE E1
LEFT JOIN EMPLOYEE E2 ON(E1.MANAGER_ID = E2.EMP_ID);
--OUTER

--오라클 구문
SELECT E1.EMP_ID 사번,E1.EMP_NAME 사원이름 ,
NVL( E1.MANAGER_ID,'없음' )"사수의 사번",NVL ( E2.EMP_NAME ,'-') "사수의 이름"
FROM EMPLOYEE E1,EMPLOYEE E2
WHERE E1.MANAGER_ID =E2.EMP_ID (+);

-------------------------------------------------------------
-------------------------------------6. 자연 조인 
-->동일한 타입과 이름을 가진 컬럼이 있ㄴ는 테이블간의 조인을 간단히 표현하는 방법
--반드시 두 테이블간의 동일한 컬ㄻ명, 타입을 가진 컬럼이 필요

-------------------------------------7.다중 조인

--직금대리이면서, 아시아 지역에 근뭏는 직원을 조회
--사번, 이름, 지급명, 부서명, 근무지역명, 급여

SELECT EMP_ID 사번, EMP_NAME, SAL_LEVEL, 
DEPT_TITLE,LOCAL_NAME,SALARY
FROM EMPLOYEE 
JOIN 




------------------------------------------------------연습문제

/*
1. 주민번호가 70년대 생이면서 성별이 여자이고, 성이 '전'씨인 직원들의 사원명, 주민번호, 부서명, 직급명을 조회하시오.
*/
SELECT * FROM EMPLOYEE;
SELECT * FROM DEPARTMENT;
SELECT * FROM JOB;

SELECT EMP_NAME, EMP_NO, DEPT_TITLE, JOB_NAME
FROM EMPLOYEE 
JOIN DEPARTMENT ON (DEPT_CODE = DEPT_ID)
JOIN JOB USING (JOB_CODE)
WHERE EMP_NO LIKE '7%'
AND EMP_NO LIKE '_______2%'
AND EMP_NAME LIKE '전%';

/*
2. 이름에 '형'자가 들어가는 직원들의 사번, 사원명, 직급명, 부서명을 조회하시오.
*/
SELECT * FROM EMPLOYEE;
SELECT * FROM JOB;
SELECT * FROM DEPARTMENT;

SELECT EMP_ID, EMP_NAME, JOB_NAME, DEPT_TITLE
FROM  EMPLOYEE
JOIN DEPARTMENT ON (DEPT_CODE = DEPT_ID)
JOIN JOB USING (JOB_CODE)
WHERE EMP_NAME LIKE '%형%'
OR EMP_NAME LIKE '형%'
OR EMP_NAME LIKE '%형';

/*
3. 해외영업 1부, 2부에 근무하는 사원의 사원명, 직급명, 부서코드, 부서명을 조회하시오.
*/
SELECT * FROM EMPLOYEE;
SELECT * FROM DEPARTMENT;
SELECT * FROM LOCATION;
SELECT * FROM JOB;

SELECT EMP_NAME, JOB_NAME, DEPT_CODE, DEPT_TITLE
FROM EMPLOYEE
JOIN JOB USING (JOB_CODE)
JOIN DEPARTMENT ON (DEPT_CODE = DEPT_ID)
JOIN LOCATION ON (LOCATION_ID = LOCAL_CODE)
WHERE LOCAL_CODE LIKE '_1'
OR LOCAL_CODE LIKE '_2';


--4. 보너스포인트를 받는 직원들의 사원명, 보너스포인트, 부서명, 근무지역명을 조회하시오.
SELECT * FROM EMPLOYEE;
SELECT * FROM DEPARTMENT;
SELECT * FROM LOCATION;

SELECT EMP_NAME, BONUS, DEPT_TITLE, LOCAL_NAME
FROM EMPLOYEE 
LEFT JOIN DEPARTMENT ON (DEPT_CODE = DEPT_ID)
LEFT JOIN LOCATION ON (LOCATION_ID = LOCAL_CODE)
WHERE BONUS IS NOT NULL;

--5. 부서가 있는 사원의 사원명, 직급명, 부서명, 지역명 조회 
SELECT * FROM JOB;

SELECT EMP_NAME, JOB_NAME, DEPT_TITLE, LOCAL_NAME
FROM EMPLOYEE 
JOIN JOB USING(JOB_CODE)
JOIN DEPARTMENT ON (DEPT_CODE = DEPT_ID)
JOIN LOCATION ON (LOCATION_ID = LOCAL_CODE)
WHERE DEPT_CODE IS NOT NULL;

--6. 급여등급별 최소급여(MIN_SAL)를 초과해서 받는 직원들의 사원명, 직급명,급여, 연봉(보너스포함)을 조회하시오. (연봉에 보너스포인트를 적용하시오.)
SELECT EMP_NAME, JOB_NAME, SALARY, SALARY * (1+ NVL(BONUS , 0))*12 "연봉(보너스 포함)"
FROM EMPLOYEE
JOIN JOB USING (JOB_CODE)
JOIN SAL_GRADE USING(SAL_LEVEL)
WHERE SALARY > MIN_SAL;

--7. 한국(KO)과 일본(JP)에 근무하는 직원들의 사원명, 부서명, 지역명, 국가명을 조회하시오.
SELECT * FROM LOCATION;

SELECT EMP_NAME, JOB_NAME, DEPT_TITLE, LOCAL_NAME,
DECODE(NATIONAL_CODE,'KO','한국','JP','일본','CH','중국','US','미국','RU','러시아')"국가명"
FROM EMPLOYEE
JOIN JOB USING(JOB_CODE)
JOIN DEPARTMENT ON (DEPT_CODE = DEPT_ID)
JOIN LOCATION ON (LOCATION_ID = LOCAL_CODE)
WHERE NATIONAL_CODE = 'KO'
OR NATIONAL_CODE = 'JP';

--8. 같은 부서에 근무하는 직원들의 사원명, 부서코드, 동료이름을 조회하시오.(SELF JOIN 사용)
SELECT DISTINCT E1.EMP_NAME, DEPT_CODE, E2.EMP_NAME"동료이름"
FROM EMPLOYEE E1
JOIN EMPLOYEE E2 USING (DEPT_CODE)
WHERE E1.EMP_NAME != E2.EMP_NAME --??쓸데없는 중복값 있음
ORDER BY E1.EMP_NAME, E1.EMP_NAME;


--9. 보너스포인트가 없는 직원들 중에서 직급코드가 J4와 J7인 직원들의 사원명, 직급명, 급여를 조회하시오. (단, JOIN, IN 사용할 것)
SELECT EMP_NAME, JOB_NAME, SALARY
FROM EMPLOYEE 
JOIN JOB USING (JOB_CODE)
WHERE JOB_CODE IN ('J4','J7')
ORDER BY JOB.JOB_NAME DESC;


--ALT + SHIFT 줄바꿈
--ALT + CTRL 줄바꿈


































