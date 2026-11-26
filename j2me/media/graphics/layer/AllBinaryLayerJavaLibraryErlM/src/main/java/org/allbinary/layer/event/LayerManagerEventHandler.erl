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
% package org.allbinary.layer.event
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('LayerManagerEventHandler').
-allbinary_package('org.allbinary.layer.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicEventHandler']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEventHandler', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'LayerManagerEventHandler':new()),
    ok.

init_fields(This) ->
    erlang:put({This, list}, 'BasicArrayListD':new()),
    erlang:put({This, 'CREATE'}, "Create"),
    erlang:put({This, 'DELETE'}, "Delete"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('LayerManagerEventHandler', instance)).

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

addListener(This, LayerManagerEventListener) ->
        case (not (fun(Target_N65968) -> (erlang:get({Target_N65968, '$class'})):contains(Target_N65968, LayerManagerEventListener) end)(erlang:get({This, list}))) of
            true ->
            (fun(Target_N66007) -> (erlang:get({Target_N66007, '$class'})):add(Target_N66007, LayerManagerEventListener) end)(erlang:get({This, list}));
            false -> ok
        end.

removeAllListeners(This) ->
        (fun(Target_N66096) -> (erlang:get({Target_N66096, '$class'})):clear(Target_N66096) end)(erlang:get({This, list})),
        'BasicEventHandler':removeAllListeners(This).

removeListener(This, EventListenerInterface) ->
        (fun(Target_N66170) -> (erlang:get({Target_N66170, '$class'})):remove(Target_N66170, EventListenerInterface) end)(erlang:get({This, list})),
        'BasicEventHandler':removeListener(This, EventListenerInterface).

% throws Exception
fireEvent(This, EventObject) ->
        erlang:put({local, ?MODULE, 'N66282', index}, (fun(Target_N66574) -> (erlang:get({Target_N66574, '$class'})):size(Target_N66574) end)(erlang:get({This, list}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66282', index}, erlang:get({local, ?MODULE, 'N66282', index}) - 1), erlang:get({local, ?MODULE, 'N66282', index}) end >= 0) of true ->
            try
                LayerManagerEventListener = array:get(erlang:get({local, ?MODULE, 'N66282', index}), erlang:get({erlang:get({This, list}), objectArray})),
                (erlang:get({LayerManagerEventListener, '$class'})):onCreateLayerManagerEvent(LayerManagerEventListener, EventObject)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N66441) -> (erlang:get({Target_N66441, '$class'})):put(Target_N66441, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E) end)(erlang:get({This, logUtil}))
            end,
            Loop();
        false -> ok end end)(),
        'BasicEventHandler':fireEvent(This, EventObject).

% throws Exception
fireDeleteEvent(This, EventObject) ->
        erlang:put({local, ?MODULE, 'N66774', index}, (fun(Target_N67066) -> (erlang:get({Target_N67066, '$class'})):size(Target_N67066) end)(erlang:get({This, list}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66774', index}, erlang:get({local, ?MODULE, 'N66774', index}) - 1), erlang:get({local, ?MODULE, 'N66774', index}) end >= 0) of true ->
            try
                LayerManagerEventListener = array:get(erlang:get({local, ?MODULE, 'N66774', index}), erlang:get({erlang:get({This, list}), objectArray})),
                (erlang:get({LayerManagerEventListener, '$class'})):onDeleteLayerManagerEvent(LayerManagerEventListener, EventObject)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N66933) -> (erlang:get({Target_N66933, '$class'})):put(Target_N66933, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E) end)(erlang:get({This, logUtil}))
            end,
            Loop();
        false -> ok end end)(),
        EventListenerInterfaceList = erlang:get({This, eventListenerInterfaceList}),
        erlang:put({local, ?MODULE, 'N66774', eventListenerInterface}, undefined),
        erlang:put({local, ?MODULE, 'N66774', layerManagerEventListenerInterface}, undefined),
        erlang:put({local, ?MODULE, 'N66774', listenerIndex}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66774', listenerIndex}) < (erlang:get({EventListenerInterfaceList, '$class'})):size(EventListenerInterfaceList)) of true ->
            try
                erlang:put({local, ?MODULE, 'N66774', eventListenerInterface}, array:get(erlang:get({local, ?MODULE, 'N66774', listenerIndex}), erlang:get({EventListenerInterfaceList, objectArray}))),
                erlang:put({local, ?MODULE, 'N66774', layerManagerEventListenerInterface}, (erlang:get({local, ?MODULE, 'N66774', eventListenerInterface}))),
                (fun(Target_N67341) -> (erlang:get({Target_N67341, '$class'})):onDeleteLayerManagerEvent(Target_N67341, EventObject) end)(erlang:get({local, ?MODULE, 'N66774', layerManagerEventListenerInterface}))
            catch _:E_N67385 when E_N67385 =/= '$break', E_N67385 =/= '$continue', (not is_tuple(E_N67385) orelse element(1, E_N67385) =/= '$return') ->
                (fun(Target_N67396) -> (erlang:get({Target_N67396, '$class'})):put(Target_N67396, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E_N67385) end)(erlang:get({This, logUtil}))
            end,
            erlang:put({local, ?MODULE, 'N66774', listenerIndex}, erlang:get({local, ?MODULE, 'N66774', listenerIndex}) + 1),
            Loop();
        false -> ok end end)().

% throws Exception
process(This, EventObject, EventListenerInterface) ->
        LayerManagerEventListenerInterface = (EventListenerInterface),
        (erlang:get({LayerManagerEventListenerInterface, '$class'})):onCreateLayerManagerEvent(LayerManagerEventListenerInterface, EventObject).

