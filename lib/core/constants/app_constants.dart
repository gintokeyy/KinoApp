class AppConstants {
  AppConstants._();

  static const String anilistClientId = '37100';
  static const String anilistAuthUrl =
      'https://anilist.co/api/v2/oauth/authorize'
      '?client_id=$anilistClientId'
      '&response_type=token';

  static const String anilistGraphQLEndpoint = 'https://graphql.anilist.co';

  static const String deepLinkScheme = 'kino';
  static const String deepLinkAuthCallback = 'kino://auth/callback';

  static const String accessTokenKey = 'anilist_access_token';
  static const String tokenExpiryKey = 'anilist_token_expiry';

  static const String animeListCacheKey = 'cached_anime_list';
  static const String mangaListCacheKey = 'cached_manga_list';

  static const int pageSize = 20;
}