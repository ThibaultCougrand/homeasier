import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ShoppingListProductForm extends ConsumerStatefulWidget {
  const ShoppingListProductForm({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
    _ShoppingListProductFormState();
}

class _ShoppingListProductFormState extends ConsumerState<ShoppingListProductForm> {
  final _formKey = GlobalKey<FormState>();
  final _node = FocusScopeNode();
  final _nameController = TextEditingController();

  String get name => _nameController.text;

  Future<void> _submitForm(
    AsyncValue<void> state, BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      
    }
  }

  @override
  void dispose() {
    _node.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FocusScope(
      node: _node,
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            
          ],
        ),
      ),
    );
  }
}