// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'call_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CallState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(int conversationId, int callerId, bool hasVideo)
        incomingRinging,
    required TResult Function(int conversationId, int calleeId, bool hasVideo)
        outgoingRinging,
    required TResult Function(
            int conversationId,
            int partnerId,
            MediaStream localStream,
            MediaStream? remoteStream,
            bool isAudioMuted,
            bool isVideoMuted,
            RTCVideoRenderer localRenderer,
            RTCVideoRenderer remoteRenderer)
        inCall,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(int conversationId, int callerId, bool hasVideo)?
        incomingRinging,
    TResult? Function(int conversationId, int calleeId, bool hasVideo)?
        outgoingRinging,
    TResult? Function(
            int conversationId,
            int partnerId,
            MediaStream localStream,
            MediaStream? remoteStream,
            bool isAudioMuted,
            bool isVideoMuted,
            RTCVideoRenderer localRenderer,
            RTCVideoRenderer remoteRenderer)?
        inCall,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(int conversationId, int callerId, bool hasVideo)?
        incomingRinging,
    TResult Function(int conversationId, int calleeId, bool hasVideo)?
        outgoingRinging,
    TResult Function(
            int conversationId,
            int partnerId,
            MediaStream localStream,
            MediaStream? remoteStream,
            bool isAudioMuted,
            bool isVideoMuted,
            RTCVideoRenderer localRenderer,
            RTCVideoRenderer remoteRenderer)?
        inCall,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_IncomingRinging value) incomingRinging,
    required TResult Function(_OutgoingRinging value) outgoingRinging,
    required TResult Function(_InCall value) inCall,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_IncomingRinging value)? incomingRinging,
    TResult? Function(_OutgoingRinging value)? outgoingRinging,
    TResult? Function(_InCall value)? inCall,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_IncomingRinging value)? incomingRinging,
    TResult Function(_OutgoingRinging value)? outgoingRinging,
    TResult Function(_InCall value)? inCall,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CallStateCopyWith<$Res> {
  factory $CallStateCopyWith(CallState value, $Res Function(CallState) then) =
      _$CallStateCopyWithImpl<$Res, CallState>;
}

/// @nodoc
class _$CallStateCopyWithImpl<$Res, $Val extends CallState>
    implements $CallStateCopyWith<$Res> {
  _$CallStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CallState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$IdleImplCopyWith<$Res> {
  factory _$$IdleImplCopyWith(
          _$IdleImpl value, $Res Function(_$IdleImpl) then) =
      __$$IdleImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$IdleImplCopyWithImpl<$Res>
    extends _$CallStateCopyWithImpl<$Res, _$IdleImpl>
    implements _$$IdleImplCopyWith<$Res> {
  __$$IdleImplCopyWithImpl(_$IdleImpl _value, $Res Function(_$IdleImpl) _then)
      : super(_value, _then);

  /// Create a copy of CallState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$IdleImpl implements _Idle {
  const _$IdleImpl();

  @override
  String toString() {
    return 'CallState.idle()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$IdleImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(int conversationId, int callerId, bool hasVideo)
        incomingRinging,
    required TResult Function(int conversationId, int calleeId, bool hasVideo)
        outgoingRinging,
    required TResult Function(
            int conversationId,
            int partnerId,
            MediaStream localStream,
            MediaStream? remoteStream,
            bool isAudioMuted,
            bool isVideoMuted,
            RTCVideoRenderer localRenderer,
            RTCVideoRenderer remoteRenderer)
        inCall,
  }) {
    return idle();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(int conversationId, int callerId, bool hasVideo)?
        incomingRinging,
    TResult? Function(int conversationId, int calleeId, bool hasVideo)?
        outgoingRinging,
    TResult? Function(
            int conversationId,
            int partnerId,
            MediaStream localStream,
            MediaStream? remoteStream,
            bool isAudioMuted,
            bool isVideoMuted,
            RTCVideoRenderer localRenderer,
            RTCVideoRenderer remoteRenderer)?
        inCall,
  }) {
    return idle?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(int conversationId, int callerId, bool hasVideo)?
        incomingRinging,
    TResult Function(int conversationId, int calleeId, bool hasVideo)?
        outgoingRinging,
    TResult Function(
            int conversationId,
            int partnerId,
            MediaStream localStream,
            MediaStream? remoteStream,
            bool isAudioMuted,
            bool isVideoMuted,
            RTCVideoRenderer localRenderer,
            RTCVideoRenderer remoteRenderer)?
        inCall,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_IncomingRinging value) incomingRinging,
    required TResult Function(_OutgoingRinging value) outgoingRinging,
    required TResult Function(_InCall value) inCall,
  }) {
    return idle(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_IncomingRinging value)? incomingRinging,
    TResult? Function(_OutgoingRinging value)? outgoingRinging,
    TResult? Function(_InCall value)? inCall,
  }) {
    return idle?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_IncomingRinging value)? incomingRinging,
    TResult Function(_OutgoingRinging value)? outgoingRinging,
    TResult Function(_InCall value)? inCall,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle(this);
    }
    return orElse();
  }
}

