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
% package org.allbinary.android.input.motion.event
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('AnalogControllerConfigurationEventHandler').
-allbinary_package('org.allbinary.android.input.motion.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicEventHandler']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEventHandler', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'AnalogControllerConfigurationEventHandler':new()),
    ok.

init_fields(This) ->
    erlang:put({This, list}, 'BasicArrayListD':new()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('AnalogControllerConfigurationEventHandler', instance)).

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

addListener(This, AnalogControllerConfigurationEventListenerInterface) ->
        case (not (fun(Target_N65982) -> (erlang:get({Target_N65982, '$class'})):contains(Target_N65982, AnalogControllerConfigurationEventListenerInterface) end)(erlang:get({This, list}))) of
            true ->
            (fun(Target_N66021) -> (erlang:get({Target_N66021, '$class'})):add(Target_N66021, AnalogControllerConfigurationEventListenerInterface) end)(erlang:get({This, list}));
            false -> ok
        end.

removeAllListeners(This) ->
        (fun(Target_N66103) -> (erlang:get({Target_N66103, '$class'})):clear(Target_N66103) end)(erlang:get({This, list})),
        'BasicEventHandler':removeAllListeners(This).

removeListener(This, EventListenerInterface) ->
        (fun(Target_N66177) -> (erlang:get({Target_N66177, '$class'})):remove(Target_N66177, EventListenerInterface) end)(erlang:get({This, list})),
        'BasicEventHandler':removeListener(This, EventListenerInterface).

% throws Exception
fireEvent(This, EventObject) ->
        erlang:put({local, ?MODULE, 'N66282', index}, (fun(Target_N66571) -> (erlang:get({Target_N66571, '$class'})):size(Target_N66571) end)(erlang:get({This, list}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66282', index}, erlang:get({local, ?MODULE, 'N66282', index}) - 1), erlang:get({local, ?MODULE, 'N66282', index}) end >= 0) of true ->
            try
                PlayerGameInput = array:get(erlang:get({local, ?MODULE, 'N66282', index}), erlang:get({erlang:get({This, list}), objectArray})),
                (erlang:get({PlayerGameInput, '$class'})):onAnalogControllerConfigurationEvent(PlayerGameInput, EventObject)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N66438) -> (erlang:get({Target_N66438, '$class'})):put(Target_N66438, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E) end)(erlang:get({This, logUtil}))
            end,
            Loop();
        false -> ok end end)(),
        'BasicEventHandler':fireEvent(This, EventObject).

% throws Exception
process(This, EventObject, EventListenerInterface) ->
        AnalogControllerConfigurationEventListenerInterface = (EventListenerInterface),
        (erlang:get({AnalogControllerConfigurationEventListenerInterface, '$class'})):onAnalogControllerConfigurationEvent(AnalogControllerConfigurationEventListenerInterface, EventObject).

