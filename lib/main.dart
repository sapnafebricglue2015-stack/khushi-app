import 'dart:async';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const KhushiMusicEffectsApp());
}

class KUser {
  final String username;
  final String fullName;
  final String city;
  final String password;
  final Color color;
  bool isPrivate;
  final List<String> followers;
  final List<String> following;
  final List<String> requests;

  KUser({
    required this.username,
    required this.fullName,
    required this.city,
    required this.password,
    required this.color,
    this.isPrivate = false,
    required this.followers,
    required this.following,
    required this.requests,
  });
}

class KPost {
  final String id;
  final String username;
  final String location;
  final String timeAgo;
  final String audio;
  final String effectName;
  final String caption;
  final bool isReel;
  final bool isBhakti;
  final List<Color> gradientColors;
  final IconData mediaIcon;
  final List<String> likes;
  final List<String> savedBy;

  KPost({
    required this.id,
    required this.username,
    required this.location,
    required this.timeAgo,
    required this.audio,
    required this.effectName,
    required this.caption,
    this.isReel = true,
    this.isBhakti = false,
    required this.gradientColors,
    required this.mediaIcon,
    required this.likes,
    required this.savedBy,
  });
}

class KhushiLiveStore {
  static final List<KUser> users = [];
  static final List<KPost> posts = [];
  static final List<Map<String, String>> chats = [];
  static bool isDarkMode = false;

  // राजस्थानी और भक्ति गानों की लाइब्रेरी
  static final List<String> rajasthaniSongs = [
    '🎶 घूमर रमवा ने आप पधारो (Rajasthani Folk)',
    '🎶 केसरिया बालम आवो नी पधारो म्हारे देश',
    '🎶 काल्यो कूद पड़्यो मेला में (Marwadi DJ)',
    '🎶 पणिहारी (Rajasthani Classic Song)',
    '🎶 गोरबंद नखरालो (Traditional Marwadi)',
    '🎶 चौधरी (Rajasthani Coke Studio Mix)',
    '🎶 हिवड़े सूं दूर मत जा (Marwadi Romantic)',
    '🕉️ श्री सालासर बालाजी महाआरती (Bhakti)',
    '🕉️ मीरा बाई भजन - पायो जी मैंने राम रतन',
  ];

  // विज़ुअल इफ़ेक्ट्स और फ़िल्टर्स
  static final Map<String, List<Color>> visualEffects = {
    '✨ Normal': [const Color(0xFF4A148C), const Color(0xFF121212)],
    '👑 Royal Gold': [const Color(0xFFFF8F00), const Color(0xFF4E342E)],
    '🌸 Pink City Glow': [const Color(0xFFD81B60), const Color(0xFF4A148C)],
    '🌅 Desert Sunset': [const Color(0xFFE65100), const Color(0xFF880E4F)],
    '🕉️ Divine Bhakti': [const Color(0xFFBF360C), const Color(0xFF3E2723)],
    '💎 Neon Sparkle': [const Color(0xFF00838F), const Color(0xFF1A237E)],
  };

  static KUser getUser(String u) => users.firstWhere((e) => e.username == u);
}

class KhushiMusicEffectsApp extends StatefulWidget {
  const KhushiMusicEffectsApp({super.key});

  @override
  State<KhushiMusicEffectsApp> createState() => _KhushiMusicEffectsAppState();
}

class _KhushiMusicEffectsAppState extends State<KhushiMusicEffectsApp> {
  void _toggleTheme() {
    setState(() {
      KhushiLiveStore.isDarkMode = !KhushiLiveStore.isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Khushi',
      theme: KhushiLiveStore.isDarkMode
          ? ThemeData.dark().copyWith(scaffoldBackgroundColor: Colors.black)
          : ThemeData.light().copyWith(
              scaffoldBackgroundColor: Colors.white,
              appBarTheme: const AppBarTheme(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                elevation: 0,
              ),
            ),
      home: IndiaWelcomeSplash(onToggleTheme: _toggleTheme),
    );
  }
}

class IndiaWelcomeSplash extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const IndiaWelcomeSplash({super.key, required this.onToggleTheme});

  @override
  State<IndiaWelcomeSplash> createState() => _IndiaWelcomeSplashState();
}