abstract class _Idle implements CallState {
  const factory _Idle() = _$IdleImpl;
}

/// @nodoc
abstract class _$$IncomingRingingImplCopyWith<$Res> {
  factory _$$IncomingRingingImplCopyWith(_$IncomingRingingImpl value,
          $Res Function(_$IncomingRingingImpl) then) =
      __$$IncomingRingingImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int conversationId, int callerId, bool hasVideo});
}

/// @nodoc
class __$$IncomingRingingImplCopyWithImpl<$Res>
    extends _$CallStateCopyWithImpl<$Res, _$IncomingRingingImpl>
    implements _$$IncomingRingingImplCopyWith<$Res> {
  __$$IncomingRingingImplCopyWithImpl(
      _$IncomingRingingImpl _value, $Res Function(_$IncomingRingingImpl) _then)
      : super(_value, _then);

  /// Create a copy of CallState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? conversationId = null,
    Object? callerId = null,
    Object? hasVideo = null,
  }) {
    return _then(_$IncomingRingingImpl(
      conversationId: null == conversationId
          ? _value.conversationId
          : conversationId // ignore: cast_nullable_to_non_nullable
              as int,
      callerId: null == callerId
          ? _value.callerId
          : callerId // ignore: cast_nullable_to_non_nullable
              as int,
      hasVideo: null == hasVideo
          ? _value.hasVideo
          : hasVideo // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$IncomingRingingImpl implements _IncomingRinging {
  const _$IncomingRingingImpl(
      {required this.conversationId,
      required this.callerId,
      required this.hasVideo});

  @override
  final int conversationId;
  @override
  final int callerId;
  @override
  final bool hasVideo;

  @override
  String toString() {
    return 'CallState.incomingRinging(conversationId: $conversationId, callerId: $callerId, hasVideo: $hasVideo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IncomingRingingImpl &&
            (identical(other.conversationId, conversationId) ||
                other.conversationId == conversationId) &&
            (identical(other.callerId, callerId) ||
                other.callerId == callerId) &&
            (identical(other.hasVideo, hasVideo) ||
                other.hasVideo == hasVideo));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, conversationId, callerId, hasVideo);

  /// Create a copy of CallState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IncomingRingingImplCopyWith<_$IncomingRingingImpl> get copyWith =>
      __$$IncomingRingingImplCopyWithImpl<_$IncomingRingingImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(int conversationId, int callerId, bool hasVideo)
        incomingRinging,
    required TResult Function(int conversationId, int calleeId, bool hasVideo)
        outgoingRinging,
    required TResult Function(
            int conversationId,
            int partnerId,
            MediaStream localStream,
            MediaStream? remoteStream,
            bool isAudioMuted,
            bool isVideoMuted,
            RTCVideoRenderer localRenderer,
            RTCVideoRenderer remoteRenderer)
        inCall,
  }) {
    return incomingRinging(conversationId, callerId, hasVideo);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(int conversationId, int callerId, bool hasVideo)?
        incomingRinging,
    TResult? Function(int conversationId, int calleeId, bool hasVideo)?
        outgoingRinging,
    TResult? Function(
            int conversationId,
            int partnerId,
            MediaStream localStream,
            MediaStream? remoteStream,
            bool isAudioMuted,
            bool isVideoMuted,
            RTCVideoRenderer localRenderer,
            RTCVideoRenderer remoteRenderer)?
        inCall,
  }) {
    return incomingRinging?.call(conversationId, callerId, hasVideo);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(int conversationId, int callerId, bool hasVideo)?
        incomingRinging,
    TResult Function(int conversationId, int calleeId, bool hasVideo)?
        outgoingRinging,
    TResult Function(
            int conversationId,
            int partnerId,
            MediaStream localStream,
            MediaStream? remoteStream,
            bool isAudioMuted,
            bool isVideoMuted,
            RTCVideoRenderer localRenderer,
            RTCVideoRenderer remoteRenderer)?
        inCall,
    required TResult orElse(),
  }) {
    if (incomingRinging != null) {
      return incomingRinging(conversationId, callerId, hasVideo);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_IncomingRinging value) incomingRinging,
    required TResult Function(_OutgoingRinging value) outgoingRinging,
    required TResult Function(_InCall value) inCall,
  }) {
    return incomingRinging(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_IncomingRinging value)? incomingRinging,
    TResult? Function(_OutgoingRinging value)? outgoingRinging,
    TResult? Function(_InCall value)? inCall,
  }) {
    return incomingRinging?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_IncomingRinging value)? incomingRinging,
    TResult Function(_OutgoingRinging value)? outgoingRinging,
    TResult Function(_InCall value)? inCall,
    required TResult orElse(),
  }) {
    if (incomingRinging != null) {
      return incomingRinging(this);
    }
    return orElse();
  }
}

