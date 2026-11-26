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
% package org.allbinary.view.event
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('ViewPositionEventHandler').
-allbinary_package('org.allbinary.view.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicEventHandler']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEventHandler', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'ViewPositionEventHandler':new()),
    ok.

init_fields(This) ->
    erlang:put({This, list}, 'BasicArrayListD':new()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ViewPositionEventHandler', 'SINGLETON')).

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

addListener(This, LayerInterface) ->
        case (not (fun(Target_N65993) -> (erlang:get({Target_N65993, '$class'})):contains(Target_N65993, LayerInterface) end)(erlang:get({This, list}))) of
            true ->
            (fun(Target_N66032) -> (erlang:get({Target_N66032, '$class'})):add(Target_N66032, LayerInterface) end)(erlang:get({This, list}));
            false -> ok
        end.

removeAllListeners(This) ->
        (fun(Target_N66114) -> (erlang:get({Target_N66114, '$class'})):clear(Target_N66114) end)(erlang:get({This, list})),
        'BasicEventHandler':removeAllListeners(This).

removeListener(This, EventListenerInterface) ->
        (fun(Target_N66188) -> (erlang:get({Target_N66188, '$class'})):remove(Target_N66188, EventListenerInterface) end)(erlang:get({This, list})),
        'BasicEventHandler':removeListener(This, EventListenerInterface).

% throws Exception
fireEvent(This, EventObject) ->
        erlang:put({local, ?MODULE, 'N66293', index}, (fun(Target_N66578) -> (erlang:get({Target_N66578, '$class'})):size(Target_N66578) end)(erlang:get({This, list}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66293', index}, erlang:get({local, ?MODULE, 'N66293', index}) - 1), erlang:get({local, ?MODULE, 'N66293', index}) end >= 0) of true ->
            try
                LayerInterface = array:get(erlang:get({local, ?MODULE, 'N66293', index}), erlang:get({erlang:get({This, list}), objectArray})),
                (erlang:get({LayerInterface, '$class'})):onChangeEvent(LayerInterface, EventObject)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N66445) -> (erlang:get({Target_N66445, '$class'})):put(Target_N66445, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E) end)(erlang:get({This, logUtil}))
            end,
            Loop();
        false -> ok end end)(),
        'BasicEventHandler':fireEvent(This, EventObject).

% throws Exception
process(This, EventObject, EventListenerInterface) ->
        ViewPositionEventListenerInterface = (EventListenerInterface),
        (erlang:get({ViewPositionEventListenerInterface, '$class'})):onChangeEvent(ViewPositionEventListenerInterface, EventObject).

