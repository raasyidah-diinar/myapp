import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_screen.dart';

class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  final nameC  = TextEditingController();
  final emailC = TextEditingController();
  final descC  = TextEditingController();

  bool loading = true;
  bool saving  = false;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  // ================= LOAD PROFILE (DUMMY) =================
  Future<void> loadProfile() async {
    await Future.delayed(const Duration(milliseconds: 800));

    // data dummy
    nameC.text  = "User Demo";
    emailC.text = "user@email.com";
    descC.text  = "This is a demo profile";

    setState(() => loading = false);
  }

  // ================= SAVE PROFILE (DUMMY) =================
  Future<void> saveProfile() async {
    final name  = nameC.text.trim();
    final email = emailC.text.trim();

    if (name.isEmpty || email.isEmpty) {
      show("Name dan Email wajib diisi");
      return;
    }

    setState(() => saving = true);

    await Future.delayed(const Duration(seconds: 1));

    show("Profile berhasil disimpan ✅");
    Navigator.pop(context, true);

    setState(() => saving = false);
  }

  // ================= LOGOUT =================
  void logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  void show(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        title: Text(
          "Edit Profile",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            /// AVATAR
            Center(
              child: CircleAvatar(
                radius: 48,
                backgroundColor: const Color(0xFFF3F3F3),
                child: const Icon(Icons.person,
                    size: 45, color: Colors.grey),
              ),
            ),

            const SizedBox(height: 15),

            Text(
              "Personal Information",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 20),

            field("Full Name", nameC),
            field("Email", emailC),
            field("Bio / Description", descC, max: 3),

            const SizedBox(height: 28),

            /// SAVE BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saving ? null : saveProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding:
                      const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: saving
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text("Save Changes"),
              ),
            ),

            const SizedBox(height: 15),

            /// LOGOUT
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: logout,
                style: OutlinedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(vertical: 15),
                  side: const BorderSide(color: Colors.red),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  "Logout",
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= INPUT FIELD =================
  Widget field(String label, TextEditingController c, {int max = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 6),

        TextField(
          controller: c,
          maxLines: max,
          style: GoogleFonts.poppins(),
          decoration: InputDecoration(
            hintText: "Enter $label",
            filled: true,
            fillColor: const Color(0xFFF6F6F6),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),

        const SizedBox(height: 14),
      ],
    );
  }
}
