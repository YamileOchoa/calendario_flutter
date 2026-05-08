import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const CalendarApp());
}

// ─── COLORS ───────────────────────────────────────────────────────────────────
const kBg = Color(0xFF111318);
const kSurface = Color(0xFF1C1F27);
const kDim = Color(0xFF3A3D47);
const kWhite = Color(0xFFEEEEEE);
const kMuted = Color(0xFF6B7280);
const kRed = Color(0xFFEF4444);
const kBlue = Color(0xFF60A5FA);
const kGreen = Color(0xFF34D399);

// ─── APP ──────────────────────────────────────────────────────────────────────
class CalendarApp extends StatelessWidget {
  const CalendarApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Calendario',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: kBg,
      colorScheme: const ColorScheme.dark(surface: kBg),
    ),
    home: const CalendarScreen(),
  );
}

// ─── MODELO ───────────────────────────────────────────────────────────────────
class CalEvento {
  final String titulo;
  final String hora;
  final Color dot;
  final bool completado;
  const CalEvento({
    required this.titulo,
    required this.hora,
    this.dot = kBlue,
    this.completado = false,
  });
}

// ─── DATOS ────────────────────────────────────────────────────────────────────
final List<String> _meses = [
  'Enero',
  'Febrero',
  'Marzo',
  'Abril',
  'Mayo',
  'Junio',
  'Julio',
  'Agosto',
  'Septiembre',
  'Octubre',
  'Noviembre',
  'Diciembre',
];
final List<String> _diasSemana = [
  'Dom',
  'Lun',
  'Mar',
  'Mié',
  'Jue',
  'Vie',
  'Sáb',
];
final List<String> _diasCorto = ['D', 'L', 'M', 'X', 'J', 'V', 'S'];

final Map<int, List<CalEvento>> _eventos = {
  22: [
    CalEvento(titulo: 'WIC - Reunión de Estatus', hora: '08:00 AM', dot: kBlue),
    CalEvento(
      titulo: 'Revisión de Arquitectura ERP',
      hora: '10:00 AM',
      dot: kGreen,
    ),
    CalEvento(
      titulo: 'Daily Proyecto Smart',
      hora: '09:30 AM',
      dot: kMuted,
      completado: true,
    ),
  ],
  23: [
    CalEvento(titulo: 'Reunión de Coordinación', hora: '08:00 AM', dot: kBlue),
    CalEvento(titulo: 'Daily Proyecto Smart', hora: '09:30 AM', dot: kGreen),
    CalEvento(titulo: 'Revisión 00360', hora: '11:00 AM', dot: kBlue),
    CalEvento(titulo: 'AAA - Weekly Portfolio', hora: '03:00 PM', dot: kRed),
  ],
  24: [
    CalEvento(titulo: 'Daily Proyecto Smart', hora: '09:30 AM', dot: kGreen),
    CalEvento(titulo: 'Temas del día', hora: '10:30 AM', dot: kBlue),
    CalEvento(
      titulo: 'ClayEvaluación Alimentaria',
      hora: '02:00 PM',
      dot: kRed,
    ),
    CalEvento(titulo: 'AAA Daily – Avances', hora: '04:00 PM', dot: kBlue),
  ],
  25: [
    CalEvento(titulo: 'Daily Proyecto Smart', hora: '09:30 AM', dot: kGreen),
    CalEvento(
      titulo: 'ClayEvaluación Alimentaria',
      hora: '02:00 PM',
      dot: kRed,
    ),
    CalEvento(titulo: 'AAA Daily – Avances', hora: '04:00 PM', dot: kBlue),
    CalEvento(titulo: 'WIC Daily WICR98', hora: '05:00 PM', dot: kGreen),
  ],
  26: [
    CalEvento(titulo: 'Daily Proyecto Smart', hora: '09:30 AM', dot: kGreen),
    CalEvento(
      titulo: 'Reunión Interna de Gerencia',
      hora: '11:00 AM',
      dot: kRed,
    ),
    CalEvento(
      titulo: 'ClayEvaluación Alimentaria',
      hora: '02:00 PM',
      dot: kBlue,
    ),
    CalEvento(titulo: 'AAA Daily – Avances', hora: '04:00 PM', dot: kGreen),
    CalEvento(titulo: 'WIC Daily WICR98', hora: '05:00 PM', dot: kBlue),
  ],
  27: [
    CalEvento(titulo: 'Daily Proyecto Smart', hora: '09:30 AM', dot: kGreen),
    CalEvento(titulo: 'LAN VECGI – Alt HTORXICO', hora: '10:00 AM', dot: kBlue),
    CalEvento(
      titulo: 'Aplicaciones Móviles Multiplat.',
      hora: '12:00 PM',
      dot: kRed,
    ),
    CalEvento(titulo: 'AAA Daily – Avances', hora: '04:00 PM', dot: kGreen),
  ],
  28: [
    CalEvento(titulo: 'Daily Proyecto Smart', hora: '09:30 AM', dot: kBlue),
    CalEvento(titulo: 'Revisión 00360 Micro', hora: '11:00 AM', dot: kGreen),
  ],
};

