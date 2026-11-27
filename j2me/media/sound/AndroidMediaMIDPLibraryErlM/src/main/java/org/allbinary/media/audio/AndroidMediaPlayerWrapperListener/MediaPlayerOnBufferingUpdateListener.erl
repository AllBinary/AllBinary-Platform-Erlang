% Generated Code Do Not Modify
% package org.allbinary.media.audio.AndroidMediaPlayerWrapperListener
% import javax.microedition.media.PlayerListener
% import android.media.MediaPlayer
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.media.audio.AndroidMediaPlayerWrapperListener

-module('MediaPlayerOnBufferingUpdateListener').
-allbinary_package('org.allbinary.media.audio.AndroidMediaPlayerWrapperListener').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements OnBufferingUpdateListener
-allbinary_implements(['OnBufferingUpdateListener']).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    ok.


onBufferingUpdate(This, MediaPlayer, I) when is_integer(I) ->
        ok.

new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
    init_fields(This),
        erlang:put({This, jouter}, Jouter).

