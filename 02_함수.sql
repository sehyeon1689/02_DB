--함수 : 칼럼의 값을 읽어서 연산을 한 결과를 ㅏㄴ한

--단일 : n개의 값을 잃어서 연산 후 N개의 결과를 반환
--그룹 : 1개로 반한

--함수는 SELECT문의 SELECT절, WHERE절,ORDER BY절
--GROUP BY 절, HAVING절에 사용가능

---------- 단일행 함수---------

---LENGTH(칼럼명|문자열):길이 반환

SELECT EMAIL, LENGTH(EMAIL)
FROM EMPLOYEE;


--INSTR(컬럼명|문자열,'찾을 문자열'[,찾기시작할위치][,순번])
--지정한 위치로 지정한 순번째로 검색되는 문자의 위치를 반환

--문자열을 앞으로부터 검색하여 첫번째 B 위치 조회
SELECT INSTR('AABAACAABBAA','B')FROM DUAL;
SELECT INSTR('AABAACAABBAA','B',5)FROM DUAL;
SELECT INSTR('AABAACAABBAA','B',5,2)FROM DUAL;

SELECT * FROM EMPLOYEE;

SELECT EMP_NAME, EMAIL, INSTR(EMAIL,'@')"@찾기"
FROM EMPLOYEE;


--SUBSTR(칼럼명|문자열,잘라내기 시작할 위치[, 잘라낼 길이])
--칼럼이나 문자열에서 지정한 위치부터 지정된 길이만큼 문자열을 잘라내어 반환
-->잘라낼 길이 생략 시 끝까지 잘라냄

SELECT EMP_NAME, EMAIL, SUBSTR(EMAIL,1,INSTR(EMAIL,'@')-1)"아이디"
FROM EMPLOYEE;



--TRIM([[옵션]문자열|커럼명 FROM]컬럼명|문자열)
--주어진 컬럼이나 문자열의 앞,뒤,양쪽에 있는 지정된 문자를 제거
--> 양쪽 공백 제거에 많이 사용함

SELECT TRIM('       H E L L O            ')
FROM DUAL;

SELECT TRIM(BOTH '#'FROM'####안녕######')
FROM DUAL;

SELECT TRIM(LEADING '#'FROM'####안녕######')
FROM DUAL;

--???

SELECT TRIM( '#'FROM'####안녕######')
FROM DUAL;



------------------숫자 관련 함수
--ABS(숫자 | 컬럼명) : 절대값
SELECT ABS(-10)FROM DUAL;

SELECT '절대값 같음'FROM DUAL
WHERE ABS (10)=ABS(-10);

--MOD(숫자 | 컬럼명, 숫자 | 컬럼명) : 나머지값 
SELECT EMP_NAME, SALARY, MOD(SALARY,1000000)
FROM EMPLOYEE;

SELECT EMP_NAME, SALARY
FROM EMPLOYEE
WHERE MOD(SALARY,2) = 0;

--ROUND(숫자|컬럼명[,소수점 위치]): 반올림
--소수점 위치 미작성시 소수점 첫번째 자리에서 반ㄹ올림
SELECT ROUND(123.456)FROM DUAL;
SELECT ROUND(123.456,1)FROM DUAL;
SELECT ROUND(123.5)FROM DUAL;
SELECT ROUND(123.5,0)FROM DUAL;

--CEIL(숫자|칼럼명) :올림
--SLOOR(숫자|칼럼명) : 내림
-->둘다 소수점 첫째자리에서 올림 내림 처리 

--TRUNC(숫자|칼럼명[,위치]):특정 위치 아래 절삭, 위치한 소수점 아래 값들 절삭

----------------------------------------------------

--날짜(DATE) 관련 함수

--SYSDATE : 시스템 상의 현재 시간(년, 월, 일, 시, 분, 초)을 반환
SELECT SYSDATE FROM DUAL;

