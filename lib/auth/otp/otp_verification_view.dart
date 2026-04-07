import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'otp_controller.dart';

class OtpVerificationView extends StatefulWidget {
  final String phone;
  final String otpId;

  // يُستدعى بعد نجاح التحقق
  final Future<void> Function() onVerified;

  const OtpVerificationView({
    super.key,
    required this.phone,
    required this.otpId,
    required this.onVerified,
  });

  @override
  State<OtpVerificationView> createState() => _OtpVerificationViewState();
}

class _OtpVerificationViewState extends State<OtpVerificationView> {
  String _code = '';
  late final OtpController otpC;

  bool _navigating = false;

  @override
  void initState() {
    super.initState();
    otpC = Get.isRegistered<OtpController>()
        ? Get.find<OtpController>()
        : Get.put(OtpController());
    otpC.startTimer(60);
  }

  Future<void> _onVerify() async {
    final code = _code.trim();
    if (code.length < 4) {
      Get.snackbar(
        'تنبيه',
        'أدخل الرمز كاملاً',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    FocusScope.of(context).unfocus();

    final r = await otpC.verifyOtp(
      phone: widget.phone,
      code: code,
      otpId: widget.otpId,
    );

    if (!mounted) return;

    final status = (r['status'] ?? '').toString().toLowerCase();

    if (status == 'ok' || status == 'success' || status == 'verified') {
      setState(() => _navigating = true);

      Get.snackbar(
        'تم',
        (r['message'] ?? 'تم التحقق بنجاح').toString(),
        snackPosition: SnackPosition.BOTTOM,
      );

      try {
        await widget.onVerified();
      } finally {
        if (mounted) {
          setState(() => _navigating = false);
        }
      }
      return;
    }

    if (status == 'expired') {
      Get.snackbar(
        'انتهى',
        'انتهت صلاحية الرمز، أعد الإرسال',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    Get.snackbar(
      'فشل',
      (r['message'] ?? 'رمز التحقق غير صحيح').toString(),
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Future<void> _onResend() async {
    if (_navigating || otpC.resendLeft.value > 0) return;

    FocusScope.of(context).unfocus();

    final r = await otpC.sendOtp(phone: widget.phone);

    if (!mounted) return;

    if ((r['status'] ?? '').toString().toLowerCase() == 'ok') {
      Get.snackbar(
        'تم',
        'أُعيد إرسال الرمز',
        snackPosition: SnackPosition.BOTTOM,
      );
      otpC.startTimer(60);
    } else {
      Get.snackbar(
        'خطأ',
        (r['message'] ?? 'تعذّر إرسال الرمز').toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    }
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
                              'التحقق من رقم الهاتف',
                              style: TextStyle(
                                color: primaryText,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -.2,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'أدخل رمز التحقق المرسل إلى هاتفك',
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'رمز التحقق (OTP)',
                          style: TextStyle(
                            color: primaryText,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'أدخل الرمز المُرسل إلى: ${widget.phone}',
                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 12.5,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 18),
                        TextField(
                          enabled: !_navigating,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          textAlign: TextAlign.center,
                          maxLength: 6,
                          onChanged: (v) => _code = v,
                          onSubmitted: (_) => _onVerify(),
                          decoration: InputDecoration(
                            counterText: '',
                            hintText: '••••••',
                            hintStyle: TextStyle(
                              letterSpacing: 8,
                              color: isDark
                                  ? Colors.grey.shade500
                                  : const Color(0xFF9CA3AF),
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
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 18,
                            ),
                          ),
                          style: TextStyle(
                            color: primaryText,
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 8,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Obx(
                          () => SizedBox(
                            height: 52,
                            child: ElevatedButton(
                              onPressed:
                                  (_navigating || otpC.isVerifying.value)
                                      ? null
                                      : _onVerify,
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
                              child: (_navigating || otpC.isVerifying.value)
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
                                          'تحقق',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 15,
                                          ),
                                        ),
                                        SizedBox(width: 8),
                                        Icon(
                                          Icons.verified_rounded,
                                          size: 18,
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Center(
                          child: Obx(() {
                            if (otpC.resendLeft.value > 0) {
                              return Text(
                                'إعادة الإرسال بعد ${otpC.resendLeft.value} ثانية',
                                style: TextStyle(
                                  color: secondaryText,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              );
                            }

                            return TextButton(
                              onPressed: _navigating ? null : _onResend,
                              style: TextButton.styleFrom(
                                foregroundColor: kGold,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                              ),
                              child: const Text(
                                'إعادة إرسال الرمز',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13.5,
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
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