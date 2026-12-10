import 'package:flutter/widgets.dart';
import 'widgets/ui_kit.dart';
import 'screens/a01_screen.dart';
import 'screens/a02_screen.dart';
import 'screens/a03_screen.dart';
import 'screens/a04_screen.dart';
import 'screens/a05_screen.dart';
import 'screens/b01_screen.dart';
import 'screens/b02_screen.dart';
import 'screens/b03_screen.dart';
import 'screens/b04_screen.dart';
import 'screens/b05_screen.dart';
import 'screens/b06_screen.dart';
import 'screens/b07_screen.dart';
import 'screens/b08_screen.dart';
import 'screens/b09_screen.dart';
import 'screens/b10_screen.dart';
import 'screens/b11_screen.dart';
import 'screens/c01_screen.dart';
import 'screens/c02_screen.dart';
import 'screens/c03_screen.dart';
import 'screens/c04_screen.dart';
import 'screens/c05_screen.dart';
import 'screens/c06_screen.dart';
import 'screens/d01_screen.dart';
import 'screens/d02_screen.dart';
import 'screens/d03_screen.dart';
import 'screens/d04_screen.dart';
import 'screens/e01_screen.dart';
import 'screens/e02_screen.dart';
import 'screens/e03_screen.dart';
import 'screens/e04_screen.dart';
import 'screens/e05_screen.dart';
import 'screens/e06_screen.dart';
import 'screens/e07_screen.dart';
import 'screens/e08_screen.dart';
import 'screens/e09_screen.dart';
import 'screens/e10_screen.dart';
import 'screens/e11_screen.dart';
import 'screens/e12_screen.dart';
import 'screens/e13_screen.dart';
import 'screens/e14_screen.dart';
import 'screens/e15_screen.dart';
import 'screens/e16_screen.dart';
import 'screens/e17_screen.dart';
import 'screens/f01_screen.dart';
import 'screens/f02_screen.dart';
import 'screens/f03_screen.dart';
import 'screens/f04_screen.dart';
import 'screens/f05_screen.dart';
import 'screens/f06_screen.dart';
import 'screens/f07_screen.dart';
import 'screens/f08_screen.dart';
import 'screens/f09_screen.dart';
import 'screens/f10_screen.dart';
import 'screens/f11_screen.dart';
import 'screens/f12_screen.dart';
import 'screens/f13_screen.dart';
import 'screens/g01_screen.dart';
import 'screens/g02_screen.dart';
import 'screens/g03_screen.dart';
import 'screens/g04_screen.dart';
import 'screens/g05_screen.dart';
import 'screens/g06_screen.dart';
import 'screens/g07_screen.dart';
import 'screens/g08_screen.dart';
import 'screens/g09_screen.dart';
import 'screens/g10_screen.dart';
import 'screens/g11_screen.dart';
import 'screens/h01_screen.dart';
import 'screens/h02_screen.dart';

