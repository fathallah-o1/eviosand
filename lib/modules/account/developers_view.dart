import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class DevelopersViewPage extends StatelessWidget {
  const DevelopersViewPage({super.key});

  // ✅ اللون الأساسي المطلوب
  static const Color _brand = Color(0xFF6F3F17);

  // درجات مشتقة (كلها تدور حول نفس اللون)
  static const Color _brandTint = Color(0xFFF4ECE4); // Tint دافئ من نفس العائلة
  static const Color _textMute = Color(0xFF7A7A7F);

  static const Radius _r = Radius.circular(18);

  void _copy(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    Get.snackbar(
      'تم النسخ',
      text,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(12),
      borderRadius: 14,
      backgroundColor: const Color(0xFF111827).withOpacity(.92),
      colorText: Colors.white,
      icon: const Icon(Icons.copy_rounded, color: Colors.white),
      duration: const Duration(seconds: 3),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final bg = theme.scaffoldBackgroundColor;
    final card = theme.cardColor;

    final border = _brand.withOpacity(isDark ? 0.28 : 0.22);
    final titleColor = isDark ? Colors.white : Colors.black87;
    final muted =
        theme.textTheme.bodySmall?.color?.withOpacity(isDark ? 0.72 : 0.68) ??
            _textMute;

    // لمسة خلفية لطيفة فوق الخلفية الأساسية (تعطي طابع حديث)
    final pageBg = isDark ? bg : _brandTint;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: pageBg,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: theme.appBarTheme.backgroundColor ?? pageBg,
          centerTitle: true,
          title: Text(
            'مطوّرو البرنامج',
            style: TextStyle(
              fontWeight: FontWeight.w900,
              color: titleColor,
              letterSpacing: 0.2,
            ),
          ),
          iconTheme: IconThemeData(color: titleColor),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 26),
          children: [
            // ===== بطاقة تعريف الشركة (Brand Header Card) =====
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: card,
                borderRadius: const BorderRadius.all(_r),
                border: Border.all(color: border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? .25 : .06),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _BrandBadge(isDark: isDark),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Brainware',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 18,
                                  color: titleColor,
                                ),
                              ),
                            ),
                            _ChipTag(text: 'Software', isDark: isDark),
                            const SizedBox(width: 8),
                            _ChipTag(text: 'Brand', isDark: isDark),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'نحن Brainware — فريق هندسة برمجيات يبتكر حلولاً عملية وأنيقة للأعمال. '
                          'قمنا بتصميم وتطوير تطبيق EVORANTA من الصفر: واجهات سلسة، تجربة مستخدم مدروسة، وربط متكامل مع الخادم وقواعد البيانات. '
                          'نؤمن بالجودة، والسرعة، والدعم المستمر لضمان نجاح مشروعك على أرض الواقع.',
                          style: TextStyle(
                            color: muted,
                            height: 1.55,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            const _SectionHeader('من خدم التطبيق'),

            // ===== بطاقات المطورين =====
            _DevCard(
              name: 'فتح الله خالد',
              role: 'مهندس برمجيات',
              phone: '0945198888',
              onCopy: _copy,
              brand: _brand,
              isDark: isDark,
            ),
            const SizedBox(height: 10),
            _DevCard(
              name: 'عبدالرحيم خالد',
              role: 'مهندس برمجيات',
              phone: '0945098888',
              onCopy: _copy,
              brand: _brand,
              isDark: isDark,
            ),
            const SizedBox(height: 10),
            _DevCard(
              name: 'عبدالله الصالحين',
              role: 'مهندس برمجيات',
              phone: '0942398149',
              onCopy: _copy,
              brand: _brand,
              isDark: isDark,
            ),

            const SizedBox(height: 18),

            // ===== بطاقة رسالة قصيرة =====
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: card,
                borderRadius: const BorderRadius.all(_r),
                border: Border.all(
                  color: _brand.withOpacity(isDark ? 0.24 : 0.20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? .20 : .05),
                    blurRadius: 14,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          _brand.withOpacity(isDark ? .75 : .18),
                          _brand.withOpacity(isDark ? .35 : .08),
                        ],
                        begin: Alignment.topRight,
                        end: Alignment.bottomLeft,
                      ),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: _brand.withOpacity(isDark ? .25 : .18),
                      ),
                    ),
                    child: Icon(
                      Icons.verified_rounded,
                      color: isDark ? Colors.white : _brand,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'أسلوبنا: نهتم بالتفاصيل الصغيرة التي تصنع الفرق — من الأداء والاستقرار إلى سهولة الاستخدام ودقة الهوية البصرية. '
                      'هدفنا تقديم منتج يعبّر عن علامتك ويكبر مع نموّ أعمالك.',
                      style: TextStyle(
                        color: muted,
                        height: 1.6,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ================== Widgets ================== */

class _BrandBadge extends StatelessWidget {
  const _BrandBadge({required this.isDark});
  final bool isDark;

  static const Color _brand = DevelopersViewPage._brand;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _brand.withOpacity(isDark ? .80 : .18),
            _brand.withOpacity(isDark ? .35 : .08),
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        shape: BoxShape.circle,
        border: Border.all(
          color: _brand.withOpacity(isDark ? .26 : .20),
        ),
        boxShadow: [
          BoxShadow(
            color: _brand.withOpacity(isDark ? .25 : .10),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Icon(
        Icons.auto_awesome_rounded,
        color: isDark ? Colors.white : _brand,
      ),
    );
  }
}

class _ChipTag extends StatelessWidget {
  const _ChipTag({required this.text, required this.isDark});
  final String text;
  final bool isDark;

  static const Color _brand = DevelopersViewPage._brand;

  @override
  Widget build(BuildContext context) {
    final bg = _brand.withOpacity(isDark ? .22 : .10);
    final bd = _brand.withOpacity(isDark ? .30 : .18);
    final fg = isDark ? Colors.white : _brand;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: bd),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: fg,
          fontWeight: FontWeight.w800,
          fontSize: 11.5,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.text);
  final String text;

  static const Color _textMute = DevelopersViewPage._textMute;
  static const Color _brand = DevelopersViewPage._brand;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final muted =
        theme.textTheme.bodySmall?.color?.withOpacity(isDark ? 0.80 : 0.78) ??
            _textMute;

    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 6, 4, 12),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: _brand.withOpacity(isDark ? .85 : .95),
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: muted,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DevCard extends StatelessWidget {
  const _DevCard({
    required this.name,
    required this.role,
    required this.phone,
    required this.onCopy,
    required this.brand,
    required this.isDark,
  });

  final String name;
  final String role;
  final String phone;
  final void Function(String) onCopy;

  final Color brand;
  final bool isDark;

  static const Radius _r = DevelopersViewPage._r;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardColor = theme.cardColor;
    final titleColor = isDark ? Colors.white : Colors.black87;

    final border = brand.withOpacity(isDark ? 0.26 : 0.22);
    final subtle = theme.textTheme.bodySmall?.color?.withOpacity(isDark ? 0.72 : 0.68) ??
        DevelopersViewPage._textMute;

    return InkWell(
      // ✅ عند النقر على البطاقة نفسها: نسخ الرقم
      onTap: () => onCopy(phone),
      onLongPress: () => onCopy(phone),
      borderRadius: const BorderRadius.all(_r),
      child: Ink(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: const BorderRadius.all(_r),
          border: Border.all(color: border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? .22 : .06),
              blurRadius: 18,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            // ===== Avatar =====
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    brand.withOpacity(isDark ? .85 : .20),
                    brand.withOpacity(isDark ? .40 : .08),
                  ],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                shape: BoxShape.circle,
                border: Border.all(
                  color: brand.withOpacity(isDark ? .30 : .18),
                ),
              ),
              alignment: Alignment.center,
              child: Icon(
                Icons.engineering_rounded,
                color: isDark ? Colors.white : brand,
              ),
            ),
            const SizedBox(width: 12),

            // ===== Texts =====
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                            color: titleColor,
                            letterSpacing: 0.1,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: brand.withOpacity(isDark ? .22 : .10),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: brand.withOpacity(isDark ? .28 : .18),
                          ),
                        ),
                        child: Text(
                          role,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: isDark ? Colors.white : brand,
                            fontWeight: FontWeight.w800,
                            fontSize: 11.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Icon(
                        Icons.phone_rounded,
                        size: 18,
                        color: brand.withOpacity(isDark ? .95 : .95),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          phone,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: titleColor,
                            letterSpacing: 0.2,
                          ),
                        ),
                      ),

                      // ✅ زر النسخ: عند النقر ينسخ الرقم
                      InkWell(
                        onTap: () => onCopy(phone),
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 8),
                          decoration: BoxDecoration(
                            color: brand.withOpacity(isDark ? .20 : .10),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: brand.withOpacity(isDark ? .26 : .18),
                            ),
                          ),
                          child: Icon(
                            Icons.copy_rounded,
                            size: 16,
                            color: isDark ? Colors.white : brand,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'اضغط لنسخ الرقم',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: subtle,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            // ❌ تم إلغاء السهم نهائياً حسب طلبك
          ],
        ),
      ),
    );
  }
}
