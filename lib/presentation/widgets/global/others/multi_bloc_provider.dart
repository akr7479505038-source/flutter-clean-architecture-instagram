import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:instagram/core/utility/constant.dart';
import 'package:instagram/core/utility/injector.dart';
import 'package:instagram/presentation/cubit/StoryCubit/story_cubit.dart';
import 'package:instagram/presentation/cubit/callingRooms/bloc/calling_status_bloc.dart';
import 'package:instagram/presentation/cubit/callingRooms/calling_rooms_cubit.dart';
import 'package:instagram/presentation/cubit/firebaseAuthCubit/firebase_auth_cubit.dart';
import 'package:instagram/presentation/cubit/firestoreUserInfoCubit/add_new_user_cubit.dart';
import 'package:instagram/presentation/cubit/firestoreUserInfoCubit/message/bloc/message_bloc.dart';
import 'package:instagram/presentation/cubit/firestoreUserInfoCubit/message/cubit/group_chat/message_for_group_chat_cubit.dart';
import 'package:instagram/presentation/cubit/firestoreUserInfoCubit/message/cubit/message_cubit.dart';
import 'package:instagram/presentation/cubit/firestoreUserInfoCubit/searchAboutUser/search_about_user_bloc.dart';
import 'package:instagram/presentation/cubit/firestoreUserInfoCubit/user_info_cubit.dart';
import 'package:instagram/presentation/cubit/firestoreUserInfoCubit/users_info_cubit.dart';
import 'package:instagram/presentation/cubit/firestoreUserInfoCubit/users_info_reel_time/users_info_reel_time_bloc.dart';
import 'package:instagram/presentation/cubit/follow/follow_cubit.dart';
import 'package:instagram/presentation/cubit/notification/notification_cubit.dart';
import 'package:instagram/presentation/cubit/postInfoCubit/commentsInfo/cubit/comment_likes/comment_likes_cubit.dart';
import 'package:instagram/presentation/cubit/postInfoCubit/commentsInfo/cubit/comments_info_cubit.dart';
import 'package:instagram/presentation/cubit/postInfoCubit/commentsInfo/cubit/repliesInfo/replyLikes/reply_likes_cubit.dart';
import 'package:instagram/presentation/cubit/postInfoCubit/commentsInfo/cubit/repliesInfo/reply_info_cubit.dart';
import 'package:instagram/presentation/cubit/postInfoCubit/postLikes/post_likes_cubit.dart';
import 'package:instagram/presentation/cubit/postInfoCubit/post_cubit.dart';
import 'package:instagram/presentation/cubit/postInfoCubit/specific_users_posts_cubit.dart';

class MultiBlocs extends StatelessWidget {
  final Widget materialApp;

  const MultiBlocs(this.materialApp, {super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => injector<FirebaseAuthCubit>()),
        BlocProvider(create: (_) => injector<UserInfoCubit>()),
        BlocProvider(create: (_) => injector<FireStoreAddNewUserCubit>()),
        BlocProvider(create: (_) => injector<PostCubit>()..getAllPostInfo()),
        BlocProvider(create: (_) => injector<FollowCubit>()),
        BlocProvider(create: (_) => injector<UsersInfoCubit>()),
        BlocProvider(create: (_) => injector<SpecificUsersPostsCubit>()),
        BlocProvider(create: (_) => injector<PostLikesCubit>()),
        BlocProvider(create: (_) => injector<CommentsInfoCubit>()),
        BlocProvider(create: (_) => injector<CommentLikesCubit>()),
        BlocProvider(create: (_) => injector<ReplyLikesCubit>()),
        BlocProvider(create: (_) => injector<ReplyInfoCubit>()),
        BlocProvider(create: (_) => injector<MessageCubit>()),
        BlocProvider(create: (_) => injector<MessageBloc>()),
        BlocProvider(create: (_) => injector<StoryCubit>()),
        BlocProvider(create: (_) => injector<SearchAboutUserBloc>()),
        BlocProvider(create: (_) => injector<NotificationCubit>()),
        BlocProvider(create: (_) => injector<CallingRoomsCubit>()),
        BlocProvider(create: (_) => injector<CallingStatusBloc>()),
        BlocProvider(create: (_) => injector<MessageForGroupChatCubit>()),
        BlocProvider(
          create: (_) {
            final bloc = injector<UsersInfoReelTimeBloc>();
            if (myPersonalId.isNotEmpty) bloc.add(LoadMyPersonalInfo());
            return bloc;
          },
        ),
      ],
      child: materialApp,
    );
  }
}
