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
% package org.allbinary.input.event
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.logic.util.event.handler.BasicEventHandler

-module('VirtualKeyboardEventHandler').
-allbinary_package('org.allbinary.input.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicEventHandler']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEventHandler', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, gameKeyEventHandler}, 'VirtualKeyboardEventHandler':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'SHOW_EVENT'}, 'VirtualKeyboardEvent':new(erlang:get({'BooleanFactory':getInstance(), 'TRUE'}))),
    erlang:put({This, 'HIDE_EVENT'}, 'VirtualKeyboardEvent':new(erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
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

getInstance() ->
        erlang:get(allbinary_java:static_key('VirtualKeyboardEventHandler', gameKeyEventHandler)).

% throws Exception
process(This, EventObject, EventListenerInterface) ->
        VirtualKeyboardEventListenerInterface = EventListenerInterface,
        (erlang:get({VirtualKeyboardEventListenerInterface, '$class'})):onVirtualKeyboardEvent(VirtualKeyboardEventListenerInterface, EventObject).

open(This) ->
        try
            timer:sleep(120),
            (erlang:get({This, '$class'})):fireEvent(This, erlang:get({This, 'SHOW_EVENT'}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66293) -> (erlang:get({Target_N66293, '$class'})):put(Target_N66293, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "open", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
close(This) ->
        try
            timer:sleep(120),
            (erlang:get({This, '$class'})):fireEvent(This, erlang:get({This, 'HIDE_EVENT'}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66476) -> (erlang:get({Target_N66476, '$class'})):put(Target_N66476, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CLOSE'}), E) end)(erlang:get({This, logUtil}))
        end.

