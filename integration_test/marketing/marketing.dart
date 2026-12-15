// Films the real app for store assets: App Store screenshots, the App Preview
// video and short clips. Ported from Coursor's marketing captures
// (coursor/integration_test/marketing/), cut down to what Gamez needs: no
// fakes, no seeded data, an iOS simulator instead of an Android emulator, and
// plain `integration_test` instead of Patrol.
//
// Run it through `tool/marketing/marketing.sh`, which passes MARKETING_OUT and
// renders the frames afterwards.
//
// How it works, and the rules that keep it working:
//
// * The binding runs `fullyLive`: every frame the app asks for is drawn, so
//   games animate on their own real-time clock (Tetris pieces fall, tiles
//   slide) while `pump` returns after one drawn frame. The recorder then
//   photographs the screen on a cadence. Do not switch to `benchmarkLive`:
//   `pump` then ignores frame requests and every frame comes out identical.
// * Never `pumpAndSettle` in a clip. Use [settle], which lets real time pass
//   without racing ahead of the recorder. A looping animation (the mascot)
//   never settles anyway.
// * Capturing costs real time (rasterise, then PNG-encode). The recorder
//   stamps every frame with the wall clock, and the renderer encodes at the
//   measured rate, so clips play at true speed however slow the capture was.
//   Film slow, deliberate gestures: no frame rate rescues a fast swipe sampled
//   four times.
// * The simulator writes straight to the host: its app process can open
//   MARKETING_OUT, an absolute path on this Mac, so nothing is pulled off a
//   device afterwards.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/feel/game_feel.dart';
import 'package:gamez/main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Where frames go: a folder on the host, set by `tool/marketing/marketing.sh`.
const String marketingOut = String.fromEnvironment('MARKETING_OUT');

/// Sets up the binding for filming. Call first in `main()`.
void marketingBinding() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
}

/// Starts the app as a new player sees it (light, Pow colours, no bests, no
/// sound), with the decorative finger drawn above it.
Future<MarketingPointer> launchApp(WidgetTester tester) async {
  if (marketingOut.isEmpty) {
    fail('MARKETING_OUT is not set: run tool/marketing/marketing.sh');
  }
  SharedPreferences.setMockInitialValues({});
  GoogleFonts.config.allowRuntimeFetching = false;
  await GameFeel.load();
  // Sounds go to the clip's sound log instead of the Mac's speakers; the
  // renderer puts the same files on the video at the same moments.
  await GameFeel.setSound(true);
  GameFeel.debugSoundSink = (sfx) => _recording?.cue('app:${sfx.name}');

  final pointer = _pointer = MarketingPointer();
  await tester.pumpWidget(
    RepaintBoundary(
      key: _stage,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Stack(
          children: [
            const GamezApp(),
            IgnorePointer(child: MarketingPointerOverlay(pointer: pointer)),
          ],
        ),
      ),
    ),
  );
  await settle(tester, const Duration(milliseconds: 1500));
  return pointer;
}

/// Opens the game called [name] from Home, the way a player does, without
/// filming it.
Future<void> openGame(WidgetTester tester, String name) async {
  final card = find.text(name);
  // scrollUntilVisible stops as soon as the card is *built*, which includes
  // the cache area off screen; ensureVisible then brings it on screen, or
  // the tap lands on nothing.
  await tester.scrollUntilVisible(
    card,
    300,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.ensureVisible(card);
  await settle(tester, const Duration(milliseconds: 500));
  await tester.tap(card.hitTestable());
  await settle(tester, const Duration(milliseconds: 1200));
}

/// What is filmed: the app with the finger over it.
final GlobalKey _stage = GlobalKey();

/// The clip being filmed, which takes the app's sounds.
FrameRecorder? _recording;

/// The finger of the running scene, hidden for stills.
MarketingPointer? _pointer;

/// Lets [d] of real time pass, frame by frame, without filming it.
Future<void> settle(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 16));
  }
}

