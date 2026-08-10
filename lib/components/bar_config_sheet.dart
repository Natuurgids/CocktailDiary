import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:cocktails/globals/cocktail_provider.dart';

@NowaGenerated()
class BarConfigSheet extends StatefulWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const BarConfigSheet({super.key});

  @override
  State<BarConfigSheet> createState() {
    return _BarConfigSheetState();
  }
}

@NowaGenerated()
class _BarConfigSheetState extends State<BarConfigSheet> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _barNameController;

  late final TextEditingController _barLocationHeaderController;

  late final TextEditingController _barAddressController;

  late final TextEditingController _barWebsiteUrlController;

  late final TextEditingController _barReviewUrlController;

  late final TextEditingController _barDirectionsUrlController;

  @override
  void initState() {
    super.initState();
    final provider = CocktailProvider.of(context, listen: false);
    _barNameController = TextEditingController(text: provider.barName);
    _barLocationHeaderController = TextEditingController(
      text: provider.barLocationHeader,
    );
    _barAddressController = TextEditingController(text: provider.barAddress);
    _barWebsiteUrlController = TextEditingController(
      text: provider.barWebsiteUrl,
    );
    _barReviewUrlController = TextEditingController(
      text: provider.barReviewUrl,
    );
    _barDirectionsUrlController = TextEditingController(
      text: provider.barDirectionsUrl,
    );
  }

  @override
  void dispose() {
    _barNameController.dispose();
    _barLocationHeaderController.dispose();
    _barAddressController.dispose();
    _barWebsiteUrlController.dispose();
    _barReviewUrlController.dispose();
    _barDirectionsUrlController.dispose();
    super.dispose();
  }

  void _resetToDefaults() {
    final provider = CocktailProvider.of(context, listen: false);
    provider.resetBarConfig();
    setState(() {
      _barNameController.text = provider.barName;
      _barLocationHeaderController.text = provider.barLocationHeader;
      _barAddressController.text = provider.barAddress;
      _barWebsiteUrlController.text = provider.barWebsiteUrl;
      _barReviewUrlController.text = provider.barReviewUrl;
      _barDirectionsUrlController.text = provider.barDirectionsUrl;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Configuration reset to default constants'),
        backgroundColor: Colors.orange,
      ),
    );
  }

  void _saveConfig() {
    if (_formKey.currentState!.validate()) {
      final provider = CocktailProvider.of(context, listen: false);
      provider.updateBarConfig(
        barName: _barNameController.text,
        barLocationHeader: _barLocationHeaderController.text,
        barAddress: _barAddressController.text,
        barWebsiteUrl: _barWebsiteUrlController.text,
        barReviewUrl: _barReviewUrlController.text,
        barDirectionsUrl: _barDirectionsUrlController.text,
      );
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Bar configuration saved successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      height: MediaQuery.of(context).size.height * 0.88,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.tune, color: theme.colorScheme.primary),
                      const SizedBox(width: 10),
                      Text(
                        'Bar Configuration',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text(
                    'Customize constants & bar details displayed throughout the app.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _barNameController,
                    decoration: InputDecoration(
                      labelText: 'Bar Name',
                      hintText: 'e.g. The 8 Rooftop',
                      prefixIcon: const Icon(Icons.store),
                      filled: true,
                      fillColor: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.3),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    validator: (val) {
                      if (val == null || val.trim().isEmpty) {
                        return 'Please enter a bar name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _barLocationHeaderController,
                    decoration: InputDecoration(
                      labelText: 'Location Header',
                      hintText: 'e.g. Bistrița, Romania',
                      prefixIcon: const Icon(Icons.location_city),
                      filled: true,
                      fillColor: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.3),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    validator: (val) {
                      if (val == null || val!.trim().isEmpty) {
                        return 'Please enter a location header';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _barAddressController,
                    decoration: InputDecoration(
                      labelText: 'Bar Address',
                      hintText: 'e.g. Near Bistrița, Romania',
                      prefixIcon: const Icon(Icons.place),
                      filled: true,
                      fillColor: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.3),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    validator: (val) {
                      if (val == null || val!.trim().isEmpty) {
                        return 'Please enter an address';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _barWebsiteUrlController,
                    decoration: InputDecoration(
                      labelText: 'Website Link',
                      hintText: 'https://the8rooftop.be/',
                      prefixIcon: const Icon(Icons.language),
                      filled: true,
                      fillColor: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.3),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    validator: (val) {
                      if (val == null || val!.trim().isEmpty) {
                        return 'Please enter a website URL';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _barReviewUrlController,
                    decoration: InputDecoration(
                      labelText: 'Review Link',
                      hintText: 'https://the8rooftop.be/',
                      prefixIcon: const Icon(Icons.rate_review),
                      filled: true,
                      fillColor: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.3),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    validator: (val) {
                      if (val == null || val!.trim().isEmpty) {
                        return 'Please enter a review URL';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _barDirectionsUrlController,
                    decoration: InputDecoration(
                      labelText: 'Directions / Maps Link',
                      hintText: 'https://www.google.com/maps/...',
                      prefixIcon: const Icon(Icons.directions),
                      filled: true,
                      fillColor: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.3),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    validator: (val) {
                      if (val == null || val!.trim().isEmpty) {
                        return 'Please enter a directions URL';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),
                  Align(
                    alignment: Alignment.center,
                    child: TextButton.icon(
                      onPressed: _resetToDefaults,
                      icon: const Icon(Icons.restart_alt, size: 18),
                      label: const Text('Reset to App Constants'),
                      style: TextButton.styleFrom(
                        foregroundColor: theme.colorScheme.error,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 10,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: theme.colorScheme.onPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 2,
                    ),
                    icon: const Icon(Icons.save),
                    label: const Text(
                      'Save Configuration',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onPressed: _saveConfig,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
