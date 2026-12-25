import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:komparo/model/managers/authentication_manager.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/UI/pages/change_email_page.dart';
import 'package:komparo/UI/support/log_in_result_message.dart';
import 'package:komparo/UI/widgets/common/app_bar_title.dart';
import 'package:komparo/UI/widgets/common/theme_selector.dart';
import 'package:komparo/model/providers/auth_provider.dart';
import 'package:komparo/model/providers/avatar_provider.dart';
import 'package:komparo/model/providers/notifications_provider.dart';
import 'package:komparo/model/support/avatar_reference.dart';
import 'package:komparo/model/support/log_in_result.dart';


class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  static const _languages = ['English', 'Italiano'];

  var _language = _languages.first;
  final photoUrl=AuthenticationManager().photoUrl;

  Future<void> _connectGoogle() async {
    final result = await AuthenticationManager().connectGoogle();
    if (!mounted) return;
    setState(() {});
    if (result != LogInResult.logged) {
      _showDemo(context, logInResultMessage(context, result));
    }
  }

  Future<void> _choosePhotoSource() async {
    final source = await showDialog<ImageSource>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Foto profilo'),
        children: [
          ListTile(
            leading: const Icon(Icons.camera_alt),
            title: const Text('Scatta una foto'),
            onTap: () => Navigator.pop(context, ImageSource.camera),
          ),
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: const Text('Scegli dalla galleria'),
            onTap: () => Navigator.pop(context, ImageSource.gallery),
          ),
        ],
      ),
    );
    if (source != null) await _pickPhoto(source);
  }

  Future<void> _pickPhoto(ImageSource source) async {
    final userId = ref.read(userIdProvider);
    if (userId == null) return;
    try {
      final image = await ImagePicker().pickImage(
        source: source,
        maxWidth: 300,
        maxHeight: 300,
        imageQuality: 70,
      );
      if (image == null) return;
      final photo = await image.readAsBytes();
      await DatabaseManager().setAvatarReference(
        userId,
        AvatarReference(base64Encode(photo)),
      );
    } on PlatformException catch (e) {
      if (!mounted) return;
      if (e.code == 'error_camera_access_denied') {
        _showDemo(context, 'Permesso fotocamera negato: puoi attivarlo dalle impostazioni del telefono');
      } else {
        _showDemo(context, 'Impossibile aprire la foto');
      }
    } catch (e) {
      if (!mounted) return;
      _showDemo(context, 'Impossibile salvare la foto');
    }
  }

  Widget _accountBadge(BuildContext context, bool connected) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: connected ? scheme.secondary : scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        connected ? 'Connected' : 'Not connected',
        style: TextStyle(
          color: connected ? scheme.onSecondary : scheme.onSurfaceVariant,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Future<void> _pickLanguage() async {
    final language = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Language'),
        children: [
          for (final option in _languages)
            ListTile(
              title: Text(option),
              trailing: option == _language
                  ? Icon(
                      Icons.check,
                      color: Theme.of(context).colorScheme.primary,
                    )
                  : null,
              onTap: () => Navigator.pop(context, option),
            ),
        ],
      ),
    );
    if (language != null) setState(() => _language = language);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final username = ref.watch(usernameProvider);
    final email = ref.watch(userEmailProvider);
    final photo = ref.watch(avatarPhotoProvider);
    final notificationsState = ref.watch(notificationsEnabledProvider);
    final googleConnected = AuthenticationManager().isGoogleConnected;

    ImageProvider? avatar;
    if (photo != null) {
      avatar = MemoryImage(photo);
    } else if (photoUrl != null) {
      avatar = NetworkImage(photoUrl!);
    }

    return Scaffold(
      appBar: AppBar(title: const AppBarTitle(icon: Icons.person_rounded, title: 'Profilo')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: scheme.primary,
                        backgroundImage: avatar,
                        child: avatar == null ? Icon(Icons.person, size: 50, color: scheme.onPrimary) : null,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: _choosePhotoSource,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: scheme.secondary,
                              shape: BoxShape.circle,
                              border: Border.all(color: scheme.surface, width: 2),
                            ),
                            child: Icon(
                              Icons.camera_alt,
                              color: scheme.onSecondary,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Column(
                    children: [
                      Text(
                        username,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (email != null) const SizedBox(height: 4),
                      if (email != null)
                        Text(
                          email,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),


                ],
              ),
            ),
            Divider(color: scheme.outline),
            if (email != null)
            _buildSection(
              context,
              title: 'Informazioni personali',
              children: [
                _buildSettingTile(
                  context,
                  icon: Icons.email_outlined,
                  title: 'Email',
                  subtitle: email,
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                      ChangeEmailPage())),
                ),
              ],
            ),
            _buildSection(
              context,
              title: 'Preferenze',
              children: [
                _buildSwitchTile(
                  context,
                  icon: Icons.notifications_outlined,
                  title: 'Notifiche push',
                  value: notificationsState.value ?? false,
                  onChanged: notificationsState.isLoading
                      ? null
                      : (enabled) =>
                          ref.read(notificationsEnabledProvider.notifier).setEnabled(enabled),
                ),
                ListTile(
                  leading: _buildIconBox(context, Icons.dark_mode_outlined),
                  title: const Text('Tema'),
                  trailing: const ThemeSelector(),
                ),
                _buildSettingTile(
                  context,
                  icon: Icons.language_outlined,
                  title: 'Lingua',
                  subtitle: _language,
                  onTap: _pickLanguage,
                ),
              ],
            ),
            _buildSection(
              context,
              title: 'Account connessi',
              children: [
                _buildSettingTile(
                  context,
                  icon: googleConnected ? Icons.link : Icons.link_off,
                  title: 'Google',
                  trailing: _accountBadge(context, googleConnected),
                  onTap: googleConnected ? null : _connectGoogle,
                ),
              ],
            ),
            _buildSettingTile(
              context,
              icon: Icons.door_front_door_outlined,
              title: 'Esci',
              subtitle: email,
              onTap: () => AuthenticationManager().signOut(),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
        ...children,
      ],
    );
  }

  Widget _buildIconBox(BuildContext context, IconData icon) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: scheme.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: scheme.primary),
    );
  }

  Widget _buildSettingTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    final scheme = Theme.of(context).colorScheme;
    return ListTile(
      leading: _buildIconBox(context, icon),
      title: Text(title),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 12),
            )
          : null,
      trailing:
          trailing ?? Icon(Icons.chevron_right, color: scheme.onSurfaceVariant),
      onTap: onTap,
    );
  }

  Widget _buildSwitchTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool>? onChanged,
  }) {
    final scheme = Theme.of(context).colorScheme;
    return ListTile(
      leading: _buildIconBox(context, icon),
      title: Text(title),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeThumbColor: scheme.onPrimary,
        activeTrackColor: scheme.primary,
      ),
    );
  }
}

void _showDemo(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