abstract class _IncomingRinging implements CallState {
  const factory _IncomingRinging(
      {required final int conversationId,
      required final int callerId,
      required final bool hasVideo}) = _$IncomingRingingImpl;

  int get conversationId;
  int get callerId;
  bool get hasVideo;

  /// Create a copy of CallState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IncomingRingingImplCopyWith<_$IncomingRingingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OutgoingRingingImplCopyWith<$Res> {
  factory _$$OutgoingRingingImplCopyWith(_$OutgoingRingingImpl value,
          $Res Function(_$OutgoingRingingImpl) then) =
      __$$OutgoingRingingImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int conversationId, int calleeId, bool hasVideo});
}

/// @nodoc
class __$$OutgoingRingingImplCopyWithImpl<$Res>
    extends _$CallStateCopyWithImpl<$Res, _$OutgoingRingingImpl>
    implements _$$OutgoingRingingImplCopyWith<$Res> {
  __$$OutgoingRingingImplCopyWithImpl(
      _$OutgoingRingingImpl _value, $Res Function(_$OutgoingRingingImpl) _then)
      : super(_value, _then);

  /// Create a copy of CallState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? conversationId = null,
    Object? calleeId = null,
    Object? hasVideo = null,
  }) {
    return _then(_$OutgoingRingingImpl(
      conversationId: null == conversationId
          ? _value.conversationId
          : conversationId // ignore: cast_nullable_to_non_nullable
              as int,
      calleeId: null == calleeId
          ? _value.calleeId
          : calleeId // ignore: cast_nullable_to_non_nullable
              as int,
      hasVideo: null == hasVideo
          ? _value.hasVideo
          : hasVideo // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$OutgoingRingingImpl implements _OutgoingRinging {
  const _$OutgoingRingingImpl(
      {required this.conversationId,
      required this.calleeId,
      required this.hasVideo});

  @override
  final int conversationId;
  @override
  final int calleeId;
  @override
  final bool hasVideo;

  @override
  String toString() {
    return 'CallState.outgoingRinging(conversationId: $conversationId, calleeId: $calleeId, hasVideo: $hasVideo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OutgoingRingingImpl &&
            (identical(other.conversationId, conversationId) ||
                other.conversationId == conversationId) &&
            (identical(other.calleeId, calleeId) ||
                other.calleeId == calleeId) &&
            (identical(other.hasVideo, hasVideo) ||
                other.hasVideo == hasVideo));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, conversationId, calleeId, hasVideo);

  /// Create a copy of CallState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OutgoingRingingImplCopyWith<_$OutgoingRingingImpl> get copyWith =>
      __$$OutgoingRingingImplCopyWithImpl<_$OutgoingRingingImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(int conversationId, int callerId, bool hasVideo)
        incomingRinging,
    required TResult Function(int conversationId, int calleeId, bool hasVideo)
        outgoingRinging,
    required TResult Function(
            int conversationId,
            int partnerId,
            MediaStream localStream,
            MediaStream? remoteStream,
            bool isAudioMuted,
            bool isVideoMuted,
            RTCVideoRenderer localRenderer,
            RTCVideoRenderer remoteRenderer)
        inCall,
  }) {
    return outgoingRinging(conversationId, calleeId, hasVideo);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(int conversationId, int callerId, bool hasVideo)?
        incomingRinging,
    TResult? Function(int conversationId, int calleeId, bool hasVideo)?
        outgoingRinging,
    TResult? Function(
            int conversationId,
            int partnerId,
            MediaStream localStream,
            MediaStream? remoteStream,
            bool isAudioMuted,
            bool isVideoMuted,
            RTCVideoRenderer localRenderer,
            RTCVideoRenderer remoteRenderer)?
        inCall,
  }) {
    return outgoingRinging?.call(conversationId, calleeId, hasVideo);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(int conversationId, int callerId, bool hasVideo)?
        incomingRinging,
    TResult Function(int conversationId, int calleeId, bool hasVideo)?
        outgoingRinging,
    TResult Function(
            int conversationId,
            int partnerId,
            MediaStream localStream,
            MediaStream? remoteStream,
            bool isAudioMuted,
            bool isVideoMuted,
            RTCVideoRenderer localRenderer,
            RTCVideoRenderer remoteRenderer)?
        inCall,
    required TResult orElse(),
  }) {
    if (outgoingRinging != null) {
      return outgoingRinging(conversationId, calleeId, hasVideo);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_IncomingRinging value) incomingRinging,
    required TResult Function(_OutgoingRinging value) outgoingRinging,
    required TResult Function(_InCall value) inCall,
  }) {
    return outgoingRinging(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_IncomingRinging value)? incomingRinging,
    TResult? Function(_OutgoingRinging value)? outgoingRinging,
    TResult? Function(_InCall value)? inCall,
  }) {
    return outgoingRinging?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_IncomingRinging value)? incomingRinging,
    TResult Function(_OutgoingRinging value)? outgoingRinging,
    TResult Function(_InCall value)? inCall,
    required TResult orElse(),
  }) {
    if (outgoingRinging != null) {
      return outgoingRinging(this);
    }
    return orElse();
  }
}

