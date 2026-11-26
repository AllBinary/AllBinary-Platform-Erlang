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

-module('ReleaseHelper').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, touchButtonRecognizer, undefined),
    ok.


new(TouchButtonRecognizer) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TouchButtonRecognizer),
    This.

'$init'(This, TouchButtonRecognizer) ->
    init_fields(This),
        erlang:put({This, touchButtonRecognizer}, TouchButtonRecognizer).

% throws Exception
release(This, TouchButtonInput, DeviceId) when is_integer(DeviceId) ->
        erlang:put({local, ?MODULE, 'N65734', nextTouchButtonInput}, undefined),
        erlang:put({local, ?MODULE, 'N65734', gameKeyEvent}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65734', nextTouchButtonInput}, (fun(Target_N65819) -> (erlang:get({Target_N65819, '$class'})):get(Target_N65819, Index) end)(erlang:get({erlang:get({This, touchButtonRecognizer}), currentlyPressedTouchButtonSingleton}))),
            erlang:put({local, ?MODULE, 'N65734', gameKeyEvent}, (fun(Target_N65874) -> (erlang:get({Target_N65874, '$class'})):getGameKeyEvent(Target_N65874) end)(erlang:get({local, ?MODULE, 'N65734', nextTouchButtonInput}))),
            (fun(Target_N65895) -> (erlang:get({Target_N65895, '$class'})):fireEvent(Target_N65895, erlang:get({local, ?MODULE, 'N65734', gameKeyEvent})) end)(erlang:get({erlang:get({This, touchButtonRecognizer}), upGameKeyEventHandler})),
            (fun(Target_N65937) -> (erlang:get({Target_N65937, '$class'})):fireEvent(Target_N65937, erlang:get({local, ?MODULE, 'N65734', gameKeyEvent})) end)((fun(Target_N65944) -> (erlang:get({Target_N65944, '$class'})):getInstanceForDevice(Target_N65944, DeviceId) end)(erlang:get({erlang:get({This, touchButtonRecognizer}), upGameKeyEventHandler}))),
            (fun(Target_N65998) -> (erlang:get({Target_N65998, '$class'})):removeAt(Target_N65998, Index) end)(erlang:get({erlang:get({This, touchButtonRecognizer}), currentlyPressedTouchButtonSingleton}))
        end, lists:seq(((fun(Target_N66070) -> (erlang:get({Target_N66070, '$class'})):size(Target_N66070) end)(erlang:get({erlang:get({This, touchButtonRecognizer}), currentlyPressedTouchButtonSingleton})) - 1), 0, -1)).

