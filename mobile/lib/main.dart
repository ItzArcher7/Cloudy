import 'package:flutter/material.dart';

void main() {
  runApp(const CloudyApp());
}

const bg = Color(0xFF090A0D);
const panel = Color(0xFF14161B);
const silver = Color(0xFFE5E7EB);
const muted = Color(0xFF858A96);

class CloudyApp extends StatelessWidget {
  const CloudyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cloudy',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: silver,
          surface: panel,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  String model = 'Cloudy Smart';
  final controller = TextEditingController();
  final messages = <String>[];

  void send() {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    setState(() {
      messages.add(value);
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: const Row(
          children: [
            Icon(Icons.cloud_outlined, color: silver, size: 27),
            SizedBox(width: 10),
            Text('Cloudy',
                style: TextStyle(
                    color: silver, fontWeight: FontWeight.w700,
                    letterSpacing: 1.2)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => setState(() => messages.clear()),
            icon: const Icon(Icons.add_comment_outlined),
            tooltip: 'New chat',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: IndexedStack(
        index: tab,
        children: [
          chatView(),
          modelsView(),
          historyView(),
          profileView(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: panel,
        indicatorColor: const Color(0xFF30343D),
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
          NavigationDestination(
              icon: Icon(Icons.auto_awesome_outlined), label: 'Models'),
          NavigationDestination(
              icon: Icon(Icons.history), label: 'History'),
          NavigationDestination(
              icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget chatView() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => setState(() => tab = 1),
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: panel,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white10),
              ),
              child: Row(
                children: [
                  const Icon(Icons.auto_awesome, color: silver, size: 19),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(model,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600)),
                  ),
                  const Icon(Icons.keyboard_arrow_down, color: muted),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: messages.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 82,
                        height: 82,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: panel,
                          border: Border.all(color: Colors.white12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withOpacity(.07),
                              blurRadius: 35,
                            )
                          ],
                        ),
                        child: const Icon(Icons.cloud_outlined,
                            size: 42, color: silver),
                      ),
                      const SizedBox(height: 24),
                      const Text('What can I help with?',
                          style: TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.w700)),
                      const SizedBox(height: 9),
                      const Text('Your ideas start here.',
                          style: TextStyle(color: muted)),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(18),
                  itemCount: messages.length,
                  itemBuilder: (context, index) => Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(15),
                      constraints: const BoxConstraints(maxWidth: 300),
                      decoration: BoxDecoration(
                        color: const Color(0xFF292D35),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(messages[index]),
                    ),
                  ),
                ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: BoxDecoration(
              color: panel,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white12),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.add, color: muted),
                ),
                Expanded(
                  child: TextField(
                    controller: controller,
                    minLines: 1,
                    maxLines: 5,
                    onSubmitted: (_) => send(),
                    decoration: const InputDecoration(
                      hintText: 'Message Cloudy...',
                      hintStyle: TextStyle(color: muted),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: send,
                  style: IconButton.styleFrom(
                    backgroundColor: silver,
                    foregroundColor: bg,
                  ),
                  icon: const Icon(Icons.arrow_upward),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget modelsView() {
    final models = [
      ['Cloudy Smart', 'Balanced everyday assistant', Icons.cloud_outlined],
      ['Cloudy Reason', 'Advanced reasoning model', Icons.psychology_outlined],
      ['Cloudy Fast', 'Quick responses', Icons.bolt_outlined],
    ];
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Explore models',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Choose your AI experience.',
            style: TextStyle(color: muted)),
        const SizedBox(height: 22),
        ...models.map((m) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                tileColor: panel,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                leading: Icon(m[2] as IconData, color: silver, size: 27),
                title: Text(m[0] as String),
                subtitle: Text(m[1] as String),
                trailing: Icon(
                  model == m[0] ? Icons.check_circle : Icons.chevron_right,
                  color: model == m[0] ? silver : muted,
                ),
                onTap: () => setState(() => model = m[0] as String),
              ),
            )),
        const SizedBox(height: 10),
        const Text(
          'Model availability and reasoning features will be connected to your account.',
          style: TextStyle(color: muted, height: 1.5),
        ),
      ],
    );
  }

  Widget historyView() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.history, size: 48, color: muted),
          SizedBox(height: 14),
          Text('Your conversations',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Your saved chats will appear here.',
              style: TextStyle(color: muted)),
        ],
      ),
    );
  }

  Widget profileView() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 20),
        const CircleAvatar(
          radius: 38,
          backgroundColor: panel,
          child: Icon(Icons.person_outline, size: 38, color: silver),
        ),
        const SizedBox(height: 16),
        const Center(
          child: Text('Cloudy Account',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 5),
        const Center(
          child: Text('Free plan', style: TextStyle(color: muted)),
        ),
        const SizedBox(height: 28),
        profileTile(Icons.workspace_premium_outlined, 'Upgrade to Pro'),
        profileTile(Icons.settings_outlined, 'Settings'),
        profileTile(Icons.language_outlined, 'Language'),
        profileTile(Icons.help_outline, 'Help & Support'),
      ],
    );
  }

  Widget profileTile(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        tileColor: panel,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15)),
        leading: Icon(icon, color: silver),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right, color: muted),
        onTap: () {},
      ),
    );
  }
}
