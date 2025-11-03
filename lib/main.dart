import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Dialog Test'),
        ),
        body  : TestScreen(),
      ),
    );
  }
}

class TestScreen extends StatefulWidget {
  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
// 상태 변수
DateTime dateValue  = DateTime.now();
TimeOfDay timeValue = TimeOfDay.now();

  // [수정 1] _dialog 함수를 State 클래스 내부로 이동하여 context에 접근 가능하도록 함
  _dialog() {
    showDialog(
        context: context, // 이제 State의 context를 사용 가능
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Dialog Title'),
            content : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const TextField(
                  decoration: InputDecoration(
                      border: OutlineInputBorder()
                  ),
                ),
                Row(
                  children: [
                    Checkbox(value: true, onChanged: (value) {}),
                    const Text('수신 동의'),
                  ],
                ),
              ],
            ),
            actions: [
              // [수정 2] TextButton 위젯 생성자 문법에 맞게 수정
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();  // 다이얼로그 닫기
                },
                child: const Text('Ok'),
              )
            ],
          );

        }
    );

  }

 //---------------------------
  //
_bottomsheet(){
    showModalBottomSheet(
        context: context,
        backgroundColor: Color(0xffFFFF00),  // YELLOW
        builder: (context) {
          return  Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.add),
                title: Text('ADD'),
                onTap: () {
                  // add 기능 추가
                  print('Add Click');
                  Navigator.of(context).pop();  // 창 닫기

                },
              ), ListTile(
                leading: Icon(Icons.remove),
                title: Text('REMOVE'),
                onTap: () {
                  // remove 기능 추가
                  print('Remove Click');
                  Navigator.of(context).pop();  // 창 닫기

                },
              ),
            ],
          );
        },
    );
}
//------------------------------------------------------------------

  //----------------------------------------------------------------
  //  datePicker
  //  async : 비동기 함수를 호출한다, 내부코드의 await
  //  await : await showDatePicker() 를 비동기 방식으로 호출한다
  Future datePicker() async {
    DateTime? picked = await showDatePicker(
        context: context,
        initialDate: new DateTime.now(),
        firstDate:   new DateTime(2016),
        lastDate:    new DateTime(2030),
    );
    if(picked != null )
      setState(() => dateValue = picked);
  }

  //-----------------------------------------------------------------
  // timePicker
Future timePicker() async {
    TimeOfDay? selectedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
    );
    if( selectedTime != null)
      setState(() => timeValue = selectedTime );
}

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center, // 다이얼로그 버튼 중앙 정렬
        children: [
          ElevatedButton(onPressed: _dialog, child: Text('dialog')),
          ElevatedButton(onPressed: _bottomsheet, child: Text('bottomsheet')),
          ElevatedButton(onPressed: _modalBottomSheet, child: Text('modalbottomsheet')),


          ElevatedButton(onPressed: datePicker,
              child: Text('datepicker')),
          Text('date : ${DateFormat('yyyy-MM-dd').format(dateValue)}'),
          // DateFormat() 객체를 사용하려면
          // Dependency 추가 : pubspec.yaml
          //dependencies:
          //  flutter:
          //     sdk: flutter
          //   intl: ^0.17.0      # <- 추가 칸 띄우기 주의
          // 수정하고 저장
          // terminal 아이콘 클릭 -> 라이브러리 새로고침
          // PS> flutter pub get
          // import 'package:intl/intl.dart'; 필요

          ElevatedButton(onPressed: timePicker,
              child: Text('timepicker')),
          Text('time :${timeValue.hour}:${timeValue.minute}'),
        ],
      ),
    );
  }
}