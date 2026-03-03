import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  runApp(const AdaptableDashboardApp());
}

class AdaptableDashboardApp extends StatelessWidget {
  const AdaptableDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. LA MAGIA DE MATERIAL 3 Y THEMES
    // Configuramos nuestra paleta de colores a partir de un solo color base (Seed)
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dashboard Camaleón',
      // Tema Claro
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
      ),
      // Tema Oscuro
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      // Esto hace que la app escuche al sistema operativo automáticamente
      themeMode: ThemeMode.system,
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. MEDIAQUERY: Obtenemos información global (tamaño total)
    final screenWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      // El color de fondo se adapta solo gracias a Theme.of(context)
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          // 3. LAYOUTBUILDER: El topografo que mide el espacio disponible
          child: LayoutBuilder(
            builder: (context, constraints) {
              // PUNTO DE QUIEBRE (BREAKPOINT): Si la pantalla es mayor a 600px (Tablet/Web)
              if (constraints.maxWidth > 600) {
                return _buildTabletLayout(context);
              }
              // Si es menor a 600px (Móvil)
              else {
                return _buildMobileLayout(context, screenWidth);
              }
            },
          ),
        ),
      ),
    );
  }

  // ==============================================================
  // DISEÑO PARA MÓVIL (Columna clásica)
  // ==============================================================
  Widget _buildMobileLayout(BuildContext context, double screenWidth) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomHeader(),
          const SizedBox(height: 24),
          const BalanceCard(),
          const SizedBox(height: 24),
          const QuickActions(),
          const SizedBox(height: 24),
          const TransactionsList(),
        ],
      ),
    );
  }

  // ==============================================================
  // DISEÑO PARA TABLET/WEB (Fila con dos columnas)
  // ==============================================================
  Widget _buildTabletLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Lado Izquierdo: Header, Balance y Acciones Rápidas
        Expanded(
          flex: 4, // Toma el 40% del espacio
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomHeader(),
              const SizedBox(height: 24),
              const BalanceCard(),
              const SizedBox(height: 24),
              const QuickActions(),
            ],
          ),
        ),
        const SizedBox(width: 40),
        // Lado Derecho: Lista de Transacciones
        Expanded(
          flex: 6, // Toma el 60% del espacio
          child: const TransactionsList(),
        ),
      ],
    );
  }
}

// ==============================================================
// COMPONENTES MODULARES CON COLORES DINÁMICOS
// ==============================================================

class CustomHeader extends StatelessWidget {
  const CustomHeader({super.key});

  @override
  Widget build(BuildContext context) {
    // Nunca "quemamos" colores. Le pedimos el color al Theme actual
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CircleAvatar(
          radius: 24,
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Icon(
            Icons.person,
            color: Theme.of(context).colorScheme.onPrimaryContainer,
          ),
        ),
        Icon(
          Icons.notifications_outlined,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ],
    );
  }
}

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        // Usamos colores primarios dinámicos del sistema
        gradient: LinearGradient(
          colors: [
            colorScheme.primary,
            colorScheme.secondary,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Balance Total',
              style: TextStyle(
                color: colorScheme.onPrimary,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '\$12,456.89',
              style: TextStyle(
                color: colorScheme.onPrimary,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(
                  Icons.trending_up,
                  color: colorScheme.onPrimary,
                ),
                const SizedBox(width: 8),
                Text(
                  '+ 12.5% este mes',
                  style: TextStyle(
                    color: colorScheme.onPrimary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Acciones Rápidas',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 20,
          runSpacing: 20,
          alignment: WrapAlignment.spaceEvenly,
          children: [
            ActionButton(
              iconPath: 'assets/icons/send.svg',
              label: 'Enviar',
              fallbackIcon: Icons.send,
            ),
            ActionButton(
              iconPath: 'assets/icons/receive.svg',
              label: 'Recibir',
              fallbackIcon: Icons.download,
            ),
            ActionButton(
              iconPath: 'assets/icons/pay.svg',
              label: 'Pagar',
              fallbackIcon: Icons.payment,
            ),
            ActionButton(
              iconPath: 'assets/icons/more.svg',
              label: 'Más',
              fallbackIcon: Icons.more_horiz,
            ),
          ],
        ),
      ],
    );
  }
}

class ActionButton extends StatelessWidget {
  final String iconPath;
  final String label;
  final IconData fallbackIcon; // Por si no tienes SVGs

  const ActionButton({
    super.key,
    required this.iconPath,
    required this.label,
    required this.fallbackIcon,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            fallbackIcon, // Por ahora usamos iconos de Material
            color: colorScheme.onPrimaryContainer,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}

class TransactionsList extends StatelessWidget {
  const TransactionsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Últimas Transacciones',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 16),
        const TransactionItem(
          icon: Icons.shopping_bag,
          title: 'Compra en Tienda',
          time: 'Hoy 10:30 AM',
          amount: '\$45.00',
          isExpense: true,
        ),
        const TransactionItem(
          icon: Icons.restaurant,
          title: 'Restaurante',
          time: 'Ayer 8:15 PM',
          amount: '\$32.50',
          isExpense: true,
        ),
        const TransactionItem(
          icon: Icons.bolt,
          title: 'Servicios',
          time: 'Ayer 4:20 PM',
          amount: '\$89.99',
          isExpense: true,
        ),
        const TransactionItem(
          icon: Icons.attach_money,
          title: 'Depósito',
          time: 'Hace 2 días',
          amount: '\$1,200.00',
          isExpense: false,
        ),
      ],
    );
  }
}

class TransactionItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String time;
  final String amount;
  final bool isExpense;

  const TransactionItem({
    super.key,
    required this.icon,
    required this.title,
    required this.time,
    required this.amount,
    required this.isExpense,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: colorScheme.onPrimaryContainer,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 12,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: isExpense ? colorScheme.error : colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}