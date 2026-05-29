import 'package:golub/src/feature/friends/data/friends_remote_ds.dart';

abstract interface class IFriendsRepository {
}

class FriendsRepositoryImpl implements IFriendsRepository {
  const FriendsRepositoryImpl({
    required IFriendsRemoteDS remoteDS,
  }) : _remoteDS = remoteDS;

  final IFriendsRemoteDS _remoteDS;
}