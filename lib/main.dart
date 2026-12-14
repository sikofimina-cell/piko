import 'dart:math' as math;

import 'package:flutter/material.dart';

void main() {
  runApp(const PikoApp());
}

const Color kBg = Color(0xFF111111);
const Color kCard = Color(0xFF1C1C1C);
const Color kCard2 = Color(0xFF262626);
const Color kLine = Color(0xFF2A2A2A);
const Color kWhite = Color(0xFFFFFFFF);
const Color kBlack = Color(0xFF000000);
const Color kMuted = Color(0xFF8A8A8A);
const Color kIdle = Color(0xFF777777);
const Color kAvatar = Color(0xFF3B3527);

class PikoApp extends StatelessWidget {
  const PikoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PIKO',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: kBg,
        colorScheme: const ColorScheme.dark(
          primary: kWhite,
          onPrimary: kBlack,
          surface: kCard,
          onSurface: kWhite,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: kBg,
          foregroundColor: kWhite,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

// ---------- Shared widgets ----------

class Avatar extends StatelessWidget {
  const Avatar({
    super.key,
    required this.initials,
    this.size = 40,
    this.color = kCard2,
  });

  final String initials;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Text(
        initials,
        style: TextStyle(
          color: kWhite,
          fontWeight: FontWeight.w700,
          fontSize: size * 0.32,
        ),
      ),
    );
  }
}

class PhotoBox extends StatelessWidget {
  const PhotoBox({
    super.key,
    this.height,
    this.label = 'Photo',
    this.radius = 0,
  });

  final double? height;
  final String label;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: kCard2,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Text(
        label,
        style: const TextStyle(color: kMuted, fontSize: 13),
      ),
    );
  }
}

class PillButton extends StatelessWidget {
  const PillButton({
    super.key,
    required this.label,
    required this.onTap,
    this.filled = false,
    this.width,
    this.height = 38,
  });

  final String label;
  final VoidCallback onTap;
  final bool filled;
  final double? width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Material(
        color: filled ? kWhite : kCard,
        borderRadius: BorderRadius.circular(height / 2),
        child: InkWell(
          borderRadius: BorderRadius.circular(height / 2),
          onTap: onTap,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: filled ? kBlack : kWhite,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class PillChip extends StatelessWidget {
  const PillChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? kWhite : kCard,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap ?? () {},
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? kBlack : kWhite,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }
}

class SearchField extends StatelessWidget {
  const SearchField({super.key, required this.hint});

  final String hint;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: kMuted),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              style: const TextStyle(color: kWhite),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: const TextStyle(color: kMuted),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------- Main shell with bottom navigation ----------

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _onNav(int i) {
    if (i == 2) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const CreatePostScreen()),
      );
      return;
    }
    setState(() => _index = i);
  }

  Widget _page() {
    switch (_index) {
      case 1:
        return const ExploreScreen();
      case 3:
        return const NotificationsScreen();
      case 4:
        return const ProfileScreen();
      default:
        return HomePage(onSearch: () => _onNav(1));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(bottom: false, child: _page()),
      bottomNavigationBar: SafeArea(
        top: false,
        child: BottomNav(index: _index, onTap: _onNav),
      ),
    );
  }
}

class BottomNav extends StatelessWidget {
  const BottomNav({super.key, required this.index, required this.onTap});

  final int index;
  final ValueChanged<int> onTap;

