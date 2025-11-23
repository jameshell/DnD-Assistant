import 'package:flutter/material.dart';

class MixerScreen extends StatefulWidget {
  final List<String> selectedSongs;

  const MixerScreen({super.key, required this.selectedSongs});

  @override
  MixerScreenState createState() => MixerScreenState();
}

class MixerScreenState extends State<MixerScreen> {
  late Map<String, bool> isPlaying;
  late Map<String, bool> isLooping;
  late Map<String, double> volume;

  @override
  void initState() {
    super.initState();
    isPlaying = {for (var song in widget.selectedSongs) song: false};
    isLooping = {for (var song in widget.selectedSongs) song: false};
    volume = {for (var song in widget.selectedSongs) song: 0.5};
  }

  void _playAll() {
    setState(() {
      for (var song in widget.selectedSongs) {
        isPlaying[song] = true;
      }
    });
  }

  void _pauseAll() {
    setState(() {
      for (var song in widget.selectedSongs) {
        isPlaying[song] = false;
      }
    });
  }

  void _stopAll() {
    setState(() {
      for (var song in widget.selectedSongs) {
        isPlaying[song] = false;
      }
    });
  }

  void _toggleLoopAll(bool value) {
    setState(() {
      for (var song in widget.selectedSongs) {
        isLooping[song] = value;
      }
    });
  }

  void _setVolumeAll(double value) {
    setState(() {
      for (var song in widget.selectedSongs) {
        volume[song] = value;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    bool allLooping = isLooping.values.every((l) => l);
    double avgVolume = volume.values.reduce((a, b) => a + b) / volume.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mixer'),
      ),
      body: Column(
        children: [
          // Global controls
          Card(
            margin: const EdgeInsets.all(8),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  const Text(
                    'Global Controls',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    children: [
                      ElevatedButton.icon(
                        onPressed: _playAll,
                        icon: const Icon(Icons.play_arrow, size: 20),
                        label: const Text('Play All', style: TextStyle(fontSize: 12)),
                        style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
                      ),
                      ElevatedButton.icon(
                        onPressed: _pauseAll,
                        icon: const Icon(Icons.pause, size: 20),
                        label: const Text('Pause All', style: TextStyle(fontSize: 12)),
                        style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
                      ),
                      ElevatedButton.icon(
                        onPressed: _stopAll,
                        icon: const Icon(Icons.stop, size: 20),
                        label: const Text('Stop All', style: TextStyle(fontSize: 12)),
                        style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: Icon(
                          Icons.all_inclusive,
                          color: allLooping ? Theme.of(context).primaryColor : Colors.grey,
                        ),
                        onPressed: () => _toggleLoopAll(!allLooping),
                        tooltip: 'Loop All',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.volume_down, size: 20),
                      Expanded(
                        child: Slider(
                          value: avgVolume,
                          onChanged: _setVolumeAll,
                          min: 0.0,
                          max: 1.0,
                        ),
                      ),
                      const Icon(Icons.volume_up, size: 20),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Individual controls
          Expanded(
            child: ListView.builder(
              itemCount: widget.selectedSongs.length,
              itemBuilder: (context, index) {
                String song = widget.selectedSongs[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            song,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: 120,
                              child: Slider(
                                value: volume[song]!,
                                onChanged: (value) {
                                  setState(() {
                                    volume[song] = value;
                                  });
                                },
                                min: 0.0,
                                max: 1.0,
                              ),
                            ),
                            IconButton(
                              icon: Icon(isPlaying[song]! ? Icons.pause : Icons.play_arrow, size: 24),
                              onPressed: () {
                                setState(() {
                                  isPlaying[song] = !isPlaying[song]!;
                                });
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.stop, size: 24),
                              onPressed: () {
                                setState(() {
                                  isPlaying[song] = false;
                                });
                              },
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.all_inclusive,
                                size: 24,
                                color: isLooping[song]! ? Theme.of(context).primaryColor : Colors.grey,
                              ),
                              onPressed: () {
                                setState(() {
                                  isLooping[song] = !isLooping[song]!;
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}