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
% package org.allbinary.input.motion.touch.action
% import org.allbinary.game.input.PlatformInputMappingFactory
% import org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.logic.NullUtil

-module('DiagonalDownRightTouchInputToGameKeyEventAction').
-allbinary_package('org.allbinary.input.motion.touch.action').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GameKeyCompleteMotionGestureInputEvent']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameKeyCompleteMotionGestureInputEvent', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('DiagonalDownRightTouchInputToGameKeyEventAction', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('DiagonalDownRightTouchInputToGameKeyEventAction', instance), 'DiagonalDownRightTouchInputToGameKeyEventAction':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('DiagonalDownRightTouchInputToGameKeyEventAction', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'GameKeyCompleteMotionGestureInputEvent':'$init'(This, "Diagonal Down Right Action", erlang:get({'TouchMotionGestureFactory':getInstance(), 'DIAGONAL_DOWN_RIGHT'}), (fun(Target_N65993) -> (erlang:get({Target_N65993, '$class'})):getInputMapping(Target_N65993) end)((fun(Target_N66000) -> (erlang:get({Target_N66000, '$class'})):getPersistentInputMappingInstance(Target_N66000) end)('PlatformInputMappingFactory':getInstance()))),
        init_fields(This).

