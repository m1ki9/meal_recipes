import 'package:material_ui/material_ui.dart';

class Photo extends StatelessWidget {
  final String url;
  final BoxFit fit;
  const Photo(this.url, {super.key, this.fit = BoxFit.cover});
  @override
  Widget build(BuildContext context) => Image.network(
    url,
    fit: fit,
    errorBuilder: (_, error, stack) =>
        const Center(child: Icon(Icons.restaurant, size: 42)),
  );
}

class Result<T> extends StatelessWidget {
  final Future<T> future;
  final VoidCallback retry;
  final Widget Function(T) show;
  const Result({
    super.key,
    required this.future,
    required this.retry,
    required this.show,
  });
  @override
  Widget build(BuildContext context) => FutureBuilder<T>(
    future: future,
    builder: (_, s) {
      if (s.connectionState != ConnectionState.done) {
        return const Center(child: CircularProgressIndicator());
      }
      if (s.hasError) {
        return Center(
          child: FilledButton(
            onPressed: retry,
            child: const Text('Loading failed. Try again'),
          ),
        );
      }
      return show(s.requireData);
    },
  );
}
