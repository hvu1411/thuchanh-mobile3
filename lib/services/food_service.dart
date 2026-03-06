import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/food_item.dart';

class FoodService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;
  static const String _collection = 'menu_items';

  /// Lấy toàn bộ danh sách món ăn từ Firestore
  static Future<List<FoodItem>> fetchFoodItems() async {
    try {
      final snapshot = await _db
          .collection(_collection)
          .orderBy('category')
          .get();

      return snapshot.docs
          .map((doc) => FoodItem.fromMap(doc.data(), doc.id))
          .toList();
    } on FirebaseException catch (e) {
      throw Exception('Lỗi Firebase: ${e.message}');
    } catch (e) {
      throw Exception('Không thể kết nối. Vui lòng kiểm tra mạng.');
    }
  }

  /// Seed dữ liệu mẫu nếu collection trống
  static Future<void> seedSampleData() async {
    try {
      final snapshot = await _db.collection(_collection).limit(1).get();
      if (snapshot.docs.isNotEmpty) return; // Đã có dữ liệu

      final sampleItems = [
        {
          'name': 'Phở Bò Tái',
          'description': 'Phở bò truyền thống với thịt bò tái, nước dùng đậm đà từ xương hầm 12 tiếng',
          'price': 65000.0,
          'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/43/Pho_bo.jpg/320px-Pho_bo.jpg',
          'category': 'Món Nước',
          'isAvailable': true,
        },
        {
          'name': 'Bún Bò Huế',
          'description': 'Bún bò Huế đặc trưng miền Trung, vị cay nồng hấp dẫn với chả cua và giò heo',
          'price': 60000.0,
          'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a8/Bun_bo_hue.jpg/320px-Bun_bo_hue.jpg',
          'category': 'Món Nước',
          'isAvailable': true,
        },
        {
          'name': 'Cơm Tấm Sườn Bì',
          'description': 'Cơm tấm Sài Gòn với sườn nướng, bì heo, trứng chiên, mỡ hành thơm ngon',
          'price': 55000.0,
          'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Com_tam_suon_bi_cha.jpg/320px-Com_tam_suon_bi_cha.jpg',
          'category': 'Cơm',
          'isAvailable': true,
        },
        {
          'name': 'Cơm Chiên Dương Châu',
          'description': 'Cơm chiên với tôm, xúc xích, đậu hà lan, trứng và hành lá thơm lừng',
          'price': 50000.0,
          'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/17/Fried_rice.jpg/320px-Fried_rice.jpg',
          'category': 'Cơm',
          'isAvailable': true,
        },
        {
          'name': 'Bánh Mì Thịt Nguội',
          'description': 'Bánh mì giòn với pate, chả lụa, thịt nguội, dưa leo, đồ chua và tương ớt',
          'price': 25000.0,
          'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/22/Banh_mi.jpg/320px-Banh_mi.jpg',
          'category': 'Bánh',
          'isAvailable': true,
        },
        {
          'name': 'Gỏi Cuốn Tôm Thịt',
          'description': 'Gỏi cuốn tươi với tôm, thịt heo, bún, rau sống ăn kèm nước chấm đậu phộng',
          'price': 35000.0,
          'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b2/Goi_cuon.jpg/320px-Goi_cuon.jpg',
          'category': 'Khai Vị',
          'isAvailable': true,
        },
        {
          'name': 'Canh Chua Cá Lóc',
          'description': 'Canh chua Nam Bộ với cá lóc, cà chua, thơm, giá đỗ và me chua dịu',
          'price': 45000.0,
          'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f1/Canh_chua_ca.jpg/320px-Canh_chua_ca.jpg',
          'category': 'Món Nước',
          'isAvailable': true,
        },
        {
          'name': 'Chè Ba Màu',
          'description': 'Chè ba màu mát lạnh với đậu đỏ, đậu xanh, thạch và nước cốt dừa béo ngậy',
          'price': 20000.0,
          'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/62/Che_ba_mau.jpg/320px-Che_ba_mau.jpg',
          'category': 'Tráng Miệng',
          'isAvailable': true,
        },
        {
          'name': 'Nước Mía',
          'description': 'Nước mía tươi ép lạnh, thanh mát và ngọt tự nhiên, có thể thêm tắc',
          'price': 15000.0,
          'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7c/Sugarcane_juice.jpg/320px-Sugarcane_juice.jpg',
          'category': 'Đồ Uống',
          'isAvailable': true,
        },
        {
          'name': 'Trà Đá',
          'description': 'Trà đá miền Nam truyền thống, uống kèm mọi món ăn',
          'price': 5000.0,
          'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c5/Iced_tea.jpg/320px-Iced_tea.jpg',
          'category': 'Đồ Uống',
          'isAvailable': true,
        },
      ];

      final batch = _db.batch();
      for (final item in sampleItems) {
        final ref = _db.collection(_collection).doc();
        batch.set(ref, item);
      }
      await batch.commit();
    } catch (e) {
      // Bỏ qua lỗi seed - không ảnh hưởng app
    }
  }
}
