import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool darkMode = false;
  bool notifications = true;
  bool biometric = false;
  bool autoBackup = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _header(),
            const SizedBox(height: 20),
            _content(),
          ],
        ),
      ),
    );
  }

  // ================= HEADER =================
  Widget _header() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.deepOrange.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: const [
          Icon(Icons.settings_rounded, size: 40),
          SizedBox(height: 12),
          Text("App Settings",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 4),
          Text("Customize your experience",
              style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  // ================= CONTENT =================
  Widget _content() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader("Appearance"),
          _buildSettingsCard(
            child: Column(
              children: [
                _buildSwitchTile(
                  icon: Icons.dark_mode,
                  title: "Dark Mode",
                  subtitle: "Switch theme",
                  value: darkMode,
                  color: Colors.blue,
                  onChanged: (v) {
                    setState(() => darkMode = v);
                    _snack(v ? "Dark Mode Enabled" : "Dark Mode Disabled");
                  },
                ),
                const Divider(),
                _buildListTile(
                  icon: Icons.language,
                  title: "Language",
                  subtitle: "English / Urdu",
                  color: Colors.green,
                  onTap: _languageDialog,
                ),
                const Divider(),
                _buildListTile(
                  icon: Icons.currency_exchange,
                  title: "Currency",
                  subtitle: "PKR / USD",
                  color: Colors.orange,
                  onTap: _currencyBottomSheet,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          _buildSectionHeader("Security & Privacy"),
          _buildSettingsCard(
            child: Column(
              children: [
                _buildListTile(
                  icon: Icons.lock,
                  title: "Change Password",
                  subtitle: "Update password",
                  color: Colors.red,
                  onTap: _changePasswordDialog,
                ),
                const Divider(),
                _buildSwitchTile(
                  icon: Icons.fingerprint,
                  title: "Biometric Authentication",
                  subtitle: "Fingerprint / Face ID",
                  value: biometric,
                  color: Colors.purple,
                  onChanged: _biometricToggle,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          _buildSectionHeader("Notifications"),
          _buildSettingsCard(
            child: Column(
              children: [
                _buildSwitchTile(
                  icon: Icons.notifications,
                  title: "Push Notifications",
                  subtitle: "Budget alerts",
                  value: notifications,
                  color: Colors.orange,
                  onChanged: (v) {
                    setState(() => notifications = v);
                    _snack(v
                        ? "Notifications Enabled"
                        : "Notifications Disabled");
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          _buildSectionHeader("Data & Storage"),
          _buildSettingsCard(
            child: Column(
              children: [
                _buildSwitchTile(
                  icon: Icons.backup,
                  title: "Auto Backup",
                  subtitle: "Backup data",
                  value: autoBackup,
                  color: Colors.cyan,
                  onChanged: (v) {
                    setState(() => autoBackup = v);
                    _snack("Auto Backup Updated");
                  },
                ),
                const Divider(),
                _buildListTile(
                  icon: Icons.cloud_download,
                  title: "Export Data",
                  subtitle: "Download data",
                  color: Colors.blue,
                  onTap: () => _snack("Exporting data..."),
                ),
                const Divider(),
                _buildListTile(
                  icon: Icons.delete,
                  title: "Clear Cache",
                  subtitle: "Free storage",
                  color: Colors.grey,
                  onTap: _clearCacheDialog,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          _logoutButton(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // ================= ACTION METHODS =================

  void _languageDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Select Language"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text("English"),
              onTap: () {
                Navigator.pop(context);
                _snack("Language set to English");
              },
            ),
            ListTile(
              title: const Text("Urdu"),
              onTap: () {
                Navigator.pop(context);
                _snack("Language set to Urdu");
              },
            ),
          ],
        ),
      ),
    );
  }

  void _currencyBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: const Text("PKR"),
            onTap: () {
              Navigator.pop(context);
              _snack("Currency set to PKR");
            },
          ),
          ListTile(
            title: const Text("USD"),
            onTap: () {
              Navigator.pop(context);
              _snack("Currency set to USD");
            },
          ),
        ],
      ),
    );
  }

  void _changePasswordDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Change Password"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            TextField(decoration: InputDecoration(labelText: "Old Password")),
            TextField(decoration: InputDecoration(labelText: "New Password")),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _snack("Password Updated");
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  void _biometricToggle(bool value) {
    if (value) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Biometric Verification"),
          content:
          const Text("Confirm biometric authentication to enable."),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel")),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() => biometric = true);
                _snack("Biometric Enabled");
              },
              child: const Text("Verify"),
            ),
          ],
        ),
      );
    } else {
      setState(() => biometric = false);
      _snack("Biometric Disabled");
    }
  }

  void _clearCacheDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Clear Cache"),
        content: const Text("Are you sure you want to clear cache?"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _snack("Cache Cleared");
            },
            child: const Text("Clear"),
          ),
        ],
      ),
    );
  }

  Widget _logoutButton() {
    return InkWell(
      onTap: () {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Logout"),
            content: const Text("Do you want to logout?"),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel")),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushReplacementNamed(context, '/login');
                },
                child: const Text("Logout"),
              ),
            ],
          ),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.blueAccent),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.logout, color: Colors.blueAccent),
            SizedBox(width: 8),
            Text("Logout",
                style: TextStyle(
                    color: Colors.blueAccent,
                    fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(title,
          style: const TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildSettingsCard({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4)),
        ],
      ),
      child: child,
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Color color,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      secondary: Icon(icon, color: color),
      title: Text(title),
      subtitle: Text(subtitle),
      value: value,
      onChanged: onChanged,
      activeColor: color,
    );
  }
}
