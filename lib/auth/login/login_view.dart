import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'login_controller.dart';
import 'package:iforenta_app_2/auth/forgot/forgot_phone_view.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  late final LoginController c;

  @override
  void initState() {
    super.initState();
    c = Get.put(LoginController());
  }

  @override
  Widget build(BuildContext context) {
    const kPrimary = Color(0xFF2D262B); // charcoal from logo
    const kAccent = Color(0xFFC8A227); // gold from Arabic mark
    const kSoftBg = Color(0xFFF4F4F2);
    const kCardBorder = Color(0xFFE5E7EB);

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final bgColor = isDark ? const Color(0xFF0F1115) : kSoftBg;
    final surfaceColor = isDark ? const Color(0xFF171A20) : Colors.white;
    final borderColor = isDark ? Colors.white10 : kCardBorder;
    final textColor = isDark ? Colors.white : kPrimary;
    final subTextColor = isDark ? Colors.white60 : const Color(0xFF6B7280);
    final fieldFill = isDark ? const Color(0xFF11151B) : const Color(0xFFF8F8F6);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: bgColor,
        body: SafeArea(
          child: Stack(
            children: [
              Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: _EvorantaBackgroundPainter(
                      strokeColor: isDark ? Colors.white10 : const Color(0x332D262B),
                      accentColor: isDark ? const Color(0x66C8A227) : const Color(0x55C8A227),
                    ),
                  ),
                ),
              ),
              Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 430),
                    child: Container(
                      decoration: BoxDecoration(
                        color: surfaceColor,
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: borderColor),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(isDark ? 0.24 : 0.06),
                            blurRadius: 30,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            padding: const EdgeInsets.fromLTRB(22, 24, 22, 18),
                            decoration: BoxDecoration(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: isDark
                                    ? const [Color(0xFF1D2128), Color(0xFF171A20)]
                                    : const [Color(0xFFF7F7F4), Colors.white],
                              ),
                            ),
                            child: Column(
                              children: [
                                Container(
                                  width: 118,
                                  height: 118,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(34),
                                    border: Border.all(
                                      color: isDark ? Colors.white12 : const Color(0x332D262B),
                                      width: 1.4,
                                    ),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(34),
                                    child: Padding(
                                      padding: const EdgeInsets.all(14),
                                      child: Image.asset(
                                        'assets/images/ev.jpg',
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'EVORANTA',
                                  style: TextStyle(
                                    color: textColor,
                                    fontSize: 28,
                                    fontWeight: FontWeight.w300,
                                    letterSpacing: 4,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Container(
                                  width: 82,
                                  height: 3,
                                  decoration: BoxDecoration(
                                    color: kAccent,
                                    borderRadius: BorderRadius.circular(99),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'أهلاً بعودتك',
                                  style: TextStyle(
                                    color: textColor,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'حيث يلتقى الطعم مع الفن',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: subTextColor,
                                    fontSize: 13,
                                    height: 1.6,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 6, 20, 20),
                            child: Form(
                              key: c.formKey,
                              autovalidateMode: AutovalidateMode.onUserInteraction,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  const SizedBox(height: 8),
                                  Text(
                                    'تسجيل الدخول',
                                    style: TextStyle(
                                      color: textColor,
                                      fontSize: 17,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'أدخل بيانات حسابك للمتابعة',
                                    style: TextStyle(
                                      color: subTextColor,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                  _ElegantField(
                                    child: TextFormField(
                                      controller: c.phoneCtrl,
                                      keyboardType: TextInputType.phone,
                                      textInputAction: TextInputAction.next,
                                      style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
                                      decoration: InputDecoration(
                                        labelText: 'رقم الهاتف',
                                        labelStyle: TextStyle(
                                          color: subTextColor,
                                          fontWeight: FontWeight.w700,
                                        ),
                                        prefixIcon: Icon(Icons.phone_outlined, color: kAccent),
                                        filled: true,
                                        fillColor: fieldFill,
                                        border: InputBorder.none,
                                        contentPadding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 16,
                                        ),
                                      ),
                                      validator: c.validatePhone,
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  Obx(
                                    () => _ElegantField(
                                      child: TextFormField(
                                        controller: c.passCtrl,
                                        obscureText: c.hidePass.value,
                                        textInputAction: TextInputAction.done,
                                        onFieldSubmitted: (_) => _tryLogin(),
                                        style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
                                        decoration: InputDecoration(
                                          labelText: 'كلمة المرور',
                                          labelStyle: TextStyle(
                                            color: subTextColor,
                                            fontWeight: FontWeight.w700,
                                          ),
                                          prefixIcon: Icon(Icons.lock_outline_rounded, color: kAccent),
                                          suffixIcon: IconButton(
                                            onPressed: c.togglePass,
                                            icon: Icon(
                                              c.hidePass.value
                                                  ? Icons.visibility_off_outlined
                                                  : Icons.visibility_outlined,
                                              color: subTextColor,
                                            ),
                                          ),
                                          filled: true,
                                          fillColor: fieldFill,
                                          border: InputBorder.none,
                                          contentPadding: const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 16,
                                          ),
                                        ),
                                        validator: c.validatePass,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: TextButton(
                                      onPressed: () => Get.to(const ForgotPhoneView()),
                                      style: TextButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        foregroundColor: kAccent,
                                      ),
                                      child: const Text(
                                        'نسيت كلمة المرور؟',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  SizedBox(
                                    height: 52,
                                    child: Obx(
                                      () => ElevatedButton(
                                        onPressed: c.loading.value ? null : _tryLogin,
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: kPrimary,
                                          foregroundColor: Colors.white,
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(16),
                                          ),
                                        ),
                                        child: c.loading.value
                                            ? const SizedBox(
                                                width: 22,
                                                height: 22,
                                                child: CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                  color: Colors.white,
                                                ),
                                              )
                                            : const Text(
                                                'تسجيل دخول',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w800,
                                                  fontSize: 15,
                                                  letterSpacing: 0.4,
                                                ),
                                              ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  SizedBox(
                                    height: 48,
                                    child: Obx(
                                      () => OutlinedButton(
                                        onPressed: c.loading.value ? null : c.loginAsGuest,
                                        style: OutlinedButton.styleFrom(
                                          side: BorderSide(color: kAccent.withOpacity(0.85), width: 1.2),
                                          foregroundColor: textColor,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(16),
                                          ),
                                        ),
                                        child: const Text(
                                          'الدخول بحساب تجريبي',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  Container(
                                    padding: const EdgeInsets.symmetric(vertical: 8),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        top: BorderSide(color: borderColor),
                                      ),
                                    ),
                                    child: Center(
                                      child: TextButton(
                                        onPressed: c.goToRegister,
                                        style: TextButton.styleFrom(foregroundColor: kAccent),
                                        child: const Text(
                                          'إنشاء حساب جديد',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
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
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _tryLogin() {
    FocusScope.of(context).unfocus();
    final ok = c.formKey.currentState?.validate() ?? false;
    if (ok) c.login();
  }
}

class _ElegantField extends StatelessWidget {
  final Widget child;

  const _ElegantField({required this.child});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDark ? Colors.white10 : const Color(0xFFE7E7E4),
        ),
      ),
      child: child,
    );
  }
}

class _EvorantaBackgroundPainter extends CustomPainter {
  final Color strokeColor;
  final Color accentColor;

  const _EvorantaBackgroundPainter({
    required this.strokeColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final main = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2;

    final accent = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    final w = size.width;
    final top = size.height * 0.07;
    final left = w * 0.23;
    final right = w * 0.77;
    final bottom = size.height * 0.78;
    const radius = 46.0;

    final path = Path()
      ..moveTo(left, top + 120)
      ..lineTo(left, top + radius)
      ..quadraticBezierTo(left, top, left + radius, top)
      ..lineTo(right - radius, top)
      ..quadraticBezierTo(right, top, right, top + radius)
      ..lineTo(right, top + 120)
      ..moveTo(left, bottom - 120)
      ..lineTo(left, bottom - radius)
      ..quadraticBezierTo(left, bottom, left + radius, bottom)
      ..lineTo(right - radius, bottom)
      ..quadraticBezierTo(right, bottom, right, bottom - radius)
      ..lineTo(right, bottom - 120);

    canvas.drawPath(path, main);

    final accentY = size.height * 0.47;
    canvas.drawLine(
      Offset(w * 0.28, accentY),
      Offset(w * 0.72, accentY),
      accent,
    );
  }

  @override
  bool shouldRepaint(covariant _EvorantaBackgroundPainter oldDelegate) {
    return oldDelegate.strokeColor != strokeColor ||
        oldDelegate.accentColor != accentColor;
  }
}