abstract class _OutgoingRinging implements CallState {
  const factory _OutgoingRinging(
      {required final int conversationId,
      required final int calleeId,
      required final bool hasVideo}) = _$OutgoingRingingImpl;

  int get conversationId;
  int get calleeId;
  bool get hasVideo;

  /// Create a copy of CallState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OutgoingRingingImplCopyWith<_$OutgoingRingingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$InCallImplCopyWith<$Res> {
  factory _$$InCallImplCopyWith(
          _$InCallImpl value, $Res Function(_$InCallImpl) then) =
      __$$InCallImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {int conversationId,
      int partnerId,
      MediaStream localStream,
      MediaStream? remoteStream,
      bool isAudioMuted,
      bool isVideoMuted,
      RTCVideoRenderer localRenderer,
      RTCVideoRenderer remoteRenderer});
}

/// @nodoc
class __$$InCallImplCopyWithImpl<$Res>
    extends _$CallStateCopyWithImpl<$Res, _$InCallImpl>
    implements _$$InCallImplCopyWith<$Res> {
  __$$InCallImplCopyWithImpl(
      _$InCallImpl _value, $Res Function(_$InCallImpl) _then)
      : super(_value, _then);

  /// Create a copy of CallState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? conversationId = null,
    Object? partnerId = null,
    Object? localStream = null,
    Object? remoteStream = freezed,
    Object? isAudioMuted = null,
    Object? isVideoMuted = null,
    Object? localRenderer = null,
    Object? remoteRenderer = null,
  }) {
    return _then(_$InCallImpl(
      conversationId: null == conversationId
          ? _value.conversationId
          : conversationId // ignore: cast_nullable_to_non_nullable
              as int,
      partnerId: null == partnerId
          ? _value.partnerId
          : partnerId // ignore: cast_nullable_to_non_nullable
              as int,
      localStream: null == localStream
          ? _value.localStream
          : localStream // ignore: cast_nullable_to_non_nullable
              as MediaStream,
      remoteStream: freezed == remoteStream
          ? _value.remoteStream
          : remoteStream // ignore: cast_nullable_to_non_nullable
              as MediaStream?,
      isAudioMuted: null == isAudioMuted
          ? _value.isAudioMuted
          : isAudioMuted // ignore: cast_nullable_to_non_nullable
              as bool,
      isVideoMuted: null == isVideoMuted
          ? _value.isVideoMuted
          : isVideoMuted // ignore: cast_nullable_to_non_nullable
              as bool,
      localRenderer: null == localRenderer
          ? _value.localRenderer
          : localRenderer // ignore: cast_nullable_to_non_nullable
              as RTCVideoRenderer,
      remoteRenderer: null == remoteRenderer
          ? _value.remoteRenderer
          : remoteRenderer // ignore: cast_nullable_to_non_nullable
              as RTCVideoRenderer,
    ));
  }
}

