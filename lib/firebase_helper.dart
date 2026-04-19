import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  Future<void> upload(List<Map<String, dynamic>> data) async {
    var db = FirebaseFirestore.instance;
    for (var item in data) {
      String docId = item['ID'].toString();
      await db.collection('excelData').doc(docId).set(item);
    }
  }

  Query<Map<String, dynamic>> getCollection(
      String collectionName, String order, String? selectedCategory) {
    return selectedCategory == 'All'
        ? FirebaseFirestore.instance.collection(collectionName).orderBy('ID')
        : FirebaseFirestore.instance
            .collection(collectionName)
            .where('Category', isEqualTo: selectedCategory)
            .orderBy('ID');
  }

  Future<void> deleteCollection(String collectionName) async {
    final collectionRef = FirebaseFirestore.instance.collection(collectionName);
    final snapshot = await collectionRef.get();

    for (var doc in snapshot.docs) {
      await doc.reference.delete();
    }
  }
}
