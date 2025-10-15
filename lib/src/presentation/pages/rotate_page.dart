import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/rotate_bloc.dart';
import '../widgets/matrix_grid.dart';

class RotatePage extends StatefulWidget {
  const RotatePage({super.key});

  @override
  State<RotatePage> createState() => _RotatePageState();
}

class _RotatePageState extends State<RotatePage> with SingleTickerProviderStateMixin {
  final _controller = TextEditingController(text: '[ [1,2,3],[4,5,6],[7,8,9] ]');
  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
  }

  @override
  void dispose() {
    _controller.dispose();
    _animController.dispose();
    super.dispose();
  }

  void _rotate() {
    context.read<RotateBloc>().add(RotateRequested(_controller.text));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('Rotar matriz (90° antihorario)', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            TextField(
              controller: _controller,
              maxLines: 5,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white12,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                hintText: '[ [1,2], [3,4] ]',
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                ElevatedButton.icon(onPressed: _rotate, icon: const Icon(Icons.rotate_left), label: const Text('Rotar')),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: () => setState(() => _controller.text = '[ [1,2],[3,4] ]'), child: const Text('Ejemplo 2x2')),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: () => setState(() => _controller.text = '[ [1,2,3],[4,5,6],[7,8,9] ]'), child: const Text('Ejemplo 3x3')),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BlocConsumer<RotateBloc, RotateState>(
                listener: (context, state) {
                  if (state is RotateSuccess) {
                    _animController.forward(from: 0.0);
                  }
                },
                builder: (context, state) {
                  if (state is RotateInitial) {
                    return const Center(child: Text('Ingresa una matriz NxN en JSON y presiona Rotar'));
                  } else if (state is RotateLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is RotateError) {
                    return Center(child: Text(state.message, style: const TextStyle(color: Colors.red)));
                  } else if (state is RotateSuccess) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Original:', style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        Expanded(child: MatrixGrid(matrix: state.original)),
                        const SizedBox(height: 12),
                        const Text('Rotada (antihorario 90°):', style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        Expanded(
                          child: FadeTransition(
                            opacity: _animController.drive(CurveTween(curve: Curves.easeIn)),
                            child: MatrixGrid(matrix: state.rotated),
                          ),
                        ),
                      ],
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
