Future<List<String>> fetchNames() async {
  await Future.delayed(const Duration(seconds: 2));
  return ['เมาส์', 'แล็ปท็อป', 'คีย์บอร์ด']; 
}

Future<String> safeFetch({required bool shouldFail}) async{
  try{
    if(shouldFail){
      throw Exception('เครือข่ายขัดข้อง');
    }
    final item = await fetchNames();
    return 'โหลดเสร็จ: ${item.length} รายการ';  
  }catch(e){
    return 'โหลดไม่สำเร็จ:$e';
  }
}

void main() async{
  print('เริ่มโหลด.....');
  final names = await fetchNames();
  print(names);
  print('โหลดเสร็จ');
  //try catch
  print(await safeFetch(shouldFail: false));
  print(await safeFetch(shouldFail: true));
}