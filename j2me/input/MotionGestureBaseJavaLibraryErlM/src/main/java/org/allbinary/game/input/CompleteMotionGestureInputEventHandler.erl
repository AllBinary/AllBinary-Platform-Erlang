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
% package org.allbinary.game.input
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('CompleteMotionGestureInputEventHandler').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicEventHandler']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEventHandler', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'CompleteMotionGestureInputEventHandler':new()),
    ok.

init_fields(This) ->
    erlang:put({This, list}, 'BasicArrayListD':new()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('CompleteMotionGestureInputEventHandler', 'SINGLETON')).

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

addListener(This, CompleteMotionGestureInputEventListener) ->
        case (not (fun(Target_N65972) -> (erlang:get({Target_N65972, '$class'})):contains(Target_N65972, CompleteMotionGestureInputEventListener) end)(erlang:get({This, list}))) of
            true ->
            (fun(Target_N66011) -> (erlang:get({Target_N66011, '$class'})):add(Target_N66011, CompleteMotionGestureInputEventListener) end)(erlang:get({This, list}));
            false -> ok
        end.

removeAllListeners(This) ->
        (fun(Target_N66093) -> (erlang:get({Target_N66093, '$class'})):clear(Target_N66093) end)(erlang:get({This, list})),
        'BasicEventHandler':removeAllListeners(This).

removeListener(This, EventListenerInterface) ->
        (fun(Target_N66167) -> (erlang:get({Target_N66167, '$class'})):remove(Target_N66167, EventListenerInterface) end)(erlang:get({This, list})),
        'BasicEventHandler':removeListener(This, EventListenerInterface).

% throws Exception
fireEvent(This, EventObject) ->
        erlang:put({local, ?MODULE, 'N66272', index}, (fun(Target_N66557) -> (erlang:get({Target_N66557, '$class'})):size(Target_N66557) end)(erlang:get({This, list}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66272', index}, erlang:get({local, ?MODULE, 'N66272', index}) - 1), erlang:get({local, ?MODULE, 'N66272', index}) end >= 0) of true ->
            try
                CompleteMotionGestureInputEventListener = array:get(erlang:get({local, ?MODULE, 'N66272', index}), erlang:get({erlang:get({This, list}), objectArray})),
                (erlang:get({CompleteMotionGestureInputEventListener, '$class'})):onCompleteMotionGestureInputEvent(CompleteMotionGestureInputEventListener, EventObject)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N66424) -> (erlang:get({Target_N66424, '$class'})):put(Target_N66424, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E) end)(erlang:get({This, logUtil}))
            end,
            Loop();
        false -> ok end end)(),
        'BasicEventHandler':fireEvent(This, EventObject).

% throws Exception
process(This, EventObject, EventListenerInterface) ->
        CompleteMotionGestureInputEventListenerInterface = EventListenerInterface,
        (erlang:get({CompleteMotionGestureInputEventListenerInterface, '$class'})):onCompleteMotionGestureInputEvent(CompleteMotionGestureInputEventListenerInterface, EventObject).

