/// 앱 설정 예제 파일
///
/// 이 파일을 app_config.dart로 복사하여 사용하세요.
///
/// 사용 방법:
/// 1. 이 파일을 app_config.dart로 복사
/// 2. YOUR_GOOGLE_MAPS_API_KEY를 실제 API 키로 변경
/// 3. YOUR_SERVER_URL을 실제 서버 URL로 변경

class AppConfig {
  // Google Maps API 키
  // Google Cloud Console에서 발급받은 API 키를 입력하세요
  static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_API_KEY';

  // 서버 기본 URL
  // 예: 'http://your-server.com:9080' 또는 'https://api.yourdomain.com'
  static const String serverBaseUrl = 'YOUR_SERVER_URL';

  // API 엔드포인트
  static String get loginEndpoint => '$serverBaseUrl/hk/login.php';
  static String get gpsInputEndpoint => '$serverBaseUrl/hk/gps_input.php';
  static String get gpsOutputEndpoint => '$serverBaseUrl/hk/gps_output.php';
}
