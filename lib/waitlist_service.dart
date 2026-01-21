import 'dart:js_interop';
import 'package:web/web.dart' as web;

@JS('firebase.firestore')
external JSObject _firestore();

@JS()
extension type _Firestore._(JSObject _) implements JSObject {
  external _CollectionReference collection(String path);
}

@JS()
extension type _CollectionReference._(JSObject _) implements JSObject {
  external JSPromise<_DocumentReference> add(JSObject data);
}

@JS()
extension type _DocumentReference._(JSObject _) implements JSObject {
  external String get id;
}

@JS('firebase.firestore.FieldValue.serverTimestamp')
external JSObject _serverTimestamp();

class WaitlistService {
  static Future<void> addToWaitlist({
    required String email,
    String? name,
    String? location,
  }) async {
    final firestore = _Firestore._(_firestore());
    final collection = firestore.collection('waitingList');

    final data = <String, dynamic>{
      'email': email,
      'name': name ?? '',
      'location': location ?? '',
      'timestamp': _serverTimestamp(),
    }.jsify();

    await collection.add(data as JSObject).toDart;
  }
}