  static const List<IconData> _icons = [
    Icons.home_outlined,
    Icons.play_circle_outline,
    Icons.add_circle_outline,
    Icons.notifications_none,
    Icons.person_outline,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        color: kBg,
        border: Border(top: BorderSide(color: kLine)),
      ),
      child: Row(
        children: List.generate(_icons.length, (i) {
          final bool selected = i == index;
          return Expanded(
            child: InkWell(
              onTap: () => onTap(i),
              child: Center(
                child: Icon(
                  _icons[i],
                  size: 28,
                  color: selected ? kWhite : kIdle,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ---------- Home ----------

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onSearch});

  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 16),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 8, 4),
          child: Row(
            children: [
              const Text(
                'PIKO',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 3,
                  color: kWhite,
                ),
              ),
              const Spacer(),
              IconButton(
                tooltip: 'Market',
                icon: const Icon(Icons.storefront_outlined),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const MarketScreen()),
                ),
              ),
              IconButton(
                tooltip: 'Search',
                icon: const Icon(Icons.search),
                onPressed: onSearch,
              ),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  IconButton(
                    tooltip: 'Messages',
                    icon: const Icon(Icons.chat_bubble_outline),
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const MessagesScreen(),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 4,
                    top: 4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: kWhite,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        '3',
                        style: TextStyle(
                          color: kBlack,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(
          height: 110,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: const [
              StoryItem(label: 'Your story', initials: 'YO', isYou: true),
              StoryItem(label: 'lina.h', initials: 'LH'),
              StoryItem(label: 'mara.e', initials: 'ME'),
              StoryItem(label: 'omar.k', initials: 'OK'),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
          child: Material(
            color: kCard,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const CreatePostScreen(),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    const Avatar(initials: 'YO', size: 36),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        "What's on your mind?",
                        style: TextStyle(color: kMuted, fontSize: 15),
                      ),
                    ),
                    const Icon(Icons.image_outlined, color: kMuted),
                  ],
                ),
              ),
            ),
          ),
        ),
        const PostCard(
          name: 'Lina Haddad',
          initials: 'LH',
          time: '2h ago',
          text: 'Golden hour on the Corniche. Sometimes the best shots happen when you stop planning.',
          likes: '1.2k',
          comments: '84',
        ),
        const PostCard(
          name: 'Mara Ellis',
          initials: 'ME',
          time: '5h ago',
          text: 'New illustration series is up. Tell me which one you like most.',
          likes: '532',
          comments: '41',
        ),
      ],
    );
  }
}

class StoryItem extends StatelessWidget {
  const StoryItem({
    super.key,
    required this.label,
    required this.initials,
    this.isYou = false,
  });

  final String label;
  final String initials;
  final bool isYou;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 74,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: isYou ? kLine : kWhite, width: 2),
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Avatar(initials: initials, size: 60),
                if (isYou)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        color: kWhite,
                        shape: BoxShape.circle,
                        border: Border.all(color: kBg, width: 2),
                      ),
                      child: const Icon(Icons.add, size: 14, color: kBlack),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.name,
    required this.initials,
    required this.time,
    required this.text,
    required this.likes,
    required this.comments,
  });

  final String name;
  final String initials;
  final String time;
  final String text;
  final String likes;
  final String comments;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 8, 10),
            child: Row(
              children: [
                Avatar(initials: initials, size: 40),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        time,
                        style: const TextStyle(color: kMuted, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, color: kMuted),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, height: 1.4),
            ),
          ),
          const SizedBox(height: 12),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 14),
            child: PhotoBox(height: 190, radius: 12),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
            child: Row(
              children: [
                const Icon(Icons.favorite_border, size: 22, color: kWhite),
                const SizedBox(width: 6),
                Text(likes),
                const SizedBox(width: 18),
                const Icon(Icons.chat_bubble_outline, size: 22, color: kWhite),
                const SizedBox(width: 6),
                Text(comments),
                const Spacer(),
                const Icon(Icons.share_outlined, size: 22, color: kWhite),
                const SizedBox(width: 6),
                const Text('Share'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------- Explore / Search ----------

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        const SearchField(hint: 'Search PIKO'),
        const SizedBox(height: 12),
        const Row(
          children: [
            PillChip(label: 'Accounts', selected: true),
            SizedBox(width: 8),
            PillChip(label: 'Tags'),
            SizedBox(width: 8),
            PillChip(label: 'Places'),
          ],
        ),
        const SizedBox(height: 22),
        const Text(
          'Suggested accounts',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        const _AccountRow(
          initials: 'LH',
          name: 'Lina Haddad',
          subtitle: 'Photographer · 12k followers',
          filled: true,
        ),
        const _AccountRow(
          initials: 'ME',
          name: 'Mara Ellis',
          subtitle: 'Illustrator · 8.4k followers',
          filled: false,
        ),
        const SizedBox(height: 10),
        const Text(
          'Trending now',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
          childAspectRatio: 1,
          children: List.generate(6, (i) => const PhotoBox(label: 'Photo')),
        ),
      ],
    );
  }
}

