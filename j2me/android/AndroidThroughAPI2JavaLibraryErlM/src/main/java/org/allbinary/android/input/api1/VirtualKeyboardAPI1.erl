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
% package org.allbinary.android.input.api1
% import org.allbinary.android.input.VirtualKeyboard
% import org.allbinary.input.event.VirtualKeyboardEventListenerInterface
% import android.app.Activity
% import org.allbinary.input.event.VirtualKeyboardEvent
% import org.allbinary.logic.util.event.AllBinaryEventObject

-module('VirtualKeyboardAPI1').
-allbinary_package('org.allbinary.android.input.api1').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements VirtualKeyboardEventListenerInterface
-allbinary_super(['VirtualKeyboard']).
-allbinary_implements(['VirtualKeyboardEventListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('VirtualKeyboard', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'MIN_API'}, 1),
    erlang:put({?MODULE, 'MAX_API'}, 2),
    ok.

init_fields(This) ->
    ok.


new(Activity) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Activity),
    This.

'$init'(This, Activity) ->
    'VirtualKeyboard':'$init'(This),
    init_fields(This),
        ok.

onVirtualKeyboardEvent(This, VirtualKeyboardEvent) ->
        'VirtualKeyboard':onVirtualKeyboardEvent(This, VirtualKeyboardEvent).

onEvent(This, EventObject) ->
        'VirtualKeyboard':onEvent(This, EventObject).

