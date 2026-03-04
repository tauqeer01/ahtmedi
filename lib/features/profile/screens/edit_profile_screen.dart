import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mock_data.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Profile', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Save'))],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Avatar
            Center(child: Stack(children: [
              CircleAvatar(radius: 48, backgroundColor: AppColors.primarySurface,
                child: Text((user['name'] as String).substring(0, 1), style: GoogleFonts.inter(fontSize: 36, fontWeight: FontWeight.w700, color: AppColors.primary))),
              Positioned(bottom: 0, right: 0,
                child: Container(width: 32, height: 32,
                  decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
                  child: const Icon(Icons.camera_alt, color: Colors.white, size: 16))),
            ])),
            const SizedBox(height: 28),
            _Field(label: 'Full Name', value: user['name'] as String),
            _Field(label: 'Email', value: user['email'] as String),
            _Field(label: 'Phone', value: user['phone'] as String),
            _Field(label: 'Grade', value: user['grade'] as String),
            _Field(label: 'Target Year', value: user['targetYear'] as String),
          ],
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final String label, value;
  const _Field({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.only(bottom: 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textSecondary)),
        const SizedBox(height: 8),
        TextFormField(initialValue: value, decoration: const InputDecoration()),
      ]));
  }
}
