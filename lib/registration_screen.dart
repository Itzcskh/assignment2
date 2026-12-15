import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RegisteredUser {
  final String fullName;
  final String email;
  final String phoneOrAge;
  final String major;
  final int satisfactionLevel;

  const RegisteredUser({
    required this.fullName,
    required this.email,
    required this.phoneOrAge,
    required this.major,
    required this.satisfactionLevel,
  });
}

class RegistrationScreen extends StatefulWidget {
  final bool isDark;
  final ValueChanged<bool> onToggleTheme;

  const RegistrationScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _phoneOrAgeController = TextEditingController();

  String? _selectedMajor;
  bool _obscurePassword = true;
  bool _acceptedTerms = false;
  double _satisfaction = 3.0;
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;

  String _savedName = '';
  String _savedEmail = '';
  String _savedPhoneOrAge = '';
  String _savedMajor = '';
  int _savedSatisfaction = 3;

  final List<String> _majors = const [
    'Computer Science',
    'Software Engineering',
    'Artificial Intelligence',
    'Cybersecurity',
    'Information Systems',
  ];

  final List<RegisteredUser> _submissions = [];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneOrAgeController.dispose();
    super.dispose();
  }

  String? _validateFullName(String? value) {
    final String text = value?.trim() ?? '';
    if (text.isEmpty) {
      return 'Full name is required.';
    }
    if (text.length < 3) {
      return 'Full name must be at least 3 characters.';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    final String text = value?.trim() ?? '';
    if (text.isEmpty) {
      return 'Email address is required.';
    }
    final RegExp emailPattern = RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,}$');
    if (!emailPattern.hasMatch(text)) {
      return 'Please enter a valid email (e.g., khaled@nu.edu.sa).';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    final String text = value ?? '';
    if (text.isEmpty) {
      return 'Password is required.';
    }
    if (text.length < 8) {
      return 'Password must be at least 8 characters long.';
    }
    return null;
  }

  String? _validatePhoneOrAge(String? value) {
    final String text = value?.trim() ?? '';
    if (text.isEmpty) {
      return 'Age or phone number is required.';
    }
    return null;
  }

  String? _validateMajor(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select your major.';
    }
    return null;
  }

  void _handleSubmit() {
    final FormState? form = _formKey.currentState;
    if (form == null) return;

    if (!form.validate()) {
      setState(() {
        _autovalidateMode = AutovalidateMode.onUserInteraction;
      });
      return;
    }

    form.save();
    // The Slider is not a FormField, so read its value here.
    _savedSatisfaction = _satisfaction.round();

    final RegisteredUser newUser = RegisteredUser(
      fullName: _savedName,
      email: _savedEmail,
      phoneOrAge: _savedPhoneOrAge,
      major: _savedMajor,
      satisfactionLevel: _savedSatisfaction,
    );

    setState(() {
      _submissions.insert(0, newUser);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Registration completed for $_savedName!'),
      ),
    );

    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        final ColorScheme colorScheme = Theme.of(dialogContext).colorScheme;
        final TextTheme textTheme = Theme.of(dialogContext).textTheme;

        return AlertDialog(
          backgroundColor: colorScheme.surfaceContainerHigh,
          title: Text(
            'Registration Summary',
            style: textTheme.titleLarge?.copyWith(color: colorScheme.onSurface),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Full Name: $_savedName', style: textTheme.bodyMedium),
              const SizedBox(height: 6),
              Text('Email: $_savedEmail', style: textTheme.bodyMedium),
              const SizedBox(height: 6),
              Text('Age / Phone: $_savedPhoneOrAge', style: textTheme.bodyMedium),
              const SizedBox(height: 6),
              Text('Major: $_savedMajor', style: textTheme.bodyMedium),
              const SizedBox(height: 6),
              Text(
                'Experience Level: $_savedSatisfaction / 5',
                style: textTheme.bodyMedium,
              ),
            ],
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _handleReset() {
    _formKey.currentState?.reset();
    _nameController.clear();
    _emailController.clear();
    _passwordController.clear();
    _phoneOrAgeController.clear();

    setState(() {
      _selectedMajor = null;
      _obscurePassword = true;
      _acceptedTerms = false;
      _satisfaction = 3.0;
      _autovalidateMode = AutovalidateMode.disabled;
    });
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration Form'),
        actions: [
          Icon(
            widget.isDark ? Icons.dark_mode : Icons.light_mode,
            color: colorScheme.primary,
          ),
          Switch(
            value: widget.isDark,
            onChanged: widget.onToggleTheme,
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Form(
                    key: _formKey,
                    autovalidateMode: _autovalidateMode,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // GestureDetector: long press clears the full name field
                        GestureDetector(
                          onLongPress: () {
                            _nameController.clear();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Full name field cleared (long press).'),
                              ),
                            );
                          },
                          child: TextFormField(
                            controller: _nameController,
                            validator: _validateFullName,
                            onSaved: (value) => _savedName = value?.trim() ?? '',
                            decoration: const InputDecoration(
                              labelText: 'Full Name (Long-press to clear)',
                              prefixIcon: Icon(Icons.person_outline),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: _validateEmail,
                          onSaved: (value) => _savedEmail = value?.trim() ?? '',
                          decoration: const InputDecoration(
                            labelText: 'Email',
                            prefixIcon: Icon(Icons.email_outlined),
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          validator: _validatePassword,
                          decoration: InputDecoration(
                            labelText: 'Password',
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _phoneOrAgeController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          validator: _validatePhoneOrAge,
                          onSaved: (value) =>
                              _savedPhoneOrAge = value?.trim() ?? '',
                          decoration: const InputDecoration(
                            labelText: 'Age or Phone (Digits Only)',
                            prefixIcon: Icon(Icons.phone_android_outlined),
                          ),
                        ),
                        const SizedBox(height: 14),
                        DropdownButtonFormField<String>(
                          initialValue: _selectedMajor,
                          validator: _validateMajor,
                          onSaved: (value) => _savedMajor = value ?? '',
                          decoration: const InputDecoration(
                            labelText: 'Major',
                            prefixIcon: Icon(Icons.school_outlined),
                          ),
                          items: _majors
                              .map(
                                (String major) => DropdownMenuItem<String>(
                                  value: major,
                                  child: Text(major),
                                ),
                              )
                              .toList(),
                          onChanged: (String? value) {
                            setState(() {
                              _selectedMajor = value;
                            });
                          },
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Experience / Satisfaction Level: ${_satisfaction.round()} / 5',
                          style: textTheme.titleSmall?.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),
                        Slider(
                          value: _satisfaction,
                          min: 1,
                          max: 5,
                          divisions: 4,
                          label: '${_satisfaction.round()}',
                          onChanged: (double value) {
                            setState(() {
                              _satisfaction = value;
                            });
                          },
                        ),
                        FormField<bool>(
                          initialValue: _acceptedTerms,
                          validator: (bool? value) {
                            if (value != true) {
                              return 'You must accept the terms and conditions.';
                            }
                            return null;
                          },
                          builder: (FormFieldState<bool> field) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CheckboxListTile(
                                  value: _acceptedTerms,
                                  contentPadding: EdgeInsets.zero,
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  title: Text(
                                    'I agree to the terms and conditions',
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: colorScheme.onSurface,
                                    ),
                                  ),
                                  onChanged: (bool? checked) {
                                    final bool next = checked ?? false;
                                    setState(() {
                                      _acceptedTerms = next;
                                    });
                                    field.didChange(next);
                                  },
                                ),
                                if (field.hasError)
                                  Padding(
                                    padding: const EdgeInsets.only(left: 12),
                                    child: Text(
                                      field.errorText!,
                                      style: textTheme.bodySmall?.copyWith(
                                        color: colorScheme.error,
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _handleSubmit,
                                child: const Text('Submit'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton(
                                onPressed: _handleReset,
                                child: const Text('Reset'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (_submissions.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    Text(
                      'Submitted Registrations (Swipe left to delete)',
                      style: textTheme.titleMedium?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _submissions.length,
                      itemBuilder: (context, index) {
                        final RegisteredUser user = _submissions[index];
                        return Dismissible(
                          key: ValueKey('${user.email}-$index'),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            decoration: BoxDecoration(
                              color: colorScheme.errorContainer,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.delete_outline,
                              color: colorScheme.onErrorContainer,
                            ),
                          ),
                          onDismissed: (_) {
                            setState(() {
                              _submissions.removeAt(index);
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Deleted ${user.fullName}.'),
                              ),
                            );
                          },
                          child: Card(
                            color: colorScheme.surfaceContainerLow,
                            child: ListTile(
                              title: Text(
                                user.fullName,
                                style: textTheme.titleSmall,
                              ),
                              subtitle: Text(
                                '${user.email} • ${user.major}',
                                style: textTheme.bodySmall,
                              ),
                              trailing: Text(
                                'Lvl ${user.satisfactionLevel}',
                                style: textTheme.labelLarge?.copyWith(
                                  color: colorScheme.primary,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
