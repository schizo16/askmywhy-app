import '../../../core/storage/local_storage.dart';
import '../domain/onboarding_state.dart';

class OnboardingRepository {
  final LocalStorage _storage;

  OnboardingRepository(this._storage);

  static const _stateKey = 'onboarding_state';

  Future<void> saveOnboardingState(OnboardingState state) async {
    await _storage.setJson(_stateKey, state.toJson());
    await _storage.setOnboardingComplete(true);
  }

  OnboardingState? loadOnboardingState() {
    final json = _storage.getJson(_stateKey);
    if (json == null) return null;
    return OnboardingState.fromJson(json);
  }

  bool get isOnboardingComplete => _storage.isOnboardingComplete;

  Future<void> resetOnboarding() async {
    await _storage.remove(_stateKey);
    await _storage.setOnboardingComplete(false);
  }
}
