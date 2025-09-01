part of '../screens/movies_screen.dart';

class _AppBar extends StatelessWidget implements PreferredSizeWidget {
  const _AppBar({super.key});

  @override
  Size get preferredSize => Size.fromHeight(AppConstants.appBar.height);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(context.localizations.moviesListTitle),
      actions: [
        // Sélecteur de langue
        BlocBuilder<AppCubit, AppConfig>(
          builder: (context, appConfig) => Row(
            children: [
              PopupMenuButton<Locale>(
                icon: Icon(Icons.language),
                tooltip: context.localizations.language,
                onSelected: context.read<AppCubit>().setLocale,

                itemBuilder: (BuildContext context) => [
                  PopupMenuItem(
                    value: const Locale('fr', 'FR'),
                    child: _PopMenuItem(icon: Icons.flag, text: context.localizations.french),
                  ),
                  PopupMenuItem(
                    value: const Locale('en', 'US'),
                    child: _PopMenuItem(icon: Icons.flag, text: context.localizations.english),
                  ),
                ],
              ),

              PopupMenuButton<ThemeMode>(
                icon: Icon(appConfig.icon),
                onSelected: context.read<AppCubit>().onThemeChanged,

                itemBuilder: (BuildContext context) => [
                  PopupMenuItem(
                    value: ThemeMode.light,
                    child: _PopMenuItem(icon: Icons.light_mode, text: context.localizations.light),
                  ),
                  PopupMenuItem(
                    value: ThemeMode.dark,
                    child: _PopMenuItem(icon: Icons.dark_mode, text: context.localizations.dark),
                  ),
                  PopupMenuItem(
                    value: ThemeMode.system,
                    child: _PopMenuItem(icon: Icons.auto_mode, text: context.localizations.system),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ).repaintBoundary();
  }
}

class _PopMenuItem extends StatelessWidget {
  const _PopMenuItem({super.key, required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      spacing: 8,
      children: [
        Icon(icon, color: colorScheme.onSurface),
        Text(text, style: TextStyle(color: colorScheme.onSurface)),
      ],
    ).repaintBoundary();
  }
}
