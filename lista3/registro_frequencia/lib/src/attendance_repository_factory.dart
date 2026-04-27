
import 'attendance_repository.dart';
import 'attendance_repository_api.dart';

AttendanceRepository createAttendanceRepository() {
  return AttendanceRepositoryApi();
}
