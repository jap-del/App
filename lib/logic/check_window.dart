/// 막차를 자동으로 확인하는 시간대: 저녁 5시부터 새벽 3시 전까지.
///
/// 확인할 때마다 길찾기(ODsay) 요금이 들어서, 막차와 상관없는 낮에는
/// 앱을 열어도 자동으로 확인하지 않고 버튼을 누를 때만 확인한다.
const autoCheckFromHour = 17;
const autoCheckUntilHour = 3;

bool isAutoCheckTime(DateTime now) =>
    now.hour >= autoCheckFromHour || now.hour < autoCheckUntilHour;
