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
% package org.allbinary.game.init
% import org.allbinary.game.configuration.event.GameInitializedEvent
% import org.allbinary.game.configuration.event.GameInitializedEventHandler
% import org.allbinary.game.configuration.event.GameInitializedListenerInterface
% import org.allbinary.game.resource.FeatureResourceInitializationUtil
% import org.allbinary.graphics.threed.SWTJOGLProcessor
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.string.CommonStrings

-module('DefaultGameInitializationListener').
-allbinary_package('org.allbinary.game.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GameInitializedListenerInterface
-allbinary_implements(['GameInitializedListenerInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, swtJOGLProcessor}, 'SWTJOGLProcessor':getInstance()),
    erlang:put({This, firstTime}, true),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        GameInitializedEventHandler = 'GameInitializedEventHandler':getInstance(),
        (erlang:get({GameInitializedEventHandler, '$class'})):removeAllListeners(GameInitializedEventHandler),
        (erlang:get({GameInitializedEventHandler, '$class'})):addListenerInterface(GameInitializedEventHandler, This).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

onGameInitialized(This, GameInitializedEvent) ->
        ON_GAME_INITIALIZED = "onGameInitialized",
        CommonStrings = 'CommonStrings':getInstance(),
        try
            (fun(Target_N66390) -> (erlang:get({Target_N66390, '$class'})):putF(Target_N66390, erlang:get({CommonStrings, 'START'}), This, ON_GAME_INITIALIZED) end)(erlang:get({This, logUtil})),
            (fun Loop() -> case (not (fun(Target_N66534) -> (erlang:get({Target_N66534, '$class'})):isHolderCreated(Target_N66534) end)(erlang:get({This, swtJOGLProcessor}))) of true ->
                (fun(Target_N66451) -> (erlang:get({Target_N66451, '$class'})):putF(Target_N66451, erlang:get({CommonStrings, 'UPDATE'}), This, ON_GAME_INITIALIZED) end)(erlang:get({This, logUtil})),
                timer:sleep(20),
                Loop();
            false -> ok end end)(),
            (fun(Target_N66558) -> (erlang:get({Target_N66558, '$class'})):init(Target_N66558, (erlang:get({GameInitializedEvent, '$class'})):getLevel(GameInitializedEvent)) end)('FeatureResourceInitializationUtil':getInstance()),
            case erlang:get({This, firstTime}) of
                true ->
                erlang:put({This, firstTime}, false);
                false ->
                (fun(Target_N66624) -> (erlang:get({Target_N66624, '$class'})):onSurfaceChanged(Target_N66624) end)(erlang:get({This, swtJOGLProcessor}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66693) -> (erlang:get({Target_N66693, '$class'})):put(Target_N66693, erlang:get({CommonStrings, 'EXCEPTION'}), This, ON_GAME_INITIALIZED, E) end)(erlang:get({This, logUtil}))
        end.

