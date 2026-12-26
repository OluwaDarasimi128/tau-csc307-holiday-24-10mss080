import 'package:flutter/material.dart';

import '../services/unit_converter.dart';

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen>
    with AutomaticKeepAliveClientMixin<ConverterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _valueController = TextEditingController();

  String _category = 'Temperature';
  String _from = '°C';
  String _to = '°F';
  double? _result;

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _valueController.dispose();
    super.dispose();
  }

  void _changeCategory(String category) {
    setState(() {
      _category = category;
      _from = UnitConverter.categories[category]!.first;
      _to = UnitConverter.categories[category]![1];
      _result = null;
    });
    _formKey.currentState?.reset();
  }

  void _swapUnits() {
    setState(() {
      final previousFrom = _from;
      _from = _to;
      _to = previousFrom;
      _result = null;
    });
  }

  void _convert() {
    if (!_formKey.currentState!.validate()) {
      setState(() => _result = null);
      return;
    }
    final value = double.parse(_valueController.text.trim());
    final result = UnitConverter.convert(_category, value, _from, _to);
    if (!result.isFinite) {
      setState(() => _result = null);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Result is too large. Try a smaller number.'),
        ),
      );
      return;
    }
    setState(() => _result = result);
    FocusScope.of(context).unfocus();
  }

  Widget _unitSelector(
    String label,
    String selected,
    ValueChanged<String> change,
  ) {
    return InputDecorator(
      decoration: InputDecoration(labelText: label),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selected,
          isExpanded: true,
          isDense: true,
          items: UnitConverter.categories[_category]!
              .map((unit) => DropdownMenuItem(value: unit, child: Text(unit)))
              .toList(),
          onChanged: (value) {
            if (value != null) change(value);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final colors = Theme.of(context).colorScheme;
    return ListView(
      key: const PageStorageKey('converter'),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Everyday conversions',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 4),
                const Text(
                  'Choose a category, enter a value, and select your units.',
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: UnitConverter.categories.keys.map((category) {
                    return ChoiceChip(
                      label: Text(category),
                      selected: _category == category,
                      onSelected: (_) => _changeCategory(category),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
                Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          TextFormField(
                            key: const Key('conversionValue'),
                            controller: _valueController,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                              signed: true,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Enter value',
                              hintText: 'e.g. 25',
                              prefixIcon: Icon(Icons.numbers),
                            ),
                            validator: (input) => UnitConverter.validationError(
                              _category,
                              _from,
                              input ?? '',
                            ),
                            onChanged: (_) => setState(() => _result = null),
                            onFieldSubmitted: (_) => _convert(),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: _unitSelector('From', _from, (unit) {
                                  setState(() {
                                    _from = unit;
                                    _result = null;
                                  });
                                }),
                              ),
                              IconButton(
                                tooltip: 'Swap units',
                                onPressed: _swapUnits,
                                icon: const Icon(Icons.swap_horiz_rounded),
                              ),
                              Expanded(
                                child: _unitSelector('To', _to, (unit) {
                                  setState(() {
                                    _to = unit;
                                    _result = null;
                                  });
                                }),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          FilledButton.icon(
                            key: const Key('convertButton'),
                            onPressed: _convert,
                            icon: const Icon(Icons.sync_alt_rounded),
                            label: const Text('Convert'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CONVERSION RESULT',
                        style: TextStyle(
                          fontSize: 12,
                          letterSpacing: 1.5,
                          color: colors.onPrimaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _result == null
                            ? '—'
                            : '${UnitConverter.format(_result!)} $_to',
                        key: const Key('conversionResult'),
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              color: colors.onPrimaryContainer,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _result == null
                            ? 'Your answer will appear here.'
                            : '${_valueController.text.trim()} $_from = ${UnitConverter.format(_result!)} $_to',
                        style: TextStyle(color: colors.onPrimaryContainer),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
