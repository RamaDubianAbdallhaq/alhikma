import 'package:flutter/material.dart';

class EditableWordsText extends StatefulWidget {
  final String text;
  final bool enabled;
  final Function(String newText) onTextChanged;

  const EditableWordsText({
    Key? key,
    required this.text,
    required this.enabled,
    required this.onTextChanged,
  }) : super(key: key);

  @override
  _EditableWordsTextState createState() => _EditableWordsTextState();
}

class _EditableWordsTextState extends State<EditableWordsText> {
  late List<String> words;

  @override
  void initState() {
    super.initState();
    words = widget.text.split(' ');
  }

  @override
  void didUpdateWidget(covariant EditableWordsText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text) {
      words = widget.text.split(' ');
    }
  }

  void _editWord(int index) async {
    if (!widget.enabled) return;

    final editedWord = await showDialog<String>(
      context: context,
      builder: (context) {
        String tempWord = words[index];
        return AlertDialog(
          content: TextField(
            autofocus: true,
            controller: TextEditingController(text: tempWord),
            onChanged: (val) => tempWord = val,
            decoration: const InputDecoration(border: OutlineInputBorder()),
          ),
          actions: [
            // TextButton(
            //   onPressed: () => Navigator.pop(context, null),
            //   child: const Text('إلغاء'),
            // ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, tempWord.trim()),
              child: const Text('حفظ'),
            ),
          ],
        );
      },
    );

    if (editedWord != null &&
        editedWord.isNotEmpty &&
        editedWord != words[index]) {
      setState(() {
        words[index] = editedWord;
      });

      // إعادة بناء النص الكامل وإرساله لـ ViewModel
      widget.onTextChanged(words.join(' '));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 4,
      runSpacing: 4,
      children: List.generate(words.length, (index) {
        final word = words[index];
        return InkWell(
          onTap: () => _editWord(index),
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          child: Tooltip(
            message: 'اضغط لتعديل الكلمة',
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(8),
            ),
            textStyle: const TextStyle(color: Colors.white),
            child: Text(word, style: const TextStyle(fontSize: 16)),
          ),
        );

        //  GestureDetector(
        //   onTap: () => _editWord(index),
        //   child: Tooltip(
        //     message: "اضغط للتعديل",
        //     child: Container(
        //       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        //       decoration: BoxDecoration(
        //         color: widget.enabled ? Colors.orange.shade100 : Colors.grey.shade300,
        //         borderRadius: BorderRadius.circular(4),
        //       ),
        //       child: Text(word),
        //     ),
        //   ),
        // );
      }),
    );
  }
}





// class _EditableWordsTextState extends State<EditableWordsText> {
//   late List<String> words;
//   final List<GlobalKey> wordKeys = [];
//   OverlayEntry? _overlayEntry;
//   final TextEditingController _controller = TextEditingController();
//   int? editingIndex;

//   @override
//   void initState() {
//     super.initState();
//     words = widget.text.split(' ');
//     wordKeys.addAll(List.generate(words.length, (_) => GlobalKey()));
//   }

//   @override
//   void didUpdateWidget(covariant EditableWordsText oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (oldWidget.text != widget.text) {
//       words = widget.text.split(' ');
//       wordKeys.clear();
//       wordKeys.addAll(List.generate(words.length, (_) => GlobalKey()));
//       _removeOverlay();
//       editingIndex = null;
//     }
//   }

//   void _removeOverlay() {
//     _overlayEntry?.remove();
//     _overlayEntry = null;
//     editingIndex = null;
//   }

//   void _showOverlay(int index) {
//     if (!widget.enabled) return;
//     _removeOverlay();

//     final key = wordKeys[index];
//     final renderBox = key.currentContext?.findRenderObject() as RenderBox?;
//     if (renderBox == null) return;

//     final size = renderBox.size;
//     final offset = renderBox.localToGlobal(Offset.zero);

//     _controller.text = words[index];
//     _controller.selection = TextSelection.fromPosition(
//       TextPosition(offset: _controller.text.length),
//     );

//     final overlay = Overlay.of(context);
//     if (overlay == null) return;

//     _overlayEntry = OverlayEntry(
//       builder: (context) {
//         return Positioned(
//           left: offset.dx,
//           top: offset.dy - 50, // فوق الكلمة بحوالي 50 بكسل (تعديل حسب الحاجة)
//           width: 150, // عرض الصندوق
//           child: Material(
//             elevation: 4,
//             borderRadius: BorderRadius.circular(8),
//             child: Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   TextField(
//                     controller: _controller,
//                     autofocus: true,
//                     decoration: const InputDecoration(
//                       contentPadding: EdgeInsets.symmetric(
//                         horizontal: 8,
//                         vertical: 4,
//                       ),
//                       border: OutlineInputBorder(),
//                       isDense: true,
//                     ),
//                     onSubmitted: (_) => _saveEditing(index),
//                   ),
//                   const SizedBox(height: 4),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       TextButton(
//                         onPressed: _removeOverlay,
//                         child: const Text('إلغاء'),
//                       ),
//                       ElevatedButton(
//                         onPressed: () => _saveEditing(index),
//                         child: const Text('حفظ'),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );

//     overlay.insert(_overlayEntry!);
//     editingIndex = index;
//   }

//   void _saveEditing(int index) {
//     final newWord = _controller.text.trim();
//     if (newWord.isNotEmpty && newWord != words[index]) {
//       setState(() {
//         words[index] = newWord;
//       });
//       widget.onTextChanged(words.join(' '));
//     }
//     _removeOverlay();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Wrap(
//       spacing: 4,
//       runSpacing: 4,
//       children: List.generate(words.length, (index) {
//         final word = words[index];
//         return GestureDetector(
//           key: wordKeys[index],
//           onTap: () => _showOverlay(index),
//           child: Tooltip(
//             message: 'اضغط لتعديل الكلمة',
//             decoration: BoxDecoration(
//               color: Colors.black87,
//               borderRadius: BorderRadius.circular(8),
//             ),
//             textStyle: const TextStyle(color: Colors.white),
//             child: Text(word, style: const TextStyle(fontSize: 16)),
//           ),
//         );
//       }),
//     );
//   }
// }
