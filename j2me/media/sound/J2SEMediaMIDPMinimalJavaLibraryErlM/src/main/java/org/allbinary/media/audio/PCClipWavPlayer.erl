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
% package org.allbinary.media.audio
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
% import org.allbinary.media.audio.NullClip
% import org.allbinary.media.audio.PCClipWavPlayer.PCClipWavPlayer_Anon_close_1
% import org.allbinary.media.audio.PCClipWavPlayer.PCClipWavPlayer_Anon_start_1
% import org.allbinary.media.audio.PCClipWavPlayer.PCClipWavPlayer_Anon_stop_1
% import org.allbinary.media.audio.NullAudioFormat

-module('PCClipWavPlayer').
-allbinary_package('org.allbinary.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements LineListener
-allbinary_super(['BasicPlayer']).
-allbinary_implements(['LineListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicPlayer', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, audioInputStream, undefined),
    allbinary_java:init_field(This, clip, undefined),
    ok.


new(InputStream) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, InputStream),
    This.

'$init'(This, InputStream) ->
    'BasicPlayer':'$init'(This),
    init_fields(This),
        erlang:put({local, ?MODULE, 'N66267', audioInputStream}, 'AudioInputStream':new('ByteArrayInputStream':new(erlang:get({'NullUtil':getInstance(), 'NULL_BYTE_ARRAY'})), erlang:get(allbinary_java:static_key('NullAudioFormat', 'NULL_AUDIO_FORMAT')), 0)),
        erlang:put({local, ?MODULE, 'N66267', clip}, 'NullClip':new()),
        try
            erlang:put({local, ?MODULE, 'N66267', audioInputStream}, 'AudioSystem':getAudioInputStream(InputStream)),
            erlang:put({local, ?MODULE, 'N66267', clip}, (erlang:get({This, '$class'})):create(This, erlang:get({local, ?MODULE, 'N66267', audioInputStream}))),
            case (erlang:get({local, ?MODULE, 'N66267', clip}) =:= undefined) of
                true ->
                (fun(Target_N66533) -> (erlang:get({Target_N66533, '$class'})):put(Target_N66533, "Clip was null", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), {'Exception'}) end)(erlang:get({This, logUtil})),
                erlang:error({'RuntimeException'});
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66628) -> (erlang:get({Target_N66628, '$class'})):put(Target_N66628, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:put({This, audioInputStream}, erlang:get({local, ?MODULE, 'N66267', audioInputStream})),
        erlang:put({This, clip}, erlang:get({local, ?MODULE, 'N66267', clip})).

close(This) ->
        (fun(Target_N66823) -> (erlang:get({Target_N66823, '$class'})):runTask(Target_N66823, 'PCClipWavPlayer_Anon_close_1':new(This)) end)('MusicThreadPool':getInstance()).

% throws Exception
close2(This) ->
        (fun(Target_N66905) -> (erlang:get({Target_N66905, '$class'})):drain(Target_N66905) end)(erlang:get({This, clip})),
        (fun(Target_N66928) -> (erlang:get({Target_N66928, '$class'})):flush(Target_N66928) end)(erlang:get({This, clip})),
        (fun(Target_N66951) -> (erlang:get({Target_N66951, '$class'})):close(Target_N66951) end)(erlang:get({This, clip})).

getContentType(This) ->
        erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}).

% throws MediaException
start(This) ->
        (fun(Target_N67079) -> (erlang:get({Target_N67079, '$class'})):runTask(Target_N67079, 'PCClipWavPlayer_Anon_start_1':new(This)) end)('MusicThreadPool':getInstance()).

% throws Exception
start2(This) ->
        (fun(Target_N67176) -> (erlang:get({Target_N67176, '$class'})):setFramePosition(Target_N67176, 0) end)(erlang:get({This, clip})),
        (fun(Target_N67206) -> (erlang:get({Target_N67206, '$class'})):loop(Target_N67206, (erlang:get({This, '$class'})):getLoopCount(This)) end)(erlang:get({This, clip})),
        (fun(Target_N67243) -> (erlang:get({Target_N67243, '$class'})):start(Target_N67243) end)(erlang:get({This, clip})),
        'BasicPlayer':start(This).

