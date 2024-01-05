import 'package:homeasier/src/infrastructure/remote_db/firestore/my_firestore.dart';
import 'package:homeasier/src/infrastructure/remote_db/query_filter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_remote_db.g.dart';

enum RequestedCollection {
  postIt,
}

abstract class IRemoteDb {
  /// Récupère les documents serialisés qui appartient à l'user n° userID
  ///
  /// Paramètres :
  /// - `userID` : Identifiant utilisateur
  /// - `collection` : Collection dans laquelle aller chercher
  ///
  /// Retour :
  /// - `Future<List<Map<String, dynamic>>>` : Liste de documents sérialisés
  Future<List<Map<String, dynamic>>> fetchDatas({
    required String collection,
    String? documentID,
    String? subCollection,
    List<QueryFilter>? filters,
  });

  /// Créer un nouveau document dans une collection
  ///
  /// Paramètres :
  /// - `collection` : Collection dans laquelle créer le document
  /// - `data` : Les données à écrire dans le document
  ///
  /// Retour :
  /// - `Future<String>` : ID du nouveau document
  Future<String> setData({
    required String collection,
    String? documentID,
    String? subCollection,
    required Map<String, dynamic> data,
  });

  /// Met à jour les données d'un document dans une collection
  ///
  /// Paramètres :
  /// - `collection` : Collection qui contient le document
  /// - `documentID` : Le document à modifier
  /// - `data` : Les données à écrire dans le document
  ///
  /// Retour :
  /// - `Future<void>`
  Future<void> updateData({
    required String collection,
    required String parentDocumentID,
    String? subCollection,
    String? documentID,
    required Map<String, dynamic> data,
  });

  /// Supprime un document dans une collection
  ///
  /// Paramètres :
  /// - `collection` : Collection qui contient le document
  /// - `documentID` : Le document à supprimer
  ///
  /// Retour :
  /// - `Future<void>`
  Future<void> deleteData({
    required String collection,
    required String parentDocumentID,
    String? subCollection,
    String? documentID,
  });
}

@Riverpod(keepAlive: true)
IRemoteDb remoteDb(RemoteDbRef ref) {
  return MyFirestore();
}
