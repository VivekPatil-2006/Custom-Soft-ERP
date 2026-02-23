import 'package:firebase_auth/firebase_auth.dart';
import '../../../services/api_service.dart';

class VendorService {
  Future<Map<String, dynamic>> _asMap(dynamic response) async {
    if (response is Map<String, dynamic>) return response;
    if (response is Map) return Map<String, dynamic>.from(response);
    return {};
  }

  Future<String?> _getVendorIdFromClaims() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return null;
    final tokenResult = await user.getIdTokenResult(true);
    final claims = tokenResult.claims ?? {};
    return (claims['vendor_id'] ?? claims['vendorId'])?.toString();
  }

  // 🔥 GET FULL VENDOR PROFILE FROM DB
  Future<Map<String, dynamic>> getVendorProfile() async {
    final vendorId = await _getVendorIdFromClaims();
    if (vendorId == null) return {};

    final response =
    await _asMap(await ApiService.get("/vendor/profile/$vendorId"));

    return response["vendor"] ?? {};
  }

  // 🔥 UPDATE FULL VENDOR PROFILE
  Future<Map<String, dynamic>> updateVendorProfile(
      Map<String, dynamic> body) async {

    final vendorId = await _getVendorIdFromClaims();
    if (vendorId == null) return {};

    final response =
    await _asMap(await ApiService.put("/vendor/profile/$vendorId", body));

    return response["vendor"] ?? {};
  }
}