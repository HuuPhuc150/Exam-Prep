import 'package:dacs3_1/common/entities/base.dart';

import '../../../common/entities/course.dart';
import '../../../common/services/http_util.dart';

class BuyCourseRepo {
  static Future<BaseResponseEntity> buyCourse(
      {CourseRequestEntity? params}) async {
    var response = await HttpUtil().post("api/checkout",
        queryParameters: params?.toJson()
    );
    return BaseResponseEntity.fromJson(response);
  }
}