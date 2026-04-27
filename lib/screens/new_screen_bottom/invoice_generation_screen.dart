// screens/invoice_generation_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class InvoiceGenerationScreen extends StatefulWidget {
  const InvoiceGenerationScreen({super.key});

  @override
  State<InvoiceGenerationScreen> createState() => _InvoiceGenerationScreenState();
}

class _InvoiceGenerationScreenState extends State<InvoiceGenerationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _customerNameController = TextEditingController();
  final _customerPhoneController = TextEditingController();
  final _vehicleNumberController = TextEditingController();
  
  List<InvoiceItem> items = [];
  double discount = 0;
  double tax = 18;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Generate Invoice',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1A237E),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () => _shareInvoice(),
          ),
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: () => _printInvoice(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Customer Details
              _buildSectionCard(
                title: 'Customer Details',
                icon: Icons.person,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _customerNameController,
                      decoration: const InputDecoration(
                        labelText: 'Customer Name',
                        prefixIcon: Icon(Icons.person_outline),
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) => value?.isEmpty == true ? 'Required' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _customerPhoneController,
                      decoration: const InputDecoration(
                        labelText: 'Phone Number',
                        prefixIcon: Icon(Icons.phone_outlined),
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _vehicleNumberController,
                      decoration: const InputDecoration(
                        labelText: 'Vehicle Number',
                        prefixIcon: Icon(Icons.directions_car),
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              
              // Invoice Items
              _buildSectionCard(
                title: 'Invoice Items',
                icon: Icons.receipt,
                action: TextButton.icon(
                  onPressed: () => _addItem(),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Add Item'),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFFFF6B35),
                  ),
                ),
                child: items.isEmpty
                    ? _buildEmptyState('No items added')
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          return _buildInvoiceItem(items[index], index);
                        },
                      ),
              ),
              const SizedBox(height: 16),
              
              // Discount & Tax
              _buildSectionCard(
                title: 'Adjustments',
                icon: Icons.calculate,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            initialValue: discount.toString(),
                            decoration: const InputDecoration(
                              labelText: 'Discount (%)',
                              border: OutlineInputBorder(),
                            ),
                            keyboardType: TextInputType.number,
                            onChanged: (value) {
                              setState(() => discount = double.tryParse(value) ?? 0);
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextFormField(
                            initialValue: tax.toString(),
                            decoration: const InputDecoration(
                              labelText: 'Tax (%)',
                              border: OutlineInputBorder(),
                            ),
                            keyboardType: TextInputType.number,
                            onChanged: (value) {
                              setState(() => tax = double.tryParse(value) ?? 0);
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              
              // Invoice Summary
              _buildInvoiceSummary(),
              const SizedBox(height: 16),
              
              // Generate Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _generateInvoice(),
                  icon: const Icon(Icons.receipt),
                  label: const Text('Generate Invoice'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF6B35),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildSectionCard({required String title, required IconData icon, Widget? action, required Widget child}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(icon, color: const Color(0xFFFF6B35), size: 20),
                    const SizedBox(width: 8),
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1A237E),
                      ),
                    ),
                  ],
                ),
                if (action != null) action,
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
  
  Widget _buildEmptyState(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          children: [
            Icon(Icons.info_outline, color: Colors.grey[400], size: 40),
            const SizedBox(height: 8),
            Text(message, style: GoogleFonts.poppins(color: Colors.grey[500])),
          ],
        ),
      ),
    );
  }
  
  Widget _buildInvoiceItem(InvoiceItem item, int index) {
    double total = item.price * item.quantity;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.name,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                onPressed: () => setState(() => items.removeAt(index)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Qty: ${item.quantity}', style: GoogleFonts.poppins(fontSize: 12)),
              Text('₹${item.price}', style: GoogleFonts.poppins(fontSize: 12)),
              Text('Total: ₹${total.toStringAsFixed(2)}', 
                   style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildInvoiceSummary() {
    double subtotal = 0;
    for (var item in items) {
      subtotal += item.price * item.quantity;
    }
    double discountAmount = subtotal * (discount / 100);
    double taxableAmount = subtotal - discountAmount;
    double taxAmount = taxableAmount * (tax / 100);
    double total = taxableAmount + taxAmount;
    
    return Card(
      elevation: 4,
      color: const Color(0xFF1A237E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Invoice Summary',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            _buildSummaryRow('Subtotal', '₹${subtotal.toStringAsFixed(2)}', Colors.white70),
            if (discount > 0)
              _buildSummaryRow('Discount (${discount.toStringAsFixed(0)}%)', '-₹${discountAmount.toStringAsFixed(2)}', Colors.white70),
            _buildSummaryRow('Taxable Amount', '₹${taxableAmount.toStringAsFixed(2)}', Colors.white70),
            _buildSummaryRow('Tax (${tax.toStringAsFixed(0)}%)', '₹${taxAmount.toStringAsFixed(2)}', Colors.white70),
            const Divider(color: Colors.white24),
            _buildSummaryRow('Total Amount', '₹${total.toStringAsFixed(2)}', Colors.white, isBold: true),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSummaryRow(String label, String value, Color color, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.poppins(color: color)),
          Text(
            value,
            style: GoogleFonts.poppins(
              color: color,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
              fontSize: isBold ? 18 : 14,
            ),
          ),
        ],
      ),
    );
  }
  
  void _addItem() {
    showDialog(
      context: context,
      builder: (context) => _AddInvoiceItemDialog(
        onAdd: (item) => setState(() => items.add(item)),
      ),
    );
  }
  
  void _generateInvoice() {
    if (_formKey.currentState!.validate() && items.isNotEmpty) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Icon(Icons.check_circle, color: Colors.green, size: 50),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Invoice Generated Successfully!'),
              const SizedBox(height: 8),
              Text('Customer: ${_customerNameController.text}'),
              Text('Total: ₹${_calculateTotal().toStringAsFixed(2)}'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _shareInvoice();
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF6B35)),
              child: const Text('Share'),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add at least one item')),
      );
    }
  }
  
  double _calculateTotal() {
    double subtotal = 0;
    for (var item in items) {
      subtotal += item.price * item.quantity;
    }
    double discountAmount = subtotal * (discount / 100);
    double taxableAmount = subtotal - discountAmount;
    double taxAmount = taxableAmount * (tax / 100);
    return taxableAmount + taxAmount;
  }
  
  void _shareInvoice() {}
  void _printInvoice() {}
}

class InvoiceItem {
  final String name;
  final double price;
  final int quantity;
  InvoiceItem({required this.name, required this.price, required this.quantity});
}

class _AddInvoiceItemDialog extends StatefulWidget {
  final Function(InvoiceItem) onAdd;
  const _AddInvoiceItemDialog({required this.onAdd});
  
  @override
  State<_AddInvoiceItemDialog> createState() => _AddInvoiceItemDialogState();
}

class _AddInvoiceItemDialogState extends State<_AddInvoiceItemDialog> {
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _quantityController = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Invoice Item'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Item Name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _priceController,
            decoration: const InputDecoration(
              labelText: 'Price (₹)',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _quantityController,
            decoration: const InputDecoration(
              labelText: 'Quantity',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_nameController.text.isNotEmpty && 
                _priceController.text.isNotEmpty && 
                _quantityController.text.isNotEmpty) {
              widget.onAdd(InvoiceItem(
                name: _nameController.text,
                price: double.parse(_priceController.text),
                quantity: int.parse(_quantityController.text),
              ));
              Navigator.pop(context);
            }
          },
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF6B35)),
          child: const Text('Add'),
        ),
      ],
    );
  }
}