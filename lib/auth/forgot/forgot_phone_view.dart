import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../otp/otp_verification_view.dart';
import 'forgot_controller.dart';
import 'package:iforenta_app_2/auth/forgot/new_password_view.dart';

class ForgotPhoneView extends StatefulWidget {
  const ForgotPhoneView({super.key});

  @override
  State<ForgotPhoneView> createState() => _ForgotPhoneViewState();
}

class _ForgotPhoneViewState extends State<ForgotPhoneView> {
  final _formKey = GlobalKey<FormState>();
  final _phone = TextEditingController();
  late final ForgotController c;

  @override
  void initState() {
    super.initState();
    c = Get.isRegistered<ForgotController>()
        ? Get.find<ForgotController>()
        : Get.put(ForgotController());
  }

  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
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
                              'استعادة كلمة المرور',
                              style: TextStyle(
                                color: primaryText,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -.2,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'أدخل رقم هاتفك لإرسال رمز التحقق',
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
                            'استرجاع الحساب',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: primaryText,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'سنرسل لك رمز تحقق عبر رسالة قصيرة لتأكيد هويتك',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: secondaryText,
                              fontSize: 12.5,
                              height: 1.45,
                            ),
                          ),
                          const SizedBox(height: 18),
                          TextFormField(
                            controller: _phone,
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                              labelText: 'رقم الهاتف',
                              labelStyle: TextStyle(
                                color: isDark
                                    ? Colors.white70
                                    : const Color(0xFF66626A),
                                fontWeight: FontWeight.w700,
                              ),
                              prefixIcon: Icon(
                                Icons.phone_iphone_rounded,
                                color: isDark
                                    ? Colors.white70
                                    : const Color(0xFF5E5A60),
                              ),
                              filled: true,
                              fillColor: fieldFill,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide(color: fieldBorder),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: kGold,
                                  width: 1.4,
                                ),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: Colors.redAccent,
                                ),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: Colors.redAccent,
                                ),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 16,
                              ),
                            ),
                            validator: (v) {
                              v = v?.trim() ?? '';
                              final d = v.replaceAll(RegExp(r'\D'), '');
                              if (d.isEmpty) return 'أدخل رقم الهاتف';
                              if (d.length < 7) return 'رقم غير صالح';
                              return null;
                            },
                          ),
                          const SizedBox(height: 18),
                          Obx(
                            () => SizedBox(
                              height: 52,
                              child: ElevatedButton(
                                onPressed: c.sending.value ? null : _send,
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
                                child: c.sending.value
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
                                            'إرسال الرمز',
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
                  const SizedBox(height: 22),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _send() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    final phone = _phone.text.trim();

    final r = await c.sendOtp(phone);
    if ((r['status'] ?? '').toString().toLowerCase() != 'ok') {
      Get.snackbar(
        'خطأ',
        (r['message'] ?? 'تعذّر إرسال رمز التحقق').toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    final otpId = (r['otp_id'] ?? '').toString();

    Get.to(
      () => OtpVerificationView(
        phone: phone,
        otpId: otpId,
        onVerified: () async {
          Get.to(() => NewPasswordView(phone: phone));
        },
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