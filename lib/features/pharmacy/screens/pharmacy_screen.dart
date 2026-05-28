import 'package:flutter/material.dart';
import '../../../core/theme/clinical_clarity.dart';

class ProductData {
  final String id;
  final String name;
  final String brand;
  final String imageUrl;
  final int price;
  final int originalPrice;
  final String discount;

  ProductData({
    required this.id,
    required this.name,
    required this.brand,
    required this.imageUrl,
    required this.price,
    required this.originalPrice,
    required this.discount,
  });
}

class PharmacyScreen extends StatefulWidget {
  final Function(int) onCartUpdate;

  const PharmacyScreen({
    super.key,
    required this.onCartUpdate,
  });

  @override
  State<PharmacyScreen> createState() => _PharmacyScreenState();
}

class _PharmacyScreenState extends State<PharmacyScreen> {
  final List<ProductData> _products = [
    ProductData(
      id: 'p1',
      name: 'Vitamin C 500mg - Chewable Immunity Booster (60 Tablets)',
      brand: 'HealthVit',
      imageUrl: 'https://images.unsplash.com/photo-1616679911721-eff6eec18fcd?auto=format&fit=crop&w=400&q=80',
      price: 150,
      originalPrice: 165,
      discount: '10% OFF',
    ),
    ProductData(
      id: 'p2',
      name: 'Precision Digital Thermometer with Quick Read',
      brand: 'Dr. Morepen',
      imageUrl: 'https://images.unsplash.com/photo-1584017911766-d451b3d0e843?auto=format&fit=crop&w=400&q=80',
      price: 210,
      originalPrice: 250,
      discount: '15% OFF',
    ),
    ProductData(
      id: 'p3',
      name: 'Omron Smart BP Monitor - Upper Arm Gold Series',
      brand: 'Omron',
      imageUrl: 'https://images.unsplash.com/photo-1607619056574-7b8f304b3c93?auto=format&fit=crop&w=400&q=80',
      price: 1850,
      originalPrice: 2300,
      discount: '20% OFF',
    ),
    ProductData(
      id: 'p4',
      name: 'N95 Certified Protective Masks (Pack of 5)',
      brand: 'SafeGuard',
      imageUrl: 'https://images.unsplash.com/photo-1584622650111-993a426fbf0a?auto=format&fit=crop&w=400&q=80',
      price: 450,
      originalPrice: 475,
      discount: '5% OFF',
    ),
  ];

  final Set<String> _cartItems = {};
  String _uploadedPrescription = ''; // Empty means not uploaded

  void _toggleCart(String productId) {
    setState(() {
      if (_cartItems.contains(productId)) {
        _cartItems.remove(productId);
      } else {
        _cartItems.add(productId);
      }
      widget.onCartUpdate(_cartItems.length);
    });
  }

