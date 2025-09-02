import 'package:Bookly/core/ultis/Style.dart';
import 'package:flutter/material.dart';

class CustomerSearchTextFile extends StatefulWidget {
  final Function(String)? onSubmitted;

  const CustomerSearchTextFile({super.key, this.onSubmitted});

  @override
  State<CustomerSearchTextFile> createState() => _CustomerSearchTextFileState();
}

class _CustomerSearchTextFileState extends State<CustomerSearchTextFile> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      onSubmitted: widget.onSubmitted,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.grey),
            borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.grey),
            borderRadius: BorderRadius.circular(12)),
        hintText: "Search",
        hintStyle: Styles.textStyle18.copyWith(
          color: Colors.white24,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        suffixIcon: IconButton(
          onPressed: () {
            if (_controller.text.isNotEmpty && widget.onSubmitted != null) {
              widget.onSubmitted!(_controller.text);
            }
          },
          icon: const Opacity(
            opacity: .5,
            child: Icon(
              Icons.search,
            ),
          ),
        ),
      ),
    );
  }
}