class _AccountRow extends StatelessWidget {
  const _AccountRow({
    required this.initials,
    required this.name,
    required this.subtitle,
    required this.filled,
  });

  final String initials;
  final String name;
  final String subtitle;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Avatar(initials: initials, size: 48),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(color: kMuted, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          PillButton(
            label: 'Follow',
            filled: filled,
            width: 96,
            height: 36,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

// ---------- Notifications ----------

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        const Text(
          'Notifications',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 14),
        const Row(
          children: [
            PillChip(label: 'All', selected: true),
            SizedBox(width: 8),
            PillChip(label: 'Mentions'),
            SizedBox(width: 8),
            PillChip(label: 'Follows'),
          ],
        ),
        const SizedBox(height: 10),
        NotifTile(
          initials: 'LH',
          name: 'Lina Haddad',
          action: 'liked your photo',
          time: '2m',
          trailing: const SizedBox(
            width: 44,
            height: 44,
            child: PhotoBox(label: '', radius: 8),
          ),
        ),
        NotifTile(
          initials: 'ME',
          name: 'Mara Ellis',
          action: 'commented: "Love the palette on this one!"',
          time: '18m',
        ),
        NotifTile(
          initials: 'OK',
          name: 'Omar Khalil',
          action: 'started following you',
          time: '1h',
          trailing: PillButton(
            label: 'Follow back',
            width: 104,
            height: 34,
            onTap: () {},
          ),
        ),
        NotifTile(
          initials: 'YO',
          name: 'Yasmine Ouali',
          action: 'mentioned you in a comment',
          time: '3h',
        ),
        NotifTile(
          initials: 'SR',
          name: 'Sami Rami',
          action: 'and 4 others liked your post',
          time: 'Yesterday',
        ),
      ],
    );
  }
}

class NotifTile extends StatelessWidget {
  const NotifTile({
    super.key,
    required this.initials,
    required this.name,
    required this.action,
    required this.time,
    this.trailing,
  });

  final String initials;
  final String name;
  final String action;
  final String time;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Avatar(initials: initials, size: 44),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    style: const TextStyle(
                      color: kWhite,
                      fontSize: 14,
                      height: 1.35,
                    ),
                    children: [
                      TextSpan(
                        text: name,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(text: ' $action'),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: const TextStyle(color: kMuted, fontSize: 12),
                ),
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: 10),
            trailing!,
          ],
        ],
      ),
    );
  }
}

// ---------- Messages ----------

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        children: const [
          SearchField(hint: 'Search messages'),
          SizedBox(height: 8),
          ConversationTile(
            initials: 'LH',
            name: 'Lina Haddad',
            message: 'Are we still on for Saturday?',
            time: '2m',
            unread: 2,
            online: true,
          ),
          ConversationTile(
            initials: 'ME',
            name: 'Mara Ellis',
            message: 'Sent you the sketches.',
            time: '1h',
            unread: 0,
            online: false,
          ),
          ConversationTile(
            initials: 'OK',
            name: 'Omar Khalil',
            message: 'The vase is perfect, thank you!',
            time: 'Yesterday',
            unread: 0,
            online: false,
          ),
        ],
      ),
    );
  }
}

class ConversationTile extends StatelessWidget {
  const ConversationTile({
    super.key,
    required this.initials,
    required this.name,
    required this.message,
    required this.time,
    required this.unread,
    required this.online,
  });

