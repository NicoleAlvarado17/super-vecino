import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DireccionesRecord extends FirestoreRecord {
  DireccionesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "usuarioId" field.
  String? _usuarioId;
  String get usuarioId => _usuarioId ?? '';
  bool hasUsuarioId() => _usuarioId != null;

  // "direccion" field.
  String? _direccion;
  String get direccion => _direccion ?? '';
  bool hasDireccion() => _direccion != null;

  // "alias" field.
  String? _alias;
  String get alias => _alias ?? '';
  bool hasAlias() => _alias != null;

  void _initializeFields() {
    _usuarioId = snapshotData['usuarioId'] as String?;
    _direccion = snapshotData['direccion'] as String?;
    _alias = snapshotData['alias'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('direcciones');

  static Stream<DireccionesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DireccionesRecord.fromSnapshot(s));

  static Future<DireccionesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DireccionesRecord.fromSnapshot(s));

  static DireccionesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DireccionesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DireccionesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DireccionesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DireccionesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DireccionesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createDireccionesRecordData({
  String? usuarioId,
  String? direccion,
  String? alias,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'usuarioId': usuarioId,
      'direccion': direccion,
      'alias': alias,
    }.withoutNulls,
  );

  return firestoreData;
}

class DireccionesRecordDocumentEquality implements Equality<DireccionesRecord> {
  const DireccionesRecordDocumentEquality();

  @override
  bool equals(DireccionesRecord? e1, DireccionesRecord? e2) {
    return e1?.usuarioId == e2?.usuarioId &&
        e1?.direccion == e2?.direccion &&
        e1?.alias == e2?.alias;
  }

  @override
  int hash(DireccionesRecord? e) =>
      const ListEquality().hash([e?.usuarioId, e?.direccion, e?.alias]);

  @override
  bool isValidKey(Object? o) => o is DireccionesRecord;
}
