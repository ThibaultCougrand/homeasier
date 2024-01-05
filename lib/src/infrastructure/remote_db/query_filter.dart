class QueryFilter {
  QueryFilter({
    required this.field,
    required this.operation,
    required this.value,
  });

  String field;
  QueryOperation operation;
  dynamic value;
}

enum QueryOperation {
  equal,
  arrayContains,
}