/// Waits, in real time, until [finder] finds something.
Future<void> waitFor(
  WidgetTester tester,
  Finder finder, {
  Duration timeout = const Duration(seconds: 10),
}) async {
  final end = DateTime.now().add(timeout);
  while (finder.evaluate().isEmpty) {
    if (DateTime.now().isAfter(end)) fail('Timed out waiting for $finder');
    await tester.pump(const Duration(milliseconds: 50));
  }
}

/// The global rectangle of the first widget [finder] finds.
Rect rectOf(WidgetTester tester, Finder finder) {
  final box = tester.renderObject<RenderBox>(finder.first);
  return box.localToGlobal(Offset.zero) & box.size;
}

/// Photographs the whole view, finger included, at [pixelRatio] of the
/// device's physical resolution (1.0 = 1320x2868 on an iPhone 17 Pro Max).
///
/// [png] false returns raw RGBA instead. Video frames use it: the PNG encode
/// was most of a frame's cost (4 fps at half size), and the host can encode
/// far faster than the app can.
Future<({Uint8List bytes, int width, int height})?> _capture(
  WidgetTester tester,
  double pixelRatio, {
  bool png = true,
}) async {
  // The boundary around the app and the finger, not the root layer: the live
  // test binding paints its own crosshair over every test tap on the root
  // view, and has no switch to turn that off.
  final boundary =
      _stage.currentContext?.findRenderObject() as RenderRepaintBoundary?;
  if (boundary == null) return null;
  final image = await boundary.toImage(
    pixelRatio: pixelRatio * tester.view.devicePixelRatio,
  );
  final data = await image.toByteData(
    format: png ? ui.ImageByteFormat.png : ui.ImageByteFormat.rawRgba,
  );
  final size = (width: image.width, height: image.height);
  image.dispose();
  if (data == null) return null;
  return (
    bytes: data.buffer.asUint8List(),
    width: size.width,
    height: size.height,
  );
}

/// Records one clip as `<clip>.rgba` (raw frames, back to back), a
/// `<clip>_still.png` and a `<clip>_frames.json` sidecar, which
/// `tool/marketing/render.py` reads.
class FrameRecorder {
  FrameRecorder(this.tester, {required this.clip, this.pixelRatio = 0.5});

  final WidgetTester tester;

  /// The scene name without its number: the renderer's key for the headline.
  final String clip;

  /// Raster scale for video frames. Capture cost grows with pixel count, and
  /// that cost sets the real frame rate, so video is captured small (660x1434
  /// at 0.5) and stills are captured separately at full size.
  final double pixelRatio;

  /// A still has no frame budget: full physical resolution.
  static const double stillPixelRatio = 1.0;

  /// How long each frame is asked to advance. The real interval is longer;
  /// the timestamps record it.
  static const Duration interval = Duration(milliseconds: 33);

  int _index = 0;
  int _width = 0;
  int _height = 0;
  final List<int> _timestamps = [];
  final List<Map<String, Object>> _sounds = [];
  RandomAccessFile? _raw;

  /// Logs a sound at this moment, for the renderer to put on the video:
  /// `app:<sfx>` for what the app played, `kit:<id>` for a marketing sound
  /// (`tool/marketing/sounds/<id>.wav`). Only while filming: the off-camera
  /// warm-up is not on the video.
  void cue(String id) {
    if (_raw == null) return;
    _sounds.add({'t': DateTime.now().microsecondsSinceEpoch, 'id': id});
  }

  /// Advances one frame interval and films it, [frames] times.
  Future<void> tick([int frames = 1]) async {
    _recording = this;
    _raw ??= File('$marketingOut/$clip.rgba').openSync(mode: FileMode.write);
    for (var i = 0; i < frames; i++) {
      await tester.pump(interval);
      final shot = await _capture(tester, pixelRatio, png: false);
      if (shot == null) continue;
      _width = shot.width;
      _height = shot.height;
      _raw!.writeFromSync(shot.bytes);
      _timestamps.add(DateTime.now().microsecondsSinceEpoch);
      _index++;
    }
  }

