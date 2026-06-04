# Auth Discovery

## Backend Auth Mechanism
Backend delegates authentication entirely to **Genoract OIDC provider** (`https://accounts.genoract.com`).

The frontend (Flutter) obtains an `id_token` directly from Genoract via the OIDC Authorization Code flow with PKCE. The Flutter app then sends `Authorization: Bearer <id_token>` to the backend. The backend verifies the JWT signature against Genoract's published JWKS (EdDSA / Ed25519).

**No legacy user/password login endpoint exists in production.** Registration/login via `POST /api/v1/users/register` and `POST /api/v1/users/login` are documented in `API_REFERENCE.md` but are **not implemented in the running backend code** (`cmd/app/main.go`).

## OIDC Config

| Field | Value | Source |
|-------|-------|--------|
| `issuer` | `https://accounts.genoract.com` | `.env` `OIDC_ISSUER_URL` |
| `clientId` | `2043707086356877312` | `.env` `OIDC_CLIENT_ID` |
| `redirectUri` (backend) | `http://localhost:8080/api/v1/auth/oidc/callback` | `.env` `OIDC_REDIRECT_URI` |
| `redirectUri` (Flutter) | Not specified — needs `com.example.ask_my_why://callback` | Unknown |
| `scopes` | `openid profile email` | `.env` `OIDC_SCOPES` |
| `postLoginUrl` | `http://localhost:5173/auth/callback` | `.env` `OIDC_POST_LOGIN_URL` |
| `clientSecret` | Empty (not needed for mobile PKCE flow) | `.env` `OIDC_CLIENT_SECRET` |

## Token Format
- **Type:** `id_token` as JWT (EdDSA / Ed25519 signed by Genoract)
- **Header:** `Authorization: Bearer <id_token>`
- **Claims:** Custom — `user_id` (string) is the stable identifier, not `sub`
- **Refresh:** Supported (Genoract's token response includes `refresh_token`)

## Endpoints
| Endpoint | Description |
|----------|-------------|
| `GET /.well-known/openid-configuration` | OIDC discovery (from issuer) |
| `POST /oauth/token` | Token exchange (from issuer) |
| `GET /authorize` | Authorization endpoint (from issuer) |

## Flutter Auth Flow
1. Flutter opens `https://accounts.genoract.com/authorize?client_id=...&redirect_uri=...&response_type=code&scope=openid+profile+email`
2. User authenticates on Genoract's domain
3. Genoract redirects to Flutter's redirect URI with `?code=...`
4. Flutter exchanges code + PKCE verifier for tokens at token endpoint
5. Flutter stores `id_token`
6. Flutter attaches `Authorization: Bearer <id_token>` to API calls
7. Backend verifies JWT signature via JWKS

## Missing Config
| Field | Status | Impact |
|-------|--------|--------|
| Flutter redirect URI registration | ❌ Unknown | OIDC flow will fail if `com.example.ask_my_why://callback` is not registered at accounts.genoract.com |
| iOS/Android URL scheme setup | ❌ Not done | Required for redirect to work on device |
| Flutter-specific client_id | ❌ Unknown | May reuse backend client_id; unclear |

## Risks
1. **Redirect URI not registered:** If Genoract does not accept `com.example.ask_my_why://callback` as a valid redirect URI for the given client_id, the OIDC flow will fail at the authorization step.
2. **Client ID mismatch:** The backend's client_id may not be authorized for mobile/native redirect URIs.
3. **No test Genoract account:** We cannot test login without a real account on accounts.genoract.com.
4. **Web build limitation:** OIDC redirect via custom scheme does not work in Flutter web. Web auth would need a different flow (e.g., popup/redirect to same origin).

## Recommendation
1. Register a custom redirect URI `com.example.ask_my_why://callback` with the Genoract client.
2. Add `flutter_appauth` and configure `AndroidManifest.xml` / `Info.plist` for the custom scheme.
3. Implement OIDC Authorization Code flow with PKCE.
4. Test with a real Genoract account.
5. For web, use a separate redirect flow (e.g., `http://localhost:3000/auth/callback`).

If Genoract client registration is not accessible, consider:
- Using the legacy HS256 JWT (if enabled) — but production code does not expose login/register routes.
- Keeping guest mode as the primary flow until OIDC config is verified.
