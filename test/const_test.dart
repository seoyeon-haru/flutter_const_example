import 'package:flutter_test/flutter_test.dart';

class A {
  final String name;
  const A(this.name);
}

void main() {
  test(
    "const test",
    () {
      A a1 = A('test');
      A a2 = A('test');

      /// identical 함수는 첫 번째 인자로 넘어온 객체와
      /// 두 번째 인자로 넘어온 객체가 메모리 상에서 동일한 객체인지
      /// 비교해주는 함수임
      print(identical(a1, a2));
      const A a3 = A('test');
      const A a4 = A('test');
      print(identical(a3, a4));
    },
  );
}
// const를 붙이지 않으면 다른 객체
// const를 붙이면 동일한 객체라고 결과를 알려줌
// 불변 객체를 상수 객체로 생성을 하게 되면 
// Dart 내부에서 캐싱을 해줘서 객체를 또 만들지 않고
// 재사용을 하게 됨