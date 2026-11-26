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
% import org.allbinary.game.input.PlayerGameInput
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('UpKeyEventHandlerBase').
-allbinary_package('org.allbinary.game.input.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicEventHandler']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEventHandler', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'TOTAL_LISTENERS'}, " Total PlayerGameInput Listeners: "),
    erlang:put({?MODULE, 'LISTENER_LABEL'}, " PlayerGameInput Listener: "),
    ok.

init_fields(This) ->
    erlang:put({This, list}, 'BasicArrayListD':new()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BasicEventHandler':'$init'(This),
    init_fields(This),
        ok.

addListener(This, PlayerGameInput) ->
        case (not (fun(Target_N65891) -> (erlang:get({Target_N65891, '$class'})):contains(Target_N65891, PlayerGameInput) end)(erlang:get({This, list}))) of
            true ->
            (fun(Target_N65930) -> (erlang:get({Target_N65930, '$class'})):add(Target_N65930, PlayerGameInput) end)(erlang:get({This, list}));
            false -> ok
        end.

removeAllListeners(This) ->
        (fun(Target_N66012) -> (erlang:get({Target_N66012, '$class'})):clear(Target_N66012) end)(erlang:get({This, list})),
        'BasicEventHandler':removeAllListeners(This).

removeListenerSingleThreaded(This, EventListenerInterface) ->
        (fun(Target_N66086) -> (erlang:get({Target_N66086, '$class'})):remove(Target_N66086, EventListenerInterface) end)(erlang:get({This, list})),
        'BasicEventHandler':removeListenerSingleThreaded(This, EventListenerInterface).

removeListener(This, EventListenerInterface) ->
        (fun(Target_N66202) -> (erlang:get({Target_N66202, '$class'})):remove(Target_N66202, EventListenerInterface) end)(erlang:get({This, list})),
        'BasicEventHandler':removeListener(This, EventListenerInterface).

% throws Exception
fireEventForInteger(This, EventObject) ->
        erlang:put({local, ?MODULE, 'N66311', index}, (fun(Target_N66588) -> (erlang:get({Target_N66588, '$class'})):size(Target_N66588) end)(erlang:get({This, list}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66311', index}, erlang:get({local, ?MODULE, 'N66311', index}) - 1), erlang:get({local, ?MODULE, 'N66311', index}) end >= 0) of true ->
            try
                PlayerGameInput = array:get(erlang:get({local, ?MODULE, 'N66311', index}), erlang:get({erlang:get({This, list}), objectArray})),
                (erlang:get({PlayerGameInput, '$class'})):onUpKeyEvent(PlayerGameInput, EventObject)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N66455) -> (erlang:get({Target_N66455, '$class'})):put(Target_N66455, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E) end)(erlang:get({This, logUtil}))
            end,
            Loop();
        false -> ok end end)(),
        erlang:put({local, ?MODULE, 'N66311', index}, 0),
        erlang:put({local, ?MODULE, 'N66311', eventListenerInterface}, undefined),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66311', index}) < (fun(Target_N66928) -> (erlang:get({Target_N66928, '$class'})):size(Target_N66928) end)(erlang:get({This, eventListenerInterfaceList}))) of true ->
            try
                erlang:put({local, ?MODULE, 'N66311', eventListenerInterface}, (fun(Target_N66708) -> (erlang:get({Target_N66708, '$class'})):get(Target_N66708, erlang:get({local, ?MODULE, 'N66311', index})) end)(erlang:get({This, eventListenerInterfaceList}))),
                (erlang:get({This, '$class'})):processForInteger(This, EventObject, erlang:get({local, ?MODULE, 'N66311', eventListenerInterface}))
            catch _:E_N66787 when E_N66787 =/= '$break', E_N66787 =/= '$continue', (not is_tuple(E_N66787) orelse element(1, E_N66787) =/= '$return') ->
                (fun(Target_N66798) -> (erlang:get({Target_N66798, '$class'})):put(Target_N66798, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E_N66787) end)(erlang:get({This, logUtil}))
            end,
            erlang:put({local, ?MODULE, 'N66311', index}, erlang:get({local, ?MODULE, 'N66311', index}) + 1),
            Loop();
        false -> ok end end)().

% throws Exception
processForInteger(This, EventObject, EventListenerInterface) ->
        UpKeyEventListenerInterface = EventListenerInterface,
        (erlang:get({UpKeyEventListenerInterface, '$class'})):onUpKeyEvent(UpKeyEventListenerInterface, EventObject).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'BasicEventHandler':toString(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('UpKeyEventHandlerBase', 'TOTAL_LISTENERS'))),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (fun(Target_N67407) -> (erlang:get({Target_N67407, '$class'})):size(Target_N67407) end)(erlang:get({This, list}))),
        lists:foreach(fun(Index) ->
            try
                EventListenerInterface = (fun(Target_N67459) -> (erlang:get({Target_N67459, '$class'})):get(Target_N67459, Index) end)(erlang:get({This, list})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('UpKeyEventHandlerBase', 'LISTENER_LABEL'))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({EventListenerInterface, '$class'})):toString(EventListenerInterface))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N67611) -> (erlang:get({Target_N67611, '$class'})):put(Target_N67611, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'TOSTRING'}), E) end)(erlang:get({This, logUtil}))
            end
        end, lists:seq(0, (fun(Target_N67719) -> (erlang:get({Target_N67719, '$class'})):size(Target_N67719) end)(erlang:get({This, list})) - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

