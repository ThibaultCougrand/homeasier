import 'package:homeasier/src/infrastructure/remote_db/firestore/my_firestore.dart';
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
  Future<List<Map<String, dynamic>>> getDocsByUser(
    String userId,
    String collection,
  );

  /// Récupère les documents serialisés qui est partagé à l'user n° userID
  ///
  /// Paramètres :
  /// - `userID` : Identifiant utilisateur
  /// - `collection` : Collection dans laquelle aller chercher
  ///
  /// Retour :
  /// - `Future<List<Map<String, dynamic>>>` : Liste de documents sérialisés
  Future<List<Map<String, dynamic>>> getDocsBySharedUser(
    String userId,
    String collection,
  );

  /// Récupère les documents serialisés d'une sous collection d'un document n°
  /// documentID
  ///
  /// Paramètres :
  /// - `collection` : Collection dans laquelle aller chercher
  /// - `documentID` : ID du docmuent parent
  /// - `subCollection` : Sous collection des documents à récupérer
  ///
  /// Retour :
  /// - `Future<List<Map<String, dynamic>>>` : Liste de documents sérialisés
  Future<List<Map<String, dynamic>>> getDocsToSubCollection(
    String collection,
    String documentId,
    String subCollection,
  );

  /// Créer un nouveau document dans une collection
  ///
  /// Paramètres :
  /// - `collection` : Collection dans laquelle créer le document
  /// - `data` : Les données à écrire dans le document
  ///
  /// Retour :
  /// - `Future<String>` : ID du nouveau document
  Future<String> setDocToCollection(
    String collection,
    Map<String, dynamic> data,
  );

  /// Créer un nouveau document dans une sous collection
  ///
  /// Paramètres :
  /// - `collection` : Collection dans laquelle chercher le document
  /// - `documentID` : Le document qui contient la sous collection
  /// - `subCollection` : Sous collection dans laquelle écrire le
  /// document
  /// - `data` : Les données à écrire dans le document
  ///
  /// Retour :
  /// - `Future<String>` : ID du nouveau document
  Future<String> setDocToSubCollection(
    String collection,
    String documentId,
    String subCollection,
    Map<String, dynamic> data,
  );

  /// Met à jour les données d'un document dans une collection
  ///
  /// Paramètres :
  /// - `collection` : Collection qui contient le document
  /// - `documentID` : Le document à modifier
  /// - `data` : Les données à écrire dans le document
  ///
  /// Retour :
  /// - `Future<void>`
  Future<void> updateDocToCollection(
    String collection,
    String documentId,
    Map<String, dynamic> data,
  );

  /// Met à jour les données d'un document dans une sous collection
  ///
  /// Paramètres :
  /// - `collection` : Collection dans laquelle chercher le document
  /// - `parentDocumentID` : Le document qui contient la sous collection
  /// - `subCollection` : Sous collection dans laquelle modifier le
  /// document
  /// - `documentID` : Le document à modifier
  /// - `data` : Les données à écrire dans le document
  ///
  /// Retour :
  /// - `Future<void>`
  Future<void> updateDocToSubCollection(
    String collection,
    String parentDocumentId,
    String subCollection,
    String documentId,
    Map<String, dynamic> data,
  );

  /// Supprime un document dans une collection
  ///
  /// Paramètres :
  /// - `collection` : Collection qui contient le document
  /// - `documentID` : Le document à supprimer
  ///
  /// Retour :
  /// - `Future<void>`
  Future<void> deleteDocToCollection(
    String collection,
    String documentId,
  );

  /// Supprime un document dans une sous collection
  ///
  /// Paramètres :
  /// - `collection` : Collection dans laquelle chercher le document
  /// - `parentDocumentID` : Le document qui contient la sous collection
  /// - `subCollection` : Sous collection dans laquelle supprimer le
  /// document
  /// - `documentID` : Le document à supprimer
  ///
  /// Retour :
  /// - `Future<void>`
  Future<void> deleteDocToSubCollection(
    String collection,
    String parentDocumentId,
    String subCollection,
    String documentId,
  );
}

@Riverpod(keepAlive: true)
IRemoteDb remoteDb(RemoteDbRef ref) {
  return MyFirestore();
}
