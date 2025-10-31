--한 줄 주석
/*범위 주석
 * 
 * 
 * 
 */

--SQL(STructured Query languge,구조적 질의 언어)
--데이터베이스와 상호작용을 하기 위해 사용하는 표준언어

--선택한 SQL수행: 구문에 커서를 두고 ctrl +Enter
--전체 SQL 수행: Alt + X 

ALTER SESSION SET "_ORACLE_SCRIPT"=TRUE;
--11G 이전 문법 사용 허용해주세요

--새로운 사용자 개정 생성(SYS는 최고 관리지 개정)
CREATE USER kh_shop IDENTIFIED BY kh_shop;
-- ㄴ> 개정생성 구문(kh_psh: ID/ kh1234: password)

GRANT RESOURCE, CONNECT TO kh_shop;

ALTER USER kh_shop DEFAULT TABLESPACE SYSTEM QUOTA
UNLIMITED ON SYSTEM;
--공간할당량

