enum TimeValid {
  inDays,
  inHours,
  inSeconds;
}

enum LocalStorageKeyType {
  string,
  double,
  int,
  bool,
  listStringItems,
  listItems
}

enum LocalStorageKey {
  accessToken(LocalStorageKeyType.string),
  refreshToken(LocalStorageKeyType.string),
  tokenExpiry(LocalStorageKeyType.int),
  
  userData(LocalStorageKeyType.string),
  userId(LocalStorageKeyType.string);

  final LocalStorageKeyType type;
  const LocalStorageKey(this.type);
}