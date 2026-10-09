import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/productModel.dart';

class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<ProductModel>> getActiveProducts() {
    return _firestore
        .collection('products')
        .where('active', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return ProductModel.fromFirestore(
          doc.id,
          doc.data(),
        );
      }).toList();
    });
  }
}