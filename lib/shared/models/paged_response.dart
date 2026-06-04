/// Generic paged response for list endpoints.
class PagedResponse<T> {
  final List<T> items;
  final int? total;
  final int? page;
  final int? limit;
  final bool hasMore;

  const PagedResponse({
    required this.items,
    this.total,
    this.page,
    this.limit,
    this.hasMore = false,
  });

  factory PagedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic) parser, {
    String itemsKey = 'items',
  }) {
    final itemsList = (json[itemsKey] as List?)?.map(parser).toList() ?? [];
    return PagedResponse(
      items: itemsList,
      total: json['total'],
      page: json['page'],
      limit: json['limit'],
      hasMore: json['has_more'] ?? false,
    );
  }
}
