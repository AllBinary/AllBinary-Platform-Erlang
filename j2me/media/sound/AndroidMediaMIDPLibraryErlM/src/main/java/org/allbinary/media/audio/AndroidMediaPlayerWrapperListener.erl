% Generated Code Do Not Modify
% package org.allbinary.media.audio
% import javax.microedition.media.PlayerListener
% import android.media.MediaPlayer
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings

-module('AndroidMediaPlayerWrapperListener').
-allbinary_package('org.allbinary.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, androidMediaPlayerWrapper}, erlang:get(allbinary_java:static_key('AndroidMediaPlayerWrapper', 'NULL_ANDROID_MEDIA_PLAYER_WRAPPER'))),
    erlang:put({This, mOnBufferingUpdateListener}, 'AndroidMediaPlayerOnBufferingUpdateListener':new(This)),
    erlang:put({This, mOnPreparedListener}, 'AndroidMediaPlayerOnPreparedListener':new(This)),
    erlang:put({This, mOnErrorListener}, 'AndroidMediaPlayerOnErrorListener':new(This)),
    erlang:put({This, mOnCompletionListener}, 'AndroidMediaPlayerOnCompletionListener':new(This)),
    ok.


new(AndroidMediaPlayerWrapper) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AndroidMediaPlayerWrapper),
    This.

'$init'(This, AndroidMediaPlayerWrapper) ->
    init_fields(This),
        try
            (fun(Target_N65904) -> (erlang:get({Target_N65904, '$class'})):putF(Target_N65904, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            erlang:put({This, androidMediaPlayerWrapper}, AndroidMediaPlayerWrapper),
            MediaPlayer = (erlang:get({AndroidMediaPlayerWrapper, '$class'})):getMediaPlayer(AndroidMediaPlayerWrapper),
            (erlang:get({MediaPlayer, '$class'})):setOnCompletionListener(MediaPlayer, erlang:get({This, mOnCompletionListener})),
            (erlang:get({MediaPlayer, '$class'})):setOnBufferingUpdateListener(MediaPlayer, erlang:get({This, mOnBufferingUpdateListener})),
            (erlang:get({MediaPlayer, '$class'})):setOnPreparedListener(MediaPlayer, erlang:get({This, mOnPreparedListener})),
            (erlang:get({MediaPlayer, '$class'})):setOnErrorListener(MediaPlayer, erlang:get({This, mOnErrorListener}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66197) -> (erlang:get({Target_N66197, '$class'})):put(Target_N66197, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.
% Java nested class MediaPlayerOnBufferingUpdateListener: move it to its own module 'MediaPlayerOnBufferingUpdateListener'
% Java nested class MediaPlayerOnPreparedListener: move it to its own module 'MediaPlayerOnPreparedListener'
% Java nested class MediaPlayerOnErrorListener: move it to its own module 'MediaPlayerOnErrorListener'
% Java nested class MediaPlayerOnCompletionListener: move it to its own module 'MediaPlayerOnCompletionListener'
% Java nested class AndroidMediaPlayerOnBufferingUpdateListener: move it to its own module 'AndroidMediaPlayerOnBufferingUpdateListener'
% Java nested class AndroidMediaPlayerOnPreparedListener: move it to its own module 'AndroidMediaPlayerOnPreparedListener'
% Java nested class AndroidMediaPlayerOnErrorListener: move it to its own module 'AndroidMediaPlayerOnErrorListener'
% Java nested class AndroidMediaPlayerOnCompletionListener: move it to its own module 'AndroidMediaPlayerOnCompletionListener'

