void main() {
  List<String>friends =[
    'Riza',
    'Raz',
    'Ananna',
    'Charlie',
    'Amanda',
    'David',
    'Amana'
  ];

  var namesStartingWithA = friends.where((name) => name.startsWith('A')).toList();

  print("Friends starting with 'A':");
  for (String name in namesStartingWithA)
  {
    print(name);
  }
}