% throws Exception
create(This, AudioInputStream) ->
        Clip = 'AudioSystem':getClip(),
        (erlang:get({Clip, '$class'})):addLineListener(Clip, This),
        (erlang:get({Clip, '$class'})):open(Clip, AudioInputStream),
        Clip.

% throws MediaException
stop(This) ->
        (fun(Target_N67505) -> (erlang:get({Target_N67505, '$class'})):runTask(Target_N67505, 'PCClipWavPlayer_Anon_stop_1':new(This)) end)('MusicThreadPool':getInstance()).

% throws Exception
stop2(This) ->
        (fun(Target_N67602) -> (erlang:get({Target_N67602, '$class'})):stop(Target_N67602) end)(erlang:get({This, clip})),
        'BasicPlayer':stop(This).

getControl(This, ControlType) when (is_list(ControlType) orelse ControlType =:= undefined) ->
        'NullControl':new();
getControl(This, Argument1) ->
    'BasicPlayer':getControl(This, Argument1).

getControls(This) ->
        array:new(0, {default, undefined}).

setVolume(This, LeftVolume, RightVolume) when is_integer(LeftVolume), is_integer(RightVolume) ->
        (erlang:get({This, '$class'})):setVolumeF(This, ((float(LeftVolume)) / 100.0));
setVolume(This, Argument1, Argument2) ->
    'BasicPlayer':setVolume(This, Argument1, Argument2).

getVolume(This) ->
        MasterGainFloatControl = (fun(Target_N67978) -> (erlang:get({Target_N67978, '$class'})):getControl(Target_N67978, erlang:get({erlang:get(allbinary_java:static_key('FloatControl', 'Type')), 'MASTER_GAIN'})) end)(erlang:get({This, clip})),
        float(math:pow(10.0, ((erlang:get({MasterGainFloatControl, '$class'})):getValue(MasterGainFloatControl) / 20.0))).

setVolumeF(This, Volume) when is_number(Volume) ->
        case ((Volume < 0.0) orelse (Volume > 1.0)) of
            true ->
            erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Volume: ", Volume])});
            false -> ok
        end,
        MasterGainFloatControl = (fun(Target_N68239) -> (erlang:get({Target_N68239, '$class'})):getControl(Target_N68239, erlang:get({erlang:get(allbinary_java:static_key('FloatControl', 'Type')), 'MASTER_GAIN'})) end)(erlang:get({This, clip})),
        (erlang:get({MasterGainFloatControl, '$class'})):setValue(MasterGainFloatControl, (20.0 * float(math:log10(Volume))));
setVolumeF(This, Argument1) ->
    'BasicPlayer':setVolumeF(This, Argument1).

getDuration(This) ->
        allbinary_java:divide((fun(Target_N68432) -> (erlang:get({Target_N68432, '$class'})):getMicrosecondLength(Target_N68432) end)(erlang:get({This, clip})), 1000).

update(This, Event) ->
        case (fun(Target_N68497) -> (erlang:get({Target_N68497, '$class'})):equals(Target_N68497, erlang:get({erlang:get(allbinary_java:static_key('LineEvent', 'Type')), 'STOP'})) end)((erlang:get({Event, '$class'})):getType(Event)) of
            true ->
            Size = (fun(Target_N68571) -> (erlang:get({Target_N68571, '$class'})):size(Target_N68571) end)(erlang:get({This, listenersList})),
            lists:foreach(fun(Index) ->
                Listener = (fun(Target_N68628) -> (erlang:get({Target_N68628, '$class'})):get(Target_N68628, Size) end)(erlang:get({This, listenersList})),
                (erlang:get({Listener, '$class'})):playerUpdate(Listener, This, erlang:get(allbinary_java:static_key('PlayerListener', 'END_OF_MEDIA')), undefined)
            end, lists:seq(0, Size - 1));
            false -> ok
        end.

