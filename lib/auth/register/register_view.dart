import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'register_controller.dart';
import '../../../app_routes.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _formKey = GlobalKey<FormState>();
  late final RegisterController c;

  @override
  void initState() {
    super.initState();
    c = Get.put(RegisterController(), permanent: true);
  }

  @override
  Widget build(BuildContext context) {
    const kCharcoal = Color(0xFF242226);
    const kGold = Color(0xFFC9A227);
    const kSoftBg = Color(0xFFF6F4F1);

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final pageBg = isDark ? const Color(0xFF111114) : kSoftBg;
    final cardColor = isDark ? const Color(0xFF1A1A1F) : Colors.white;
    final primaryText = isDark ? Colors.white : kCharcoal;
    final secondaryText =
        isDark ? Colors.white70 : const Color(0xFF7C7A80);
    final fieldFill =
        isDark ? const Color(0xFF141418) : const Color(0xFFF3F1EE);
    final fieldBorder =
        isDark ? Colors.white.withOpacity(.08) : const Color(0xFFE7E2DB);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: pageBg,
        body: SafeArea(
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _EvorantaBackgroundPainter(
                    strokeColor: isDark
                        ? Colors.white.withOpacity(.05)
                        : kCharcoal.withOpacity(.06),
                    accentColor: kGold.withOpacity(isDark ? .09 : .12),
                  ),
                ),
              ),
              ListView(
                padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: cardColor,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: fieldBorder),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(.05),
                                blurRadius: 16,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 18,
                            color: primaryText,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'إنشاء حساب جديد',
                              style: TextStyle(
                                color: primaryText,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -.2,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'أنشئ حسابك وابدأ بطلب وجباتك من EVORANTA',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: secondaryText,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  Center(
                    child: Column(
                      children: [
                        Container(
                          width: 92,
                          height: 92,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: cardColor,
                            borderRadius: BorderRadius.circular(28),
                            border: Border.all(
                              color: isDark
                                  ? Colors.white.withOpacity(.08)
                                  : kCharcoal.withOpacity(.08),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(.06),
                                blurRadius: 22,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(22),
                            child: Image.asset(
                              'assets/images/ev.jpg',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'EVORANTA',
                          style: TextStyle(
                            color: primaryText,
                            fontSize: 23,
                            fontWeight: FontWeight.w300,
                            letterSpacing: 2.6,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          width: 72,
                          height: 3,
                          decoration: BoxDecoration(
                            color: kGold,
                            borderRadius: BorderRadius.circular(99),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),

                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(26),
                      border: Border.all(color: fieldBorder),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.05),
                          blurRadius: 24,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'بيانات الحساب',
                            style: TextStyle(
                              color: primaryText,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'أدخل بياناتك بدقة لتسهيل عملية التوصيل والتواصل.',
                            style: TextStyle(
                              color: secondaryText,
                              fontSize: 12.5,
                              height: 1.45,
                            ),
                          ),
                          const SizedBox(height: 18),

                          _modernField(
                            context: context,
                            controller: c.nameCtrl,
                            label: 'الاسم الكامل',
                            icon: Icons.person_outline_rounded,
                            fillColor: fieldFill,
                            borderColor: fieldBorder,
                            isDark: isDark,
                            validator: (v) =>
                                (v == null || v.trim().isEmpty)
                                    ? 'أدخل الاسم'
                                    : null,
                          ),
                          const SizedBox(height: 12),

                          _modernField(
                            context: context,
                            controller: c.phoneCtrl,
                            label: 'رقم الهاتف',
                            icon: Icons.phone_iphone_rounded,
                            fillColor: fieldFill,
                            borderColor: fieldBorder,
                            isDark: isDark,
                            keyboardType: TextInputType.phone,
                            validator: (v) {
                              v = v?.trim() ?? '';
                              if (v.isEmpty) return 'أدخل رقم الهاتف';
                              if (v.length < 7) return 'رقم غير صالح';
                              return null;
                            },
                          ),
                          const SizedBox(height: 12),

                          Obx(
                            () => _modernField(
                              context: context,
                              controller: c.passCtrl,
                              label: 'كلمة المرور',
                              icon: Icons.lock_outline_rounded,
                              fillColor: fieldFill,
                              borderColor: fieldBorder,
                              isDark: isDark,
                              obscureText: c.hidePass.value,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  c.hidePass.value
                                      ? Icons.visibility_off_rounded
                                      : Icons.visibility_rounded,
                                ),
                                onPressed: c.togglePass,
                              ),
                              validator: (v) =>
                                  (v == null || v.trim().length < 6)
                                      ? 'ستة أحرف على الأقل'
                                      : null,
                            ),
                          ),
                          const SizedBox(height: 12),

                          Obx(
                            () => _modernField(
                              context: context,
                              controller: c.pass2Ctrl,
                              label: 'تأكيد كلمة المرور',
                              icon: Icons.lock_reset_rounded,
                              fillColor: fieldFill,
                              borderColor: fieldBorder,
                              isDark: isDark,
                              obscureText: c.hidePass2.value,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  c.hidePass2.value
                                      ? Icons.visibility_off_rounded
                                      : Icons.visibility_rounded,
                                ),
                                onPressed: c.togglePass2,
                              ),
                              validator: (v) {
                                if (v == null || v.trim().isEmpty) {
                                  return 'أعد التأكيد';
                                }
                                if (v.trim() != c.passCtrl.text.trim()) {
                                  return 'تأكيد كلمة المرور غير متطابق';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(height: 18),

                          SizedBox(
                            height: 52,
                            child: Obx(
                              () => ElevatedButton(
                                onPressed: c.loading.value
                                    ? null
                                    : () {
                                        if (!(_formKey.currentState
                                                ?.validate() ??
                                            false)) {
                                          return;
                                        }
                                        c.registerWithOtp();
                                      },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: kCharcoal,
                                  disabledBackgroundColor:
                                      kCharcoal.withOpacity(.5),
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
                                          strokeWidth: 2.2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: const [
                                          Text(
                                            'إنشاء حساب',
                                            style: TextStyle(
                                              fontWeight: FontWeight.w800,
                                              fontSize: 15,
                                            ),
                                          ),
                                          SizedBox(width: 8),
                                          Icon(
                                            Icons.arrow_forward_rounded,
                                            size: 18,
                                          ),
                                        ],
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Center(
                    child: TextButton(
                      onPressed: () => Get.offNamed(AppRoutes.login),
                      style: TextButton.styleFrom(
                        foregroundColor: kCharcoal,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                      ),
                      child: RichText(
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: 13.5,
                            color: secondaryText,
                            fontFamily: DefaultTextStyle.of(context)
                                .style
                                .fontFamily,
                          ),
                          children: const [
                            TextSpan(text: 'لديك حساب؟ '),
                            TextSpan(
                              text: 'تسجيل دخول',
                              style: TextStyle(
                                color: kCharcoal,
                                fontWeight: FontWeight.w800,
                              ),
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
    );
  }

  Widget _modernField({
    required BuildContext context,
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required Color fillColor,
    required Color borderColor,
    required bool isDark,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    final iconColor = isDark ? Colors.white70 : const Color(0xFF5E5A60);

    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: isDark ? Colors.white70 : const Color(0xFF66626A),
          fontWeight: FontWeight.w700,
        ),
        prefixIcon: Icon(icon, color: iconColor),
        suffixIcon: suffixIcon,
        suffixIconColor: iconColor,
        filled: true,
        fillColor: fillColor,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: Color(0xFFC9A227),
            width: 1.4,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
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
    final framePaint = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2;

    final accentPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3;

    final double w = size.width * .58;
    final double h = 210;
    final double left = (size.width - w) / 2;
    const double top = 26;
    const double r = 42;

    final frame = Path()
      ..moveTo(left, top + 48)
      ..lineTo(left, top + r)
      ..quadraticBezierTo(left, top, left + r, top)
      ..lineTo(left + w - r, top)
      ..quadraticBezierTo(left + w, top, left + w, top + r)
      ..lineTo(left + w, top + 92)
      ..moveTo(left, top + 146)
      ..lineTo(left, top + h - r)
      ..quadraticBezierTo(left, top + h, left + r, top + h)
      ..lineTo(left + w - r, top + h)
      ..quadraticBezierTo(left + w, top + h, left + w, top + h - r)
      ..lineTo(left + w, top + 146);

    canvas.drawPath(frame, framePaint);

    final accentLine = Path()
      ..moveTo(size.width * .28, top + 118)
      ..lineTo(size.width * .72, top + 118);

    canvas.drawPath(accentLine, accentPaint);
  }

  @override
  bool shouldRepaint(covariant _EvorantaBackgroundPainter oldDelegate) {
    return oldDelegate.strokeColor != strokeColor ||
        oldDelegate.accentColor != accentColor;
  }
}
