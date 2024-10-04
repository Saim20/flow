String monthName(int num) {
  switch (num) {
    case 1:
      return 'January';
    case 2:
      return 'February';
    case 3:
      return 'March';
    case 4:
      return 'April';
    case 5:
      return 'May';
    case 6:
      return 'June';
    case 7:
      return 'July';
    case 8:
      return 'August';
    case 9:
      return 'September';
    case 10:
      return 'October';
    case 11:
      return 'November';
    case 12:
      return 'December';
    default:
      return 'Invalid';
  }
}

int getLastMonthNumber(int currentMonth){
  if(currentMonth == 1){
    return 12;
  } else {
    return currentMonth - 1;
  }
}

// int numberOfDaysInMonth(int monthNumber, int year) {
//   switch (monthNumber) {
//     case 4:
//     case 6:
//     case 9:
//     case 11:
//       return 30;
//     case 2:
//       return isLeapYear(year) ? 29 : 28;
//     default:
//       return 31;
//   }
// }

// bool isLeapYear(int year) =>
//     (year % 4 == 0) && ((year % 100 != 0) || (year % 400 == 0));

String dateTimeToFormattedString(DateTime date) {
  // DateTime to YYYY-MM-DD
  return '${date.year}-${date.month<10?"0":""}${date.month}-${date.day<10?"0":""}${date.day}';
}

String dateTimeToMMMMYYYY(DateTime date) {
  // DateTime to MonthName YYYY
  return '${monthName(date.month)} ${date.year}';
}

String dateTimeToDDMMMMYYYY(DateTime date) {
  // DateTime to MonthName YYYY
  return '${date.day} ${monthName(date.month)}, ${date.year}';
}

String dateTimeToDDMMMMYYYYWithTimeInAmPm(DateTime date) {
  // DateTime to MonthName YYYY
  return '${date.day} ${monthName(date.month)}, ${date.year} ${date.hour%12}:${date.minute} ${date.hour>12?"PM":"AM"}';
}