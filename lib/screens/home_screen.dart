// file: lib/home_screen.dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:student_manager/screens/edit_student_screen.dart';
import 'package:student_manager/provider/student_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Students')),
      body: Consumer<StudentProvider>(
        builder: (context, provider, child) {
          return ListView.builder(
            itemCount: provider.students.length,
            itemBuilder: (context, index) {
              final student = provider.students[index];

              return Dismissible(
                key: Key(student.id.toString()),
                direction: DismissDirection.endToStart,
                onDismissed: (direction) {
                  if (student.id != null) {
                    provider.deleteStudent(student.id!);
                  }
                },
                background: Container(
                  color: Colors.red,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  alignment: Alignment.centerRight,
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text('Delete', style: TextStyle(color: Colors.white)),
                      SizedBox(width: 8),
                      Icon(Icons.delete, color: Colors.white),
                    ],
                  ),
                ),
                child: Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text('${student.firstName} ${student.lastName}'),
                    subtitle: Text(
                      'Age: ${student.age} - Major: ${student.major}',
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              EditStudentScreen(student: student),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => EditStudentScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
