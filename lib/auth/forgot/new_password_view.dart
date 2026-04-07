import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app_routes.dart';
import 'forgot_controller.dart';

class NewPasswordView extends StatefulWidget {
  final String phone;
  const NewPasswordView({super.key, required this.phone});

  @override
  State<NewPasswordView> createState() => _NewPasswordViewState();
}

class _NewPasswordViewState extends State<NewPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _p1 = TextEditingController();
  final _p2 = TextEditingController();
  late final ForgotController c;

  bool _hideP1 = true;
  bool _hideP2 = true;

  @override
  void initState() {
    super.initState();
    c = Get.isRegistered<ForgotController>()
        ? Get.find<ForgotController>()
        : Get.put(ForgotController());
  }

  @override
  void dispose() {
    _p1.dispose();
    _p2.dispose();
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
                              'إعادة تعيين كلمة المرور',
                              style: TextStyle(
                                color: primaryText,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -.2,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'أدخل كلمة مرور جديدة لحسابك',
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
                            'تحديث كلمة المرور',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: primaryText,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'الهاتف: ${widget.phone}',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: primaryText,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'أدخل كلمة مرور قوية واحفظها جيداً',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: secondaryText,
                              fontSize: 12.5,
                              height: 1.45,
                            ),
                          ),
                          const SizedBox(height: 18),
                          TextFormField(
                            controller: _p1,
                            obscureText: _hideP1,
                            decoration: InputDecoration(
                              labelText: 'كلمة المرور الجديدة',
                              labelStyle: TextStyle(
                                color: isDark
                                    ? Colors.white70
                                    : const Color(0xFF66626A),
                                fontWeight: FontWeight.w700,
                              ),
                              prefixIcon: Icon(
                                Icons.lock_outline_rounded,
                                color: isDark
                                    ? Colors.white70
                                    : const Color(0xFF5E5A60),
                              ),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() => _hideP1 = !_hideP1);
                                },
                                icon: Icon(
                                  _hideP1
                                      ? Icons.visibility_off_rounded
                                      : Icons.visibility_rounded,
                                ),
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
                            validator: (v) =>
                                (v == null || v.trim().length < 6)
                                    ? 'ستة أحرف على الأقل'
                                    : null,
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _p2,
                            obscureText: _hideP2,
                            decoration: InputDecoration(
                              labelText: 'تأكيد كلمة المرور',
                              labelStyle: TextStyle(
                                color: isDark
                                    ? Colors.white70
                                    : const Color(0xFF66626A),
                                fontWeight: FontWeight.w700,
                              ),
                              prefixIcon: Icon(
                                Icons.lock_reset_rounded,
                                color: isDark
                                    ? Colors.white70
                                    : const Color(0xFF5E5A60),
                              ),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() => _hideP2 = !_hideP2);
                                },
                                icon: Icon(
                                  _hideP2
                                      ? Icons.visibility_off_rounded
                                      : Icons.visibility_rounded,
                                ),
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
                            validator: (v) =>
                                (v?.trim() != _p1.text.trim())
                                    ? 'تأكيد كلمة المرور غير متطابق'
                                    : null,
                          ),
                          const SizedBox(height: 18),
                          Obx(
                            () => SizedBox(
                              height: 52,
                              child: ElevatedButton(
                                onPressed: c.resetting.value ? null : _save,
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
                                child: c.resetting.value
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
                                            'حفظ',
                                            style: TextStyle(
                                              fontWeight: FontWeight.w800,
                                              fontSize: 15,
                                            ),
                                          ),
                                          SizedBox(width: 8),
                                          Icon(
                                            Icons.check_circle_outline_rounded,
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
                  const SizedBox(height: 18),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final pass = _p1.text.trim();
    final r = await c.resetPassword(phone: widget.phone, newPassword: pass);
    if ((r['status'] ?? '').toString().toLowerCase() == 'ok') {
      Get.snackbar(
        'تم',
        'تم تحديث كلمة المرور. يمكنك تسجيل الدخول الآن',
        snackPosition: SnackPosition.BOTTOM,
      );
      Get.offAllNamed(AppRoutes.login);
    } else {
      Get.snackbar(
        'خطأ',
        (r['message'] ?? 'تعذّر التحديث').toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    }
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