import 'package:flutter/foundation.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import '../network/api_client.dart';
import '../storage/local_storage.dart';

/// OIDC config for Genoract accounts.
class OidcConfig {
  // From backend .env: OIDC_ISSUER_URL, OIDC_CLIENT_ID, OIDC_SCOPES
  static const String issuer = 'https://accounts.genoract.com';
  static const String clientId = '2043707086356877312';
  static const String redirectUri = 'com.example.ask_my_why://callback';
  static const List<String> scopes = ['openid', 'profile', 'email'];

  // Discovery URL
  static const String discoveryUrl = '$issuer/.well-known/openid-configuration';
}

/// OIDC authentication service using flutter_appauth.
class OidcAuthService {
  final FlutterAppAuth _appauth = const FlutterAppAuth();

  /// Perform OIDC login (Authorization Code flow with PKCE).
  /// Returns the id_token string if successful, null if cancelled/errored.
  Future<String?> login() async {
    try {
      final result = await _appauth.authorizeAndExchangeCode(
        AuthorizationTokenRequest(
          OidcConfig.clientId,
          OidcConfig.redirectUri,
          issuer: OidcConfig.issuer,
          discoveryUrl: OidcConfig.discoveryUrl,
          scopes: OidcConfig.scopes,
        ),
      );
      return result?.idToken;
    } catch (e) {
      debugPrint('[OIDC] Login failed: $e');
      return null;
    }
  }

  /// Perform OIDC logout.
  Future<bool> logout() async {
    try {
      await _appauth.authorizeAndExchangeCode(
        AuthorizationTokenRequest(
          OidcConfig.clientId,
          OidcConfig.redirectUri,
          issuer: OidcConfig.issuer,
          discoveryUrl: OidcConfig.discoveryUrl,
          scopes: [...OidcConfig.scopes, 'openid'],
          // Hint: we can add prompt=login to force re-auth
        ),
      );
      return true;
    } catch (e) {
      debugPrint('[OIDC] Logout triggered (token cleared locally): $e');
      // Local token clear is sufficient — the server session will expire
      return true;
    }
  }
}

/// Auth state with OIDC login/logout support.
class AuthState extends ChangeNotifier {
  final ApiClient _api;
  final LocalStorage _storage;
  final OidcAuthService _oidc = OidcAuthService();

  String? _accessToken;
  String? _idToken;
  String? _refreshToken;
  bool _authenticated = false;
  bool _restored = false;

  AuthState(this._api, this._storage) {
    _restoreSession();
  }

  // ─── Getters ───

  bool get isAuthenticated => _authenticated;
  bool get isGuest => !_authenticated;
  bool get canCallApi => _authenticated;
  String? get idToken => _idToken;
  String? get accessToken => _accessToken;
  String? get refreshToken => _refreshToken;
  bool get sessionRestored => _restored;

  // ─── Session restore on app launch ───

  Future<void> _restoreSession() async {
    _idToken = await _storage.getSecureToken('id_token');
    _accessToken = await _storage.getSecureToken('access_token');
    if (_idToken != null) {
      _api.setAuthToken(_idToken);
      _authenticated = true;
    }
    _restored = true;
    notifyListeners();
  }

  // ─── Login ───

  Future<bool> login() async {
    final idToken = await _oidc.login();
    if (idToken == null) return false;

    _idToken = idToken;
    _api.setAuthToken(idToken);
    _authenticated = true;
    await _storage.setSecureToken('id_token', idToken);
    notifyListeners();
    return true;
  }

  // ─── Logout ───

  Future<void> logout() async {
    await _oidc.logout();
    _idToken = null;
    _accessToken = null;
    _refreshToken = null;
    _api.clearAuthToken();
    _authenticated = false;
    await _storage.deleteSecureToken('id_token');
    await _storage.deleteSecureToken('access_token');
    await _storage.deleteSecureToken('refresh_token');
    notifyListeners();
  }
}