--SYSTIMESTAMP : SYSDATE + MS 단위 추가(UTC정보) 반환
SELECT  SYSTIMESTAMP FROM DUAL;
--ㄴ 위에 두개 괄호 없음

--MONTHS_BETWEEN(날짜,날짜) : 두 날짜의 개월 수 차이 반환
SELECT ABS(ROUND (MONTHS_BETWEEN(SYSDATE,'2026-02-27'),1) )"수강기간" FROM DUAL;
--ABS(ROUND ())  -->CEIL 정수값으로


--EMPLOYEE 테이블에서
--사원이 이름, 압사일, 근무한 개월수, 근무년차 조회
SELECT EMP_NAME, HIRE_DATE, 
CEIL (MONTHS_BETWEEN(SYSDATE,HIRE_DATE) )"근무한 개월수 ",
CEIL (MONTHS_BETWEEN(SYSDATE,HIRE_DATE)/12) || '년차' "근무년차"
FROM EMPLOYEE;
--|| : 문자 연결연산자

--ADD_MONTHS(날짜, 숫자) : 날짜에 숫자만쿰의 개월 수를 더함.(음수도 가능) 개웘를 더하거나 빼거나함.
SELECT ADD_MONTHS (SYSDATE, 4) FROM DUAL;
SELECT ADD_MONTHS (SYSDATE, -1) FROM DUAL;

--LAST_DAY(날짜) : 해달 달의 마지막 날짜를 구함
SELECT LAST_DAY (SYSDATE) FROM DUAL;
SELECT LAST_DAY ('2020-02-01') FROM DUAL;

--EXTRACT() : 년,월, 일 정보를 추출하여 반환
--EXTRACT(YEAR FROM 날짜) : 년도만 추출
--EXTRACT(MONTH FROM 날짜) : 월만 추출
--EXTRACT(DAY FROM 날짜) : 일만 추출

SELECT EMP_NAME, 
EXTRACT(YEAR FROM HIRE_DATE) || '년 ' || 
EXTRACT(MONTH FROM HIRE_DATE) || '월 ' ||
EXTRACT(DAY FROM HIRE_DATE) || '일' "일사일"
FROM EMPLOYEE;

