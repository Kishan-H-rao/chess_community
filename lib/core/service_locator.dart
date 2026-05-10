// lib/core/service_locator.dart
// ignore_for_file: directives_ordering, cascade_invocations
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Auth - Login
import '../features/auth/login/data/datasources/login_remote_data_source.dart';
import '../features/auth/login/data/repositories/login_repository_impl.dart';
import '../features/auth/login/domain/repositories/login_repository.dart';
import '../features/auth/login/domain/usecases/login_usecase.dart';
import '../features/auth/login/domain/usecases/get_session_usecase.dart';
import '../features/auth/login/domain/usecases/logout_usecase.dart';
import '../features/auth/login/presentation/cubit/login_cubit.dart';

// Auth - SignUp
import '../features/auth/signup/data/datasources/signup_remote_data_source.dart';
import '../features/auth/signup/data/repositories/signup_repository_impl.dart';
import '../features/auth/signup/domain/repositories/signup_repository.dart';
import '../features/auth/signup/domain/usecases/signup_usecase.dart';
import '../features/auth/signup/presentation/cubit/signup_cubit.dart';

// Community
import '../features/community/data/datasources/community_remote_data_source.dart';
import '../features/community/data/repositories/community_repository_impl.dart';
import '../features/community/domain/repositories/community_repository.dart';
import '../features/community/domain/usecases/create_community_usecase.dart';
import '../features/community/domain/usecases/get_communities_usecase.dart';
import '../features/community/domain/usecases/join_community_usecase.dart';
import '../features/community/presentation/cubit/community_cubit.dart';

// Tournament
import '../features/tournament/data/datasources/tournament_remote_data_source.dart';
import '../features/tournament/data/repositories/tournament_repository_impl.dart';
import '../features/tournament/domain/repositories/tournament_repository.dart';
import '../features/tournament/domain/usecases/create_tournament_usecase.dart';
import '../features/tournament/domain/usecases/get_tournaments_usecase.dart';
import '../features/tournament/domain/usecases/team_usecases.dart';
import '../features/tournament/domain/usecases/participant_usecases.dart';
import '../features/tournament/presentation/cubit/tournament_cubit.dart';
import '../features/tournament/presentation/cubit/team_cubit.dart';
import '../features/tournament/presentation/cubit/participant_cubit.dart';

// Games
import '../features/games/data/datasources/game_remote_data_source.dart';
import '../features/games/data/repositories/game_repository_impl.dart';
import '../features/games/domain/repositories/game_repository.dart';
import '../features/games/domain/usecases/submit_game_result_usecase.dart';
import '../features/games/domain/usecases/get_games_by_tournament_usecase.dart';
import '../features/games/presentation/cubit/game_cubit.dart';

