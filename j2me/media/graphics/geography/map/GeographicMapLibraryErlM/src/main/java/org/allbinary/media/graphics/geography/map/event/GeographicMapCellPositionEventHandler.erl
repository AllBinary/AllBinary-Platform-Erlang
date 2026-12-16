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
% package org.allbinary.media.graphics.geography.map.event
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.game.layer.geographic.map.MiniMapLayer
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.logic.util.event.handler.BasicEventHandler

-module('GeographicMapCellPositionEventHandler').
-allbinary_package('org.allbinary.media.graphics.geography.map.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicEventHandler']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEventHandler', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'GeographicMapCellPositionEventHandler':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'list_pGeographicMapCellPositionEventHandler'}, 'BasicArrayListD':new()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('GeographicMapCellPositionEventHandler', instance)).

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

addListener(This, MiniMapLayer) ->
        case (not (fun(Target_N66023) -> (erlang:get({Target_N66023, '$class'})):contains(Target_N66023, MiniMapLayer) end)(erlang:get({This, 'list_pGeographicMapCellPositionEventHandler'}))) of
            true ->
            (fun(Target_N66062) -> (erlang:get({Target_N66062, '$class'})):add(Target_N66062, MiniMapLayer) end)(erlang:get({This, 'list_pGeographicMapCellPositionEventHandler'}));
            false -> ok
        end.

removeAllListeners(This) ->
        (fun(Target_N66144) -> (erlang:get({Target_N66144, '$class'})):clear(Target_N66144) end)(erlang:get({This, 'list_pGeographicMapCellPositionEventHandler'})),
        'BasicEventHandler':removeAllListeners(This).

removeListener(This, EventListenerInterface) ->
        (fun(Target_N66218) -> (erlang:get({Target_N66218, '$class'})):remove(Target_N66218, EventListenerInterface) end)(erlang:get({This, 'list_pGeographicMapCellPositionEventHandler'})),
        'BasicEventHandler':removeListener(This, EventListenerInterface).

% throws Exception
fireEvent(This, EventObject) ->
        erlang:put({local, ?MODULE, 'N66323', index}, (fun(Target_N66607) -> (erlang:get({Target_N66607, '$class'})):size(Target_N66607) end)(erlang:get({This, 'list_pGeographicMapCellPositionEventHandler'}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66323', index}, erlang:get({local, ?MODULE, 'N66323', index}) - 1), erlang:get({local, ?MODULE, 'N66323', index}) end >= 0) of true ->
            try
                MiniMapLayer = (fun(Target_N66361) -> (erlang:get({Target_N66361, '$class'})):get(Target_N66361, erlang:get({local, ?MODULE, 'N66323', index})) end)(erlang:get({This, 'list_pGeographicMapCellPositionEventHandler'})),
                (erlang:get({MiniMapLayer, '$class'})):onGeographicMapCellPositionEvent(MiniMapLayer, EventObject)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N66474) -> (erlang:get({Target_N66474, '$class'})):put(Target_N66474, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E) end)(erlang:get({This, logUtil}))
            end,
            Loop();
        false -> ok end end)(),
        'BasicEventHandler':fireEvent(This, EventObject).

% throws Exception
fireRemoveEvent(This, EventObject) ->
        List = erlang:get({This, eventListenerInterfaceList}),
        erlang:put({local, ?MODULE, 'N66724', index}, (fun(Target_N67046) -> (erlang:get({Target_N67046, '$class'})):size(Target_N67046) end)(erlang:get({This, 'list_pGeographicMapCellPositionEventHandler'}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66724', index}, erlang:get({local, ?MODULE, 'N66724', index}) - 1), erlang:get({local, ?MODULE, 'N66724', index}) end >= 0) of true ->
            try
                MiniMapLayer = (fun(Target_N66800) -> (erlang:get({Target_N66800, '$class'})):get(Target_N66800, erlang:get({local, ?MODULE, 'N66724', index})) end)(erlang:get({This, 'list_pGeographicMapCellPositionEventHandler'})),
                (erlang:get({MiniMapLayer, '$class'})):onRemoveGeographicMapCellPositionEvent(MiniMapLayer, EventObject)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N66913) -> (erlang:get({Target_N66913, '$class'})):put(Target_N66913, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E) end)(erlang:get({This, logUtil}))
            end,
            Loop();
        false -> ok end end)(),
        erlang:put({local, ?MODULE, 'N66724', eventListenerInterface}, undefined),
        erlang:put({local, ?MODULE, 'N66724', geographicMapCellPositionEventListenerInterface}, undefined),
        Size = (erlang:get({List, '$class'})):size(List),
        lists:foreach(fun(Index) ->
            try
                erlang:put({local, ?MODULE, 'N66724', eventListenerInterface}, (erlang:get({List, '$class'})):get(List, Index)),
                erlang:put({local, ?MODULE, 'N66724', geographicMapCellPositionEventListenerInterface}, (erlang:get({local, ?MODULE, 'N66724', eventListenerInterface}))),
                (fun(Target_N67294) -> (erlang:get({Target_N67294, '$class'})):onRemoveGeographicMapCellPositionEvent(Target_N67294, EventObject) end)(erlang:get({local, ?MODULE, 'N66724', geographicMapCellPositionEventListenerInterface}))
            catch _:E_N67338 when E_N67338 =/= '$break', E_N67338 =/= '$continue', (not is_tuple(E_N67338) orelse element(1, E_N67338) =/= '$return') ->
                (fun(Target_N67349) -> (erlang:get({Target_N67349, '$class'})):put(Target_N67349, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E_N67338) end)(erlang:get({This, logUtil}))
            end
        end, allbinary_java:seq(0, Size - 1)).

% throws Exception
process(This, EventObject, EventListenerInterface) ->
        GeographicMapCellPositionEventListenerInterface = (EventListenerInterface),
        (erlang:get({GeographicMapCellPositionEventListenerInterface, '$class'})):onGeographicMapCellPositionEvent(GeographicMapCellPositionEventListenerInterface, EventObject).

