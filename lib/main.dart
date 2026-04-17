import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green, // ✅ changed to green
      ),
      home: HomeScreen(),
    );
  }
}

//////////////////// HOME ////////////////////

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  final screens = [
    TaskScreen(),
    ScheduleScreen(),
    NotesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // ✅ UPDATED HEADER
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.lightBlue, Colors.lightBlueAccent], // sky blue
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center, // center align
                children: [
                  Text(
                    "Gagan Sharma",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 22,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Roll No - 202401100200140",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black87),
                  ),
                ],
              ),
            ),
          ),

          Expanded(child: screens[_index]),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        selectedItemColor: Colors.green, // ✅ green
        onTap: (i) => setState(() => _index = i),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.task), label: "Tasks"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: "Schedule"),
          BottomNavigationBarItem(icon: Icon(Icons.note_alt), label: "Notes"),
        ],
      ),
    );
  }
}

//////////////////// TASK ////////////////////

class Task {
  String title;
  DateTime time;
  bool done;

  Task(this.title, this.time, {this.done = false});
}

class TaskScreen extends StatefulWidget {
  @override
  _TaskScreenState createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  List<Task> tasks = [];

  void addTask() async {
    String title = "";
    DateTime? date;
    TimeOfDay? time;

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Add Task"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(labelText: "Title"),
              onChanged: (val) => title = val,
            ),
            ElevatedButton(
              child: Text("Pick Date"),
              onPressed: () async {
                date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2100),
                );
              },
            ),
            ElevatedButton(
              child: Text("Pick Time"),
              onPressed: () async {
                time = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            child: Text("Add"),
            onPressed: () {
              if (title.isNotEmpty && date != null && time != null) {
                final dt = DateTime(
                  date!.year,
                  date!.month,
                  date!.day,
                  time!.hour,
                  time!.minute,
                );

                setState(() {
                  tasks.add(Task(title, dt));
                });
              }
              Navigator.pop(context);
            },
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green, // ✅ green
        onPressed: addTask,
        child: Icon(Icons.add),
      ),
      body: tasks.isEmpty
          ? Center(child: Text("No Tasks Yet 😴"))
          : ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: tasks.length,
              itemBuilder: (_, i) {
                final t = tasks[i];

                return Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  child: ListTile(
                    title: Text(
                      t.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        decoration:
                            t.done ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    subtitle: Text(t.time.toString()),
                    leading: Icon(
                      t.done ? Icons.check_circle : Icons.circle_outlined,
                      color: Colors.green, // ✅ green
                    ),
                    onTap: () {
                      setState(() => t.done = !t.done);
                    },
                    trailing: IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() => tasks.removeAt(i));
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}

//////////////////// SCHEDULE ////////////////////

class ScheduleScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Schedule"),
          backgroundColor: Colors.green, // ✅ green
          bottom: TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: "Today"),
              Tab(text: "Upcoming"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Center(child: Text("Today's Schedule 📅")),
            Center(child: Text("Upcoming Tasks ⏳")),
          ],
        ),
      ),
    );
  }
}

//////////////////// NOTES ////////////////////

class NotesScreen extends StatefulWidget {
  @override
  _NotesScreenState createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  List<String> notes = [];

  void addNote() {
    String note = "";

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Add Note"),
        content: TextField(
          onChanged: (val) => note = val,
          decoration: InputDecoration(hintText: "Write here..."),
        ),
        actions: [
          TextButton(
            child: Text("Save"),
            onPressed: () {
              if (note.isNotEmpty) {
                setState(() => notes.add(note));
              }
              Navigator.pop(context);
            },
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green, // ✅ green
        onPressed: addNote,
        child: Icon(Icons.add),
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(10),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: notes.length,
        itemBuilder: (_, i) => Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.lightGreen, Colors.greenAccent], // ✅ light green
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Text(
            notes[i],
            style: TextStyle(color: Colors.black),
          ),
        ),
      ),
    );
  }
}