final screenFactories = <String, Widget Function()>{
  'A01': () => const A01Screen(),
  'A02': () => const A02Screen(),
  'A03': () => const A03Screen(),
  'A04': () => const A04Screen(),
  'A05': () => const A05Screen(),
  'B01': () => const B01Screen(),
  'B02': () => const B02Screen(),
  'B03': () => const B03Screen(),
  'B04': () => const B04Screen(),
  'B05': () => const B05Screen(),
  'B06': () => const B06Screen(),
  'B07': () => const B07Screen(),
  'B08': () => const B08Screen(),
  'B09': () => const B09Screen(),
  'B10': () => const B10Screen(),
  'B11': () => const B11Screen(),
  'C01': () => const C01Screen(),
  'C02': () => const C02Screen(),
  'C03': () => const C03Screen(),
  'C04': () => const C04Screen(),
  'C05': () => const C05Screen(),
  'C06': () => const C06Screen(),
  'D01': () => const D01Screen(),
  'D02': () => const D02Screen(),
  'D03': () => const D03Screen(),
  'D04': () => const D04Screen(),
  'E01': () => const E01Screen(),
  'E02': () => const E02Screen(),
  'E03': () => const E03Screen(),
  'E04': () => const E04Screen(),
  'E05': () => const E05Screen(),
  'E06': () => const E06Screen(),
  'E07': () => const E07Screen(),
  'E08': () => const E08Screen(),
  'E09': () => const E09Screen(),
  'E10': () => const E10Screen(),
  'E11': () => const E11Screen(),
  'E12': () => const E12Screen(),
  'E13': () => const E13Screen(),
  'E14': () => const E14Screen(),
  'E15': () => const E15Screen(),
  'E16': () => const E16Screen(),
  'E17': () => const E17Screen(),
  'F01': () => const F01Screen(),
  'F02': () => const F02Screen(),
  'F03': () => const F03Screen(),
  'F04': () => const F04Screen(),
  'F05': () => const F05Screen(),
  'F06': () => const F06Screen(),
  'F07': () => const F07Screen(),
  'F08': () => const F08Screen(),
  'F09': () => const F09Screen(),
  'F10': () => const F10Screen(),
  'F11': () => const F11Screen(),
  'F12': () => const F12Screen(),
  'F13': () => const F13Screen(),
  'G01': () => const G01Screen(),
  'G02': () => const G02Screen(),
  'G03': () => const G03Screen(),
  'G04': () => const G04Screen(),
  'G05': () => const G05Screen(),
  'G06': () => const G06Screen(),
  'G07': () => const G07Screen(),
  'G08': () => const G08Screen(),
  'G09': () => const G09Screen(),
  'G10': () => const G10Screen(),
  'G11': () => const G11Screen(),
  'H01': () => const H01Screen(),
  'H02': () => const H02Screen(),
};

