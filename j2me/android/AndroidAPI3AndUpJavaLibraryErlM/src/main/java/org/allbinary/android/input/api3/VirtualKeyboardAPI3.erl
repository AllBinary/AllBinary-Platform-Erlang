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
% package org.allbinary.android.input.api3
% import android.app.Activity
% import org.allbinary.android.input.VirtualKeyboard
% import org.allbinary.input.event.VirtualKeyboardEvent
% import org.allbinary.input.event.VirtualKeyboardEventHandler
% import org.allbinary.input.event.VirtualKeyboardEventListenerInterface
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings

-module('VirtualKeyboardAPI3').
-allbinary_package('org.allbinary.android.input.api3').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements VirtualKeyboardEventListenerInterface
-allbinary_super(['VirtualKeyboard']).
-allbinary_implements(['VirtualKeyboardEventListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('VirtualKeyboard', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'MAX_API'}, 'Integer':'MAX_VALUE'()),
    erlang:put({?MODULE, 'MIN_API'}, 3),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, virtualKeyboard, false),
    allbinary_java:init_field(This, activity, undefined),
    allbinary_java:init_field(This, showVirtualKeyboardRunnable, undefined),
    allbinary_java:init_field(This, hideVirtualKeyboardRunnable, undefined),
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
        erlang:put({This, activity}, Activity),
        erlang:put({This, showVirtualKeyboardRunnable}, 'ShowVirtualKeyboardRunnable':new(erlang:get({This, activity}))),
        erlang:put({This, hideVirtualKeyboardRunnable}, 'HideVirtualKeyboardRunnable':new(erlang:get({This, activity}))),
        VirtualKeyboardEventHandler = 'VirtualKeyboardEventHandler':getInstance(),
        (erlang:get({VirtualKeyboardEventHandler, '$class'})):removeAllListeners(VirtualKeyboardEventHandler),
        (erlang:get({VirtualKeyboardEventHandler, '$class'})):addListenerInterface(VirtualKeyboardEventHandler, This).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

onVirtualKeyboardEvent(This, VirtualKeyboardEvent) ->
        IsShow = (erlang:get({VirtualKeyboardEvent, '$class'})):getSource(VirtualKeyboardEvent),
        case (erlang:get({IsShow, '$class'})):booleanValue(IsShow) of
            true ->
            (erlang:get({This, '$class'})):showVirtualKeyboard(This);
            false ->
            (erlang:get({This, '$class'})):hideVirtualKeyboard(This)
        end.

forceHide(This) ->
        (erlang:get({This, '$class'})):hideVirtualKeyboard(This).

hide(This) ->
        case erlang:get({This, virtualKeyboard}) of
            true ->
            (erlang:get({This, '$class'})):forceHide(This);
            false -> ok
        end.

showVirtualKeyboard(This) ->
        (fun(Target_N66769) -> (erlang:get({Target_N66769, '$class'})):runOnUiThread(Target_N66769, erlang:get({This, showVirtualKeyboardRunnable})) end)(erlang:get({This, activity})),
        erlang:put({This, virtualKeyboard}, true).

hideVirtualKeyboard(This) ->
        (fun(Target_N66855) -> (erlang:get({Target_N66855, '$class'})):runOnUiThread(Target_N66855, erlang:get({This, hideVirtualKeyboardRunnable})) end)(erlang:get({This, activity})),
        erlang:put({This, virtualKeyboard}, false).

