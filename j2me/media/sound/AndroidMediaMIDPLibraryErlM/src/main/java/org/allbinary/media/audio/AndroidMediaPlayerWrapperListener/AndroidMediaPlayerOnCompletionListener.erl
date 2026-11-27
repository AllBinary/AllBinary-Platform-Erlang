% Generated Code Do Not Modify
% package org.allbinary.media.audio.AndroidMediaPlayerWrapperListener
% import javax.microedition.media.PlayerListener
% import android.media.MediaPlayer
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.media.audio.AndroidMediaPlayerWrapperListener
% import org.allbinary.media.audio.AndroidMediaPlayerWrapperListener.MediaPlayerOnCompletionListener

-module('AndroidMediaPlayerOnCompletionListener').
-allbinary_package('org.allbinary.media.audio.AndroidMediaPlayerWrapperListener').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['MediaPlayerOnCompletionListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MediaPlayerOnCompletionListener', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'ON_COMPLETE'}, "onComplete()"),
    allbinary_java:init_field(This, androidMediaPlayerWrapperListener, undefined),
    ok.


new(Jouter, AndroidMediaPlayerWrapperListener) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, AndroidMediaPlayerWrapperListener),
    This.

'$init'(This, Jouter, AndroidMediaPlayerWrapperListener) ->
        'MediaPlayerOnCompletionListener':'$init'(This, Jouter),
        init_fields(This),
        erlang:put({This, jouter}, Jouter),
        erlang:put({This, androidMediaPlayerWrapperListener}, AndroidMediaPlayerWrapperListener).

onCompletion(This, Mp) ->
        LogUtil = 'LogUtil':getInstance(),
        CommonStrings = 'CommonStrings':getInstance(),
        (erlang:get({LogUtil, '$class'})):putF(LogUtil, erlang:get({CommonStrings, 'START'}), This, erlang:get({This, 'ON_COMPLETE'})),
        (fun(Target_N66150) -> (erlang:get({Target_N66150, '$class'})):update(Target_N66150, erlang:get(allbinary_java:static_key('PlayerListener', 'END_OF_MEDIA'))) end)(erlang:get({erlang:get({This, androidMediaPlayerWrapperListener}), androidMediaPlayerWrapper})).