// ─── SCREEN ───────────────────────────────────────────────────────────────────
class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});
  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _fechaFoco = DateTime(2023, 9);
  int _diaSeleccionado = 23;

  List<int?> _buildGrid() {
    final primerDia =
        DateTime(_fechaFoco.year, _fechaFoco.month, 1).weekday % 7;
    final diasMes = DateUtils.getDaysInMonth(_fechaFoco.year, _fechaFoco.month);
    final grid = <int?>[];
    for (int i = 0; i < primerDia; i++) grid.add(null);
    for (int d = 1; d <= diasMes; d++) grid.add(d);
    while (grid.length % 7 != 0) grid.add(null);
    return grid;
  }

  void _mesPrev() => setState(() {
    _fechaFoco = DateTime(_fechaFoco.year, _fechaFoco.month - 1);
    _diaSeleccionado = 1;
  });

  void _mesSig() => setState(() {
    _fechaFoco = DateTime(_fechaFoco.year, _fechaFoco.month + 1);
    _diaSeleccionado = 1;
  });

  @override
  Widget build(BuildContext context) {
    final eventosHoy = _eventos[_diaSeleccionado] ?? [];
    final ahora = DateTime.now();
    final esHoy =
        _diaSeleccionado == ahora.day &&
        _fechaFoco.month == ahora.month &&
        _fechaFoco.year == ahora.year;
    final eventoCount = eventosHoy.length;
    final tareaCount = eventosHoy.where((e) => e.completado).length;

    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── HEADER con menú + título ──────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(Icons.menu, color: kWhite, size: 24),
                  const SizedBox(width: 14),
                  const Text(
                    'Calendario',
                    style: TextStyle(
                      color: kWhite,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const Spacer(),
                  _IconBtn(icon: Icons.search, onTap: () {}),
                  const SizedBox(width: 14),
                  _IconBtn(icon: Icons.add, onTap: () {}),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ── Mes + año + flechas ───────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: _mesPrev,
                    child: const Icon(
                      Icons.chevron_left,
                      color: kMuted,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${_meses[_fechaFoco.month - 1]}  ${_fechaFoco.year}',
                    style: const TextStyle(
                      color: kWhite,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _mesSig,
                    child: const Icon(
                      Icons.chevron_right,
                      color: kMuted,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // ── Cabecera días ─────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Row(
                children: _diasCorto
                    .map(
                      (d) => Expanded(
                        child: Center(
                          child: Text(
                            d,
                            style: const TextStyle(
                              color: kMuted,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),

            const SizedBox(height: 8),

            // ── Grid de días ──────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: GridView.count(
                crossAxisCount: 7,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1,
                children: _buildGrid().map((dia) {
                  if (dia == null) return const SizedBox();
                  final tieneEvento = _eventos.containsKey(dia);
                  final seleccionado = dia == _diaSeleccionado;
                  final esHoyGrid =
                      dia == ahora.day &&
                      _fechaFoco.month == ahora.month &&
                      _fechaFoco.year == ahora.year;

                  return GestureDetector(
                    onTap: () => setState(() => _diaSeleccionado = dia),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      margin: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: seleccionado ? kWhite : Colors.transparent,
                        shape: BoxShape.circle,
                        border: esHoyGrid && !seleccionado
                            ? Border.all(color: kMuted, width: 1)
                            : null,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$dia',
                            style: TextStyle(
                              color: seleccionado
                                  ? kBg
                                  : tieneEvento
                                  ? kWhite
                                  : kMuted,
                              fontSize: 13,
                              fontWeight: seleccionado || esHoyGrid
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                            ),
                          ),
                          if (tieneEvento)
                            Container(
                              width: 3,
                              height: 3,
                              margin: const EdgeInsets.only(top: 2),
                              decoration: BoxDecoration(
                                color: seleccionado
                                    ? kBg.withOpacity(0.5)
                                    : kMuted,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 16),

            Container(height: 1, color: kDim),

            // ── Sección eventos del día ────────────────────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(22, 16, 22, 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          esHoy
                              ? 'HOY'
                              : _diasSemana[DateTime(
                                          _fechaFoco.year,
                                          _fechaFoco.month,
                                          _diaSeleccionado,
                                        ).weekday %
                                        7]
                                    .toUpperCase(),
                          style: const TextStyle(
                            color: kWhite,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$eventoCount evento${eventoCount != 1 ? 's' : ''}'
                          '${tareaCount > 0 ? ',  $tareaCount tarea${tareaCount != 1 ? 's' : ''}' : ''}',
                          style: const TextStyle(color: kMuted, fontSize: 13),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: eventosHoy.isEmpty
                        ? Center(
                            child: Text(
                              'Sin eventos',
                              style: TextStyle(
                                color: kMuted.withOpacity(0.5),
                                fontSize: 14,
                              ),
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 4,
                            ),
                            itemCount: eventosHoy.length,
                            itemBuilder: (_, i) =>
                                _EventoFila(evento: eventosHoy[i]),
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: kWhite,
        elevation: 4,
        child: const Icon(Icons.add, color: kBg, size: 26),
      ),
    );
  }
}

// ─── FILA DE EVENTO ───────────────────────────────────────────────────────────
class _EventoFila extends StatelessWidget {
  final CalEvento evento;
  const _EventoFila({required this.evento});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 1),
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: kDim, width: 0.8)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: evento.completado ? kMuted : evento.dot,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  evento.titulo,
                  style: TextStyle(
                    color: evento.completado ? kMuted : kWhite,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    decoration: evento.completado
                        ? TextDecoration.lineThrough
                        : null,
                    decorationColor: kMuted,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  evento.hora,
                  style: const TextStyle(color: kMuted, fontSize: 12),
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz, color: kDim, size: 18),
        ],
      ),
    );
  }
}

// ─── BOTÓN ÍCONO ──────────────────────────────────────────────────────────────
class _IconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _IconBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Icon(icon, color: kWhite, size: 22),
  );
}
