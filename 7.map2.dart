void main() {
  Map<String, String> contacts = {
    'Riza':'01934567890',
    'Raz':'01987654321',
    'Faiza':'017122334455',
    'Sami':'01766778899'
  };

  var keysWithLength4 = contacts.keys.where((key) => key.length == 4).toList();

  print("Keys with length 4:");
  for (String key in keysWithLength4)
  {
    print(key);
  }
}