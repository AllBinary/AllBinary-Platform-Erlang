%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package org.allbinary.media.audio.PCClipWavPlayer
% import org.allbinary.thread.ARunnable
% import java.io.ByteArrayInputStream
% import java.io.InputStream
% import javax.microedition.media.Control
% import javax.microedition.media.MediaException
% import javax.microedition.media.PlayerListener
% import javax.sound.sampled.AudioInputStream
% import javax.sound.sampled.AudioSystem
% import javax.sound.sampled.Clip
% import javax.sound.sampled.FloatControl
% import javax.sound.sampled.LineEvent
% import javax.sound.sampled.LineListener
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.thread.MusicThreadPool
% import org.allbinary.media.audio.PCClipWavPlayer

-module('PCClipWavPlayer_Anon_start_1').
-allbinary_package('org.allbinary.media.audio.PCClipWavPlayer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ARunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ARunnable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'ARunnable':'$init'(This),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

run(This) ->
        try
            (fun(Target_N66143) -> (erlang:get({Target_N66143, '$class'})):start2(Target_N66143) end)(erlang:get({This, jouter}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':putOE(erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E)
        end.

