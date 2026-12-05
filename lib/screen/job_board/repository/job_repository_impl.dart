import 'package:dio/dio.dart';
import 'job_repository.dart';
import '../model/job.dart';

class JobRepositoryImpl implements JobRepository {
  final Dio _dio;

  JobRepositoryImpl(this._dio);

  @override
  Future<List<Job>> getJobs() async {
    final response =
        await _dio.get("https://6169a28b09e030001712c4dc.mockapi.io/jobs");

    return response.data.map<Job>((item) {
      return Job.fromJson(item as Map<String, dynamic>);
    }).toList();
  }
}
