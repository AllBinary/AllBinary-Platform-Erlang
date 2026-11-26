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
% import javax.microedition.media.Controllable
% import javax.microedition.media.MediaException
% import javax.microedition.media.Player
% import javax.microedition.media.PlayerListener
% import javax.microedition.media.TimeBase
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper

-module('PlayerComposite').
-allbinary_package('org.allbinary.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Controllable
% implements Player
-allbinary_implements(['Controllable', 'Player']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, player, undefined),
    erlang:put({This, timeElapsedHelper}, 'TimeDelayHelper':new(0)),
    erlang:put({This, gameTickTimeDelayHelper}, 'GameTickTimeDelayHelperFactory':getInstance()),
    ok.


new(Player, RepeatTime) when is_integer(RepeatTime) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Player, RepeatTime),
    This.

'$init'(This, Player, RepeatTime) when is_integer(RepeatTime) ->
    init_fields(This),
        erlang:put({This, player}, Player),
        erlang:put({erlang:get({This, timeElapsedHelper}), delay}, RepeatTime).

addPlayerListener(This, PlayerListener) ->
        (fun(Target_N66208) -> (erlang:get({Target_N66208, '$class'})):addPlayerListener(Target_N66208, PlayerListener) end)(erlang:get({This, player})).

removePlayerListener(This, PlayerListener) ->
        (fun(Target_N66295) -> (erlang:get({Target_N66295, '$class'})):removePlayerListener(Target_N66295, PlayerListener) end)(erlang:get({This, player})).

close(This) ->
        (fun(Target_N66374) -> (erlang:get({Target_N66374, '$class'})):close(Target_N66374) end)(erlang:get({This, player})).

deallocate(This) ->
        (fun(Target_N66422) -> (erlang:get({Target_N66422, '$class'})):deallocate(Target_N66422) end)(erlang:get({This, player})).

getContentType(This) ->
        (fun(Target_N66470) -> (erlang:get({Target_N66470, '$class'})):getContentType(Target_N66470) end)(erlang:get({This, player})).

getDuration(This) ->
        (fun(Target_N66523) -> (erlang:get({Target_N66523, '$class'})):getDuration(Target_N66523) end)(erlang:get({This, player})).

getMediaTime(This) ->
        (fun(Target_N66572) -> (erlang:get({Target_N66572, '$class'})):getMediaTime(Target_N66572) end)(erlang:get({This, player})).

getTimeBase(This) ->
        (fun(Target_N66621) -> (erlang:get({Target_N66621, '$class'})):getTimeBase(Target_N66621) end)((erlang:get({This, player}))).

% throws MediaException
setTimeBase(This, TimeBase) ->
        (fun(Target_N66690) -> (erlang:get({Target_N66690, '$class'})):setTimeBase(Target_N66690, TimeBase) end)((erlang:get({This, player}))).

prefetch(This) ->
        try
            (fun(Target_N66808) -> (erlang:get({Target_N66808, '$class'})):prefetch(Target_N66808) end)(erlang:get({This, player}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66843) -> (erlang:get({Target_N66843, '$class'})):put(Target_N66843, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "prefetch", E) end)(erlang:get({This, logUtil}))
        end.

realize(This) ->
        try
            (fun(Target_N66958) -> (erlang:get({Target_N66958, '$class'})):realize(Target_N66958) end)(erlang:get({This, player}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66993) -> (erlang:get({Target_N66993, '$class'})):put(Target_N66993, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "realize", E) end)(erlang:get({This, logUtil}))
        end.

getState(This) ->
        (fun(Target_N67100) -> (erlang:get({Target_N67100, '$class'})):getState(Target_N67100) end)(erlang:get({This, player})).

setLoopCount(This, Count) when is_integer(Count) ->
        (fun(Target_N67149) -> (erlang:get({Target_N67149, '$class'})):setLoopCount(Target_N67149, Count) end)(erlang:get({This, player})).

setMediaTime(This, Now) when is_integer(Now) ->
        try
        try
            throw({'$return', (fun(Target_N67232) -> (erlang:get({Target_N67232, '$class'})):setMediaTime(Target_N67232, Now) end)(erlang:get({This, player}))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67282) -> (erlang:get({Target_N67282, '$class'})):put(Target_N67282, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "setMediaTime", E) end)(erlang:get({This, logUtil})),
            throw({'$return', (-1)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

start(This) ->
        try
            case (fun(Target_N67477) -> (erlang:get({Target_N67477, '$class'})):isTime(Target_N67477, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})) end)(erlang:get({This, timeElapsedHelper})) of
                true ->
                (fun(Target_N67526) -> (erlang:get({Target_N67526, '$class'})):start(Target_N67526) end)(erlang:get({This, player}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67568) -> (erlang:get({Target_N67568, '$class'})):put(Target_N67568, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'START_METHOD_NAME'}), E) end)(erlang:get({This, logUtil}))
        end.

stop(This) ->
        try
            (fun(Target_N67698) -> (erlang:get({Target_N67698, '$class'})):stop(Target_N67698) end)(erlang:get({This, player}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67733) -> (erlang:get({Target_N67733, '$class'})):put(Target_N67733, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "stop", E) end)(erlang:get({This, logUtil}))
        end.

getControl(This, ControlType) when (is_list(ControlType) orelse ControlType =:= undefined) ->
        (fun(Target_N67840) -> (erlang:get({Target_N67840, '$class'})):getControl(Target_N67840, ControlType) end)(erlang:get({This, player})).

getControls(This) ->
        erlang:error({'RuntimeException'}).

setVolume(This, LeftVolume, RightVolume) when is_integer(LeftVolume), is_integer(RightVolume) ->
        Controllable2 = (erlang:get({This, player})),
        (erlang:get({Controllable2, '$class'})):setVolume(Controllable2, LeftVolume, RightVolume).

getPlayerP(This) ->
        erlang:get({This, player}).

