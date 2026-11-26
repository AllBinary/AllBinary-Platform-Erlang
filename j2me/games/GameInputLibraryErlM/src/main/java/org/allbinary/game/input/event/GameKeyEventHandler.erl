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
% package org.allbinary.game.input.event
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.string.CommonStrings

-module('GameKeyEventHandler').
-allbinary_package('org.allbinary.game.input.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GameKeyEventHandler':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, pressGameKeyEventHandler}, 'PressGameKeyEventHandler':getInstance()),
    erlang:put({This, upGameKeyEventHandler}, 'UpGameKeyEventHandler':getInstance()),
    erlang:put({This, downGameKeyEventHandler}, 'DownGameKeyEventHandler':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GameKeyEventHandler', instance)).

removeAllListeners(This) ->
        (fun(Target_N66048) -> (erlang:get({Target_N66048, '$class'})):removeAllListeners(Target_N66048) end)(erlang:get({This, pressGameKeyEventHandler})),
        (fun(Target_N66071) -> (erlang:get({Target_N66071, '$class'})):removeAllListeners(Target_N66071) end)(erlang:get({This, upGameKeyEventHandler})),
        (fun(Target_N66094) -> (erlang:get({Target_N66094, '$class'})):removeAllListeners(Target_N66094) end)(erlang:get({This, downGameKeyEventHandler})).

addListenerForPlayer(This, EventListenerInterface, PlayerInputId) when is_integer(PlayerInputId) ->
        (fun(Target_N66146) -> (erlang:get({Target_N66146, '$class'})):putF(Target_N66146, (erlang:get({EventListenerInterface, '$class'})):toString(EventListenerInterface), This, erlang:get({erlang:get({This, commonStrings}), 'ADD_LISTENER'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N66210) -> (erlang:get({Target_N66210, '$class'})):addListenerSingleThreaded(Target_N66210, EventListenerInterface) end)(erlang:get({This, pressGameKeyEventHandler})),
        (fun(Target_N66248) -> (erlang:get({Target_N66248, '$class'})):addListenerSingleThreaded(Target_N66248, EventListenerInterface) end)((fun(Target_N66255) -> (erlang:get({Target_N66255, '$class'})):getInstanceForPlayer(Target_N66255, PlayerInputId) end)(erlang:get({This, upGameKeyEventHandler}))),
        (fun(Target_N66301) -> (erlang:get({Target_N66301, '$class'})):addListenerSingleThreaded(Target_N66301, EventListenerInterface) end)((fun(Target_N66308) -> (erlang:get({Target_N66308, '$class'})):getInstanceForPlayer(Target_N66308, PlayerInputId) end)(erlang:get({This, downGameKeyEventHandler}))).

addListener(This, EventListenerInterface) ->
        (fun(Target_N66416) -> (erlang:get({Target_N66416, '$class'})):putF(Target_N66416, (erlang:get({EventListenerInterface, '$class'})):toString(EventListenerInterface), This, erlang:get({erlang:get({This, commonStrings}), 'ADD_LISTENER'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N66480) -> (erlang:get({Target_N66480, '$class'})):addListenerSingleThreaded(Target_N66480, EventListenerInterface) end)(erlang:get({This, pressGameKeyEventHandler})),
        (fun(Target_N66518) -> (erlang:get({Target_N66518, '$class'})):addListenerSingleThreaded(Target_N66518, EventListenerInterface) end)(erlang:get({This, upGameKeyEventHandler})),
        (fun(Target_N66552) -> (erlang:get({Target_N66552, '$class'})):addListenerSingleThreaded(Target_N66552, EventListenerInterface) end)(erlang:get({This, downGameKeyEventHandler})).

removeListener(This, EventListenerInterface) ->
        (fun(Target_N66631) -> (erlang:get({Target_N66631, '$class'})):putF(Target_N66631, (erlang:get({EventListenerInterface, '$class'})):toString(EventListenerInterface), This, erlang:get({erlang:get({This, commonStrings}), 'REMOVE_LISTENER'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N66695) -> (erlang:get({Target_N66695, '$class'})):removeListenerSingleThreaded(Target_N66695, EventListenerInterface) end)(erlang:get({This, pressGameKeyEventHandler})),
        (fun(Target_N66733) -> (erlang:get({Target_N66733, '$class'})):removeListenerSingleThreaded(Target_N66733, EventListenerInterface) end)(erlang:get({This, upGameKeyEventHandler})),
        (fun(Target_N66767) -> (erlang:get({Target_N66767, '$class'})):removeListenerSingleThreaded(Target_N66767, EventListenerInterface) end)(erlang:get({This, downGameKeyEventHandler})).

