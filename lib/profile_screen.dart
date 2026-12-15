import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final bool isDark;
  final ValueChanged<bool> onToggleTheme;

  const ProfileScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Card'),
        actions: [
          Icon(
            isDark ? Icons.dark_mode : Icons.light_mode,
            color: colorScheme.primary,
          ),
          Switch(
            value: isDark,
            onChanged: onToggleTheme,
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: colorScheme.outlineVariant,
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: colorScheme.shadow.withValues(alpha: 0.08),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Layered avatar with a status badge using Stack and Positioned
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 52,
                          backgroundColor: colorScheme.primary,
                          child: CircleAvatar(
                            radius: 48,
                            backgroundColor: colorScheme.primaryContainer,
                            child: ClipOval(
                              child: Image.network(
                                'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=300',
                                width: 96,
                                height: 96,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Icon(
                                  Icons.person,
                                  size: 56,
                                  color: colorScheme.onPrimaryContainer,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 2,
                          right: 2,
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: colorScheme.tertiary,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: colorScheme.surface,
                                width: 2.5,
                              ),
                            ),
                            child: Icon(
                              Icons.check,
                              size: 14,
                              color: colorScheme.onTertiary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Khaled Yahya',
                      style: textTheme.headlineSmall?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Computer Science Student & Flutter Developer',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 18),
                      child: Divider(),
                    ),
                    const _ContactRow(
                      icon: Icons.email_outlined,
                      text: '445106802@nu.edu.sa',
                    ),
                    const SizedBox(height: 12),
                    const _ContactRow(
                      icon: Icons.phone_outlined,
                      text: '+966 537399352',
                    ),
                    const SizedBox(height: 12),
                    const _ContactRow(
                      icon: Icons.location_on_outlined,
                      text: 'Najran, Saudi Arabia',
                    ),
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

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ContactRow({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Icon(icon, color: colorScheme.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: textTheme.bodyLarge?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}
