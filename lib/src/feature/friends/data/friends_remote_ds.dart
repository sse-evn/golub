import 'package:golub/src/core/rest_client/rest_client.dart';

abstract interface class IFriendsRemoteDS {
}

class FriendsRemoteDSImpl implements IFriendsRemoteDS {
  const FriendsRemoteDSImpl({
    required this.restClient,
  });

  final IRestClient restClient;
}