// Community Membership
import '../features/community/data/datasources/community_membership_remote_data_source.dart';
import '../features/community/data/repositories/community_membership_repository_impl.dart';
import '../features/community/domain/repositories/community_membership_repository.dart';
import '../features/community/domain/usecases/community_membership_usecases.dart';
import '../features/community/presentation/cubits/membership_request_cubit.dart';
import '../features/community/presentation/cubits/members_management_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Supabase Client (singleton)
  getIt.registerSingleton<SupabaseClient>(Supabase.instance.client);

  // ==================== LOGIN FEATURE ====================
  // Data Sources
  getIt.registerSingleton<ILoginRemoteDataSource>(
    LoginRemoteDataSourceImpl(supabaseClient: getIt<SupabaseClient>()),
  );

  // Repositories
  getIt.registerSingleton<ILoginRepository>(
    LoginRepositoryImpl(
      loginRemoteDataSource: getIt<ILoginRemoteDataSource>(),
    ),
  );

  // Use Cases
  getIt.registerSingleton<LoginUseCase>(
    LoginUseCase(repository: getIt<ILoginRepository>()),
  );
  getIt.registerSingleton<GetSessionUseCase>(
    GetSessionUseCase(repository: getIt<ILoginRepository>()),
  );
  getIt.registerSingleton<LogoutUseCase>(
    LogoutUseCase(repository: getIt<ILoginRepository>()),
  );

  // Cubits
  getIt.registerSingleton<LoginCubit>(
    LoginCubit(
      loginUseCase: getIt<LoginUseCase>(),
      getSessionUseCase: getIt<GetSessionUseCase>(),
      logoutUseCase: getIt<LogoutUseCase>(),
    ),
  );

  // ==================== SIGNUP FEATURE ====================
  // Data Sources
  getIt.registerSingleton<ISignUpRemoteDataSource>(
    SignUpRemoteDataSourceImpl(supabaseClient: getIt<SupabaseClient>()),
  );

  // Repositories
  getIt.registerSingleton<ISignUpRepository>(
    SignUpRepositoryImpl(
      signUpRemoteDataSource: getIt<ISignUpRemoteDataSource>(),
    ),
  );

  // Use Cases
  getIt.registerSingleton<SignUpUseCase>(
    SignUpUseCase(repository: getIt<ISignUpRepository>()),
  );

  // Cubits
  getIt.registerSingleton<SignUpCubit>(
    SignUpCubit(signUpUseCase: getIt<SignUpUseCase>()),
  );

  // ==================== COMMUNITY FEATURE ====================
  // Data Sources
  getIt.registerSingleton<ICommunityRemoteDataSource>(
    CommunityRemoteDataSourceImpl(supabaseClient: getIt<SupabaseClient>()),
  );

  // Repositories
  getIt.registerSingleton<ICommunityRepository>(
    CommunityRepositoryImpl(
      remoteDataSource: getIt<ICommunityRemoteDataSource>(),
    ),
  );

  // Use Cases
  getIt.registerSingleton<CreateCommunityUseCase>(
    CreateCommunityUseCase(repository: getIt<ICommunityRepository>()),
  );
  getIt.registerSingleton<GetCommunitiesUseCase>(
    GetCommunitiesUseCase(repository: getIt<ICommunityRepository>()),
  );
  getIt.registerSingleton<JoinCommunityUseCase>(
    JoinCommunityUseCase(repository: getIt<ICommunityRepository>()),
  );

  // Cubits
  getIt.registerFactory<CommunityCubit>(
    () => CommunityCubit(
      createCommunityUseCase: getIt<CreateCommunityUseCase>(),
      getCommunitiesUseCase: getIt<GetCommunitiesUseCase>(),
      joinCommunityUseCase: getIt<JoinCommunityUseCase>(),
    ),
  );

  // ==================== TOURNAMENT FEATURE ====================
  // Data Sources
  getIt.registerSingleton<ITournamentRemoteDataSource>(
    TournamentRemoteDataSourceImpl(supabaseClient: getIt<SupabaseClient>()),
  );

  // Repositories
  getIt.registerSingleton<ITournamentRepository>(
    TournamentRepositoryImpl(
      remoteDataSource: getIt<ITournamentRemoteDataSource>(),
    ),
  );

  // Use Cases
  getIt.registerSingleton<CreateTournamentUseCase>(
    CreateTournamentUseCase(repository: getIt<ITournamentRepository>()),
  );
  getIt.registerSingleton<GetTournamentsUseCase>(
    GetTournamentsUseCase(repository: getIt<ITournamentRepository>()),
  );

  // Cubits
  getIt.registerSingleton<TournamentCubit>(
    TournamentCubit(
      createTournamentUseCase: getIt<CreateTournamentUseCase>(),
      getTournamentsUseCase: getIt<GetTournamentsUseCase>(),
    ),
  );

  // ==================== GAMES FEATURE ====================
  // Data Sources
  getIt.registerSingleton<IGameRemoteDataSource>(
    GameRemoteDataSourceImpl(supabaseClient: getIt<SupabaseClient>()),
  );

  // Repositories
  getIt.registerSingleton<IGameRepository>(
    GameRepositoryImpl(remoteDataSource: getIt<IGameRemoteDataSource>()),
  );

  // Use Cases
  getIt.registerSingleton<SubmitGameResultUseCase>(
    SubmitGameResultUseCase(repository: getIt<IGameRepository>()),
  );
  getIt.registerSingleton<GetGamesByTournamentUseCase>(
    GetGamesByTournamentUseCase(repository: getIt<IGameRepository>()),
  );

  // Cubits
  getIt.registerSingleton<GameCubit>(
    GameCubit(
      submitGameResultUseCase: getIt<SubmitGameResultUseCase>(),
      getGamesByTournamentUseCase: getIt<GetGamesByTournamentUseCase>(),
    ),
  );

  // ==================== TEAM FEATURE ====================
  // Use Cases
  getIt.registerSingleton<CreateTeamUseCase>(
    CreateTeamUseCase(repository: getIt<ITournamentRepository>()),
  );
  getIt.registerSingleton<GetTeamsByTournamentUseCase>(
    GetTeamsByTournamentUseCase(repository: getIt<ITournamentRepository>()),
  );
  getIt.registerSingleton<GetTeamByIdUseCase>(
    GetTeamByIdUseCase(repository: getIt<ITournamentRepository>()),
  );

  // Cubits
  getIt.registerSingleton<TeamCubit>(
    TeamCubit(
      createTeamUseCase: getIt<CreateTeamUseCase>(),
      getTeamsByTournamentUseCase: getIt<GetTeamsByTournamentUseCase>(),
      getTeamByIdUseCase: getIt<GetTeamByIdUseCase>(),
    ),
  );

  // ==================== PARTICIPANT FEATURE ====================
  // Use Cases
  getIt.registerSingleton<AddParticipantUseCase>(
    AddParticipantUseCase(repository: getIt<ITournamentRepository>()),
  );
  getIt.registerSingleton<GetParticipantsByTeamUseCase>(
    GetParticipantsByTeamUseCase(repository: getIt<ITournamentRepository>()),
  );
  getIt.registerSingleton<GetParticipantsByTournamentUseCase>(
    GetParticipantsByTournamentUseCase(repository: getIt<ITournamentRepository>()),
  );

  // Cubits
  getIt.registerSingleton<ParticipantCubit>(
    ParticipantCubit(
      addParticipantUseCase: getIt<AddParticipantUseCase>(),
      getParticipantsByTeamUseCase: getIt<GetParticipantsByTeamUseCase>(),
      getParticipantsByTournamentUseCase: getIt<GetParticipantsByTournamentUseCase>(),
    ),
  );

  // ==================== COMMUNITY MEMBERSHIP FEATURE ====================
  // Data Sources
  getIt.registerSingleton<ICommunityMembershipRemoteDataSource>(
    CommunityMembershipRemoteDataSourceImpl(supabaseClient: getIt<SupabaseClient>()),
  );

  // Repositories
  getIt.registerSingleton<ICommunityMembershipRepository>(
    CommunityMembershipRepositoryImpl(
      remoteDataSource: getIt<ICommunityMembershipRemoteDataSource>(),
    ),
  );

  // Use Cases
  getIt.registerSingleton<RequestToJoinCommunityUseCase>(
    RequestToJoinCommunityUseCase(repository: getIt<ICommunityMembershipRepository>()),
  );
  getIt.registerSingleton<GetPendingRequestsUseCase>(
    GetPendingRequestsUseCase(repository: getIt<ICommunityMembershipRepository>()),
  );
  getIt.registerSingleton<GetApprovedMembersUseCase>(
    GetApprovedMembersUseCase(repository: getIt<ICommunityMembershipRepository>()),
  );
  getIt.registerSingleton<GetRejectedMembersUseCase>(
    GetRejectedMembersUseCase(repository: getIt<ICommunityMembershipRepository>()),
  );
  getIt.registerSingleton<GetUserMembershipStatusUseCase>(
    GetUserMembershipStatusUseCase(repository: getIt<ICommunityMembershipRepository>()),
  );
  getIt.registerSingleton<ApproveMemberUseCase>(
    ApproveMemberUseCase(repository: getIt<ICommunityMembershipRepository>()),
  );
  getIt.registerSingleton<RejectMemberUseCase>(
    RejectMemberUseCase(repository: getIt<ICommunityMembershipRepository>()),
  );
  getIt.registerSingleton<RemoveMemberUseCase>(
    RemoveMemberUseCase(repository: getIt<ICommunityMembershipRepository>()),
  );
  getIt.registerSingleton<ListenToPendingRequestsUseCase>(
    ListenToPendingRequestsUseCase(repository: getIt<ICommunityMembershipRepository>()),
  );
  getIt.registerSingleton<ListenToUserMembershipStatusUseCase>(
    ListenToUserMembershipStatusUseCase(repository: getIt<ICommunityMembershipRepository>()),
  );

  // Cubits
  getIt.registerSingleton<MembershipRequestCubit>(MembershipRequestCubit());
  getIt.registerSingleton<MembershipStatusCubit>(MembershipStatusCubit());
  getIt.registerSingleton<PendingRequestsCubit>(PendingRequestsCubit());
  getIt.registerSingleton<MemberActionsCubit>(MemberActionsCubit());
  getIt.registerSingleton<MembersListCubit>(MembersListCubit());
}
