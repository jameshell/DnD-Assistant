import 'package:flutter/material.dart';
import 'mixer_screen.dart';

class AmbienceScreen extends StatefulWidget {
  const AmbienceScreen({super.key});

  @override
  AmbienceScreenState createState() => AmbienceScreenState();
}

class AmbienceScreenState extends State<AmbienceScreen> {
  final List<String> songs = const [
    'Rain Sounds',
    'Forest Ambience',
    'Ocean Waves',
    'Wind Chimes',
    'Fireplace Crackle',
    'Thunder Storm',
    'Bird Chirping',
    'River Flow',
  ];

  final Set<String> selectedSongs = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ambience'),
        actions: selectedSongs.isNotEmpty
            ? [
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MixerScreen(selectedSongs: selectedSongs.toList()),
                      ),
                    );
                  },
                  child: const Text(
                    'Open Mixer',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ]
            : null,
      ),
      body: ListView.builder(
        itemCount: songs.length,
        itemBuilder: (context, index) {
          final song = songs[index];
          final isSelected = selectedSongs.contains(song);
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            color: isSelected ? Theme.of(context).primaryColor.withValues(alpha: 0.1) : null,
            child: ListTile(
              title: Text(
                song,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              trailing: Checkbox(
                value: isSelected,
                onChanged: (value) {
                  setState(() {
                    if (value == true) {
                      selectedSongs.add(song);
                    } else {
                      selectedSongs.remove(song);
                    }
                  });
                },
              ),
              onTap: () {
                setState(() {
                  if (isSelected) {
                    selectedSongs.remove(song);
                  } else {
                    selectedSongs.add(song);
                  }
                });
              },
            ),
          );
        },
      ),
    );
  }
}