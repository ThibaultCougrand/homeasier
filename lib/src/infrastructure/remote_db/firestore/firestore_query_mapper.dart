import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:homeasier/src/infrastructure/remote_db/query_filter.dart';

typedef FirestoreQueryProcessor = Query Function(
    Query query, String field, dynamic value);

class FirestoreQueryMapper {
  static final Map<QueryOperation, FirestoreQueryProcessor> _queryProcessors = {
    QueryOperation.equal: (query, field, value) =>
        query.where(field, isEqualTo: value),
    QueryOperation.arrayContains: (query, field, value) =>
        query.where(field, arrayContains: value),
  };

  static Query applyFilters(Query query, List<QueryFilter> filters) {
    for (var filter in filters) {
      var processor = _queryProcessors[filter.operation];
      if (processor != null) {
        query = processor(query, filter.field, filter.value);
      }
    }
    return query;
  }
}
