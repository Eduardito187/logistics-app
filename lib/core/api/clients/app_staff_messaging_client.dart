// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/app_messages_request_body.dart';
import '../models/post_app_messages_response.dart';

part 'app_staff_messaging_client.g.dart';

@RestApi()
abstract class AppStaffMessagingClient {
  factory AppStaffMessagingClient(Dio dio, {String? baseUrl}) =
      _AppStaffMessagingClient;

  /// Send an internal staff message (start or continue a thread)
  @POST('/app/messages')
  Future<PostAppMessagesResponse> sendStaffMessage({
    @Body() required AppMessagesRequestBody body,
  });

  /// My message threads (last message + unread per thread)
  @GET('/app/messages/threads')
  Future<void> listStaffMessageThreads({
    @Query('page') int? page,
    @Query('per_page') int? perPage,
  });

  /// Messages of a thread
  @GET('/app/messages/threads/{threadId}')
  Future<void> getStaffMessageThread({
    @Path('threadId') required String threadId,
  });

  /// Mark a thread as read
  @POST('/app/messages/threads/{threadId}/read')
  Future<void> readStaffMessageThread({
    @Path('threadId') required String threadId,
  });
}