  /// Films [duration] of wall-clock time, for motion the app drives itself.
  Future<void> record(Duration duration) async {
    final end = DateTime.now().add(duration);
    while (DateTime.now().isBefore(end)) {
      await tick();
    }
  }

  /// Takes the store screenshot, full size, at the moment the scene chooses.
  /// Without one the renderer samples a video frame instead, which is small.
  Future<void> still() async {
    // No finger in a screenshot: it covers what the picture is selling.
    final shown = _pointer?.visible ?? false;
    _pointer?.hide();
    await tester.pump(interval);
    final shot = await _capture(tester, stillPixelRatio);
    if (shown) _pointer!.set(_pointer!.position);
    if (shot == null) return;
    await File('$marketingOut/${clip}_still.png').writeAsBytes(shot.bytes);
  }

  /// Closes the frames and writes the sidecar. Call last.
  Future<void> finish() async {
    _raw?.closeSync();
    if (_recording == this) _recording = null;
    await File('$marketingOut/${clip}_frames.json').writeAsString(
      jsonEncode({
        'clip': clip,
        'pixelRatio': pixelRatio,
        'frames': _index,
        'width': _width,
        'height': _height,
        'timestampsUs': _timestamps,
        'sounds': _sounds,
      }),
    );
  }
}

/// Where the decorative finger is. The finger only shows a gesture; the
/// [Gesture] methods also perform it, through the tester.
class MarketingPointer extends ChangeNotifier {
  Offset position = Offset.zero;
  bool pressed = false;
  bool visible = false;

  /// 0..1 through a tap's ripple; 0 for none.
  double pulse = 0;

  void set(Offset at, {bool pressed = false, double pulse = 0}) {
    position = at;
    this.pressed = pressed;
    this.pulse = pulse;
    visible = true;
    notifyListeners();
  }

  void hide() {
    visible = false;
    notifyListeners();
  }
}

/// Scripted gestures that move the finger, film every frame and perform the
/// real input at the right moment.
class Gesture {
  Gesture(this.tester, this.pointer, this.rec);

  final WidgetTester tester;
  final MarketingPointer pointer;
  final FrameRecorder rec;

  static const Curve _ease = Curves.easeInOutCubic;

  /// Glides to [to] along a slight arc, entering from below the first time.
  /// A dead-straight line reads as a cursor; a small bow reads as a hand.
  Future<void> moveTo(Offset to, {int frames = 10}) async {
    final from = pointer.visible
        ? pointer.position
        : to + const Offset(60, 260);
    final delta = to - from;
    final span = delta.distance;
    final lift = span == 0
        ? Offset.zero
        : Offset(-delta.dy / span, delta.dx / span) *
              (span * 0.12).clamp(0, 40);
    for (var i = 1; i <= frames; i++) {
      final t = _ease.transform(i / frames);
      pointer.set(Offset.lerp(from, to, t)! + lift * (4 * t * (1 - t)));
      await rec.tick();
    }
  }

  /// Moves to [at] and taps it, for real. [sound] is the marketing sound of
  /// the touch (the app adds its own, if it plays one).
  Future<void> tapAt(
    Offset at, {
    int travel = 10,
    String sound = 'touch',
  }) async {
    await moveTo(at, frames: travel);
    pointer.set(at + const Offset(0, 2), pressed: true, pulse: 0.1);
    await rec.tick();
    rec.cue('kit:$sound');
    await tester.tapAt(at);
    for (var i = 1; i <= 5; i++) {
      pointer.set(at, pulse: 0.1 + i * 0.18);
      await rec.tick();
    }
    pointer.set(at);
  }

  /// Taps the centre of what [finder] finds.
  Future<void> tap(Finder finder, {int travel = 10, String sound = 'touch'}) =>
      tapAt(rectOf(tester, finder).center, travel: travel, sound: sound);

