import 'package:flutter/material.dart';

class KycUploadScreen extends StatelessWidget {
  const KycUploadScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KYC Upload')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Soumettre vos documents KYC',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text('Pièce d\'identité'),
                trailing: ElevatedButton(onPressed: () {}, child: const Text('Ajouter')),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const Icon(Icons.description),
                title: const Text('Justificatif de domicile'),
                trailing: ElevatedButton(onPressed: () {}, child: const Text('Ajouter')),
              ),
            ),
            const Spacer(),
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () {}, child: const Text('Soumettre'))),
          ],
        ),
      ),
    );
  }
}
