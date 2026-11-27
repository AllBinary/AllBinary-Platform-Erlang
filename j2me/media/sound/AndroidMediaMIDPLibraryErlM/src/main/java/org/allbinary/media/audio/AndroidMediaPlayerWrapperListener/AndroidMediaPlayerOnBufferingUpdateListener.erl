% Generated Code Do Not Modify
% package org.allbinary.media.audio.AndroidMediaPlayerWrapperListener
% import javax.microedition.media.PlayerListener
% import android.media.MediaPlayer
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.media.audio.AndroidMediaPlayerWrapperListener
% import org.allbinary.media.audio.AndroidMediaPlayerWrapperListener.MediaPlayerOnBufferingUpdateListener

-module('AndroidMediaPlayerOnBufferingUpdateListener').
-allbinary_package('org.allbinary.media.audio.AndroidMediaPlayerWrapperListener').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['MediaPlayerOnBufferingUpdateListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MediaPlayerOnBufferingUpdateListener', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'ON_BUFFERING_UPDATE'}, "onBufferingUpdate()"),
    allbinary_java:init_field(This, androidMediaPlayerWrapperListener, undefined),
    ok.


new(Jouter, AndroidMediaPlayerWrapperListener) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, AndroidMediaPlayerWrapperListener),
    This.

'$init'(This, Jouter, AndroidMediaPlayerWrapperListener) ->
        'MediaPlayerOnBufferingUpdateListener':'$init'(This, Jouter),
        init_fields(This),
        erlang:put({This, jouter}, Jouter),
        erlang:put({This, androidMediaPlayerWrapperListener}, AndroidMediaPlayerWrapperListener).

onBufferingUpdate(This, MediaPlayer, I) when is_integer(I) ->
        LogUtil = 'LogUtil':getInstance(),
        (erlang:get({LogUtil, '$class'})):putF(LogUtil, (fun(Target_N66064) -> (erlang:get({Target_N66064, '$class'})):toString(Target_N66064) end)((fun(Target_N66071) -> (erlang:get({Target_N66071, '$class'})):append(Target_N66071, "%") end)((fun(Target_N66078) -> (erlang:get({Target_N66078, '$class'})):appendint(Target_N66078, I) end)((fun(Target_N66085) -> (erlang:get({Target_N66085, '$class'})):append(Target_N66085, "Update buffer: ") end)('StringMaker':new())))), This, erlang:get({This, 'ON_BUFFERING_UPDATE'})),
        (fun(Target_N66153) -> (erlang:get({Target_N66153, '$class'})):update(Target_N66153, erlang:get(allbinary_java:static_key('PlayerListener', 'DEVICE_UNAVAILABLE'))) end)(erlang:get({erlang:get({This, androidMediaPlayerWrapperListener}), androidMediaPlayerWrapper}));
onBufferingUpdate(This, Argument1, Argument2) ->
    'MediaPlayerOnBufferingUpdateListener':onBufferingUpdate(This, Argument1, Argument2).

