import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_posts.dart';
import 'posts_event.dart';
import 'posts_state.dart';

@injectable
class PostsBloc extends Bloc<PostsEvent, PostsState> {
  final GetPosts getPosts;

  PostsBloc(this.getPosts) : super(const PostsState.initial()) {
    on<FetchPostsRequested>((event, emit) async {
      emit(const PostsState.loading());
      final result = await getPosts(NoParams());
      result.fold(
        (failure) => emit(PostsState.error(failure.message)),
        (posts) => emit(PostsState.loaded(posts)),
      );
    });
  }
}
