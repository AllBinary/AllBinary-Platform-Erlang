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
% package org.allbinary.game.combat.destroy.event
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('DestroyedEventHandler').
-allbinary_package('org.allbinary.game.combat.destroy.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicEventHandler']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEventHandler', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'DestroyedEventHandler':new()),
    ok.

init_fields(This) ->
    erlang:put({This, list}, 'BasicArrayListD':new()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('DestroyedEventHandler', instance)).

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

addListener(This, CollidableDestroyableDamageableLayer) ->
        case (not (fun(Target_N66021) -> (erlang:get({Target_N66021, '$class'})):contains(Target_N66021, CollidableDestroyableDamageableLayer) end)(erlang:get({This, list}))) of
            true ->
            (fun(Target_N66060) -> (erlang:get({Target_N66060, '$class'})):add(Target_N66060, CollidableDestroyableDamageableLayer) end)(erlang:get({This, list}));
            false -> ok
        end.

removeAllListeners(This) ->
        (fun(Target_N66142) -> (erlang:get({Target_N66142, '$class'})):clear(Target_N66142) end)(erlang:get({This, list})),
        'BasicEventHandler':removeAllListeners(This).

removeListener(This, EventListenerInterface) ->
        (fun(Target_N66220) -> (erlang:get({Target_N66220, '$class'})):remove(Target_N66220, EventListenerInterface) end)(erlang:get({This, list})),
        'BasicEventHandler':removeListener(This, EventListenerInterface).

% throws Exception
fireEvent(This, EventObject) ->
        erlang:put({local, ?MODULE, 'N66329', index}, (fun(Target_N66614) -> (erlang:get({Target_N66614, '$class'})):size(Target_N66614) end)(erlang:get({This, list}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66329', index}, erlang:get({local, ?MODULE, 'N66329', index}) - 1), erlang:get({local, ?MODULE, 'N66329', index}) end >= 0) of true ->
            try
                CollidableDestroyableDamageableLayer = array:get(erlang:get({local, ?MODULE, 'N66329', index}), erlang:get({erlang:get({This, list}), objectArray})),
                (erlang:get({CollidableDestroyableDamageableLayer, '$class'})):onDestroyed(CollidableDestroyableDamageableLayer, EventObject)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N66481) -> (erlang:get({Target_N66481, '$class'})):put(Target_N66481, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E) end)(erlang:get({This, logUtil}))
            end,
            Loop();
        false -> ok end end)(),
        'BasicEventHandler':fireEvent(This, EventObject).

% throws Exception
process(This, EventObject, EventListenerInterface) ->
        DestroyedEventListenerInterface = EventListenerInterface,
        (erlang:get({DestroyedEventListenerInterface, '$class'})):onDestroyed(DestroyedEventListenerInterface, EventObject).

