import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ResenasRecord extends FirestoreRecord {
  ResenasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "calificacion" field.
  int? _calificacion;
  int get calificacion => _calificacion ?? 0;
  bool hasCalificacion() => _calificacion != null;

  // "usuarioNombre" field.
  String? _usuarioNombre;
  String get usuarioNombre => _usuarioNombre ?? '';
  bool hasUsuarioNombre() => _usuarioNombre != null;

  // "productoId" field.
  String? _productoId;
  String get productoId => _productoId ?? '';
  bool hasProductoId() => _productoId != null;

  // "comentario" field.
  String? _comentario;
  String get comentario => _comentario ?? '';
  bool hasComentario() => _comentario != null;

  void _initializeFields() {
    _fecha = snapshotData['fecha'] as DateTime?;
    _calificacion = castToType<int>(snapshotData['calificacion']);
    _usuarioNombre = snapshotData['usuarioNombre'] as String?;
    _productoId = snapshotData['productoId'] as String?;
    _comentario = snapshotData['comentario'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('resenas');

  static Stream<ResenasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ResenasRecord.fromSnapshot(s));

  static Future<ResenasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ResenasRecord.fromSnapshot(s));

  static ResenasRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ResenasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ResenasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ResenasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ResenasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ResenasRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createResenasRecordData({
  DateTime? fecha,
  int? calificacion,
  String? usuarioNombre,
  String? productoId,
  String? comentario,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'fecha': fecha,
      'calificacion': calificacion,
      'usuarioNombre': usuarioNombre,
      'productoId': productoId,
      'comentario': comentario,
    }.withoutNulls,
  );

  return firestoreData;
}

class ResenasRecordDocumentEquality implements Equality<ResenasRecord> {
  const ResenasRecordDocumentEquality();

  @override
  bool equals(ResenasRecord? e1, ResenasRecord? e2) {
    return e1?.fecha == e2?.fecha &&
        e1?.calificacion == e2?.calificacion &&
        e1?.usuarioNombre == e2?.usuarioNombre &&
        e1?.productoId == e2?.productoId &&
        e1?.comentario == e2?.comentario;
  }

  @override
  int hash(ResenasRecord? e) => const ListEquality().hash([
        e?.fecha,
        e?.calificacion,
        e?.usuarioNombre,
        e?.productoId,
        e?.comentario
      ]);

  @override
  bool isValidKey(Object? o) => o is ResenasRecord;
}
