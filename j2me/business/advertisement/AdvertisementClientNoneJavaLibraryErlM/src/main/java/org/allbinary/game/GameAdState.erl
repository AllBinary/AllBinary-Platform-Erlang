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
% package org.allbinary.game
% import org.allbinary.business.advertisement.GameAdStateBase
% import org.allbinary.business.advertisement.AdConfiguration
% import org.allbinary.input.event.VirtualKeyboardEvent
% import org.allbinary.input.event.VirtualKeyboardEventHandler
% import org.allbinary.input.event.VirtualKeyboardEventListenerInterface
% import org.allbinary.logic.util.event.AllBinaryEventObject

-module('GameAdState').
-allbinary_package('org.allbinary.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements VirtualKeyboardEventListenerInterface
-allbinary_super(['GameAdStateBase']).
-allbinary_implements(['VirtualKeyboardEventListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameAdStateBase', Function, Arguments).

init_fields(This) ->
    ok.


new(AdConfiguration) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AdConfiguration),
    This.

'$init'(This, AdConfiguration) ->
        'GameAdStateBase':'$init'(This, AdConfiguration),
        init_fields(This),
        (fun(Target_N65812) -> (erlang:get({Target_N65812, '$class'})):addListenerInterface(Target_N65812, This) end)('VirtualKeyboardEventHandler':getInstance()).

% throws Exception
onVirtualKeyboardEvent(This, VirtualKeyboardEvent) ->
        ok.

onEvent(This, EventObject) ->
        'GameAdStateBase':onEvent(This, EventObject).

