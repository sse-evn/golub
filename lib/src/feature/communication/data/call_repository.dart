import 'package:golub/src/feature/communication/data/call_ws_service.dart';
import 'package:golub/src/feature/communication/data/webrtc_ws_service.dart';

abstract interface class ICallRepository {
  ICallWSService get callWSService;
  IWebRTCWSService get webrtcWSService;
}

class CallRepositoryImpl implements ICallRepository {
  const CallRepositoryImpl({
    required ICallWSService callWSService,
    required IWebRTCWSService webrtcWSService,
  }) : _callWSService = callWSService,
       _webrtcWSService = webrtcWSService;

  final ICallWSService _callWSService;
  final IWebRTCWSService _webrtcWSService;

  @override
  ICallWSService get callWSService => _callWSService;

  @override
  IWebRTCWSService get webrtcWSService => _webrtcWSService;
}