/// @nodoc

class _$InCallImpl implements _InCall {
  const _$InCallImpl(
      {required this.conversationId,
      required this.partnerId,
      required this.localStream,
      this.remoteStream,
      this.isAudioMuted = false,
      this.isVideoMuted = false,
      required this.localRenderer,
      required this.remoteRenderer});

  @override
  final int conversationId;
  @override
  final int partnerId;
  @override
  final MediaStream localStream;
  @override
  final MediaStream? remoteStream;
  @override
  @JsonKey()
  final bool isAudioMuted;
  @override
  @JsonKey()
  final bool isVideoMuted;
  @override
  final RTCVideoRenderer localRenderer;
  @override
  final RTCVideoRenderer remoteRenderer;

  @override
  String toString() {
    return 'CallState.inCall(conversationId: $conversationId, partnerId: $partnerId, localStream: $localStream, remoteStream: $remoteStream, isAudioMuted: $isAudioMuted, isVideoMuted: $isVideoMuted, localRenderer: $localRenderer, remoteRenderer: $remoteRenderer)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InCallImpl &&
            (identical(other.conversationId, conversationId) ||
                other.conversationId == conversationId) &&
            (identical(other.partnerId, partnerId) ||
                other.partnerId == partnerId) &&
            (identical(other.localStream, localStream) ||
                other.localStream == localStream) &&
            (identical(other.remoteStream, remoteStream) ||
                other.remoteStream == remoteStream) &&
            (identical(other.isAudioMuted, isAudioMuted) ||
                other.isAudioMuted == isAudioMuted) &&
            (identical(other.isVideoMuted, isVideoMuted) ||
                other.isVideoMuted == isVideoMuted) &&
            (identical(other.localRenderer, localRenderer) ||
                other.localRenderer == localRenderer) &&
            (identical(other.remoteRenderer, remoteRenderer) ||
                other.remoteRenderer == remoteRenderer));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      conversationId,
      partnerId,
      localStream,
      remoteStream,
      isAudioMuted,
      isVideoMuted,
      localRenderer,
      remoteRenderer);

  /// Create a copy of CallState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InCallImplCopyWith<_$InCallImpl> get copyWith =>
      __$$InCallImplCopyWithImpl<_$InCallImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(int conversationId, int callerId, bool hasVideo)
        incomingRinging,
    required TResult Function(int conversationId, int calleeId, bool hasVideo)
        outgoingRinging,
    required TResult Function(
            int conversationId,
            int partnerId,
            MediaStream localStream,
            MediaStream? remoteStream,
            bool isAudioMuted,
            bool isVideoMuted,
            RTCVideoRenderer localRenderer,
            RTCVideoRenderer remoteRenderer)
        inCall,
  }) {
    return inCall(conversationId, partnerId, localStream, remoteStream,
        isAudioMuted, isVideoMuted, localRenderer, remoteRenderer);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(int conversationId, int callerId, bool hasVideo)?
        incomingRinging,
    TResult? Function(int conversationId, int calleeId, bool hasVideo)?
        outgoingRinging,
    TResult? Function(
            int conversationId,
            int partnerId,
            MediaStream localStream,
            MediaStream? remoteStream,
            bool isAudioMuted,
            bool isVideoMuted,
            RTCVideoRenderer localRenderer,
            RTCVideoRenderer remoteRenderer)?
        inCall,
  }) {
    return inCall?.call(conversationId, partnerId, localStream, remoteStream,
        isAudioMuted, isVideoMuted, localRenderer, remoteRenderer);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(int conversationId, int callerId, bool hasVideo)?
        incomingRinging,
    TResult Function(int conversationId, int calleeId, bool hasVideo)?
        outgoingRinging,
    TResult Function(
            int conversationId,
            int partnerId,
            MediaStream localStream,
            MediaStream? remoteStream,
            bool isAudioMuted,
            bool isVideoMuted,
            RTCVideoRenderer localRenderer,
            RTCVideoRenderer remoteRenderer)?
        inCall,
    required TResult orElse(),
  }) {
    if (inCall != null) {
      return inCall(conversationId, partnerId, localStream, remoteStream,
          isAudioMuted, isVideoMuted, localRenderer, remoteRenderer);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_IncomingRinging value) incomingRinging,
    required TResult Function(_OutgoingRinging value) outgoingRinging,
    required TResult Function(_InCall value) inCall,
  }) {
    return inCall(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_IncomingRinging value)? incomingRinging,
    TResult? Function(_OutgoingRinging value)? outgoingRinging,
    TResult? Function(_InCall value)? inCall,
  }) {
    return inCall?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_IncomingRinging value)? incomingRinging,
    TResult Function(_OutgoingRinging value)? outgoingRinging,
    TResult Function(_InCall value)? inCall,
    required TResult orElse(),
  }) {
    if (inCall != null) {
      return inCall(this);
    }
    return orElse();
  }
}

abstract class _InCall implements CallState {
  const factory _InCall(
      {required final int conversationId,
      required final int partnerId,
      required final MediaStream localStream,
      final MediaStream? remoteStream,
      final bool isAudioMuted,
      final bool isVideoMuted,
      required final RTCVideoRenderer localRenderer,
      required final RTCVideoRenderer remoteRenderer}) = _$InCallImpl;

  int get conversationId;
  int get partnerId;
  MediaStream get localStream;
  MediaStream? get remoteStream;
  bool get isAudioMuted;
  bool get isVideoMuted;
  RTCVideoRenderer get localRenderer;
  RTCVideoRenderer get remoteRenderer;

  /// Create a copy of CallState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InCallImplCopyWith<_$InCallImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
