
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://xdunqolbjfyeinuhdgew.supabase.co',
    publishableKey: 'sb_publishable_lOsius-XRZUd1VDyShCXhQ_mXTUNR2z',
  );

  runApp(const AivoraApp());
}

class AivoraApp extends StatelessWidget {
  const AivoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AIVORA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF080B14),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B5CF6),
          brightness: Brightness.dark,
        ),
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
  final controller = TextEditingController();
  final messages = <String>[];
  bool loading = false;

  Future<void> sendMessage() async {
    final question = controller.text.trim();
    if (question.isEmpty || loading) return;

    controller.clear();

    setState(() {
      messages.add('Siz: $question');
      loading = true;
    });

    try {
      final response = await Supabase.instance.client.functions.invoke(
        'bright-processor',
        body: {'message': question},
      );

      final data = response.data;
      final answer = data is Map
          ? (data['reply'] ?? data['answer'] ?? data['message'] ?? data.toString()).toString()
          : data.toString();

      if (!mounted) return;

      setState(() {
        messages.add('AIVORA: $answer');
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        messages.add('AIVORA: Xatolik yuz berdi. Server ulanishini tekshiring.');
      });
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF101525),
        title: const Text(
          'AIVORA',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),
        actions: const [
          Icon(Icons.language),
          SizedBox(width: 20),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 25),
          const Icon(
            Icons.auto_awesome,
            size: 60,
            color: Color(0xFF9B7BFF),
          ),
          const SizedBox(height: 12),
          const Text(
            'Hello, I am AIVORA',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Your multilingual AI assistant',
            style: TextStyle(color: Colors.white60),
          ),
          const SizedBox(height: 15),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final isUser = messages[index].startsWith('Siz:');

                return Align(
                  alignment: isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 300),
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isUser
                          ? const Color(0xFF5141A5)
                          : const Color(0xFF171D2D),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(messages[index]),
                  ),
                );
              },
            ),
          ),
          if (loading)
            const Padding(
              padding: EdgeInsets.all(8),
              child: Text('AIVORA is thinking...'),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: 'Ask AIVORA anything...',
                      filled: true,
                      fillColor: const Color(0xFF171D2D),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onSubmitted: (_) => sendMessage(),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  onPressed: loading ? null : sendMessage,
                  icon: const Icon(Icons.send),
                  color: Colors.white,
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFF7655E8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
