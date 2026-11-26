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
% package org.allbinary.game.terrain
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('TerrainEventHandler').
-allbinary_package('org.allbinary.game.terrain').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicEventHandler']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEventHandler', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, hashtable}, erlang:get({'StdUtil':getInstance(), 'NULL_TABLE'})),
    ok.

init_fields(This) ->
    erlang:put({This, list}, 'BasicArrayListD':new()),
    ok.


init() ->
        erlang:put(allbinary_java:static_key('TerrainEventHandler', hashtable), (fun(Target_N65947) -> (erlang:get({Target_N65947, '$class'})):createHashtable(Target_N65947) end)('StdUtil':getInstance())).

getInstance(AnyType) ->
        erlang:put({local, ?MODULE, 'N65994', eventHandlerCanBeNull}, (fun(Target_N66013) -> (erlang:get({Target_N66013, '$class'})):get(Target_N66013, AnyType) end)(erlang:get(allbinary_java:static_key('TerrainEventHandler', hashtable)))),
        case (erlang:get({local, ?MODULE, 'N65994', eventHandlerCanBeNull}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N65994', eventHandlerCanBeNull}, 'TerrainEventHandler':new()),
            (fun(Target_N66120) -> (erlang:get({Target_N66120, '$class'})):put(Target_N66120, AnyType, erlang:get({local, ?MODULE, 'N65994', eventHandlerCanBeNull})) end)(erlang:get(allbinary_java:static_key('TerrainEventHandler', hashtable)));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N65994', eventHandlerCanBeNull}).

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

addListener(This, TerrainEventListener) ->
        case (not (fun(Target_N66323) -> (erlang:get({Target_N66323, '$class'})):contains(Target_N66323, TerrainEventListener) end)(erlang:get({This, list}))) of
            true ->
            (fun(Target_N66362) -> (erlang:get({Target_N66362, '$class'})):add(Target_N66362, TerrainEventListener) end)(erlang:get({This, list}));
            false -> ok
        end.

removeAllListeners(This) ->
        (fun(Target_N66451) -> (erlang:get({Target_N66451, '$class'})):clear(Target_N66451) end)(erlang:get({This, list})),
        'BasicEventHandler':removeAllListeners(This).

removeListener(This, EventListenerInterface) ->
        (fun(Target_N66525) -> (erlang:get({Target_N66525, '$class'})):remove(Target_N66525, EventListenerInterface) end)(erlang:get({This, list})),
        'BasicEventHandler':removeListener(This, EventListenerInterface).

% throws Exception
fireEvent(This, EventObject) ->
        erlang:put({local, ?MODULE, 'N66637', index}, (fun(Target_N66928) -> (erlang:get({Target_N66928, '$class'})):size(Target_N66928) end)(erlang:get({This, list}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66637', index}, erlang:get({local, ?MODULE, 'N66637', index}) - 1), erlang:get({local, ?MODULE, 'N66637', index}) end >= 0) of true ->
            try
                TerrainEventListener = (fun(Target_N66682) -> (erlang:get({Target_N66682, '$class'})):get(Target_N66682, erlang:get({local, ?MODULE, 'N66637', index})) end)(erlang:get({This, list})),
                (erlang:get({TerrainEventListener, '$class'})):onTerrainEvent(TerrainEventListener, EventObject)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N66795) -> (erlang:get({Target_N66795, '$class'})):put(Target_N66795, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E) end)(erlang:get({This, logUtil}))
            end,
            Loop();
        false -> ok end end)(),
        'BasicEventHandler':fireEvent(This, EventObject).

% throws Exception
process(This, EventObject, EventListenerInterface) ->
        TerrainEventListenerInterface = EventListenerInterface,
        (erlang:get({TerrainEventListenerInterface, '$class'})):onTerrainEvent(TerrainEventListenerInterface, EventObject).