  /// Presses at [from], slides to [from] + [by] over [frames] filmed frames,
  /// and lets go: a real drag, in step with the finger. [msPerStep] sets the
  /// speed the app's velocity tracker sees (small = a quick swipe that flings,
  /// large = a slow drag that stops where it is let go).
  Future<void> drag(
    Offset from,
    Offset by, {
    int frames = 12,
    int msPerStep = 16,
    String sound = 'swish',
  }) async {
    await moveTo(from);
    var t = Duration.zero;
    final step = Duration(milliseconds: msPerStep);
    final g = await tester.createGesture();
    rec.cue('kit:$sound');
    await g.down(from, timeStamp: t);
    pointer.set(from, pressed: true);
    await rec.tick(2);
    var at = from;
    for (var i = 1; i <= frames; i++) {
      final next = Offset.lerp(from, from + by, _ease.transform(i / frames))!;
      t += step;
      await g.moveBy(next - at, timeStamp: t);
      at = next;
      pointer.set(at, pressed: true);
      await rec.tick();
    }
    t += step;
    await g.up(timeStamp: t);
    pointer.set(at);
    await rec.tick(2);
  }

  /// A quick swipe that games read on release (2048): the finger travels
  /// pressed, filmed, and the real fling is sent as it lifts.
  ///
  /// Not [drag]: filmed that way (one step per captured frame, ~60 ms apart)
  /// 2048 never registered a swipe, most likely because its velocity tracker
  /// saw a finger that stopped before lifting. `flingFrom` is what the
  /// framework itself uses to produce a swipe that counts.
  Future<void> swipe(
    Offset from,
    Offset by, {
    int frames = 5,
    String sound = 'swish',
  }) async {
    await moveTo(from, frames: 6);
    pointer.set(from, pressed: true);
    await rec.tick();
    rec.cue('kit:$sound');
    for (var i = 1; i <= frames; i++) {
      final t = _ease.transform(i / frames);
      pointer.set(Offset.lerp(from, from + by, t)!, pressed: true);
      await rec.tick();
    }
    await tester.flingFrom(from, by, 1500);
    pointer.set(from + by);
    await rec.tick();
  }

  /// Holds the finger still while the screen plays on.
  Future<void> hold(int frames) async {
    for (var i = 0; i < frames; i++) {
      await rec.tick();
    }
  }

  /// Takes the finger away and films [frames] more frames.
  Future<void> away(int frames) async {
    pointer.hide();
    await rec.tick(frames);
  }
}

/// The finger: a translucent fingertip in the comic look, ink outline, with a
/// ring that spreads out on a tap.
class MarketingPointerOverlay extends StatelessWidget {
  const MarketingPointerOverlay({super.key, required this.pointer});

  final MarketingPointer pointer;

  static const double size = 54;
  static const Color _ink = Color(0xFF16161D);

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pointer,
      builder: (context, _) {
        if (!pointer.visible) return const SizedBox.expand();
        final d = pointer.pressed ? size * 0.86 : size;
        final ring = size * (1 + pointer.pulse * 1.1);
        return Stack(
          children: [
            if (pointer.pulse > 0)
              Positioned(
                left: pointer.position.dx - ring / 2,
                top: pointer.position.dy - ring / 2,
                width: ring,
                height: ring,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _ink.withValues(alpha: 0.6 * (1 - pointer.pulse)),
                      width: 4,
                    ),
                  ),
                ),
              ),
            Positioned(
              left: pointer.position.dx - d / 2,
              top: pointer.position.dy - d / 2,
              width: d,
              height: d,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.55),
                  border: Border.all(color: _ink, width: 3.5),
                  boxShadow: pointer.pressed
                      ? null
                      : const [
                          BoxShadow(
                            color: Color(0x5516161D),
                            offset: Offset(3, 4),
                          ),
                        ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
