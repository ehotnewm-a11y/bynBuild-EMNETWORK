import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const EMNetworkApp());

class EMNetworkApp extends StatelessWidget {
  const EMNetworkApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'EM Network',
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF071426),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF28C7F7),
            brightness: Brightness.dark,
          ),
          fontFamily: 'Roboto',
        ),
        home: const HomePage(),
      );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const _channel = MethodChannel('em_network/native');
  bool _opening = false;
  bool _contacting = false;

  Future<void> _runNative(String method, {required String fallback}) async {
    try {
      await _channel.invokeMethod<bool>(method);
    } on PlatformException catch (e) {
      if (!mounted) return;
      _message(e.message?.isNotEmpty == true ? e.message! : fallback);
    } on MissingPluginException {
      if (mounted) _message('تعذر الاتصال بخدمة أندرويد. أعد بناء التطبيق.');
    } finally {
      if (mounted) {
        setState(() {
          _opening = false;
          _contacting = false;
        });
      }
    }
  }

  void _message(String value) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(value), behavior: SnackBarBehavior.floating));
  }

  Future<void> _openRadio() async {
    if (_opening) return;
    setState(() => _opening = true);
    await _runNative('openRadioInfo', fallback: 'واجهة معلومات الراديو غير متاحة على هذا الجهاز.');
  }

  Future<void> _contact() async {
    if (_contacting) return;
    setState(() => _contacting = true);
    await _runNative('openWhatsApp', fallback: 'تعذر فتح رابط التواصل. تحقق من اتصالك أو المتصفح.');
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF102B49), Color(0xFF071426), Color(0xFF050D19)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: Column(
                  children: [
                    Container(
                      width: width < 360 ? 104 : 124,
                      height: width < 360 ? 104 : 124,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(34),
                        color: const Color(0xFF0D2944),
                        border: Border.all(color: const Color(0xFF29C8F6).withValues(alpha: .5)),
                        boxShadow: [BoxShadow(color: const Color(0xFF20BDEB).withValues(alpha: .18), blurRadius: 34)],
                      ),
                      child: const Center(child: EMADMark(size: 76)),
                    ),
                    const SizedBox(height: 25),
                    const Text('EM NETWORK', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800, letterSpacing: 2.2)),
                    const SizedBox(height: 7),
                    const Text('أدوات معلومات الهاتف والشبكة', textAlign: TextAlign.center,
                        style: TextStyle(color: Color(0xFF9BB5CA), fontSize: 14)),
                    const SizedBox(height: 12),
                    const Text('م/عماد الدحاحي', style: TextStyle(color: Color(0xFF36C8F2), fontSize: 15, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 42),
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: FilledButton.icon(
                        onPressed: _opening ? null : _openRadio,
                        icon: _opening
                            ? const SizedBox(width: 19, height: 19, child: CircularProgressIndicator(strokeWidth: 2))
                            : const Icon(Icons.settings_input_antenna_rounded),
                        label: Text(_opening ? 'PLEASE WAIT...' : 'OPEN PHONE RADIO INFO',
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, letterSpacing: .5)),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF12A9D7),
                          foregroundColor: const Color(0xFF031522),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(17),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: .045),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: Colors.white.withValues(alpha: .08)),
                      ),
                      child: const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.info_outline_rounded, color: Color(0xFF39C9EF), size: 20),
                          SizedBox(width: 12),
                          Expanded(child: Text(
                            'تعتمد إتاحة شاشة معلومات الراديو على إصدار أندرويد والشركة المصنّعة. قد تمنع بعض الأجهزة فتح واجهة النظام.',
                            textAlign: TextAlign.right,
                            style: TextStyle(color: Color(0xFF9BB5CA), height: 1.6, fontSize: 12.5),
                          )),
                        ],
                      ),
                    ),
                    const SizedBox(height: 34),
                    const Divider(color: Color(0x2538BDE5)),
                    const SizedBox(height: 20),
                    const Text('CONTACT DEVELOPER', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: 1.5, color: Color(0xFFB8D3E5))),
                    const SizedBox(height: 15),
                    OutlinedButton.icon(
                      onPressed: _contacting ? null : _contact,
                      icon: _contacting
                          ? const SizedBox(width: 17, height: 17, child: CircularProgressIndicator(strokeWidth: 2))
                          : const Icon(Icons.chat_rounded, color: Color(0xFF39D98A)),
                      label: const Text('WhatsApp  ·  م/عماد الدحاحي'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Color(0x5539D98A)),
                        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                    ),
                    const SizedBox(height: 28),
                    const Text('EMAD  •  EM NETWORK', style: TextStyle(color: Color(0xFF57758D), fontSize: 10, letterSpacing: 1.4)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class EMADMark extends StatelessWidget {
  const EMADMark({super.key, this.size = 76});
  final double size;

  @override
  Widget build(BuildContext context) => CustomPaint(size: Size.square(size), painter: _MarkPainter());
}

class _MarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * .095
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..shader = const LinearGradient(colors: [Color(0xFF8CEBFF), Color(0xFF17A9E0), Color(0xFF477BFF)])
          .createShader(Offset.zero & size);
    final e = Path()
      ..moveTo(size.width * .43, size.height * .18)
      ..lineTo(size.width * .16, size.height * .18)
      ..lineTo(size.width * .16, size.height * .82)
      ..lineTo(size.width * .43, size.height * .82)
      ..moveTo(size.width * .17, size.height * .5)
      ..lineTo(size.width * .39, size.height * .5);
    final m = Path()
      ..moveTo(size.width * .53, size.height * .82)
      ..lineTo(size.width * .53, size.height * .18)
      ..lineTo(size.width * .76, size.height * .51)
      ..lineTo(size.width * .98, size.height * .18)
      ..lineTo(size.width * .98, size.height * .82);
    canvas.drawPath(e, p);
    canvas.drawPath(m, p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
