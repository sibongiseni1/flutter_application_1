import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:url_launcher/url_launcher.dart';

class PanicScreen extends StatefulWidget {
  @override
  State<PanicScreen> createState() => _PanicScreenState();
}

class _PanicScreenState extends State<PanicScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController pulse;

  @override
  void initState() {
    pulse = AnimationController(
        vsync: this, duration: Duration(seconds: 1))
      ..repeat(reverse: true);
    super.initState();
  }

  
Future<void> sendSOS() async {
  final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high);

  final String email = 'A0086687@wits.ac.za'; // <-- YOUR EMAIL
  final String subject = '🚨 CAMPUS SOS ALERT';
  final String body = '''
SOS ALERT TRIGGERED

Location:
Latitude: ${position.latitude}
Longitude: ${position.longitude}

Google Maps:
https://www.google.com/maps/search/?api=1&query=${position.latitude},${position.longitude}

Time:
${DateTime.now()}
''';

  final Uri emailUri = Uri(
    scheme: 'mailto',
    path: email,
    queryParameters: {
      'subject': subject,
      'body': body,
    },
  );

  if (await canLaunchUrl(emailUri)) {
    await launchUrl(emailUri);
  } else {
    throw 'Could not launch email app';
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Emergency')),
      body: Center(
        child: ScaleTransition(
          scale: Tween(begin: 1.0, end: 1.3).animate(pulse),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: CircleBorder(),
              padding: EdgeInsets.all(60),
              backgroundColor: Colors.red,
            ),
            onPressed: sendSOS,
            child: Text('SOS', style: TextStyle(fontSize: 28)),
          ),
        ),
      ),
    );
  }
}