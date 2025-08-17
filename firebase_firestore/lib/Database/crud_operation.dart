import 'package:cloud_firestore/cloud_firestore.dart';

class CrudOperation {
  //instance
  final CollectionReference obj = FirebaseFirestore.instance.collection("crud");
  //create
  Future<void> create(String name, String age, String address) {
    return obj.add({
      "NameAttribute": name,
      "AgeAttribute": age,
      "AddressAttribute": address,
    });
  }

  //read
  Stream<QuerySnapshot> read() {
    return obj.snapshots();
  }

  //update
  Future<void> update(String id, String name, String age, String address) {
    return obj.doc(id).update({
      "NameAttribute": name,
      "AgeAttribute": age,
      "AddressAttribute": address,
    });
  }

  //delete
  Future<void> delete(String id) {
    return obj.doc(id).delete();
  }
}
