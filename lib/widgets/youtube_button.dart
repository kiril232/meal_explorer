import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class YoutubeButton extends StatelessWidget {
  final String url;
  const YoutubeButton({super.key, required this.url});
  Future<void> _openVideo(BuildContext context) async {
    final opened = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Видеото не може да се отвори')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ElevatedButton.icon(
          onPressed: () => _openVideo(context),
          icon: const Icon(Icons.play_circle_fill),
          label: const Text('Погледни на YouTube'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(url, style: TextStyle(color: Colors.blue.shade700, fontSize: 13)),
      ],
    );
  }
}
