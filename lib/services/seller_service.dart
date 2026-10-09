import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/sellerModel.dart';

class SellerService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<SellerModel?> getSeller(String sellerId) async {
    final doc = await _firestore
        .collection('sellers')
        .doc(sellerId)
        .get();

    if (!doc.exists) {
      return null;
    }

    return SellerModel.fromFirestore(
      doc.id,
      doc.data()!,
    );
  }
}