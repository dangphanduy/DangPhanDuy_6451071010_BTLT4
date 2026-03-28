import 'package:flutter/material.dart';
import '../widgets/custom_text_form_field.dart';
import '../utils/regex_patterns.dart';

class RegisterFormPage extends StatefulWidget {
  @override
  State<RegisterFormPage> createState() => _RegisterFormPageState();
}

class _RegisterFormPageState extends State<RegisterFormPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final FocusNode fullNameFocusNode = FocusNode();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();

  bool _showFullNameError = false;
  bool _showEmailError = false;
  bool _isPasswordValid = false;

  bool agreePolicy = false;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    
    fullNameFocusNode.addListener(() {
      if (!fullNameFocusNode.hasFocus) {
        setState(() {
          _showFullNameError = fullNameController.text.isEmpty;
        });
      }
    });

    emailFocusNode.addListener(() {
      if (!emailFocusNode.hasFocus) {
        setState(() {
          _showEmailError = !RegexPatterns.email.hasMatch(emailController.text);
        });
      }
    });
    
    passwordController.addListener(() {
      setState(() {
        _isPasswordValid = passwordController.text.length >= 6;
      });
    });
  }

  @override
  void dispose() {
    fullNameFocusNode.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    super.dispose();
  }

  void submitForm() {
    setState(() {
      _showFullNameError = fullNameController.text.isEmpty;
      _showEmailError = !RegexPatterns.email.hasMatch(emailController.text);
    });

    if (fullNameController.text.isNotEmpty && !_showEmailError) {
      if (!agreePolicy) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Bạn phải đồng ý điều khoản')),
        );
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đăng ký thành công 🎉')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Đăng Ký Tài Khoản', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1B4D4B),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Spacer(),
                  Column(
                    children: [
                      const Icon(Icons.account_circle, size: 90, color: Color(0xFF1B4D4B)),
                      const Text("Account Circle", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    ],
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text("Đã có tài khoản?", style: TextStyle(fontSize: 13)),
                        TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero, 
                            minimumSize: const Size(0, 0), 
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap
                          ),
                          child: const Text("Đăng nhập", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B4D4B), fontSize: 15)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              
              // Họ và tên
              Stack(
                clipBehavior: Clip.none,
                children: [
                  CustomTextFormField(
                    controller: fullNameController,
                    focusNode: fullNameFocusNode,
                    label: "Họ và tên",
                    borderColor: _showFullNameError ? Colors.red[300] : (fullNameController.text.isNotEmpty ? Colors.green[300] : null),
                    suffixIcon: fullNameController.text.isNotEmpty && !_showFullNameError ? const Icon(Icons.check, color: Colors.green) : null,
                  ),
                  const Positioned(
                    right: -12, 
                    top: 15,
                    child: Text("*", style: TextStyle(color: Colors.red, fontSize: 20))
                  ),
                ],
              ),
              if (_showFullNameError)
                Padding(
                  padding: const EdgeInsets.only(left: 12, top: 4),
                  child: Text("Vui lòng nhập họ và tên", style: TextStyle(color: Colors.red[300], fontSize: 12)),
                ),
              const SizedBox(height: 20),

              // Email
              Stack(
                clipBehavior: Clip.none,
                children: [
                  CustomTextFormField(
                    controller: emailController,
                    focusNode: emailFocusNode,
                    label: "Email",
                    borderColor: _showEmailError ? Colors.red[300] : (emailController.text.isNotEmpty ? Colors.green[300] : null),
                    suffixIcon: emailController.text.isNotEmpty && !_showEmailError ? const Icon(Icons.check, color: Colors.green) : null,
                  ),
                  const Positioned(
                    right: -12, 
                    top: 15,
                    child: Text("*", style: TextStyle(color: Colors.red, fontSize: 20))
                  ),
                ],
              ),
              if (_showEmailError)
                Padding(
                  padding: const EdgeInsets.only(left: 12, top: 4),
                  child: Text("Email không hợp lệ", style: TextStyle(color: Colors.red[300], fontSize: 12)),
                ),
              const SizedBox(height: 20),

              // Mật khẩu
              CustomTextFormField(
                controller: passwordController,
                focusNode: passwordFocusNode,
                label: "Mật khẩu",
                obscureText: _obscurePassword,
                borderColor: _isPasswordValid ? Colors.green[300] : null,
                suffixIcon: IconButton(
                  icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
                  onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                ),
              ),
              const SizedBox(height: 25),

              Row(
                children: [
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: Checkbox(
                      value: agreePolicy,
                      onChanged: (value) => setState(() => agreePolicy = value!),
                      activeColor: const Color(0xFF1B4D4B),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text("Tôi đồng ý với các Điều khoản & Chính sách", style: TextStyle(fontSize: 14)),
                  ),
                ],
              ),
              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF4A460),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Đăng Ký", 
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
