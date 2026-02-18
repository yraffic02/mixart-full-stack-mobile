import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  ApiConstants._();

  /// Base URL da API (carregada do .env)
  static String get baseUrl =>
      dotenv.env['BASE_URL'] ?? 'http://localhost:5001';
  static const String loginPath = '/auth/login';
  static const String registerPath = '/auth/register';
  static const String artistsPath = '/artists';
  static const String contractsPath = '/contracts';
  static const String walletPath = '/wallet';
  static const String walletTransactionsPath = '/wallet/transactions';

  static String artistById(String id) => '$artistsPath/$id';
  static String contractById(String id) => '$contractsPath/$id';
  static String contractAccept(String id) => '$contractsPath/$id/accept';
  static String contractReject(String id) => '$contractsPath/$id/reject';
}
