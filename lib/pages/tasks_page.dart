import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:notes/pages/add_tasks_page.dart';
import 'package:notes/pages/notes_page.dart';
import 'package:notes/providers/tasks_provider.dart';
import 'package:notes/providers/theme_provider.dart';
import 'package:provider/provider.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final tasksProvider = Provider.of<TasksProvider>(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          'Tasks',
          style: TextStyle(fontSize: 40),
        ),
        actions: [
          IconButton(
            onPressed: () {
              themeProvider.toggleTheme();
            },
            icon: Icon(
                themeProvider.isDarkMode ? Icons.wb_sunny : Icons.nights_stay),
          ),
          IconButton(
            onPressed: () {
              SystemNavigator.pop();
            },
            icon: Icon(Icons.exit_to_app),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newTask = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddTasksPage(),
            ),
          );
          if (newTask != null) {
            tasksProvider.addTask({...newTask, 'isChecked': false});
          }
        },
        child: Icon(
          Icons.add,
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        height: 92,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: [
                IconButton(
                  icon: Icon(
                    Icons.notes,
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (context) => NotesScreen()));
                  },
                ),
                Text(
                  'Notes',
                ),
              ],
            ),
            Column(
              children: [
                IconButton(
                  icon: Icon(
                    Icons.task,
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (context) => TasksScreen()));
                  },
                ),
                Text('Tasks'),
              ],
            ),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: tasksProvider.tasks.length,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: tasksProvider.tasks[index]['isChecked']
                  ? Colors.green
                  : Colors.red,
            ),
            margin: EdgeInsets.all(10),
            child: ListTile(
              leading: Checkbox(
                value: tasksProvider.tasks[index]['isChecked'],
                onChanged: (value) {
                  tasksProvider.toggleTask(index, value!);
                },
              ),
              title: Text(
                tasksProvider.tasks[index]['text'],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                ),
              ),
              subtitle: Text(
                tasksProvider.tasks[index]['date'],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              trailing: ElevatedButton(
                  onPressed: () => tasksProvider.deleteTask(index),
                  child: Text('Delete')),
            ),
          );
        },
      ),
    );
  }
}
