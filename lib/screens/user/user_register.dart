import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:velmora_apk/providers/logic.dart'; // UserProvider is here
import 'package:velmora_apk/widgets/coustombutton.dart';
import 'package:velmora_apk/screens/user/userlogin.dart'; // to navigate back

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final _formKey = GlobalKey<FormState>();

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true; // for password field
  bool _obscureConfirm = true; // for confirm password field

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;

    // Check if passwords match
    if (_passwordController.text.trim() !=
        _confirmPasswordController.text.trim()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Passwords do not match"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final provider = context.read<UserProvider>();
    final result = await provider.register(
      name:
          "${_firstNameController.text.trim()} ${_lastNameController.text.trim()}",
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
      phone: "", // You can add a phone field later if needed
    );

    if (!mounted) return;

    if (result == null) {
      // Registration successful
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Account created! Please login."),
          backgroundColor: Colors.green,
        ),
      );
      // Navigate to login screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Userlogin()),
      );
    } else {
      // Registration failed
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<UserProvider>().isLoading;

    return Scaffold(
      backgroundColor: Colors.white24,
      body: Center(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Container(
              width: 350,
              decoration: BoxDecoration(
                color: Colors.pink.shade200,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 4,
                    spreadRadius: 2,
                    color: Colors.pink.shade100,
                    offset: const Offset(0.1, 0.1),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    "Welcome To",
                    style: TextStyle(fontSize: 25, color: Colors.white),
                  ),
                  const Text(
                    "Velmora",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const Text(
                    "For Baby .For Future",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white60,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage(
                      'assets/images/circle.png',
                    ), // ensure this path exists
                  ),
                  const SizedBox(height: 12),
                  Stack(
                    children: [
                      Container(
                        width: 350,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 0,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                _buildTextField(
                                  controller: _firstNameController,
                                  label: "First Name",
                                  icon: Icons.person,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Enter first name";
                                    }
                                    if (value.length < 3) {
                                      return "Minimum 3 characters";
                                    }
                                    return null;
                                  },
                                ),
                                _buildTextField(
                                  controller: _lastNameController,
                                  label: "Last Name",
                                  icon: Icons.person,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Enter last name";
                                    }
                                    return null;
                                  },
                                ),
                                _buildTextField(
                                  controller: _emailController,
                                  label: "E-Mail",
                                  icon: Icons.mail,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Enter email";
                                    }
                                    if (!value.contains("@")) {
                                      return "Please enter a valid Gmail address";
                                    }
                                    return null;
                                  },
                                ),
                                _buildTextField(
                                  controller: _passwordController,
                                  label: "Password",
                                  icon: Icons.lock,
                                  obscureText: _obscurePassword,
                                  onToggleVisibility: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Please enter password";
                                    }
                                    if (value.length < 6) {
                                      return "Minimum 6 characters needed";
                                    }
                                    if (!RegExp(r'[A-Z]').hasMatch(value)) {
                                      return "Add one uppercase letter";
                                    }
                                    if (!RegExp(r'[a-z]').hasMatch(value)) {
                                      return "Add one lowercase letter";
                                    }
                                    if (!RegExp(r'[0-9]').hasMatch(value)) {
                                      return "Add one number";
                                    }
                                    if (!RegExp(
                                      r'[!@#$%^&*(),.?":{}|<>]',
                                    ).hasMatch(value)) {
                                      return "Add one special character";
                                    }
                                    return null;
                                  },
                                ),
                                _buildTextField(
                                  controller: _confirmPasswordController,
                                  label: "Confirm Password",
                                  icon: Icons.lock,
                                  obscureText: _obscureConfirm,
                                  onToggleVisibility: () {
                                    setState(() {
                                      _obscureConfirm = !_obscureConfirm;
                                    });
                                  },
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Please confirm password";
                                    }
                                    if (value.length < 6) {
                                      return "Minimum 6 characters";
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 10),
                                isLoading
                                    ? const CircularProgressIndicator()
                                    : Coustombutton(
                                        text: "Register",
                                        onPressed: _handleRegister,
                                        theame: Colors.purple.shade300,
                                      ),
                                const SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Text(
                                      "Already have an account? ",
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.black38,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const Userlogin(),
                                          ),
                                        );
                                      },
                                      child: const Text(
                                        "Login",
                                        style: TextStyle(
                                          color: Colors.pink,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 1,
                                      width: 110,
                                      color: Colors.pink,
                                    ),
                                    const Text(
                                      " or continue with ",
                                      style: TextStyle(
                                        color: Colors.black38,
                                        fontWeight: FontWeight.w200,
                                      ),
                                    ),
                                    Container(
                                      height: 1,
                                      width: 110,
                                      color: Colors.pink,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                // Social buttons (you can keep as is)
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    _socialButton(
                                      icon: const CircleAvatar(
                                        radius: 15,
                                        backgroundImage: NetworkImage(
                                          "https://upload.wikimedia.org/wikipedia/commons/5/53/Google_%22G%22_Logo.svg",
                                        ),
                                      ),
                                      label: "Google",
                                    ),
                                    _socialButton(
                                      icon: const Icon(
                                        Icons.facebook,
                                        color: Colors.blue,
                                      ),
                                      label: "Facebook",
                                    ),
                                    _socialButton(
                                      icon: const Icon(Icons.apple),
                                      label: "Apple",
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscureText = false,
    VoidCallback? onToggleVisibility,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        validator: validator,
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
          labelText: label,
          prefixIcon: Icon(icon),
          suffixIcon: onToggleVisibility != null
              ? IconButton(
                  onPressed: onToggleVisibility,
                  icon: Icon(
                    obscureText ? Icons.visibility_off : Icons.visibility,
                  ),
                )
              : null,
        ),
      ),
    );
  }

  Widget _socialButton({required Widget icon, required String label}) {
    return Column(
      children: [
        Container(
          height: 70,
          width: 70,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                spreadRadius: 0.2,
                blurRadius: 0.1,
                color: Colors.pink.shade100,
                offset: const Offset(0.0, 0.1),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon,
              Text(label, style: const TextStyle(fontSize: 13)),
            ],
          ),
        ),
      ],
    );
  }
}
