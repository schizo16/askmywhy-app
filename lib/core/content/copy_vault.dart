int stableHash(String input) {
  int hash = 0;
  for (int i = 0; i < input.length; i++) {
    hash = 0x1fffffff & (hash * 31 + input.codeUnitAt(i));
  }
  return hash.abs();
}

class CopyVault<T> {
  final Map<T, List<String>> _variants;

  CopyVault(Map<T, List<String>> variants) : _variants = variants {
    assert(
      variants.values.every((list) => list.isNotEmpty),
      'CopyVault: all variant lists must be non-empty',
    );
  }

  String pick(T key, {required String seed}) {
    final list = _variants[key] ?? _variants.values.first;
    return list[stableHash('$key:$seed') % list.length];
  }

  List<String> variants(T key) => List.unmodifiable(_variants[key] ?? []);

  bool hasKey(T key) => _variants.containsKey(key);
}
