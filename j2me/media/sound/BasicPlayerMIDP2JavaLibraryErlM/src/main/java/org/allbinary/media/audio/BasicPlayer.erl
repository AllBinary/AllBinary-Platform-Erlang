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
% import javax.microedition.media.Control
% import javax.microedition.media.MediaException
% import javax.microedition.media.Player
% import javax.microedition.media.PlayerListener
% import javax.microedition.media.TimeBase
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('BasicPlayer').
-allbinary_package('org.allbinary.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Player
% implements TimeBaseInterface
% implements Controllable2
-allbinary_implements(['Player', 'TimeBaseInterface', 'Controllable2']).

static_init() ->
    put({?MODULE, 'CONTROL_TYPE'}, "ToneControl"),
    ok.

init_fields(This) ->
    put({This, listenersList}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, timeBase, undefined),
    allbinary_java:init_field(This, stateP, 0),
    allbinary_java:init_field(This, loopCountP, 0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (get({This, '$class'})):setLoopCount(This, 0),
        (get({This, '$class'})):setState(This, get(allbinary_java:static_key('Player', 'UNREALIZED'))).

getContentType(This) ->
        get({'StringUtil':getInstance(), 'EMPTY_STRING'}).

getControl(This, ControlType) when (is_list(ControlType) orelse ControlType =:= undefined) ->
        'NullControl':new().

getControls(This) ->
        array:new(0, {default, undefined}).

close(This) ->
        ok.

addPlayerListener(This, PlayerListener) ->
        case (not (get({get({This, listenersList}), '$class'})):contains(get({This, listenersList}), PlayerListener)) of
            true ->
            (get({get({This, listenersList}), '$class'})):add(get({This, listenersList}), PlayerListener);
            false -> ok
        end.

removePlayerListener(This, PlayerListener) ->
        (get({get({This, listenersList}), '$class'})):remove(get({This, listenersList}), PlayerListener).

getState(This) ->
        get({This, stateP}).

setState(This, State) when is_integer(State) ->
        put({This, stateP}, State).

getDuration(This) ->
        0.

getMediaTime(This) ->
        0.

getTimeBase(This) ->
        get({This, timeBase}).

setTimeBase(This, TimeBase) ->
        put({This, timeBase}, TimeBase).

deallocate(This) ->
        ok.

% throws MediaException
prefetch(This) ->
        ok.

% throws MediaException
realize(This) ->
        ok.

setLoopCount(This, Count) when is_integer(Count) ->
        put({This, loopCountP}, Count).

getLoopCount(This) ->
        get({This, loopCountP}).

% throws MediaException
setMediaTime(This, Now) when is_integer(Now) ->
        0.

% throws MediaException
start(This) ->
        (get({This, '$class'})):setState(This, get(allbinary_java:static_key('Player', 'STARTED'))).

% throws MediaException
stop(This) ->
        (get({This, '$class'})):setState(This, get(allbinary_java:static_key('Player', 'PREFETCHED'))).

setVolume(This, LeftVolume, RightVolume) when is_integer(LeftVolume), is_integer(RightVolume) ->
        ok.

