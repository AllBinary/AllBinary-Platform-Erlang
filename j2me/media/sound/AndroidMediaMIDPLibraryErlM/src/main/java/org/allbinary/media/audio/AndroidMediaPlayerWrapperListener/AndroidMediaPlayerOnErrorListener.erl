% Generated Code Do Not Modify
% package org.allbinary.media.audio.AndroidMediaPlayerWrapperListener
% import javax.microedition.media.PlayerListener
% import android.media.MediaPlayer
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.media.audio.AndroidMediaPlayerWrapperListener
% import org.allbinary.media.audio.AndroidMediaPlayerWrapperListener.MediaPlayerOnErrorListener

-module('AndroidMediaPlayerOnErrorListener').
-allbinary_package('org.allbinary.media.audio.AndroidMediaPlayerWrapperListener').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['MediaPlayerOnErrorListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MediaPlayerOnErrorListener', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'ON_ERROR'}, "onError()"),
    allbinary_java:init_field(This, androidMediaPlayerWrapperListener, undefined),
    ok.


new(Jouter, AndroidMediaPlayerWrapperListener) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, AndroidMediaPlayerWrapperListener),
    This.

'$init'(This, Jouter, AndroidMediaPlayerWrapperListener) ->
        'MediaPlayerOnErrorListener':'$init'(This, Jouter),
        init_fields(This),
        erlang:put({This, jouter}, Jouter),
        erlang:put({This, androidMediaPlayerWrapperListener}, AndroidMediaPlayerWrapperListener).

onError(This, Mp, What, Extra) when is_integer(What), is_integer(Extra) ->
        LogUtil = 'LogUtil':getInstance(),
        (erlang:get({LogUtil, '$class'})):putF(LogUtil, (fun(Target_N66064) -> (erlang:get({Target_N66064, '$class'})):toString(Target_N66064) end)((fun(Target_N66071) -> (erlang:get({Target_N66071, '$class'})):appendint(Target_N66071, Extra) end)((fun(Target_N66078) -> (erlang:get({Target_N66078, '$class'})):append(Target_N66078, " Extra: ") end)((fun(Target_N66085) -> (erlang:get({Target_N66085, '$class'})):appendint(Target_N66085, What) end)((fun(Target_N66092) -> (erlang:get({Target_N66092, '$class'})):append(Target_N66092, "What: ") end)((fun(Target_N66099) -> (erlang:get({Target_N66099, '$class'})):append(Target_N66099, erlang:get({'CommonLabels':getInstance(), 'START_LABEL'})) end)('StringMaker':new())))))), This, erlang:get({This, 'ON_ERROR'})),
        (fun(Target_N66207) -> (erlang:get({Target_N66207, '$class'})):update(Target_N66207, erlang:get(allbinary_java:static_key('PlayerListener', 'ERROR'))) end)(erlang:get({erlang:get({This, androidMediaPlayerWrapperListener}), androidMediaPlayerWrapper})),
        true;
onError(This, Argument1, Argument2, Argument3) ->
    'MediaPlayerOnErrorListener':onError(This, Argument1, Argument2, Argument3).