final screenCatalog = <ScreenInfo>[
  ScreenInfo("A01","시작하기","시작·공통","최초 진입. 모의 체험과 기록 초기화 조건을 안내한다."),
  ScreenInfo("A02","역할 선택","시작·공통","테스트 역할을 선택한다. 실제 인증 아님."),
  ScreenInfo("A03","가입 폼 체험","시작·공통","기획서 11절의 가입 폼 검증용 화면. 계정 생성 없음."),
  ScreenInfo("A04","마이","시작·공통","내 주문·역할 전환·체험 안내 진입점."),
  ScreenInfo("A05","역할 전환","시작·공통","역할 전환을 명확히 보여주는 추가 확인창."),
  ScreenInfo("B01","홈","상품·옵션","기존 로고가 중심. 공방 그림은 홈 배너 1곳만 사용."),
  ScreenInfo("B02","상품","상품·옵션","3상품 목록. 상품 사진 미확정은 명시적 자리표시자 사용."),
  ScreenInfo("B03","일반 도장","상품·옵션","상품별 상세 페이지. 할인·리뷰·포인트·장바구니는 추가하지 않는다."),
  ScreenInfo("B04","그림 맞춤 도장","상품·옵션","상품별 상세 페이지. 할인·리뷰·포인트·장바구니는 추가하지 않는다."),
  ScreenInfo("B05","전체 DIY 맞춤 도장","상품·옵션","상품별 상세 페이지. 할인·리뷰·포인트·장바구니는 추가하지 않는다."),
  ScreenInfo("B06","DIY 제작 기준","상품·옵션","추가 안내 화면. 미확정 소재·색상·기간은 약속하지 않는다."),
  ScreenInfo("B07","일반 도장 옵션","상품·옵션","아래에서 열리는 옵션창. 금액은 배송비 포함·잉크 미포함."),
  ScreenInfo("B08","그림 맞춤 옵션","상품·옵션","아래에서 열리는 옵션창. 금액은 배송비 포함·잉크 미포함."),
  ScreenInfo("B09","전체 DIY 옵션","상품·옵션","아래에서 열리는 옵션창. 금액은 배송비 포함·잉크 미포함."),
  ScreenInfo("B10","옵션 목록 펼침","상품·옵션","옵션 펼침 상태. 단일 선택 후 접힌 항목 오른쪽에 값 표시."),
  ScreenInfo("B11","필수 옵션 확인","상품·옵션","필수 선택 누락 시 결제 이동 차단."),
  ScreenInfo("C01","주문 정보","주문·결제","단일 상품·수량 1·단일 배송지. 주소검색 API 없음."),
  ScreenInfo("C02","입력값 확인","주문·결제","필수값 오류와 보존되는 입력값을 함께 표시."),
  ScreenInfo("C03","모의 결제","주문·결제","개발용 성공/실패 선택. 실제 결제 수단 입력 없음."),
  ScreenInfo("C04","결제 처리 중","주문·결제","처리 중 버튼 비활성화·중복 주문 방지 상태."),
  ScreenInfo("C05","결제 실패","주문·결제","결제 입력값 유지. 실패를 완료로 처리하지 않는다."),
  ScreenInfo("C06","주문 완료","주문·결제","일회 생성 후 소통방 진입하는 전환 화면. 일반은 제작 대기 안내."),
  ScreenInfo("D01","내 주문","내 주문·자료","현재 상태·날짜·상품·금액·새 메시지 표시. 두 번째 주문도 배송 포함 금액 정확히 표기."),
  ScreenInfo("D02","주문 상세","내 주문·자료","목록과 소통방 사이 주문 요약·상태 이력 확인용 추가 화면."),
  ScreenInfo("D03","파일함","내 주문·자료","자료 유형별 모아보기. 확정본 ID·버전·확정자·시각 표시."),
  ScreenInfo("D04","자료 크게 보기","내 주문·자료","이미지 확대 보기. 열람 자료의 버전과 역할 확인."),
  ScreenInfo("E01","자료 올리기","구매자 소통","파일은 선택만으로 전송되지 않는다. 일반 상품에는 이 단계 없음."),
  ScreenInfo("E02","샘플 선택","구매자 소통","assets 내장 자료 선택창. 선택 후 접수 화면으로 돌아간다."),
  ScreenInfo("E03","자료 등록 결과","구매자 소통","업로드 성공 표시와 상대에게 표시되는 시점을 명시."),
  ScreenInfo("E04","시안 준비 중","구매자 소통","다듬기/구체화 대기. 구매자에게 상태 변경 버튼 없음."),
  ScreenInfo("E05","시안 선택","구매자 소통","후보 단일 선택 후 확정 재확인. 이전 버전은 확정 불가."),
  ScreenInfo("E06","DIY 시안 선택","구매자 소통","DIY는 몸체와 도장면을 한 세트로 승인."),
  ScreenInfo("E07","시안 확정 확인","구매자 소통","최신본·자료 ID 재검사 후 승인자와 시각 기록."),
  ScreenInfo("E08","수정 요청 작성","구매자 소통","버튼은 초안만 삽입. 구체 내용 입력 후 전송하며 단계 유지."),
  ScreenInfo("E09","이전 시안 보기","구매자 소통","덮어쓰기·삭제 없이 버전 보관. 이전 확정 버튼 비활성화."),
  ScreenInfo("E10","제작 중","구매자 소통","시안 확정 완료. 변경 문의로 승인 기록을 자동 교체하지 않는다."),
  ScreenInfo("E11","완성품 확인","구매자 소통","제작 시안 승인과 별도인 완성품 승인. 질문은 작성창으로 연결."),
  ScreenInfo("E12","완성품 확정 확인","구매자 소통","완성품 최신 버전과 승인 기록 저장."),
  ScreenInfo("E13","발송 대기","구매자 소통","승인과 발송 사이 별도 상태. 구매자 발송 버튼 없음."),
  ScreenInfo("E14","배송 중","구매자 소통","타이머·택배 API 자동 갱신 없음. 구매자 수동 확인."),
  ScreenInfo("E15","도착 확인","구매자 소통","실수로 누르는 것을 막기 위한 추가 확인창."),
  ScreenInfo("E16","수령 완료","구매자 소통","자료와 대화 열람·문의 유지. 완료 동작 재실행 차단."),
  ScreenInfo("E17","일반 도장 소통방","구매자 소통","일반 전용 5단계 진행표. 완성품 확인은 동일하게 제공."),
  ScreenInfo("F01","판매자 주문 관리","판매자 관리","판매자 담당 전체 주문과 상태 필터. 새 메시지 뱃지 제공."),
  ScreenInfo("F02","접수 자료 확인","판매자 관리","판매자 작업 시작으로 다듬기/구체화 진입."),
  ScreenInfo("F03","시안 작성","판매자 관리","내장 샘플 + 설명으로 후보 묶음 게시. 새 버전 부여."),
  ScreenInfo("F04","DIY 시안 작성","판매자 관리","두 자료가 한 세트로 연결. 자료 누락 시 게시 차단."),
  ScreenInfo("F05","구매자 확정 대기","판매자 관리","판매자에게 구매자 확정 버튼 노출하지 않음."),
  ScreenInfo("F06","제작 관리","판매자 관리","확정 자료 자동 표시. 일반 상품은 선택 디자인을 표시."),
  ScreenInfo("F07","완성품 등록","판매자 관리","사진/샘플·설명 게시. 수정본은 새 버전으로 저장."),
  ScreenInfo("F08","완성품 승인 대기","판매자 관리","고객 승인 전 발송 차단."),
  ScreenInfo("F09","발송 처리","판매자 관리","판매자 발송 액션으로만 배송 중 변경·발송 시각 기록."),
  ScreenInfo("F10","발송 확인","판매자 관리","발송 전 마지막 확인창. 반복 호출 시 중복 기록 금지."),
  ScreenInfo("F11","판매자 배송 현황","판매자 관리","판매자 화면에서 도착 처리 불가."),
  ScreenInfo("F12","제작 불가·대안 안내","판매자 관리","기획서 모의 운영안. 자동 취소·실환불 없음."),
  ScreenInfo("F13","모의 취소 확인","판매자 관리","취소 후 제작·발송 비활성화. 실제 환불 없음."),
  ScreenInfo("G01","주문이 없어요","오류·빈 상태","구매자 빈 목록. 판매자는 “접수된 주문이 없어요” 변형."),
  ScreenInfo("G02","불러오는 중","오류·빈 상태","주문·자료 조회 로딩용 공통 컴포넌트."),
  ScreenInfo("G03","조회 실패","오류·빈 상태","주문·파일함·소통방 조회 실패에 문구를 맞춰 재사용."),
  ScreenInfo("G04","자료 등록 실패","오류·빈 상태","등록 실패·재시도. 기존 주문 단계 유지."),
  ScreenInfo("G05","새 버전 확인","오류·빈 상태","동시 등록·확정 충돌. 구버전 확정 차단."),
  ScreenInfo("G06","접근할 수 없어요","오류·빈 상태","주문 ID·역할 검사 실패 시 자료 노출하지 않음."),
  ScreenInfo("G07","취소된 주문","오류·빈 상태","취소 상태에서도 자료·대화·결제 이력 보관."),
  ScreenInfo("G08","등록 처리 중","오류·빈 상태","파일·시안·완성품 등록 공통 중복 클릭 차단."),
  ScreenInfo("G09","확정 처리 실패","오류·빈 상태","승인·발송·도착 상태 저장 실패에 문구를 맞춰 재사용."),
  ScreenInfo("G10","파일함이 비었어요","오류·빈 상태","자료 유형별 빈 상태. 조회 실패와 구분."),
  ScreenInfo("G11","메시지 전송 실패","오류·빈 상태","전송 실패 재시도. 시안 수정 요청·질문에도 동일 적용."),
  ScreenInfo("H01","PC · 주문과 소통방","PC 대응","넓은 화면은 탐색·주문 목록·소통방 3열. 같은 공통 컴포넌트를 재배치한다."),
  ScreenInfo("H02","PC · 상품 상세와 옵션","PC 대응","상세 정보와 옵션을 2열로 배치. 좁아지면 세로 화면과 하단 옵션창으로 전환."),
];

final screenBuilders = _registerScreens();

Map<String, WidgetBuilder> _registerScreens() {
  screenFactory = (id) => screenFactories[id]!();
  return {for (final entry in screenFactories.entries) entry.key: (_) => entry.value()};
}
