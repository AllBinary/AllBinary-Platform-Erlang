% Generated Code Do Not Modify
% package org.allbinary.media.audio.music.MusicManager
% import org.allbinary.thread.ARunnable
% import javax.microedition.media.Player
% import javax.microedition.media.PlayerListener
% import org.allbinary.AvianUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.audio.NoSound
% import org.allbinary.media.audio.PlayerStateUtil
% import org.allbinary.media.audio.Sound
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListUtil
% import org.allbinary.media.audio.music.MusicManager

-module('MusicManagerPlayerListener').
-allbinary_package('org.allbinary.media.audio.music.MusicManager').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PlayerListener
-allbinary_implements(['PlayerListener']).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    allbinary_java:init_field(This, musicManager, undefined),
    ok.


new(Jouter, MusicManager) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, MusicManager),
    This.

'$init'(This, Jouter, MusicManager) ->
    init_fields(This),
        erlang:put({This, jouter}, Jouter),
        erlang:put({This, musicManager}, MusicManager).

playerUpdate(This, Player, Event, EventData) when (is_list(Event) orelse Event =:= undefined) ->
        'PreLogUtil':put(Event, This, erlang:get({erlang:get({erlang:get({This, musicManager}), commonStrings}), 'PROCESS'})),
        case (((Event =:= erlang:get(allbinary_java:static_key('PlayerListener', 'END_OF_MEDIA'))) orelse (Event =:= erlang:get(allbinary_java:static_key('PlayerListener', 'STOPPED')))) orelse (Event =:= erlang:get(allbinary_java:static_key('PlayerListener', 'CLOSED')))) of
            true ->
            (fun(Target_N66417) -> (erlang:get({Target_N66417, '$class'})):reset(Target_N66417) end)(erlang:get({This, musicManager}));
            false -> ok
        end.

