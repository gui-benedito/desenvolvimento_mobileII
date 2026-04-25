
import 'attendance_repository.dart';

AttendanceRepository createAttendanceRepository() {
  return AttendanceRepository.sqlite();
}
