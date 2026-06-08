import 'package:flutter/material.dart';

class SpecOverlay extends StatefulWidget {
  final Widget child;
  final String? imageName;

  const SpecOverlay({
    super.key,
    required this.child,
    this.imageName,
  });

  @override
  State<SpecOverlay> createState() => _SpecOverlayState();
}

class _SpecOverlayState extends State<SpecOverlay> {
  bool _showOverlay = false;
  double _opacity = 0.5;

  @override
  Widget build(BuildContext context) {
    if (widget.imageName == null) {
      return widget.child;
    }

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // The actual screen UI
          widget.child,

          // The Design Mockup Overlay
          if (_showOverlay)
            IgnorePointer(
              child: Opacity(
                opacity: _opacity,
                child: Image.asset(
                  'assets/images/${widget.imageName}',
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        color: Colors.red.withOpacity(0.8),
                        child: Text(
                          'Missing mockup: ${widget.imageName}',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.small(
        onPressed: () {
          setState(() {
            _showOverlay = !_showOverlay;
          });
        },
        backgroundColor: _showOverlay ? Colors.red : Colors.blueAccent,
        foregroundColor: Colors.white,
        tooltip: 'Toggle Mockup Overlay',
        child: Icon(_showOverlay ? Icons.visibility_off : Icons.visibility),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.miniEndDocked,
      bottomNavigationBar: _showOverlay
          ? Container(
              height: 48,
              color: Colors.black.withOpacity(0.8),
              child: Row(
                children: [
                  const SizedBox(width: 16),
                  const Text(
                    'Mockup Opacity: ',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  Expanded(
                    child: Slider(
                      value: _opacity,
                      min: 0.1,
                      max: 1.0,
                      activeColor: Colors.blueAccent,
                      onChanged: (val) {
                        setState(() {
                          _opacity = val;
                        });
                      },
                    ),
                  ),
                  Text(
                    '${(_opacity * 100).toInt()}%',
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  const SizedBox(width: 16),
                ],
              ),
            )
          : null,
    );
  }
}
