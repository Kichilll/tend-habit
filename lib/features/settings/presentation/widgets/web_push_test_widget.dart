import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class WebPushTestWidget extends StatefulWidget {
  const WebPushTestWidget({super.key});

  @override
  State<WebPushTestWidget> createState() => _WebPushTestWidgetState();
}

class _WebPushTestWidgetState extends State<WebPushTestWidget> {
  String _statusMessage = 'Web Push not requested yet';
  String? _fcmToken;

  Future<void> _requestNotificationPermission() async {
    setState(() {
      _statusMessage = 'Requesting Notification permissions...';
    });

    try {
      final messaging = FirebaseMessaging.instance;
      final settings = await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        // FCM token request for Web Push
        final token = await messaging.getToken();
        setState(() {
          _fcmToken = token;
          _statusMessage = 'Permission Granted! FCM Token generated.';
        });
      } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
        setState(() {
          _statusMessage = 'Provisional permission granted.';
        });
      } else {
        setState(() {
          _statusMessage = 'Permission Denied by user. Ensure app is added to Home Screen on iOS.';
        });
      }
    } catch (e) {
      setState(() {
        _statusMessage = 'Web Push setup error: $e\n(Note: Connect Firebase project to test live token generation)';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.notifications_active_outlined,
                    color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  'Web Push Notification Test',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Test push notifications on Safari iOS PWA (requires app installed to Home Screen).',
              style: TextStyle(color: Colors.grey[600], fontSize: 13),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _requestNotificationPermission,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.send_outlined, size: 18),
              label: const Text('Request Permission & Get Token'),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Status:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _statusMessage,
                    style: const TextStyle(fontSize: 12),
                  ),
                  if (_fcmToken != null) ...[
                    const Divider(height: 16),
                    const Text(
                      'FCM Token:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    SelectableText(
                      _fcmToken!,
                      style: const TextStyle(
                        fontSize: 10,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
