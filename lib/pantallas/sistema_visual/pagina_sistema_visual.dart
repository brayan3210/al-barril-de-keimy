import 'package:material_ui/material_ui.dart';

import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/logo.dart';
import '../../core/widgets/nav_inferior.dart';

/// Sección 0 del Figma: paleta, tipografía, reglas, logo y nav inferior.
///
/// Es la hoja de referencia del sistema visual. No tiene botón en la app:
/// se abre con `flutter run --route=/sistema-visual`.
class PaginaSistemaVisual extends StatelessWidget {
  const PaginaSistemaVisual({super.key});

  static const _muestras = [
    ('Fondo', Colores.fondo, '#14100E'),
    ('Superficie', Colores.superficie, '#211915'),
    ('Superficie 2', Colores.superficie2, '#2C221C'),
    ('Borde', Colores.borde, '#3D2E25'),
    ('Texto', Colores.texto, '#FFF4E6'),
    ('Texto 2', Colores.texto2, '#B9A493'),
    ('Fuego (primario)', Colores.fuego, '#F97316'),
    ('Brasa (hover)', Colores.brasa, '#EA580C'),
    ('Dorado (acento)', Colores.dorado, '#FBBF24'),
    ('Alerta', Colores.alerta, '#EF4444'),
    ('Pagado / libre', Colores.pagado, '#22C55E'),
    ('Nequi', Colores.nequi, '#DA0081'),
  ];

  static const _reglas = [
    '• Tema oscuro: uso de noche, menos brillo y batería',
    '• Toques ≥ 48 px: se usa con prisa y una mano',
    '• Precios siempre visibles en COP',
    '• Iconos SVG (Lucide), nunca emojis',
    '• Estados por color + texto, no solo color',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Center(child: Logo(ancho: 287)),
            const SizedBox(height: 32),
            Text(
              'PALETA — NOCHE AL BARRIL',
              style: Tipo.bebas(28, tracking: 0.02),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final (nombre, color, hex) in _muestras)
                  SizedBox(
                    width: 100,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 64,
                          decoration: BoxDecoration(
                            color: color,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colores.borde),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          nombre,
                          style: Tipo.poppins(12, peso: Peso.semibold),
                        ),
                        const SizedBox(height: 6),
                        Text(hex, style: Tipo.mono(11, color: Colores.texto2)),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 32),
            Text('TIPOGRAFÍA', style: Tipo.bebas(28, tracking: 0.02)),
            const SizedBox(height: 12),
            Text(
              'Bebas Neue — títulos y totales',
              style: Tipo.poppins(12, color: Colores.texto2),
            ),
            const SizedBox(height: 12),
            Text(
              'MESA 3 · \$82.000',
              style: Tipo.bebas(44, color: Colores.dorado),
            ),
            const SizedBox(height: 12),
            Text(
              'Poppins — interfaz',
              style: Tipo.poppins(12, color: Colores.texto2),
            ),
            const SizedBox(height: 12),
            Text(
              'Picada para 2 personas',
              style: Tipo.poppins(18, peso: Peso.semibold),
            ),
            const SizedBox(height: 12),
            Text(
              'Texto de apoyo 14 px, mínimo legible para uso nocturno.',
              style: Tipo.poppins(14, color: Colores.texto2),
            ),
            const SizedBox(height: 12),
            Text(
              'Space Mono — tickets térmicos',
              style: Tipo.poppins(12, color: Colores.texto2),
            ),
            const SizedBox(height: 12),
            Text('1 x HAMBURGUESA   18.000', style: Tipo.mono(14)),
            const SizedBox(height: 32),
            Text('REGLAS', style: Tipo.bebas(24, tracking: 0.02)),
            for (final regla in _reglas) ...[
              const SizedBox(height: 8),
              Text(regla, style: Tipo.poppins(12, color: Colores.texto2)),
            ],
            const SizedBox(height: 32),
            Text('NAV INFERIOR', style: Tipo.bebas(24, tracking: 0.02)),
            const SizedBox(height: 12),
            for (final p in Pestana.values) ...[
              MediaQuery.removeViewPadding(
                context: context,
                removeBottom: true,
                child: NavInferior(
                  activa: p,
                  pestanas: Pestana.values,
                  alTocar: (_) {},
                ),
              ),
              const SizedBox(height: 16),
            ],
            const SizedBox(height: 16),
            Text(
              'LOGO PARA TICKET (1 BIT)',
              style: Tipo.bebas(24, tracking: 0.02),
            ),
            const SizedBox(height: 12),
            const Center(child: LogoMono(ancho: 300)),
          ],
        ),
      ),
    );
  }
}
