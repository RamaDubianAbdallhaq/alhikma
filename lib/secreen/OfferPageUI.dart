import 'package:flutter/material.dart';

class OfferPageUI extends StatelessWidget {
  const OfferPageUI({super.key});

  // A list of data for the offer cards
  final List<Map<String, dynamic>> offers = const [
    {
      'listenCount': '80',
      'price': '500',
      'bookTitle': 'كتاب رياض الصالحين',
    },
    {
      'listenCount': '120',
      'price': '800',
      'bookTitle': 'كتاب صحيح البخاري',
    },
    {
      'listenCount': '80',
      'price': '1300',
      'bookTitle': 'كتاب رياض الصالحين',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: Column(
            children: [
              // Header Section with icons and counters
              _buildHeader(),
              const SizedBox(height: 20),
              // Offer cards list
              Expanded(
                child: ListView.builder(
                  itemCount: offers.length,
                  itemBuilder: (context, index) {
                    final offer = offers[index];
                    return _buildOfferCard(
                      listenCount: offer['listenCount'],
                      price: offer['price'],
                      bookTitle: offer['bookTitle'],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget for building the header section
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              _buildCounterIcon(
                icon: Icons.grass, // Using a similar icon for the leaf
                count: '150',
              ),
              const SizedBox(width: 15),
              _buildCounterIcon(
                icon: Icons.headphones,
                count: '80',
              ),
            ],
          ),
          const CircleAvatar(
            backgroundColor: Color(0xFF00A9A9),
            child: Icon(
              Icons.person,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget for the counter display in the header
  Widget _buildCounterIcon({required IconData icon, required String count}) {
    return Row(
      children: [
        Icon(
          icon,
          color: Colors.amber,
          size: 24,
        ),
        const SizedBox(width: 5),
        Text(
          count,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // Widget for building a single offer card
  Widget _buildOfferCard({
    required String listenCount,
    required String price,
    required String bookTitle,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _buildCardIcon(Icons.headphones, listenCount, 'تسميعة ب'),
              const Spacer(),
              _buildCardIcon(Icons.grass, price, ''), // Leaf icon for price
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.book, color: Color(0xFF00A9A9), size: 24),
              const SizedBox(width: 8),
              Text(
                bookTitle,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Align(
            alignment: Alignment.bottomLeft,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00A9A9),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              child: const Text(
                'تفعيل الباقة',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget for the icons and text inside the card
  Widget _buildCardIcon(IconData icon, String count, String text) {
    return Row(
      children: [
        Icon(
          icon,
          color: const Color(0xFF00A9A9),
          size: 24,
        ),
        const SizedBox(width: 8),
        Text(
          '$text $count',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