  final String initials;
  final String name;
  final String message;
  final String time;
  final int unread;
  final bool online;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Avatar(initials: initials, size: 52),
              if (online)
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: kWhite,
                      shape: BoxShape.circle,
                      border: Border.all(color: kBg, width: 2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  message,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: kMuted, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                time,
                style: const TextStyle(color: kMuted, fontSize: 12),
              ),
              if (unread > 0) ...[
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: kWhite,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$unread',
                    style: const TextStyle(
                      color: kBlack,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

// ---------- Profile ----------

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _tab = 0;
  static const List<String> _tabs = ['Posts', 'Photos', 'Videos'];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        SizedBox(
          height: 186,
          child: Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                height: 130,
                child: Container(
                  color: kCard,
                  alignment: Alignment.center,
                  child: const Text(
                    'Cover photo',
                    style: TextStyle(color: kMuted, fontSize: 13),
                  ),
                ),
              ),
              Positioned(
                right: 4,
                top: 4,
                child: IconButton(
                  tooltip: 'App icon',
                  icon: const Icon(Icons.settings_outlined, color: kWhite),
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const AppIconScreen(),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 16,
                top: 82,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: kBg,
                    shape: BoxShape.circle,
                  ),
                  child: const Avatar(
                    initials: 'YO',
                    size: 88,
                    color: kAvatar,
                  ),
                ),
              ),
              Positioned(
                right: 16,
                top: 138,
                child: PillButton(
                  label: 'Edit Profile',
                  width: 130,
                  height: 38,
                  onTap: () {},
                ),
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Yousef Oumi',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 2),
              Text(
                '@yousef.creates',
                style: TextStyle(color: kMuted, fontSize: 14),
              ),
              SizedBox(height: 10),
              Text(
                'Designer and night-sky photographer. Casablanca. Making slow things.',
                style: TextStyle(fontSize: 14, height: 1.4),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  _Stat(value: '128', label: 'Posts'),
                  _Stat(value: '4.2k', label: 'Followers'),
                  _Stat(value: '312', label: 'Following'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: List.generate(_tabs.length, (i) {
            final bool selected = i == _tab;
            return Expanded(
              child: InkWell(
                onTap: () => setState(() => _tab = i),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Text(
                        _tabs[i],
                        style: TextStyle(
                          color: selected ? kWhite : kMuted,
                          fontWeight:
                              selected ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                    ),
                    Container(
                      height: 2,
                      color: selected ? kWhite : Colors.transparent,
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
        const Divider(color: kLine, height: 1),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(4),
          crossAxisCount: 3,
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
          childAspectRatio: 1,
          children: List.generate(6, (i) => const PhotoBox(label: 'Photo')),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(color: kMuted, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

// ---------- Create post ----------

class CreatePostScreen extends StatelessWidget {
  const CreatePostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 80,
        leading: TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(
            'Cancel',
            style: TextStyle(color: kWhite, fontSize: 15),
          ),
        ),
        title: const Text(
          'New post',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: PillButton(
              label: 'Share',
              filled: true,
              width: 72,
              height: 36,
              onTap: () {},
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Avatar(initials: 'YO', size: 40),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  minLines: 3,
                  maxLines: null,
                  style: const TextStyle(color: kWhite, fontSize: 16),
                  decoration: const InputDecoration(
                    hintText: "What's on your mind?",
                    hintStyle: TextStyle(color: kMuted),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              Expanded(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: PhotoBox(label: 'Photo 1', radius: 14),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: PhotoBox(label: 'Photo 2', radius: 14),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: _AddTile(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: kCard,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Column(
              children: [
                _RowTile(label: 'Add location'),
                Divider(color: kLine, height: 1),
                _RowTile(label: 'Tag people'),
              ],
            ),
          ),
          const SizedBox(height: 20),
          PillButton(
            label: 'Publish post',
            filled: true,
            width: double.infinity,
            height: 52,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _AddTile extends StatelessWidget {
  const _AddTile();

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kLine),
      ),
      child: const Icon(Icons.add, color: kWhite, size: 30),
    );
  }
}

class _RowTile extends StatelessWidget {
  const _RowTile({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Text(label, style: const TextStyle(fontSize: 15)),
            const Spacer(),
            const Icon(Icons.chevron_right, color: kMuted),
          ],
        ),
      ),
    );
  }
}

// ---------- Market ----------

class Listing {
  const Listing({
    required this.title,
    required this.price,
    required this.seller,
  });

  final String title;
  final String price;
  final String seller;
}

const List<Listing> kListings = [
  Listing(
    title: 'Film camera, 35mm',
    price: 'MAD 1,250',
    seller: 'Lina H. · Casablanca',
  ),
  Listing(
    title: 'Linen jacket, size M',
    price: 'MAD 380',
    seller: 'Mara E. · Rabat',
  ),
  Listing(
    title: 'Ceramic vase set',
    price: 'MAD 640',
    seller: 'Omar K. · Marrakech',
  ),
  Listing(
    title: 'Wireless headphones',
    price: 'MAD 890',
    seller: 'Yasmine O. · Tangier',
  ),
];

class MarketScreen extends StatefulWidget {
  const MarketScreen({super.key});

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  int _cat = 0;
  static const List<String> _categories = [
    'All',
    'Electronics',
    'Fashion',
    'Art',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text(
                  'Market',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
                ),
                const Spacer(),
                PillButton(
                  label: 'Sell',
                  filled: true,
                  width: 72,
                  height: 36,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const SellScreen(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            const SearchField(hint: 'Search items'),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final e in _categories.asMap().entries) ...[
                    if (e.key > 0) const SizedBox(width: 8),
                    PillChip(
                      label: e.value,
                      selected: e.key == _cat,
                      onTap: () => setState(() => _cat = e.key),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.only(bottom: 8),
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.62,
                ),
                itemCount: kListings.length,
                itemBuilder: (context, i) => ListingCard(item: kListings[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ListingCard extends StatelessWidget {
  const ListingCard({super.key, required this.item});

  final Listing item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Expanded(child: PhotoBox(label: 'Photo', radius: 12)),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.price,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.seller,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: kMuted, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          PillButton(
            label: 'Buy now',
            filled: true,
            width: double.infinity,
            height: 38,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

// ---------- Sell / New listing ----------

class SellScreen extends StatefulWidget {
  const SellScreen({super.key});

  @override
  State<SellScreen> createState() => _SellScreenState();
}

class _SellScreenState extends State<SellScreen> {
  String _condition = 'New';
  bool _delivery = true;
  bool _pickup = false;
  static const List<String> _conditions = ['New', 'Like new', 'Used'];

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(color: kMuted, fontSize: 13),
      ),
    );
  }

  Widget _field({required Widget child}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(14),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 80,
        leading: TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(
            'Cancel',
            style: TextStyle(color: kWhite, fontSize: 15),
          ),
        ),
        title: const Text(
          'New listing',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Row(
            children: [
              Expanded(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: PhotoBox(label: 'Photo 1', radius: 14),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: AspectRatio(aspectRatio: 1, child: _AddTile()),
              ),
              SizedBox(width: 8),
              Expanded(
                child: AspectRatio(aspectRatio: 1, child: _AddTile()),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _label('Title'),
          _field(
            child: const TextField(
              style: TextStyle(color: kWhite),
              decoration: InputDecoration(
                hintText: 'What are you selling?',
                hintStyle: TextStyle(color: kMuted),
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _label('Price (MAD)'),
                    _field(
                      child: const TextField(
                        keyboardType: TextInputType.number,
                        style: TextStyle(color: kWhite),
                        decoration: InputDecoration(
                          hintText: '0',
                          hintStyle: TextStyle(color: kMuted),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _label('Condition'),
                    _field(
                      child: DropdownButton<String>(
                        value: _condition,
                        isExpanded: true,
                        underline: const SizedBox.shrink(),
                        dropdownColor: kCard,
                        iconEnabledColor: kWhite,
                        style: const TextStyle(color: kWhite, fontSize: 16),
                        items: [
                          for (final c in _conditions)
                            DropdownMenuItem<String>(
                              value: c,
                              child: Text(c),
                            ),
                        ],
                        onChanged: (v) {
                          if (v != null) {
                            setState(() => _condition = v);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _label('Description'),
          _field(
            child: const TextField(
              minLines: 4,
              maxLines: 4,
              style: TextStyle(color: kWhite),
              decoration: InputDecoration(
                hintText: "Size, details, what's included",
                hintStyle: TextStyle(color: kMuted),
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 18),
          Container(
            decoration: BoxDecoration(
              color: kCard,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Delivery in the app'),
                  value: _delivery,
                  onChanged: (v) => setState(() => _delivery = v),
                ),
                const Divider(
                  color: kLine,
                  height: 1,
                  indent: 16,
                  endIndent: 16,
                ),
                SwitchListTile(
                  title: const Text('Pickup available'),
                  value: _pickup,
                  onChanged: (v) => setState(() => _pickup = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          PillButton(
            label: 'Publish listing',
            filled: true,
            width: double.infinity,
            height: 52,
            onTap: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}

// ---------- Login ----------

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  void _enter(BuildContext context) {
    // Placeholder: replace with Firebase sign-in later.
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const MainShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 56),
              const Text(
                'PIKO',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 8,
                ),
              ),
              const SizedBox(height: 40),
              const Text(
                'Welcome to PIKO',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 10),
              const Text(
                'Sign in to see your feed, chat with friends, and start selling.',
                textAlign: TextAlign.center,
                style: TextStyle(color: kMuted, fontSize: 14, height: 1.4),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: Material(
                  color: kWhite,
                  borderRadius: BorderRadius.circular(14),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => _enter(context),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 22,
                          height: 22,
                          child: CustomPaint(painter: GoogleGPainter()),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Continue with Google',
                          style: TextStyle(
                            color: kBlack,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _DarkButton(
                icon: Icons.mail_outline,
                label: 'Continue with email',
                onTap: () => _enter(context),
              ),
              const SizedBox(height: 12),
              _DarkButton(
                icon: Icons.phone_iphone,
                label: 'Continue with phone number',
                onTap: () => _enter(context),
              ),
              const Spacer(),
              const Text(
                'By continuing, you agree to our Terms and Privacy Policy.',
                textAlign: TextAlign.center,
                style: TextStyle(color: kMuted, fontSize: 12),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _DarkButton extends StatelessWidget {
  const _DarkButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: Material(
        color: kCard,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: kWhite, size: 20),
              const SizedBox(width: 12),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Draws the multicolor Google "G" logo, keeping its original colors.
class GoogleGPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double s = size.width;
    final double stroke = s * 0.2;
    final Offset c = Offset(s / 2, s / 2);
    final Rect rect = Rect.fromCircle(center: c, radius: s / 2 - stroke / 2);

    double rad(double deg) => deg * math.pi / 180;

    Paint arcPaint(Color color) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;

    canvas.drawArc(rect, rad(-180), rad(140), false,
        arcPaint(const Color(0xFFEA4335)));
    canvas.drawArc(rect, rad(-40), rad(60), false,
        arcPaint(const Color(0xFF4285F4)));
    canvas.drawArc(rect, rad(20), rad(80), false,
        arcPaint(const Color(0xFF34A853)));
    canvas.drawArc(rect, rad(100), rad(80), false,
        arcPaint(const Color(0xFFFBBC05)));
    canvas.drawRect(
      Rect.fromLTRB(c.dx, c.dy - stroke / 2, s, c.dy + stroke / 2),
      Paint()..color = const Color(0xFF4285F4),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ---------- App icon picker ----------

class AppIconScreen extends StatefulWidget {
  const AppIconScreen({super.key});

  @override
  State<AppIconScreen> createState() => _AppIconScreenState();
}

class _AppIconScreenState extends State<AppIconScreen> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'App icon',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Choose the icon you want on your home screen. You can change it anytime.',
              style: TextStyle(color: kMuted, fontSize: 14, height: 1.4),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _IconOption(
                    label: _selected == 0 ? 'Cat · Selected' : 'Cat',
                    selected: _selected == 0,
                    onTap: () => setState(() => _selected = 0),
                    child: const Icon(Icons.pets, size: 72, color: kWhite),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _IconOption(
                    label: 'P with cat',
                    selected: _selected == 1,
                    onTap: () => setState(() => _selected = 1),
                    child: const Text(
                      'P',
                      style: TextStyle(
                        color: kWhite,
                        fontSize: 72,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            PillButton(
              label: 'Save',
              filled: true,
              width: double.infinity,
              height: 52,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('App icon saved')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _IconOption extends StatelessWidget {
  const _IconOption({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.child,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: kCard,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected ? kWhite : Colors.transparent,
              width: 2,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: kBlack,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: child,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: selected ? kWhite : kMuted,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
