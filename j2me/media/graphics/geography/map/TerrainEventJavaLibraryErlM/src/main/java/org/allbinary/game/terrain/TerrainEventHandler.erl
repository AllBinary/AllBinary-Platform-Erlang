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
    put({?MODULE, hashtable}, get({'StdUtil':getInstance(), 'NULL_TABLE'})),
    ok.

init_fields(This) ->
    put({This, list}, 'BasicArrayListD':new()),
    ok.


init() ->
        put(allbinary_java:static_key('TerrainEventHandler', hashtable), (fun(Target_N65947) -> (get({Target_N65947, '$class'})):createHashtable(Target_N65947) end)('StdUtil':getInstance())).

getInstance(AnyType) ->
        put({local, eventHandlerCanBeNull}, (fun(Target_N66013) -> (get({Target_N66013, '$class'})):get(Target_N66013, AnyType) end)(get(allbinary_java:static_key('TerrainEventHandler', hashtable)))),
        case (get({local, eventHandlerCanBeNull}) =:= undefined) of
            true ->
            put({local, eventHandlerCanBeNull}, 'TerrainEventHandler':new()),
            (fun(Target_N66120) -> (get({Target_N66120, '$class'})):put(Target_N66120, AnyType, get({local, eventHandlerCanBeNull})) end)(get(allbinary_java:static_key('TerrainEventHandler', hashtable)));
            false -> ok
        end,
        get({local, eventHandlerCanBeNull}).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BasicEventHandler':'$init'(This),
    init_fields(This),
        ok.

addListener(This, TerrainEventListener) ->
        case (not (get({get({This, list}), '$class'})):contains(get({This, list}), TerrainEventListener)) of
            true ->
            (get({get({This, list}), '$class'})):add(get({This, list}), TerrainEventListener);
            false -> ok
        end.

removeAllListeners(This) ->
        (get({get({This, list}), '$class'})):clear(get({This, list})),
        'BasicEventHandler':removeAllListeners(This).

removeListener(This, EventListenerInterface) ->
        (get({get({This, list}), '$class'})):remove(get({This, list}), EventListenerInterface),
        'BasicEventHandler':removeListener(This, EventListenerInterface).

% throws Exception
fireEvent(This, EventObject) ->
        put({local, index}, (get({get({This, list}), '$class'})):size(get({This, list}))),
        (fun Loop() -> case (begin put({local, index}, get({local, index}) - 1), get({local, index}) end >= 0) of true ->
            try
                TerrainEventListener = (get({get({This, list}), '$class'})):get(get({This, list}), get({local, index})),
                (get({TerrainEventListener, '$class'})):onTerrainEvent(TerrainEventListener, EventObject)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E)
            end,
            Loop();
        false -> ok end end)(),
        'BasicEventHandler':fireEvent(This, EventObject).

% throws Exception
process(This, EventObject, EventListenerInterface) ->
        TerrainEventListenerInterface = EventListenerInterface,
        (get({TerrainEventListenerInterface, '$class'})):onTerrainEvent(TerrainEventListenerInterface, EventObject).

