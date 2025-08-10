import 'package:flutter/material.dart';

class InsurancePage extends StatelessWidget {
  const InsurancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top section with image
            Container(
              height: 250,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                      'assets/images/insurance.png'), // Replace with your image asset
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Spacer to create some space between the image and the content
            const SizedBox(height: 20),

            // Bottom section with the floating boxes
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Name Box
                  _floatingBox(
                    context,
                    title: 'Name',
                    content: 'John Doe',
                  ),
                  const SizedBox(height: 20),

                  // Insurance Status Box
                  _floatingBox(
                    context,
                    title: 'Insurance Status',
                    content: 'Active',
                  ),
                  const SizedBox(height: 20),

                  // Expiry Date Box
                  _floatingBox(
                    context,
                    title: 'Expiry Date',
                    content: '12/31/2025',
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Floating Box Widget
  Widget _floatingBox(BuildContext context,
      {required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Material(
        elevation: 6,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.white, // Solid white background
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                ),
              ),
              Text(
                content,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
