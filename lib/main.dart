import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(const MyApp());
}

class RotatingWidget extends StatefulWidget {
  @override
  _RotatingWidgetState createState() => _RotatingWidgetState();
}

class _RotatingWidgetState extends State<RotatingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: FlutterLogo(size: 100),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class FourVideoPlayerPage extends StatefulWidget {
  const FourVideoPlayerPage({Key? key}) : super(key: key);

  @override
  State<FourVideoPlayerPage> createState() => _FourVideoPlayerPageState();
}

class _FourVideoPlayerPageState extends State<FourVideoPlayerPage> {
  late VideoPlayerController _controller1;
  late VideoPlayerController _controller2;
  late VideoPlayerController _controller3;
  late VideoPlayerController _controller4;

  bool _isInitialized = false;

  final List<String> videoUrls = [
    'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
    'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
    'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4',
    'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4',
  ];

  @override
  void initState() {
    super.initState();
    _initializeVideos();
  }

  Future<void> _initializeVideos() async {
    try {
      _controller1 = VideoPlayerController.network(videoUrls[0]);
      _controller2 = VideoPlayerController.network(videoUrls[1]);
      _controller3 = VideoPlayerController.network(videoUrls[2]);
      _controller4 = VideoPlayerController.network(videoUrls[3]);

      await Future.wait([
        _controller1.initialize(),
        _controller2.initialize(),
        _controller3.initialize(),
        _controller4.initialize(),
      ]);

      _controller1.setLooping(true);
      _controller2.setLooping(true);
      _controller3.setLooping(true);
      _controller4.setLooping(true);

      setState(() {
        _isInitialized = true;
      });
    } catch (e) {
      print('init error: $e');
    }
  }

  void _playAllVideos() {
    _controller1.play();
    _controller2.play();
    _controller3.play();
    _controller4.play();
  }

  void _pauseAllVideos() {
    _controller1.pause();
    _controller2.pause();
    _controller3.pause();
    _controller4.pause();
  }

  void _stopAllVideos() {
    _controller1.seekTo(Duration.zero);
    _controller2.seekTo(Duration.zero);
    _controller3.seekTo(Duration.zero);
    _controller4.seekTo(Duration.zero);
    _pauseAllVideos();
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    _controller3.dispose();
    _controller4.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('four video play'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: _isInitialized
                    ? Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Expanded(
                                    child: _buildVideoPlayer(
                                      _controller1,
                                      'Video 1',
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: _buildVideoPlayer(
                                      _controller2,
                                      'Video 2',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Expanded(
                              child: Row(
                                children: [
                                  Expanded(
                                    child: _buildVideoPlayer(
                                      _controller3,
                                      'Video 3',
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: _buildVideoPlayer(
                                      _controller4,
                                      'Video 4',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    : const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(),
                            SizedBox(height: 16),
                            Text('Loading...'),
                          ],
                        ),
                      ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: _isInitialized ? _playAllVideos : null,
                      icon: const Icon(Icons.play_arrow),
                      label: const Text('PlayAll'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: _isInitialized ? _pauseAllVideos : null,
                      icon: const Icon(Icons.pause),
                      label: const Text('PauseAll'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: _isInitialized ? _stopAllVideos : null,
                      icon: const Icon(Icons.stop),
                      label: const Text('StopAll'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          RotatingWidget(),
        ],
      ),
    );
  }

  Widget _buildVideoPlayer(VideoPlayerController controller, String title) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(7),
                topRight: Radius.circular(7),
              ),
            ),
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(7),
                bottomRight: Radius.circular(7),
              ),
              child: AspectRatio(
                aspectRatio: controller.value.aspectRatio,
                child: VideoPlayer(controller),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Four Video Player',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const FourVideoPlayerPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