  void _simulatePrescriptionUpload() {
    setState(() {
      if (_uploadedPrescription.isEmpty) {
        _uploadedPrescription = 'Prescription_Rx_Kauvery.pdf';
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Prescription uploaded successfully!'),
            backgroundColor: ClinicalClarity.successGreen,
          ),
        );
      } else {
        _uploadedPrescription = '';
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Prescription removed.'),
            backgroundColor: ClinicalClarity.onSurfaceVariant,
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ClinicalClarity.background,
      appBar: AppBar(
        title: const Text(
          'Pharmacy Marketplace',
          style: TextStyle(
            fontFamily: 'Manrope',
            fontWeight: FontWeight.w700,
            color: ClinicalClarity.primary,
          ),
        ),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart, color: ClinicalClarity.primary),
                onPressed: () => _showCartDialog(context),
              ),
              if (_cartItems.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4.0),
                    decoration: const BoxDecoration(
                      color: ClinicalClarity.emergencyRed,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '${_cartItems.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search input
              const SizedBox(height: 8.0),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search for medicines, wellness products...',
                  hintStyle: const TextStyle(color: ClinicalClarity.outline),
                  prefixIcon: const Icon(Icons.search, color: ClinicalClarity.outline),
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
                    borderSide: const BorderSide(color: ClinicalClarity.surfaceBorder),
                  ),
                ),
              ),
              const SizedBox(height: 24.0),

              // Prescription upload banner
              GestureDetector(
                onTap: _simulatePrescriptionUpload,
                child: Container(
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    color: ClinicalClarity.secondaryContainer.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
                    border: Border.all(
                      color: ClinicalClarity.secondary.withValues(alpha: 0.3),
                      width: 2.0,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10.0),
                        decoration: const BoxDecoration(
                          color: ClinicalClarity.secondary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.description,
                          color: Colors.white,
                          size: 28.0,
                        ),
                      ),
                      const SizedBox(width: 14.0),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _uploadedPrescription.isEmpty
                                  ? 'Order with Prescription'
                                  : 'Prescription Uploaded',
                              style: const TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: ClinicalClarity.onSecondaryContainer,
                              ),
                            ),
                            const SizedBox(height: 2.0),
                            Text(
                              _uploadedPrescription.isEmpty
                                  ? 'Upload prescription to fulfill your order precisely.'
                                  : 'File: $_uploadedPrescription',
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12,
                                color: ClinicalClarity.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10.0),
                      ElevatedButton(
                        onPressed: _simulatePrescriptionUpload,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ClinicalClarity.secondary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(ClinicalClarity.radiusDefault),
                          ),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                        ),
                        child: Text(
                          _uploadedPrescription.isEmpty ? 'Upload' : 'Remove',
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32.0),

              // Categories Bento Grid
              const Text(
                'Shop by Category',
                style: TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: ClinicalClarity.primary,
                ),
              ),
              const SizedBox(height: 16.0),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12.0,
                crossAxisSpacing: 12.0,
                childAspectRatio: 1.5,
                children: [
                  _buildCategoryItem(Colors.amber[100]!, Icons.vaccines, 'Vitamins & Supplements'),
                  _buildCategoryItem(Colors.blue[100]!, Icons.bloodtype, 'Diabetes Care'),
                  _buildCategoryItem(Colors.pink[100]!, Icons.child_friendly, 'Baby Care'),
                  _buildCategoryItem(Colors.purple[100]!, Icons.face, 'Personal Care'),
                ],
              ),
              const SizedBox(height: 32.0),

              // Best Sellers list
              const Text(
                'Best Sellers',
                style: TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: ClinicalClarity.primary,
                ),
              ),
              const SizedBox(height: 16.0),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16.0,
                  crossAxisSpacing: 16.0,
                  childAspectRatio: 0.70,
                ),
                itemCount: _products.length,
                itemBuilder: (context, index) {
                  final prod = _products[index];
                  final isInCart = _cartItems.contains(prod.id);
                  return _buildProductCard(prod, isInCart);
                },
              ),
              const SizedBox(height: 32.0),

              // Promotional Banners Grid
              GridView.count(
                crossAxisCount: 1,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 16.0,
                childAspectRatio: 2.2,
                children: [
                  _buildPromoBanner(
                    'https://images.unsplash.com/photo-1579154204601-01588f351167?auto=format&fit=crop&w=400&q=80',
                    'Home Lab Tests',
                    'Sample collection from home.',
                    'Book Now',
                    ClinicalClarity.primary,
                  ),
                  _buildPromoBanner(
                    'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?auto=format&fit=crop&w=400&q=80',
                    'Video Consult',
                    'Talk to doctors in 15 mins.',
                    'Consult Now',
                    ClinicalClarity.secondary,
                  ),
                ],
              ),
              const SizedBox(height: 48.0),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showEmergencyAlert(context),
        backgroundColor: ClinicalClarity.emergencyRed,
        child: const Icon(Icons.emergency_share, color: Colors.white),
      ),
    );
  }

  Widget _buildCategoryItem(Color bgColor, IconData icon, String label) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
        border: Border.all(color: ClinicalClarity.surfaceBorder),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Container(
                  width: 40.0,
                  height: 40.0,
                  decoration: BoxDecoration(
                    color: bgColor.withValues(alpha: 0.5),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: ClinicalClarity.primary,
                    size: 20.0,
                  ),
                ),
                const SizedBox(width: 8.0),
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: ClinicalClarity.onSurface,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductCard(ProductData prod, bool isInCart) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
        border: Border.all(color: ClinicalClarity.surfaceBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                // Image
                Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(ClinicalClarity.radiusLarge - 1),
                    ),
                    image: DecorationImage(
                      image: NetworkImage(prod.imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Discount tag
                Positioned(
                  top: 8.0,
                  left: 8.0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 2.0),
                    decoration: BoxDecoration(
                      color: ClinicalClarity.successGreen,
                      borderRadius: BorderRadius.circular(4.0),
                    ),
                    child: Text(
                      prod.discount,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  prod.name,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: ClinicalClarity.onSurface,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2.0),
                Text(
                  prod.brand,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 10,
                    color: ClinicalClarity.outline,
                  ),
                ),
                const SizedBox(height: 8.0),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '₹${prod.price}',
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: ClinicalClarity.primary,
                      ),
                    ),
                    const SizedBox(width: 6.0),
                    Text(
                      '₹${prod.originalPrice}',
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 11,
                        color: ClinicalClarity.outline,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10.0),
                SizedBox(
                  width: double.infinity,
                  height: 36.0,
                  child: OutlinedButton(
                    onPressed: () => _toggleCart(prod.id),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: isInCart ? ClinicalClarity.successGreen : Colors.white,
                      side: BorderSide(
                        color: isInCart ? ClinicalClarity.successGreen : ClinicalClarity.primary,
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(ClinicalClarity.radiusDefault),
                      ),
                      padding: EdgeInsets.zero,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          isInCart ? Icons.check : Icons.shopping_cart,
                          color: isInCart ? Colors.white : ClinicalClarity.primary,
                          size: 14.0,
                        ),
                        const SizedBox(width: 4.0),
                        Text(
                          isInCart ? 'Added' : 'Add to Cart',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: isInCart ? Colors.white : ClinicalClarity.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPromoBanner(String imageUrl, String title, String subtitle, String btnText, Color btnColor) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          // Gradient Overlay
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  ClinicalClarity.primary.withValues(alpha: 0.9),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 12.0),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: btnColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(ClinicalClarity.radiusDefault),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
                    elevation: 0,
                  ),
                  child: Text(
                    btnText,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showCartDialog(BuildContext context) {
    if (_cartItems.isEmpty) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Shopping Cart'),
            content: const Text('Your shopping cart is empty.'),
            actions: [
              TextButton(
                child: const Text('Okay'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
      return;
    }

    final itemsList = _products.where((p) => _cartItems.contains(p.id)).toList();
    final int total = itemsList.fold(0, (sum, p) => sum + p.price);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Shopping Cart'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView(
              shrinkWrap: true,
              children: [
                ...itemsList.map((p) => ListTile(
                      title: Text(p.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                      subtitle: Text(p.brand, style: const TextStyle(fontSize: 11)),
                      trailing: Text('₹${p.price}', style: const TextStyle(fontWeight: FontWeight.bold)),
                    )),
                const Divider(),
                ListTile(
                  title: const Text('Total', style: TextStyle(fontWeight: FontWeight.bold)),
                  trailing: Text('₹$total', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: ClinicalClarity.primary)),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: ClinicalClarity.primary),
              child: const Text('Checkout', style: TextStyle(color: Colors.white)),
              onPressed: () {
                setState(() {
                  _cartItems.clear();
                  widget.onCartUpdate(0);
                });
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Order placed successfully! Details sent to SMS/Email.'),
                    backgroundColor: ClinicalClarity.successGreen,
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  void _showEmergencyAlert(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Urgent Care'),
          content: const Text('Redirecting to the emergency contact dialer...\n\nCall Number: 1066'),
          actions: [
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: ClinicalClarity.emergencyRed),
              child: const Text('Call', style: TextStyle(color: Colors.white)),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
