import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  // 1. Fixed the empty text parameter error here
  final _phone = TextEditingController();
  final _hobbies = TextEditingController();
  final _description = TextEditingController();

  @override
  void dispose() {
    _phone.dispose();
    _hobbies.dispose();
    _description.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    // 2. Moved logic to a proper method for clarity
    _loadCurrentProfile();
  }

  Future<void> _loadCurrentProfile() async {
    final auth = AuthService.instance();
    await auth.init();
    final p = await auth.getProfile();
    
    if (!mounted) return;

    setState(() {
      // 3. Added null checks and default strings
      if (p['phone'] != null) _phone.text = p['phone'].toString();
      if (p['hobbies'] != null) _hobbies.text = p['hobbies'].toString();
      
      // Checking multiple possible keys for bio/description
      String bioText = p['bio']?.toString() ?? p['description']?.toString() ?? "";
      _description.text = bioText;
    });
  }

  InputDecoration _inputDecoration(String label, {String? hint}) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    );
  }

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFF9F6F6);
    const purple = Color(0xFF58239F);
    const slate100 = Color(0xFFF1F5F9);

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        title: const Text("Edit Profile"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Edit Profile",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF1E293B),
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 14),
                
                // Top Summary Card
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(color: Colors.grey.shade200),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 40,
                              backgroundColor: Colors.grey.shade300,
                              child: const Text("J", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF64748B))),
                            ),
                            const SizedBox(width: 14),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Your Profile", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF334155))),
                                  SizedBox(height: 4),
                                  Text("Update your details below", style: TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // Form Card
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(color: Colors.grey.shade200),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Update Profile", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Color(0xFF1E293B))),
                        const SizedBox(height: 14),
                        TextField(
                          controller: _phone,
                          keyboardType: TextInputType.phone,
                          decoration: _inputDecoration("Phone Number", hint: "e.g., 0812..."),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _hobbies,
                          decoration: _inputDecoration("Hobbies", hint: "Padel, Futsal, Photography"),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _description,
                          maxLines: 5,
                          decoration: _inputDecoration("Bio/Description", hint: "Describe your experience..."),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: () async {
                              final auth = AuthService.instance();
                              final ok = await auth.updateProfile({
                                'phone': _phone.text.trim(),
                                'hobbies': _hobbies.text.trim(),
                                'description': _description.text.trim(),
                                'bio': _description.text.trim(),
                              });
                              
                              if (!mounted) return;
                              
                              if (ok) {
                                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile saved')));
                                Navigator.pop(context, true); // Pass true to signal a refresh
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to save profile')));
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: purple,
                              foregroundColor: const Color(0xFFFFEC58),
                              shape: const StadiumBorder(),
                            ),
                            child: const Text("Save Profile"),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}