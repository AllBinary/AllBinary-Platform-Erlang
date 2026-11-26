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
% package org.allbinary.input.motion
% import org.allbinary.input.motion.button.TouchButtonRecognizer

-module('OnlyTouchButtonRecognizer').
-allbinary_package('org.allbinary.input.motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['MotionRecognizer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MotionRecognizer', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, touchButtonRecognizer, undefined),
    erlang:put({This, touchButtonProcessing}, false),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'MotionRecognizer':'$init'(This),
    init_fields(This),
        erlang:put({This, touchButtonRecognizer}, 'TouchButtonRecognizer':new()).

% throws Exception
processStartMotionEvent(This, X, Y, DeviceId, Modifiers) when is_integer(X), is_integer(Y), is_integer(DeviceId), is_integer(Modifiers) ->
        case (fun(Target_N65762) -> (erlang:get({Target_N65762, '$class'})):pressTouchButtonInput(Target_N65762, X, Y, DeviceId) end)(erlang:get({This, touchButtonRecognizer})) of
            true ->
            erlang:put({This, touchButtonProcessing}, true);
            false -> ok
        end;
processStartMotionEvent(This, Argument1, Argument2, Argument3, Argument4) ->
    'MotionRecognizer':processStartMotionEvent(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
processEndMotionEvent(This, X, Y, DeviceId, Modifiers) when is_integer(X), is_integer(Y), is_integer(DeviceId), is_integer(Modifiers) ->
        try
        case erlang:get({This, touchButtonProcessing}) of
            true ->
            erlang:put({This, touchButtonProcessing}, false);
            false -> ok
        end,
        case (fun(Target_N65995) -> (erlang:get({Target_N65995, '$class'})):releaseTouchButtonInput(Target_N65995, X, Y, DeviceId) end)(erlang:get({This, touchButtonRecognizer})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
processEndMotionEvent(This, Argument1, Argument2, Argument3, Argument4) ->
    'MotionRecognizer':processEndMotionEvent(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
processDraggedMotionEvent(This, X, Y, DeviceId, Modifiers) when is_integer(X), is_integer(Y), is_integer(DeviceId), is_integer(Modifiers) ->
        case erlang:get({This, touchButtonProcessing}) of
            true ->
            (fun(Target_N66181) -> (erlang:get({Target_N66181, '$class'})):pressTouchButtonInput(Target_N66181, X, Y, DeviceId) end)(erlang:get({This, touchButtonRecognizer}));
            false -> ok
        end;
processDraggedMotionEvent(This, Argument1, Argument2, Argument3, Argument4) ->
    'MotionRecognizer':processDraggedMotionEvent(This, Argument1, Argument2, Argument3, Argument4).

