import 'dart:io';
void main() async {
  List<String>tasks=[];

  while (true) {
    print("\n--To-Do App--");
    print("1.Add Task");
    print("2.Remove Task");
    print("3.View Tasks");
    print("4.Exit");
    print("Choose a Task:");
    String? choice = await stdin.readLineSync();

    switch (choice)
    {
      case '1':
        print("Enter task:");
        String? task= await stdin.readLineSync();
        if (task!= null && task.isNotEmpty)
        {
          tasks.add(task);
          print("Task added!");
        }
        else
        {
          print("Task cannot be empty.");
        }
        break;
      case '2':
        if (tasks.isEmpty)
        {
          print("No tasks to remove.");
        }
        else 
        {
          print("Current tasks:");
          for(int i=0; i<tasks.length; i++)
          {
            print("${i+1}. ${tasks[i]}");
          }
          print("Enter task number to remove:");
          String? indexStr = await stdin.readLineSync();
          try{
            int index= int.parse(indexStr!) -1;
            if (index >=0 && index< tasks.length)
            {
              tasks.removeAt(index);
              print("Task removed!");
            }
            else
            {
              print("Invalid task number.");
            }
          } catch (e){
            print("Please enter a valid number.");
          }
        }
        break;
      case '3':
        if (tasks.isEmpty)
        {
          print("No tasks yet.");
        }
        else
        {
          print("Your tasks:");
          for(int i=0; i<tasks.length; i++)
          {
            print("${i+1}.${tasks[i]}");
          }
        }
        break;

      case '4':
        print("Goodbye!");
        return;

      default:
        print("Invalid option. Try again.");
    }
  }
}