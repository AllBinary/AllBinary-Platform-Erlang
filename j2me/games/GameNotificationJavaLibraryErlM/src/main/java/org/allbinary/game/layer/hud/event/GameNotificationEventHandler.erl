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
% package org.allbinary.game.layer.hud.event
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.logic.util.event.NullEventListener
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.util.BasicArrayList

-module('GameNotificationEventHandler').
-allbinary_package('org.allbinary.game.layer.hud.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicEventHandler']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEventHandler', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'GameNotificationEventHandler':new()),
    ok.

init_fields(This) ->
    erlang:put({This, enabled}, true),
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

removeAllListeners(This) ->
        erlang:put({local, ?MODULE, 'N65880', eventListenerInterface}, erlang:get(allbinary_java:static_key('NullEventListener', 'NULL_EVENT_LISTENER'))),
        List = erlang:get({This, eventListenerInterfaceList}),
        case ((erlang:get({List, '$class'})):size(List) > 0) of
            true ->
            erlang:put({local, ?MODULE, 'N65880', eventListenerInterface}, array:get(0, erlang:get({List, objectArray})));
            false -> ok
        end,
        'BasicEventHandler':removeAllListeners(This),
        case (erlang:get({local, ?MODULE, 'N65880', eventListenerInterface}) =/= erlang:get(allbinary_java:static_key('NullEventListener', 'NULL_EVENT_LISTENER'))) of
            true ->
            (erlang:get({This, '$class'})):addListenerInterface(This, erlang:get({local, ?MODULE, 'N65880', eventListenerInterface}));
            false -> ok
        end.

getInstance() ->
        erlang:get(allbinary_java:static_key('GameNotificationEventHandler', instance)).

% throws Exception
process(This, EventObject, EventListenerInterface) ->
        try
        case (not erlang:get({This, enabled})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        GameNotificationListenerInterface = EventListenerInterface,
        (erlang:get({GameNotificationListenerInterface, '$class'})):onGameNotificationEvent(GameNotificationListenerInterface, EventObject)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

