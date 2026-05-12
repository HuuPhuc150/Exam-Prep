import 'package:dacs3_1/common/entities/lesson.dart';
import 'package:dacs3_1/screens/details/repo/course_detail_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../common/entities/course.dart';
import '../repo/buy_course_repo.dart';
part 'buy_course_controller.g.dart';

@riverpod
Future<String?> buyCourseController(
    BuyCourseControllerRef ref, {required int index}) async {
  CourseRequestEntity courseRequestEntity = CourseRequestEntity();
  courseRequestEntity.id = index;
  final response = await BuyCourseRepo.buyCourse(params: courseRequestEntity);
  if(response.code==200){
    return response.data;
  }else{
    print('request failed ${response.code}');
  }

  return null;
}