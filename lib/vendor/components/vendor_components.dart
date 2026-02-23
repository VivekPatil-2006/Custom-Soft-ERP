import 'package:dealtrackuser/vendor/components/services/vendor_components_service.dart';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../shared_widgets/vendor_drawer.dart';

class VendorComponentsScreen extends StatefulWidget {
  const VendorComponentsScreen({super.key});

  @override
  State<VendorComponentsScreen> createState() =>
      _VendorComponentsScreenState();
}

class _VendorComponentsScreenState
    extends State<VendorComponentsScreen> {
  final VendorComponentsService _service =
  VendorComponentsService();

  bool loading = true;
  List components = [];
  List requiredComponents = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => loading = true);
    try {
      components = await _service.getVendorComponents();
      requiredComponents =
      await _service.getRequiredComponents();
      setState(() => loading = false);
    } catch (e) {
      setState(() => loading = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("$e")));
    }
  }

  Color _statusColor(String? status) {
    switch (status) {
      case "approved":
        return Colors.green;
      case "pending":
        return Colors.orange;
      case "rejected":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  int get pendingCount =>
      components.where((e) => e['status'] == 'pending').length;

  int get approvedCount =>
      components.where((e) => e['status'] == 'approved').length;

  int get rejectedCount =>
      components.where((e) => e['status'] == 'rejected').length;

  // =========================================================
  // BEAUTIFUL KPI HEADER
  // =========================================================
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xff0f2027),
            Color(0xff203a43),
            Color(0xff2c5364)
          ],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Components Dashboard",
            style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [
              _kpiBox("Total", components.length, Colors.white),
              _kpiBox("Pending", pendingCount, Colors.orange),
              _kpiBox("Approved", approvedCount, Colors.green),
              _kpiBox("Rejected", rejectedCount, Colors.red),
            ],
          )
        ],
      ),
    );
  }

  Widget _kpiBox(String title, int value, Color color) {
    return Column(
      children: [
        Text(
          "$value",
          style: TextStyle(
              color: color,
              fontSize: 18,
              fontWeight: FontWeight.bold),
        ),
        Text(
          title,
          style: const TextStyle(
              color: Colors.white70, fontSize: 12),
        )
      ],
    );
  }

  // =========================================================
  // ADD / EDIT MODAL
  // =========================================================
  void _openAddEditModal({Map? component}) {
    final isEdit = component != null;

    final nameController =
    TextEditingController(text: component?['component_name']);
    final itemController =
    TextEditingController(text: component?['item_no']);
    final descController =
    TextEditingController(text: component?['description']);
    final priceController = TextEditingController(
        text: component?['price_per_unit']?.toString());
    final stockController = TextEditingController(
        text: component?['stock_available']?.toString());
    final unitController =
    TextEditingController(text: component?['unit_of_measurement']);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20)),
        title: Text(isEdit ? "Edit Component" : "Add Component"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              _buildField("Component Name", nameController),
              _buildField("Item No", itemController),
              _buildField("Description", descController),
              _buildField("Unit", unitController),
              _buildField("Price", priceController,
                  isNumber: true),
              _buildField("Stock", stockController,
                  isNumber: true),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.navy),
            onPressed: () async {
              final body = {
                "component_name": nameController.text.trim(),
                "item_no": itemController.text.trim(),
                "description": descController.text.trim(),
                "unit_of_measurement":
                unitController.text.trim(),
                "price_per_unit":
                double.tryParse(priceController.text) ?? 0,
                "stock_available":
                int.tryParse(stockController.text) ?? 0,
              };

              try {
                if (isEdit) {
                  await _service.updateComponent(
                      component['componentid'], body);
                } else {
                  await _service.addComponent(body);
                }
                Navigator.pop(context);
                _loadData();
              } catch (e) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(
                    SnackBar(content: Text("$e")));
              }
            },
            child: Text(isEdit ? "Update" : "Add"),
          )
        ],
      ),
    );
  }

  Widget _buildField(String label,
      TextEditingController controller,
      {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        keyboardType:
        isNumber ? TextInputType.number : null,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  // =========================================================
  // BUILD UI
  // =========================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer:
      const VendorDrawer(currentRoute: '/vendorComponents'),
      backgroundColor: const Color(0xfff5f7fb),
      appBar: AppBar(
        backgroundColor: AppColors.navy,
        foregroundColor: Colors.white,
        title: const Text("Components Inventory"),
        elevation: 0,
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
        onRefresh: _loadData,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            _buildHeader(),
            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.add_box),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                          vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(14)),
                    ),
                    onPressed: () {},
                    label: const Text("Add From Company"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.add),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.navy,
                      padding: const EdgeInsets.symmetric(
                          vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(14)),
                    ),
                    onPressed: () =>
                        _openAddEditModal(),
                    label: const Text("Add Custom"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            if (components.isEmpty)
              Container(
                padding: const EdgeInsets.all(40),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Text("No Components Yet"),
                ),
              )
            else
              ...components.map((c) {
                return Container(
                  margin:
                  const EdgeInsets.only(bottom: 16),
                  padding:
                  const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                    BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.grey.shade200,
                          blurRadius: 10,
                          offset: const Offset(0, 4))
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [

                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment
                            .spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              c['component_name'] ?? '',
                              style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight:
                                  FontWeight.bold),
                            ),
                          ),
                          Container(
                            padding:
                            const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6),
                            decoration: BoxDecoration(
                              color: _statusColor(
                                  c['status'])
                                  .withOpacity(0.1),
                              borderRadius:
                              BorderRadius.circular(30),
                            ),
                            child: Text(
                              (c['status'] ?? "")
                                  .toUpperCase(),
                              style: TextStyle(
                                  color: _statusColor(
                                      c['status']),
                                  fontSize: 11,
                                  fontWeight:
                                  FontWeight.bold),
                            ),
                          )
                        ],
                      ),

                      const SizedBox(height: 8),
                      Text(
                        c['description'] ?? '',
                        style: const TextStyle(
                            color: Colors.black54),
                      ),

                      if (c['status'] == 'rejected' &&
                          c['rejection_reason'] != null)
                        Container(
                          margin:
                          const EdgeInsets.only(top: 12),
                          padding:
                          const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius:
                            BorderRadius.circular(10),
                          ),
                          child: Text(
                            "PM Feedback:\n${c['rejection_reason']}",
                            style: const TextStyle(
                                color: Colors.red),
                          ),
                        ),
                    ],
                  ),
                );
              })
          ],
        ),
      ),
    );
  }
}