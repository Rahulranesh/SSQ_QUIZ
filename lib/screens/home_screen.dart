import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/quiz_session.dart';
import '../services/network_service.dart';
import '../services/storage_service.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<QuizSession> _activeQuizSessions = [];

  @override
  void initState() {
    super.initState();
    _loadQuizSessions();
  }

  void _loadQuizSessions() {
    setState(() {
      _activeQuizSessions = StorageService.getActiveQuizSessions();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Offline Quiz App'),
        centerTitle: true,
      ),
      body: Consumer<NetworkService>(
        builder: (context, networkService, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Network Status Card
                _buildNetworkStatusCard(networkService),
                const SizedBox(height: 24),

                // Join Quiz Section
                const Text(
                  'Join Quiz',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),

                if (_activeQuizSessions.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        children: [
                          Icon(Icons.quiz_outlined, 
                              size: 64, color: Colors.grey[400]),
                          const SizedBox(height: 16),
                          Text(
                            'No quiz sessions available',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  ...(_activeQuizSessions.map((session) => 
                      _buildQuizSessionCard(session, networkService))),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildNetworkStatusCard(NetworkService networkService) {
    final isOnline = networkService.isOnline;
    final statusMessage = networkService.getNetworkStatusMessage();
    final activeConnections = networkService.getActiveConnections();

    return Card(
      elevation: 4,
      color: isOnline 
          ? const Color(0xFF3D1616) // Dark red background
          : const Color(0xFF163D27), // Dark green background
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isOnline ? Icons.wifi : Icons.wifi_off,
                  color: isOnline 
                      ? const Color(0xFFEF4444) 
                      : const Color(0xFF10B981),
                  size: 32,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isOnline ? 'Network Detected' : 'Offline Mode',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isOnline 
                              ? const Color(0xFFEF4444) 
                              : const Color(0xFF10B981),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        statusMessage,
                        style: TextStyle(
                          fontSize: 14,
                          color: isOnline 
                              ? const Color(0xFFFCA5A5) 
                              : const Color(0xFF6EE7B7),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (activeConnections.isNotEmpty) ...[
              const SizedBox(height: 12),
              const Divider(color: Color(0xFF404040)),
              const SizedBox(height: 8),
              const Text(
                'Active Connections:',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: activeConnections.map((connection) {
                  return Chip(
                    label: Text(
                      connection,
                      style: const TextStyle(color: Color(0xFFE5E5E5)),
                    ),
                    backgroundColor: const Color(0xFF7C2D2D),
                    avatar: const Icon(
                      Icons.signal_cellular_alt, 
                      size: 16,
                      color: Color(0xFFEF4444),
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildQuizSessionCard(QuizSession session, NetworkService networkService) {
    return FutureBuilder<bool>(
      future: StorageService.hasCompletedQuiz(session.id),
      builder: (context, snapshot) {
        final hasCompleted = snapshot.data ?? false;

        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        session.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    if (hasCompleted)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF10B981),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Completed',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  session.description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.quiz, size: 16, color: Color(0xFF9CA3AF)),
                    const SizedBox(width: 4),
                    Text(
                      '${session.questionIds.length} questions',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF9CA3AF),
                      ),
                    ),
                    if (session.timeLimit != null) ...[
                      const SizedBox(width: 16),
                      const Icon(Icons.timer, size: 16, color: Color(0xFF9CA3AF)),
                      const SizedBox(width: 4),
                      Text(
                        '${session.timeLimit! ~/ 60} minutes',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF9CA3AF),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: networkService.isOnline
                      ? null
                      : hasCompleted
                          ? null
                          : () => _startQuiz(session),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 45),
                    disabledBackgroundColor: Colors.grey[300],
                  ),
                  child: Text(
                    networkService.isOnline
                        ? 'Turn off internet to start'
                        : hasCompleted
                            ? 'Already Completed'
                            : 'Start Quiz',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _startQuiz(QuizSession session) async {
    // Final network check before starting
    final networkService = Provider.of<NetworkService>(context, listen: false);
    final isOnline = await networkService.checkConnectivity();

    if (isOnline) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(networkService.getNetworkStatusMessage()),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
      return;
    }

    // Show quiz instructions
    final shouldStart = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Quiz Instructions'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Please read carefully:', 
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _buildInstruction('✓', 'Select only ONE answer per question'),
            _buildInstruction('✓', 'You can navigate back to previous questions'),
            _buildInstruction('✓', 'You can change your answers before submission'),
            _buildInstruction('⚠', 'If internet turns ON during the quiz, '
                'the quiz will be automatically locked'),
            _buildInstruction('⚠', 'You cannot retake the quiz once completed'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Start Quiz'),
          ),
        ],
      ),
    );

    if (shouldStart == true && mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => QuizScreen(quizSession: session),
        ),
      );
    }
  }

  Widget _buildInstruction(String icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icon, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}
