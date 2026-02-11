import 'dart:async';

import 'package:adhan/adhan.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:intl/intl.dart';
import 'package:location/location.dart';

class PrayerTiming extends StatefulWidget {
  const PrayerTiming({super.key});

  @override
  State<PrayerTiming> createState() => _PrayerTimingState();
}

class _PrayerTimingState extends State<PrayerTiming> {
  Location location = Location();
  LocationData? _currentLocation;
  double? latitude, longitude;
  bool _locationFetched = false;

  final AudioPlayer _audioPlayer = AudioPlayer();
  String? _currentlyPlaying;
  Timer? _prayerTimer;

  FlutterLocalNotificationsPlugin? flutterLocalNotificationsPlugin;

  Map<String, bool> speakerState = {
    "Fajr": false,
    "Dhuhr": false,
    "Asr": false,
    "Maghrib": false,
    "Isha": false,
    "Jummah": false,
  };

  @override
  void initState() {
    super.initState();
    flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    _initializeNotifications();
    startPrayerCheck(); // Start checking immediately
    getloc(); // Get location and update coordinates
  }

  void _initializeNotifications() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    final settings = InitializationSettings(android: android);
    await flutterLocalNotificationsPlugin!.initialize(settings);
  }

  void startPrayerCheck() {
    _prayerTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      // Check every second
      checkPrayerTime();
    });
  }

  void checkPrayerTime() {
    if (!mounted || latitude == null || longitude == null) return;

    final myCoordinates = Coordinates(latitude!, longitude!);
    final params = CalculationMethod.muslim_world_league.getParameters();
    params.madhab = Madhab.hanafi;
    final prayerTimes = PrayerTimes.today(myCoordinates, params);

    Map<String, DateTime> prayerMap = {
      "Fajr": prayerTimes.fajr,
      "Dhuhr": prayerTimes.dhuhr,
      "Asr": prayerTimes.asr,
      "Maghrib": prayerTimes.maghrib,
      "Isha": prayerTimes.isha,
      "Jummah": prayerTimes.dhuhr, // Jummah same as Dhuhr
    };

    DateTime now = DateTime.now();

    for (var entry in prayerMap.entries) {
      DateTime prayerTime = entry.value;
      int differenceInSeconds = now.difference(prayerTime).inSeconds.abs();

      if (differenceInSeconds < 5 && _currentlyPlaying == null) {
        // 5-sec threshold
        _showNotification(entry.key);
        _playAzan(entry.key);
        break;
      }
    }
  }

  @override
  void dispose() {
    _prayerTimer?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _playAzan(String prayerName) async {
    if (_currentlyPlaying == prayerName) {
      await _audioPlayer.stop();
      setState(() {
        speakerState[prayerName] = false;
        _currentlyPlaying = null;
      });
      return;
    }

    if (_currentlyPlaying != null) {
      await _audioPlayer.stop();
      speakerState[_currentlyPlaying!] = false;
    }

    String audioFile = getAzanAudio(prayerName);
    await _audioPlayer.play(AssetSource(audioFile));

    _currentlyPlaying = prayerName;
    setState(() {
      speakerState[prayerName] = true;
    });

    _audioPlayer.onPlayerComplete.listen((event) {
      setState(() {
        speakerState[prayerName] = false;
        _currentlyPlaying = null;
      });
    });
  }

  Future<void> _showNotification(String prayerName) async {
    const androidDetails = AndroidNotificationDetails(
      'azan_channel_id',
      'Azan Notifications',
      channelDescription: 'Channel for Azan notifications',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
    );
    const generalNotificationDetails =
        NotificationDetails(android: androidDetails);

    await flutterLocalNotificationsPlugin!.show(
      0,
      'Prayer Time: $prayerName',
      'It\'s time for $prayerName prayer! Tap to play Azan.',
      generalNotificationDetails,
      payload: prayerName,
    );
  }

  // Handle notification click
  void _onNotificationSelected(String? payload) {
    if (payload != null) {
      _playAzan(payload); // Play Azan when user taps notification
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Prayer Timings"),
        backgroundColor: Colors.green,
      ),
      body: latitude == null || longitude == null
          ? const Center(child: CircularProgressIndicator())
          : buildPrayerList(),
    );
  }

  Widget buildPrayerList() {
    final myCoordinates = Coordinates(latitude!, longitude!);
    final params = CalculationMethod.muslim_world_league.getParameters();
    params.madhab = Madhab.hanafi;
    final prayerTimes = PrayerTimes.today(myCoordinates, params);

    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        prayerRow("Fajr", prayerTimes.fajr, Colors.blueAccent, "fajr-1.mp3"),
        prayerRow("Sunrise", prayerTimes.sunrise, Colors.yellow, null),
        prayerRow("Dhuhr", prayerTimes.dhuhr, Colors.blueGrey, "dhur.mp3"),
        prayerRow("Jummah", prayerTimes.dhuhr, Colors.teal, "dhur.mp3"),
        prayerRow("Asr", prayerTimes.asr, Colors.orangeAccent, "asar.mp3"),
        prayerRow(
            "Maghrib", prayerTimes.maghrib, Colors.deepOrange, "magrib.mp3"),
        prayerRow("Isha", prayerTimes.isha, Colors.indigoAccent, "isha.mp3"),
        prayerRow("Sunshine", prayerTimes.maghrib, Colors.yellowAccent, null),
      ],
    );
  }

  Widget prayerRow(String name, DateTime time, Color color, String? audioFile) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.3),
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        title: Text(name,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        subtitle: Text(DateFormat.jm().format(time)),
        trailing: audioFile == null
            ? const Icon(Icons.wb_sunny, color: Colors.orange)
            : IconButton(
                icon: Icon(speakerState[name] == true
                    ? Icons.volume_up
                    : Icons.volume_off),
                onPressed: () => _playAzan(name),
              ),
      ),
    );
  }

  String getAzanAudio(String prayerName) {
    Map<String, String> azanFiles = {
      "Fajr": "fajr-1.mp3",
      "Dhuhr": "dhur.mp3",
      "Asr": "asar.mp3",
      "Maghrib": "magrib.mp3",
      "Isha": "isha.mp3",
      "Jummah": "dhur.mp3",
    };
    return azanFiles[prayerName] ?? "";
  }

  Future<void> getloc() async {
    if (_locationFetched) return;
    try {
      _currentLocation = await location.getLocation();
      latitude = _currentLocation?.latitude;
      longitude = _currentLocation?.longitude;
      _locationFetched = true;
      setState(() {});
    } catch (e) {
      debugPrint("Error fetching location: $e");
      Future.delayed(const Duration(seconds: 10), getloc); // Retry after 10 sec
    }
  }
}