class _IndiaWelcomeSplashState extends State<IndiaWelcomeSplash>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..forward();
    Timer(const Duration(milliseconds: 3500), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) =>
                AuthEntryScreen(onToggleTheme: widget.onToggleTheme),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 24),
              child: Column(
                children: [
                  Text(
                    '🇮🇳 हर राज्य, हर शहर एक साथ',
                    style: TextStyle(
                      color: Colors.deepOrange,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Welcome to Khushi',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: AnimatedBuilder(
                  animation: _ctrl,
                  builder: (_, __) => CustomPaint(
                    size: const Size(300, 360),
                    painter: LightIndiaMapPainter(_ctrl.value),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 14, left: 24, right: 24),
              child: Column(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0095F6),
                      foregroundColor: Colors.white,
                      minimumSize: const Size(240, 44),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AuthEntryScreen(
                          onToggleTheme: widget.onToggleTheme,
                        ),
                      ),
                    ),
                    child: const Text(
                      'Enter Khushi ➔',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'made in india',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.black54,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LightIndiaMapPainter extends CustomPainter {
  final double progress;
  LightIndiaMapPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(w * 0.44, h * 0.05)
      ..lineTo(w * 0.56, h * 0.22)
      ..lineTo(w * 0.88, h * 0.25)
      ..lineTo(w * 0.74, h * 0.42)
      ..lineTo(w * 0.44, h * 0.94)
      ..lineTo(w * 0.26, h * 0.55)
      ..lineTo(w * 0.10, h * 0.44)
      ..lineTo(w * 0.22, h * 0.24)
      ..close();

    canvas.drawPath(path, Paint()..color = const Color(0xFFFFF3E0));
    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.deepOrange
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    final pts = <String, Offset>{
      'Delhi': Offset(w * 0.43, h * 0.24),
      'Rajasthan': Offset(w * 0.28, h * 0.32),
      'Gujarat': Offset(w * 0.19, h * 0.44),
      'Maharashtra': Offset(w * 0.33, h * 0.56),
      'UP': Offset(w * 0.55, h * 0.32),
      'Tamil Nadu': Offset(w * 0.45, h * 0.84),
    };

    final links = <List<String>>[
      ['Gujarat', 'Rajasthan'],
      ['Rajasthan', 'Delhi'],
      ['Delhi', 'UP'],
      ['Gujarat', 'Maharashtra'],
      ['Maharashtra', 'Tamil Nadu'],
    ];

    final linePaint = Paint()
      ..color = const Color(0xFFE1306C)
      ..strokeWidth = 2.2;
    final count = (links.length * progress).ceil();
    for (int i = 0; i < count && i < links.length; i++) {
      canvas.drawLine(pts[links[i][0]]!, pts[links[i][1]]!, linePaint);
    }

    pts.forEach((name, pos) {
      canvas.drawCircle(pos, 5, Paint()..color = const Color(0xFF0095F6));
      final tp = TextPainter(
        text: TextSpan(
          text: name,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(pos.dx - tp.width / 2, pos.dy + 6));
    });
  }

  @override
  bool shouldRepaint(covariant LightIndiaMapPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class AuthEntryScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const AuthEntryScreen({super.key, required this.onToggleTheme});

  @override
  State<AuthEntryScreen> createState() => _AuthEntryScreenState();
}

class _AuthEntryScreenState extends State<AuthEntryScreen> {
  bool isSignUp = true;
  bool makePrivate = false;
  final uCtrl = TextEditingController();
  final nCtrl = TextEditingController();
  final cCtrl = TextEditingController();
  final pCtrl = TextEditingController();

  final List<Color> _palette = [
    const Color(0xFFE1306C),
    const Color(0xFF3949AB),
    const Color(0xFF00897B),
    const Color(0xFFE65100),
    const Color(0xFF6A1B9A),
  ];

  void _enter(KUser user) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => KhushiMainBoard(
          activeUser: user.username,
          onToggleTheme: widget.onToggleTheme,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Container(
            width: 360,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: KhushiLiveStore.isDarkMode
                  ? const Color(0xFF121212)
                  : Colors.white,
              border: Border.all(color: Colors.grey.shade400),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Khushi',
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  isSignUp
                      ? 'अपनी नई ID बनाएं — लॉगिन होते ही Reels चलेंगी 🎬'
                      : 'लॉगिन करें और Reels देखें 🎬',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 18),
                TextField(
                  controller: uCtrl,
                  decoration: const InputDecoration(
                    hintText: 'Username (नया यूज़रनेम)',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
                if (isSignUp) ...[
                  const SizedBox(height: 10),
                  TextField(
                    controller: nCtrl,
                    decoration: const InputDecoration(
                      hintText: 'Full Name (आपका नाम)',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: cCtrl,
                    decoration: const InputDecoration(
                      hintText: 'City & State (शहर व राज्य)',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      '🔒 Private Account रखें',
                      style: TextStyle(fontSize: 13),
                    ),
                    value: makePrivate,
                    onChanged: (v) => setState(() => makePrivate = v),
                  ),
                ],
                const SizedBox(height: 10),
                TextField(
                  controller: pCtrl,
                  obscureText: true,
                  decoration: const InputDecoration(
                    hintText: 'Password',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 42,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0095F6),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      final uname = uCtrl.text.trim().toLowerCase().replaceAll(
                        ' ',
                        '_',
                      );
                      final pass = pCtrl.text.trim();
                      if (uname.isEmpty || pass.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('यूज़रनेम और पासवर्ड ज़रूरी है!'),
                          ),
                        );
                        return;
                      }
                      if (isSignUp) {
                        if (KhushiLiveStore.users.any(
                          (e) => e.username == uname,
                        )) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('यह यूज़रनेम पहले से बना है!'),
                            ),
                          );
                          return;
                        }
                        final nu = KUser(
                          username: uname,
                          fullName: nCtrl.text.trim().isEmpty
                              ? uname
                              : nCtrl.text.trim(),
                          city: cCtrl.text.trim().isEmpty
                              ? 'India'
                              : cCtrl.text.trim(),
                          password: pass,
                          color:
                              _palette[KhushiLiveStore.users.length %
                                  _palette.length],
                          isPrivate: makePrivate,
                          followers: <String>[],
                          following: <String>[],
                          requests: <String>[],
                        );
                        KhushiLiveStore.users.add(nu);
                        _enter(nu);
                      } else {
                        final found = KhushiLiveStore.users
                            .where(
                              (e) => e.username == uname && e.password == pass,
                            )
                            .toList();
                        if (found.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('गलत यूज़रनेम या पासवर्ड!'),
                            ),
                          );
                          return;
                        }
                        _enter(found.first);
                      }
                    },
                    child: Text(
                      isSignUp ? 'Sign up & Play Reels' : 'Log in & Play Reels',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                if (KhushiLiveStore.users.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  const Text(
                    'इस डिवाइस पर बनी आपकी IDs:',
                    style: TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: KhushiLiveStore.users
                        .map(
                          (u) => ActionChip(
                            label: Text(
                              '${u.username}${u.isPrivate ? " 🔒" : ""}',
                              style: const TextStyle(fontSize: 11),
                            ),
                            onPressed: () => _enter(u),
                          ),
                        )
                        .toList(),
                  ),
                ],
                const Divider(height: 24),
                GestureDetector(
                  onTap: () => setState(() => isSignUp = !isSignUp),
                  child: Text(
                    isSignUp
                        ? 'पहले से ID बनी है? Log in करें'
                        : 'नई ID बनानी है? Sign up करें',
                    style: const TextStyle(
                      color: Color(0xFF0095F6),
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class KhushiMainBoard extends StatefulWidget {
  final String activeUser;
  final VoidCallback onToggleTheme;
  const KhushiMainBoard({
    super.key,
    required this.activeUser,
    required this.onToggleTheme,
  });

  @override
  State<KhushiMainBoard> createState() => _KhushiMainBoardState();
}

class _KhushiMainBoardState extends State<KhushiMainBoard>
    with SingleTickerProviderStateMixin {
  int sectionIndex = 1;
  bool isMuted = false;
  bool isPlaying = true;
  bool showMoreMenu = false;
  late AnimationController _reelProgressCtrl;

  @override
  void initState() {
    super.initState();
    _reelProgressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _reelProgressCtrl.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      isPlaying = !isPlaying;
      if (isPlaying) {
        _reelProgressCtrl.repeat();
      } else {
        _reelProgressCtrl.stop();
      }
    });
  }

  void _toggleFollow(String targetName) {
    if (targetName == widget.activeUser) return;
    final me = KhushiLiveStore.getUser(widget.activeUser);
    final target = KhushiLiveStore.getUser(targetName);
    setState(() {
      if (me.following.contains(targetName)) {
        me.following.remove(targetName);
        target.followers.remove(widget.activeUser);
      } else if (target.requests.contains(widget.activeUser)) {
        target.requests.remove(widget.activeUser);
      } else if (target.isPrivate) {
        target.requests.add(widget.activeUser);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('@$targetName को फॉलो रिक्वेस्ट भेज दी गई 🔒'),
          ),
        );
      } else {
        me.following.add(targetName);
        target.followers.add(widget.activeUser);
      }
    });
  }

  void _openSettingsDialog(KUser me) {
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlg) => AlertDialog(
          title: const Text('Settings & Privacy'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SwitchListTile(
                title: const Text('🔒 Private Account'),
                subtitle: Text(
                  me.isPrivate
                      ? 'केवल अप्रूव किए गए फॉलोअर्स देख सकते हैं'
                      : 'आपका अकाउंट पब्लिक है',
                ),
                value: me.isPrivate,
                onChanged: (v) {
                  setDlg(() => me.isPrivate = v);
                  setState(() {});
                },
              ),
              if (me.requests.isNotEmpty)
                ListTile(
                  leading: const Icon(
                    Icons.person_add,
                    color: Color(0xFF0095F6),
                  ),
                  title: Text('Follow Requests (${me.requests.length})'),
                  subtitle: Text(me.requests.join(', ')),
                  trailing: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        for (final r in me.requests) {
                          me.followers.add(r);
                          KhushiLiveStore.getUser(r).following.add(me.username);
                        }
                        me.requests.clear();
                      });
                      Navigator.pop(ctx);
                    },
                    child: const Text('Confirm'),
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Done'),
            ),
          ],
        ),
      ),
    );
  }

  void _openCreateDialog(KUser me, {bool defaultReel = true}) {
    final capCtrl = TextEditingController();
    final customSongCtrl = TextEditingController();
    String postType = defaultReel ? 'REEL' : 'POST';
    String selectedSong = KhushiLiveStore.rajasthaniSongs.first;
    String selectedEffect = KhushiLiveStore.visualEffects.keys.first;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlg) {
          final effectColors = KhushiLiveStore.visualEffects[selectedEffect]!;
          return AlertDialog(
            title: const Text('Reel / Photo + Rajasthani Music & Effects'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 6,
                    children: [
                      ChoiceChip(
                        label: const Text('🎬 Reel'),
                        selected: postType == 'REEL',
                        onSelected: (_) => setDlg(() => postType = 'REEL'),
                      ),
                      ChoiceChip(
                        label: const Text('📸 Photo'),
                        selected: postType == 'POST',
                        onSelected: (_) => setDlg(() => postType = 'POST'),
                      ),
                      ChoiceChip(
                        label: const Text('🕉️ भक्ति'),
                        selected: postType == 'BHAKTI',
                        onSelected: (_) => setDlg(() => postType = 'BHAKTI'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Container(
                    height: 85,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: effectColors),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          postType == 'BHAKTI'
                              ? Icons.temple_hindu
                              : (postType == 'REEL'
                                    ? Icons.movie_filter
                                    : Icons.photo_camera),
                          color: Colors.white,
                          size: 30,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Effect: $selectedEffect',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          selectedSong,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '✨ इफ़ेक्ट चुनें (Effects):',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: KhushiLiveStore.visualEffects.keys
                        .map(
                          (eff) => ChoiceChip(
                            label: Text(
                              eff,
                              style: const TextStyle(fontSize: 10),
                            ),
                            selected: selectedEffect == eff,
                            selectedColor: Colors.pinkAccent.withValues(
                              alpha: 0.3,
                            ),
                            onSelected: (_) =>
                                setDlg(() => selectedEffect = eff),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '🎵 राजस्थानी गाना जोड़ें (Rajasthani Songs):',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    initialValue: selectedSong,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                    items: KhushiLiveStore.rajasthaniSongs
                        .map(
                          (s) => DropdownMenuItem<String>(
                            value: s,
                            child: Text(
                              s,
                              style: const TextStyle(fontSize: 12),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (val) {
                      if (val != null) setDlg(() => selectedSong = val);
                    },
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: customSongCtrl,
                    decoration: const InputDecoration(
                      hintText: 'या कोई और राजस्थानी गाना लिखें...',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: capCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      hintText: 'कैप्शन लिखें...',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0095F6),
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  final isBhakti = postType == 'BHAKTI';
                  final isReel = postType == 'REEL' || postType == 'BHAKTI';
                  final finalSong = customSongCtrl.text.trim().isNotEmpty
                      ? '🎶 ${customSongCtrl.text.trim()}'
                      : selectedSong;

                  setState(() {
                    KhushiLiveStore.posts.insert(
                      0,
                      KPost(
                        id: DateTime.now().toString(),
                        username: me.username,
                        location: me.city,
                        timeAgo: 'Just now',
                        audio: finalSong,
                        effectName: selectedEffect,
                        caption: capCtrl.text.trim().isEmpty
                            ? '$selectedEffect • $finalSong ✨'
                            : capCtrl.text.trim(),
                        isReel: isReel,
                        isBhakti: isBhakti,
                        gradientColors:
                            KhushiLiveStore.visualEffects[selectedEffect]!,
                        mediaIcon: isBhakti
                            ? Icons.temple_hindu
                            : (isReel
                                  ? Icons.play_circle_fill
                                  : Icons.photo_camera),
                        likes: <String>[me.username],
                        savedBy: <String>[],
                      ),
                    );
                    sectionIndex = isReel ? 1 : 0;
                  });
                  Navigator.pop(ctx);
                },
                child: const Text('Share'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _openMessagesSheet() {
    final msgCtrl = TextEditingController();
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            height: 360,
            child: Column(
              children: [
                Row(
                  children: [
                    const Text(
                      'Messages',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.call_outlined),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.videocam_outlined),
                      onPressed: () {},
                    ),
                  ],
                ),
                const Divider(),
                Expanded(
                  child: KhushiLiveStore.chats.isEmpty
                      ? const Center(
                          child: Text(
                            'अभी कोई मैसेज नहीं है',
                            style: TextStyle(color: Colors.grey),
                          ),
                        )
                      : ListView(
                          children: KhushiLiveStore.chats
                              .map(
                                (c) => ListTile(
                                  dense: true,
                                  leading: const CircleAvatar(
                                    radius: 14,
                                    child: Icon(Icons.person, size: 15),
                                  ),
                                  title: Text(
                                    c['from']!,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                  subtitle: Text(
                                    c['msg']!,
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: msgCtrl,
                        decoration: const InputDecoration(
                          hintText: 'Message...',
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        if (msgCtrl.text.trim().isNotEmpty) {
                          setSheet(() {
                            KhushiLiveStore.chats.add({
                              'from': widget.activeUser,
                              'to': 'all',
                              'msg': msgCtrl.text.trim(),
                            });
                            msgCtrl.clear();
                          });
                        }
                      },
                      child: const Text(
                        'Send',
                        style: TextStyle(
                          color: Color(0xFF0095F6),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final me = KhushiLiveStore.getUser(widget.activeUser);
    final isWide = MediaQuery.of(context).size.width > 800;
    final cardBg = KhushiLiveStore.isDarkMode
        ? const Color(0xFF1C1C1E)
        : Colors.white;
    final otherUsers = KhushiLiveStore.users
        .where((u) => u.username != me.username)
        .toList();

    final visiblePosts = KhushiLiveStore.posts.where((p) {
      final author = KhushiLiveStore.getUser(p.username);
      return !author.isPrivate ||
          author.username == me.username ||
          me.following.contains(author.username);
    }).toList();

    final visibleReels = visiblePosts.where((p) => p.isReel).toList();

    return Scaffold(
      appBar: isWide
          ? null
          : AppBar(
              leading: IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () => setState(() => showMoreMenu = !showMoreMenu),
              ),
              title: const Text(
                'Khushi',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ),
              actions: [
                IconButton(
                  tooltip: 'Reels 🎬',
                  icon: Icon(
                    sectionIndex == 1
                        ? Icons.movie_creation
                        : Icons.movie_creation_outlined,
                    color: sectionIndex == 1 ? const Color(0xFFE1306C) : null,
                  ),
                  onPressed: () => setState(() => sectionIndex = 1),
                ),
                IconButton(
                  tooltip: 'Home Feed',
                  icon: Icon(
                    sectionIndex == 0 ? Icons.home_filled : Icons.home_outlined,
                  ),
                  onPressed: () => setState(() => sectionIndex = 0),
                ),
                IconButton(
                  icon: const Icon(Icons.add_box_outlined),
                  onPressed: () => _openCreateDialog(me),
                ),
                IconButton(
                  icon: const Icon(Icons.send_outlined),
                  onPressed: _openMessagesSheet,
                ),
              ],
            ),
      body: Stack(
        children: [
          Row(
            children: [
              if (isWide)
                Container(
                  width: 72,
                  decoration: BoxDecoration(
                    border: Border(
                      right: BorderSide(color: Colors.grey.shade300),
                    ),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      const Icon(Icons.camera_alt_outlined, size: 28),
                      const SizedBox(height: 24),
                      IconButton(
                        tooltip: 'Reels 🎬 (Auto-Play)',
                        icon: Icon(
                          sectionIndex == 1
                              ? Icons.movie_creation
                              : Icons.movie_creation_outlined,
                          size: 28,
                          color: sectionIndex == 1
                              ? const Color(0xFFE1306C)
                              : null,
                        ),
                        onPressed: () => setState(() {
                          sectionIndex = 1;
                          showMoreMenu = false;
                        }),
                      ),
                      const SizedBox(height: 10),
                      IconButton(
                        tooltip: 'Home Feed',
                        icon: Icon(
                          sectionIndex == 0
                              ? Icons.home_filled
                              : Icons.home_outlined,
                          size: 28,
                        ),
                        onPressed: () => setState(() {
                          sectionIndex = 0;
                          showMoreMenu = false;
                        }),
                      ),
                      const SizedBox(height: 10),
                      IconButton(
                        icon: const Icon(Icons.send_outlined, size: 25),
                        onPressed: _openMessagesSheet,
                      ),
                      const SizedBox(height: 10),
                      IconButton(
                        tooltip: 'Create + Music/Effects',
                        icon: const Icon(Icons.add_box_outlined, size: 27),
                        onPressed: () => _openCreateDialog(me),
                      ),
                      const SizedBox(height: 10),
                      CircleAvatar(
                        radius: 14,
                        backgroundColor: me.color,
                        child: Text(
                          me.username[0].toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.menu, size: 28),
                        onPressed: () =>
                            setState(() => showMoreMenu = !showMoreMenu),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),

              Expanded(
                flex: 3,
                child: sectionIndex == 1
                    ? _buildAutoPlayReels(me, visibleReels)
                    : _buildHomeFeed(me, visiblePosts),
              ),

              if (isWide)
                Container(
                  width: 320,
                  padding: const EdgeInsets.only(top: 24, right: 24, left: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: CircleAvatar(
                          radius: 22,
                          backgroundColor: me.color,
                          child: Text(
                            me.username[0].toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        title: Text(
                          me.username,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        subtitle: Text(
                          '${me.fullName} • ${me.city}${me.isPrivate ? " 🔒" : ""}',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                        ),
                        trailing: TextButton(
                          onPressed: () => Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AuthEntryScreen(
                                onToggleTheme: widget.onToggleTheme,
                              ),
                            ),
                          ),
                          child: const Text(
                            'Switch',
                            style: TextStyle(
                              color: Color(0xFF0095F6),
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'People on Khushi',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (otherUsers.isEmpty)
                        const Text(
                          'जब अन्य लोग Sign up करेंगे, तो वे यहाँ दिखेंगे।',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ...otherUsers.map((u) {
                        final isFollowing = me.following.contains(u.username);
                        final isReq = u.requests.contains(me.username);
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          leading: CircleAvatar(
                            radius: 18,
                            backgroundColor: u.color,
                            child: Text(
                              u.username[0].toUpperCase(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          title: Text(
                            '${u.username}${u.isPrivate ? " 🔒" : ""}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          subtitle: Text(
                            '${u.fullName} • ${u.city}',
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                            ),
                          ),
                          trailing: TextButton(
                            onPressed: () => _toggleFollow(u.username),
                            child: Text(
                              isFollowing
                                  ? 'Following'
                                  : (isReq ? 'Requested' : 'Follow'),
                              style: TextStyle(
                                color: (isFollowing || isReq)
                                    ? Colors.grey
                                    : const Color(0xFF0095F6),
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        );
                      }),
                      const SizedBox(height: 20),
                      const Text(
                        '© 2026 KHUSHI • MADE IN INDIA 🇮🇳',
                        style: TextStyle(fontSize: 10, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
            ],
          ),

          if (showMoreMenu)
            Positioned(
              left: isWide ? 80 : 12,
              bottom: isWide ? 20 : null,
              top: isWide ? null : 10,
              child: Material(
                elevation: 12,
                borderRadius: BorderRadius.circular(16),
                color: cardBg,
                child: Container(
                  width: 260,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _menuItem(
                        Icons.settings_outlined,
                        'Settings (Private/Public)',
                        () {
                          setState(() => showMoreMenu = false);
                          _openSettingsDialog(me);
                        },
                      ),
                      _menuItem(
                        Icons.music_note,
                        'Create Reel + Rajasthani Song',
                        () {
                          setState(() => showMoreMenu = false);
                          _openCreateDialog(me, defaultReel: true);
                        },
                      ),
                      _menuItem(Icons.home_outlined, 'Home Feed', () {
                        setState(() {
                          showMoreMenu = false;
                          sectionIndex = 0;
                        });
                      }),
                      _menuItem(
                        KhushiLiveStore.isDarkMode
                            ? Icons.dark_mode
                            : Icons.wb_sunny_outlined,
                        'Switch appearance',
                        () {
                          setState(() => showMoreMenu = false);
                          widget.onToggleTheme();
                        },
                      ),
                      const Divider(height: 8),
                      _menuItem(
                        Icons.switch_account_outlined,
                        'Switch accounts / New ID',
                        () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AuthEntryScreen(
                                onToggleTheme: widget.onToggleTheme,
                              ),
                            ),
                          );
                        },
                      ),
                      _menuItem(Icons.logout, 'Log out', () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => AuthEntryScreen(
                              onToggleTheme: widget.onToggleTheme,
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),

          Positioned(
            bottom: 16,
            right: 20,
            child: GestureDetector(
              onTap: _openMessagesSheet,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.send_outlined, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Messages',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAutoPlayReels(KUser me, List<KPost> userReels) {
    final displayReels = userReels.isNotEmpty
        ? userReels
        : [
            KPost(
              id: 'welcome_reel',
              username: me.username,
              location: me.city,
              timeAgo: 'Live',
              audio: '🎶 घूमर रमवा ने आप पधारो (Rajasthani Folk)',
              effectName: '👑 Royal Gold',
              caption:
                  'Welcome @${me.username}! राजस्थानी गानों और इफ़ेक्ट्स के साथ अपनी नई Reel बनाने के लिए + दबाएं 🎬✨',
              isReel: true,
              gradientColors: const [Color(0xFFFF8F00), Color(0xFF4A148C)],
              mediaIcon: Icons.play_circle_filled,
              likes: <String>[me.username],
              savedBy: <String>[],
            ),
          ];

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: PageView.builder(
          scrollDirection: Axis.vertical,
          itemCount: displayReels.length,
          itemBuilder: (_, i) {
            final r = displayReels[i];
            final isLiked = r.likes.contains(me.username);
            return GestureDetector(
              onTap: _togglePlayPause,
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: r.gradientColors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: AnimatedBuilder(
                        animation: _reelProgressCtrl,
                        builder: (_, __) {
                          final scale = isPlaying
                              ? 1.0 +
                                    (0.08 *
                                        (_reelProgressCtrl.value > 0.5
                                            ? 1 - _reelProgressCtrl.value
                                            : _reelProgressCtrl.value))
                              : 1.0;
                          return Transform.scale(
                            scale: scale,
                            child: Icon(
                              isPlaying
                                  ? r.mediaIcon
                                  : Icons.pause_circle_filled,
                              size: 130,
                              color: Colors.white.withValues(alpha: 0.92),
                            ),
                          );
                        },
                      ),
                    ),
                    Positioned(
                      top: 16,
                      left: 16,
                      right: 16,
                      child: Row(
                        children: [
                          Text(
                            r.isBhakti ? '🕉️ भक्ति Reels' : '🎬 Reels',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black45,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              r.effectName,
                              style: const TextStyle(
                                color: Colors.amberAccent,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            icon: Icon(
                              isMuted ? Icons.volume_off : Icons.volume_up,
                              color: Colors.white,
                            ),
                            onPressed: () => setState(() => isMuted = !isMuted),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      right: 12,
                      bottom: 34,
                      child: Column(
                        children: [
                          IconButton(
                            icon: Icon(
                              isLiked ? Icons.favorite : Icons.favorite_border,
                              color: isLiked ? Colors.red : Colors.white,
                              size: 32,
                            ),
                            onPressed: () => setState(() {
                              isLiked
                                  ? r.likes.remove(me.username)
                                  : r.likes.add(me.username);
                            }),
                          ),
                          Text(
                            '${r.likes.length}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 14),
                          IconButton(
                            tooltip: 'Music & Effect के साथ Reel बनाएं',
                            icon: const Icon(
                              Icons.music_video,
                              color: Colors.amberAccent,
                              size: 30,
                            ),
                            onPressed: () =>
                                _openCreateDialog(me, defaultReel: true),
                          ),
                          const Text(
                            'Music+FX',
                            style: TextStyle(color: Colors.white, fontSize: 10),
                          ),
                          const SizedBox(height: 14),
                          IconButton(
                            icon: const Icon(
                              Icons.send_outlined,
                              color: Colors.white,
                              size: 28,
                            ),
                            onPressed: _openMessagesSheet,
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      left: 16,
                      right: 75,
                      bottom: 30,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '@${r.username} • 📍 ${r.location}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            r.caption,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black45,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.music_note,
                                  color: Colors.amberAccent,
                                  size: 14,
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    r.audio,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      left: 12,
                      right: 12,
                      bottom: 10,
                      child: AnimatedBuilder(
                        animation: _reelProgressCtrl,
                        builder: (_, __) => LinearProgressIndicator(
                          value: _reelProgressCtrl.value,
                          backgroundColor: Colors.white24,
                          color: Colors.white,
                          minHeight: 2.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHomeFeed(KUser me, List<KPost> visiblePosts) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 12),
          children: [
            SizedBox(
              height: 98,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: KhushiLiveStore.users.length,
                itemBuilder: (_, i) {
                  final u = KhushiLiveStore.users[i];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(2.5),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFFF58529),
                                Color(0xFFDD2A7B),
                                Color(0xFF8134AF),
                              ],
                            ),
                          ),
                          child: CircleAvatar(
                            radius: 27,
                            backgroundColor: u.color,
                            child: Text(
                              u.username[0].toUpperCase(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        SizedBox(
                          width: 66,
                          child: Text(
                            u.username,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 11),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            if (visiblePosts.isEmpty)
              Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  children: [
                    const Icon(
                      Icons.music_video_outlined,
                      size: 54,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'राजस्थानी गाने व इफ़ेक्ट्स के साथ अपनी पहली पोस्ट बनाएं',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 14),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0095F6),
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.add),
                      label: const Text('Photo / Reel + Music अपलोड करें'),
                      onPressed: () =>
                          _openCreateDialog(me, defaultReel: false),
                    ),
                  ],
                ),
              ),
            ...visiblePosts.map((post) {
              final author = KhushiLiveStore.getUser(post.username);
              final isLiked = post.likes.contains(me.username);
              return Container(
                margin: const EdgeInsets.only(bottom: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 380,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: post.gradientColors),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Stack(
                        children: [
                          Center(
                            child: Icon(
                              post.mediaIcon,
                              size: 110,
                              color: Colors.white,
                            ),
                          ),
                          Positioned(
                            top: 12,
                            left: 12,
                            right: 12,
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 15,
                                  backgroundColor: author.color,
                                  child: Text(
                                    author.username[0].toUpperCase(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${post.username} • ${post.timeAgo}',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                      Text(
                                        '${post.effectName} • ${post.audio}',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(
                            isLiked ? Icons.favorite : Icons.favorite_border,
                            color: isLiked ? Colors.red : null,
                          ),
                          onPressed: () => setState(() {
                            isLiked
                                ? post.likes.remove(me.username)
                                : post.likes.add(me.username);
                          }),
                        ),
                        Text(
                          '${post.likes.length} likes',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '${post.username} ${post.caption}',
                      style: const TextStyle(fontSize: 13),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      dense: true,
      leading: Icon(icon, size: 20),
      title: Text(
        title,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      ),
      onTap: onTap,
    );
  }
}
