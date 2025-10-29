void main() {
  Map<String, dynamic>person ={
    'name':'MR.X',
    'address': '123 Main St',
    'age':26,
    'country':'USA'
  };

  person['country']='ABCD';

  person.forEach((key, value)
  {
    print('$key: $value');
  });
}