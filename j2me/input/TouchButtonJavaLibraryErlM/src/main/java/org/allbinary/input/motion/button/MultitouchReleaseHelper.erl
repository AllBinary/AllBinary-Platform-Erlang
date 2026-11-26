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
% package org.allbinary.input.motion.button
% import org.allbinary.game.input.event.GameKeyEvent

-module('MultitouchReleaseHelper').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ReleaseHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ReleaseHelper', Function, Arguments).

init_fields(This) ->
    ok.


new(TouchButtonRecognizer) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TouchButtonRecognizer),
    This.

'$init'(This, TouchButtonRecognizer) ->
        'ReleaseHelper':'$init'(This, TouchButtonRecognizer),
        init_fields(This).

% throws Exception
release(This, TouchButtonInput, DeviceId) when is_integer(DeviceId) ->
        CancelTouchButtonInput = (fun(Target_N65725) -> (erlang:get({Target_N65725, '$class'})):getCancel(Target_N65725, TouchButtonInput) end)('CancelTouchButtonInputFactory':getInstance()),
        erlang:put({local, ?MODULE, 'N65699', nextTouchButtonInput}, undefined),
        erlang:put({local, ?MODULE, 'N65699', gameKeyEvent}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65699', nextTouchButtonInput}, (fun(Target_N65853) -> (erlang:get({Target_N65853, '$class'})):get(Target_N65853, Index) end)(erlang:get({erlang:get({This, touchButtonRecognizer}), currentlyPressedTouchButtonSingleton}))),
            case (CancelTouchButtonInput =:= erlang:get({local, ?MODULE, 'N65699', nextTouchButtonInput})) of
                true ->
                erlang:put({local, ?MODULE, 'N65699', gameKeyEvent}, (fun(Target_N65937) -> (erlang:get({Target_N65937, '$class'})):getGameKeyEvent(Target_N65937) end)(erlang:get({local, ?MODULE, 'N65699', nextTouchButtonInput}))),
                (fun(Target_N65962) -> (erlang:get({Target_N65962, '$class'})):fireEvent(Target_N65962, erlang:get({local, ?MODULE, 'N65699', gameKeyEvent})) end)(erlang:get({erlang:get({This, touchButtonRecognizer}), upGameKeyEventHandler})),
                (fun(Target_N66004) -> (erlang:get({Target_N66004, '$class'})):fireEvent(Target_N66004, erlang:get({local, ?MODULE, 'N65699', gameKeyEvent})) end)((fun(Target_N66011) -> (erlang:get({Target_N66011, '$class'})):getInstanceForDevice(Target_N66011, DeviceId) end)(erlang:get({erlang:get({This, touchButtonRecognizer}), upGameKeyEventHandler}))),
                (fun(Target_N66065) -> (erlang:get({Target_N66065, '$class'})):removeAt(Target_N66065, Index) end)(erlang:get({erlang:get({This, touchButtonRecognizer}), currentlyPressedTouchButtonSingleton}));
                false -> ok
            end
        end, lists:seq(((fun(Target_N66144) -> (erlang:get({Target_N66144, '$class'})):size(Target_N66144) end)(erlang:get({erlang:get({This, touchButtonRecognizer}), currentlyPressedTouchButtonSingleton})) - 1), 0, -1));
release(This, Argument1, Argument2) ->
    'ReleaseHelper':release(This, Argument1, Argument2).

