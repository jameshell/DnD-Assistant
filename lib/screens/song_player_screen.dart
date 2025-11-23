import 'package:flutter/material.dart';

class SongPlayerScreen extends StatefulWidget {
  final String songName;

  const SongPlayerScreen({super.key, required this.songName});

  @override
  SongPlayerScreenState createState() => SongPlayerScreenState();
}

class SongPlayerScreenState extends State<SongPlayerScreen> {
  bool isPlaying = false;
  bool isLooping = false;
  double volume = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.songName),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Song visualization (placeholder)
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                Icons.music_note,
                size: 100,
                color: Theme.of(context).primaryColor,
              ),
            ),
            const SizedBox(height: 40),
            // Player controls
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                  iconSize: 50,
                  onPressed: () {
                    setState(() {
                      isPlaying = !isPlaying;
                    });
                  },
                ),
                const SizedBox(width: 20),
                IconButton(
                  icon: const Icon(Icons.stop),
                  iconSize: 50,
                  onPressed: () {
                    setState(() {
                      isPlaying = false;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 40),
            // Loop toggle
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Loop'),
                Switch(
                  value: isLooping,
                  onChanged: (value) {
                    setState(() {
                      isLooping = value;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 40),
            // Volume control
            Row(
              children: [
                const Icon(Icons.volume_down),
                Expanded(
                  child: Slider(
                    value: volume,
                    onChanged: (value) {
                      setState(() {
                        volume = value;
                      });
                    },
                    min: 0.0,
                    max: 1.0,
                  ),
                ),
                const Icon(Icons.volume_up),
              ],
            ),
          ],
        ),
      ),
    );
  }
}