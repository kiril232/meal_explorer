import 'package:material_ui/material_ui.dart';

class RandomMealButton extends StatelessWidget {
  const RandomMealButton({super.key});
  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.shuffle),
      tooltip: 'Рандом рецепт на денот',
      onPressed: () {
        Navigator.pushNamed(context, '/random');
      },
    );
  }
}
