% Generated Code Do Not Modify
% package org.allbinary.media.audio.AndroidMediaPlayerWrapperListener
% import javax.microedition.media.PlayerListener
% import android.media.MediaPlayer
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.media.audio.AndroidMediaPlayerWrapperListener

-module('MediaPlayerOnErrorListener').
-allbinary_package('org.allbinary.media.audio.AndroidMediaPlayerWrapperListener').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements OnErrorListener
-allbinary_implements(['OnErrorListener']).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    ok.


onError(This, Mp, What, Extra) when is_integer(What), is_integer(Extra) ->
        false.

new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
    init_fields(This),
        erlang:put({This, jouter}, Jouter).

