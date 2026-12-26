import 'package:flutter/material.dart';

import '../models/course.dart';

class CgpaScreen extends StatefulWidget {
  const CgpaScreen({super.key});

  @override
  State<CgpaScreen> createState() => _CgpaScreenState();
}

class _CgpaScreenState extends State<CgpaScreen>
    with AutomaticKeepAliveClientMixin<CgpaScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _creditController = TextEditingController();
  final _courses = <Course>[];
  String _grade = 'A';

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _nameController.dispose();
    _creditController.dispose();
    super.dispose();
  }

  void _addCourse() {
    if (!_formKey.currentState!.validate()) return;
    final course = Course(
      name: _nameController.text.trim(),
      credits: int.parse(_creditController.text.trim()),
      grade: _grade,
    );
    _formKey.currentState?.reset();
    setState(() {
      _courses.add(course);
      _nameController.clear();
      _creditController.clear();
      _grade = 'A';
    });
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final colors = Theme.of(context).colorScheme;
    final gpa = GpaCalculator.calculate(_courses);
    return ListView(
      key: const PageStorageKey('cgpa'),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Your academic progress',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 4),
                const Text(
                  'Add your courses to calculate your grade point average.',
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
                        'GPA / CGPA',
                        style: TextStyle(
                          fontSize: 12,
                          letterSpacing: 1.5,
                          color: colors.onPrimaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        gpa == null
                            ? '— / 5.00'
                            : '${gpa.toStringAsFixed(2)} / 5.00',
                        key: const Key('cgpaResult'),
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              color: colors.onPrimaryContainer,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 18,
                        runSpacing: 6,
                        children: [
                          Text('${_courses.length} courses'),
                          Text('${GpaCalculator.credits(_courses)} credits'),
                          Text('${GpaCalculator.qualityPoints(_courses)} QP'),
                        ],
                      ),
                    ],
                  ),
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
                          Text(
                            'Add a course',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            key: const Key('courseName'),
                            controller: _nameController,
                            textCapitalization: TextCapitalization.characters,
                            decoration: const InputDecoration(
                              labelText: 'Course name / code',
                              hintText: 'e.g. CSC 307',
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Enter a course name.';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            key: const Key('courseCredits'),
                            controller: _creditController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Credit units',
                              hintText: 'e.g. 3',
                            ),
                            validator: (value) {
                              final credits = int.tryParse(value?.trim() ?? '');
                              if (credits == null || credits <= 0) {
                                return 'Enter a positive whole number.';
                              }
                              if (credits > 100) {
                                return 'Enter at most 100 credit units.';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 12),
                          InputDecorator(
                            decoration: const InputDecoration(
                              labelText: 'Letter grade',
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                key: const Key('courseGrade'),
                                value: _grade,
                                isDense: true,
                                isExpanded: true,
                                items: Course.gradePoints.entries
                                    .map(
                                      (entry) => DropdownMenuItem(
                                        value: entry.key,
                                        child: Text(
                                          '${entry.key}  (${entry.value} points)',
                                        ),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (value) {
                                  if (value != null) {
                                    setState(() => _grade = value);
                                  }
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          FilledButton.icon(
                            key: const Key('addCourse'),
                            onPressed: _addCourse,
                            icon: const Icon(Icons.add),
                            label: const Text('Add course'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Added courses',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                if (_courses.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Text(
                      'No courses added yet. Your GPA updates automatically when you add a course.',
                    ),
                  )
                else
                  for (var index = 0; index < _courses.length; index++)
                    Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(_courses[index].grade),
                        ),
                        title: Text(_courses[index].name),
                        subtitle: Text(
                          '${_courses[index].credits} credits • ${_courses[index].qualityPoints} QP',
                        ),
                        trailing: IconButton(
                          tooltip: 'Remove ${_courses[index].name}',
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () =>
                              setState(() => _courses.removeAt(index)),
                        ),
                      ),
                    ),
                const SizedBox(height: 12),
                Text(
                  'GPA = total quality points ÷ total credit units. '
                  'The app uses a configurable 5-point grading scale (A=5, F=0).',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