--------------------------------------------------------------
--형변환 함수
--문자열 (CHAR, 숫자(NUMBER),날짜(DATE) 끼리 형변환 가능

--문자열로 변환
--TO CHAR(날짜,[포멧]) : 날짜형 테이터를 문자형 데이터로 변경
--TO CHAR(숫자,[포멧])


--숫자 -> 문자 변환 시 포멧 패턴
-- 9 : 숫자 한칸을 의미, 여러개 작성 시 오른쪽 정렬, 입력칸 확보
-- 0 : + 빈칸 0 추가
-- L : 해당 나라의 화폐기호

SELECT TO_CHAR(1234)FROM DUAL;
SELECT TO_CHAR(1234,'99999')FROM DUAL;-- ' 1234'

SELECT TO_CHAR(1234,'00000')FROM DUAL;-- '01234'

SELECT TO_CHAR(1000000,'9,999,999') || '원' FROM DUAL;
SELECT TO_CHAR(1000000,'L9,999,999') FROM DUAL;

--날짜 --> 문자 변환 시 포맷 패던

--YYYY : 년도
--MM :월
--DD : 일
--AM PM : 오전 오후 
-- HH : 시간  HHS2: 24시간 표기
-- MI : 분 SS: 초
--DAY ; 요일전체 DY : 요일명 표시
--괄호도됨..문자는 " "감싸서 문자로 표기

SELECT TO_CHAR(SYSDATE,'YYYY/MM/DD HH24:MI:SS DAY')FROM DUAL;--2025/10/20 10:10:34 월요일

SELECT TO_CHAR(SYSDATE,'MM/DD (DY)')FROM DUAL;--10/20 (월)

SELECT TO_CHAR(SYSDATE,'YYYY"년" MM"월" DD"일" (DY)')FROM DUAL;

------------------------------------------------------------------------

--날짜로 변환 TO_DATE
--TO_DATE(문자,[포맷]) : 문자형-> 날짜로 
--TO_DATE(숫자,[포맷]) : 숫자형-> 날짜로 
-->지정된 포맷으로 날짜를 인식함.

SELECT TO_DATE('2025_10_20')FROM DUAL;
SELECT TO_DATE(20251020)FROM DUAL;

SELECT TO_DATE('20251020 101830','YYYYMMDD HH24MISS')"시간" FROM DUAL;

--년도
-- Y 패턴 :  현재 세기 (21세기 == 20XX년도 == 2000년대)
-- R 패턴 : 1세기 기준으로 50이상 90년대,50미만 2000년대

SELECT TO_DATE ('800505','YYMMDD')FROM DUAL;
SELECT TO_DATE ('800505','RRMMDD')FROM DUAL;

--직원이 태어난 생년월일 조회
--사원이름, 생년월일(1965년 10월 08일)
SELECT * FROM EMPLOYEE;
SELECT EMP_NAME, TO_CHAR(TO_DATE(SUBSTR(EMP_NO,1,INSTR(EMP_NO,'-')-1),'RRMMDD')
,'YYYY"년" MM"월" DD"일"')"생원월일" FROM EMPLOYEE;



------------------------------------------------
--숫자 형 변환
--TO_NUMBER(문자형데이터,[포맷]): 문자형 데이터를 숫자 데이터로 변경,
--								[포맷]에 문자열이였을때 형식 표기

SELECT TO_NUMBER('1,000,000','9,999,999' ) + 50000 FROM DUAL;

-->만약 날짜데이터를 숫자형으로 변경할시 문자형으로 변경후 숫자형로 변경(TO_CHAR-->TO_NUMBER)



-------------------------------------------------
--NULL처리 함수
--NVL(컬럼명, 컬럼값이 NULL일 때 바꿀값) : NULL인 컬럼값을 다른값으로 변경, 
--                                   NULL값을 다른 값으로 바꿔 활용가능

SELECT EMP_NAME, SALARY ,NVL( BONUS, 0 ), SALARY * NVL( BONUS, 0 )FROM EMPLOYEE;

--NVL2(칼럼명, 바꿀값1, 바꿀값2)
--해당 걸럼의 값이 있으면 1, 없으면  널이면 2

------------------------------------------------
--선택함수
--여러가지 경우에 따라 말캊는 경=ㄹ고를 선택할수 있음.

--DECODE(계산식 | 컬럼명, 조건값1,선택값1......., 거짓일때)
--값이 조건식과 같으면 결과값 반환

--직원 성별구하기
SELECT EMP_NAME, DECODE(SUBSTR(EMP_NO, 8, 1),'1','남성','여성') FROM EMPLOYEE;
SELECT * FROM EMPLOYEE;
SELECT EMP_NAME, DECODE(JOB_CODE,'J7','20%','J6','15%','J5','10%','5%')"인상률" FROM EMPLOYEE;

--CASE WHEN 조건식 THEN 결과값
--     WHEN 조건식 THEN 결과값
--	   ELSE 결과값
--     END

--마치 IF문처럼 씀
--조건값과 같으면 결과 값 반환, 범위값 가능

-------------------------------------------------------

--그룹함수


--SUM(숫자가 기록된 칼럼명)

--AVG(숫자가 기록된 칼럼명)

--MIN(컬럼명): 최소값
--MAX(컬럼명): 최대값
-->타입제한 없음 , 문자 순서

--서브쿼리

--COUNT() : 행의 개수를 헤아려서 반환
--COUNT(칼럼명):	NULL을 재외한 실제값이 기록된 행의 개수를 반환함.
--COUNT(*) : NULL을 포함한
--COUNT(DISTINCT) 

