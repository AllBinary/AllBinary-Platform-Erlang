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
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration
% import org.allbinary.input.motion.gesture.configuration.MotionGestureConfigurationFactory
% import org.allbinary.input.motion.touch.action.DiagonalDownLeftTouchInputToGameKeyEventAction
% import org.allbinary.input.motion.touch.action.DiagonalDownRightTouchInputToGameKeyEventAction
% import org.allbinary.input.motion.touch.action.DiagonalUpLeftTouchInputToGameKeyEventAction
% import org.allbinary.input.motion.touch.action.DiagonalUpRightTouchInputToGameKeyEventAction
% import org.allbinary.input.motion.touch.action.DownTouchInputToGameKeyEventAction
% import org.allbinary.input.motion.touch.action.LeftTouchInputToGameKeyEventAction
% import org.allbinary.input.motion.touch.action.ReleaseTouchInputToGameKeyEventAction
% import org.allbinary.input.motion.touch.action.RightTouchInputToGameKeyEventAction
% import org.allbinary.input.motion.touch.action.UpTouchInputToGameKeyEventAction
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('CompleteMotionGestureInputToGameMotionGestureInput').
-allbinary_package('org.allbinary.input.motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CompleteMotionGestureInputToGameMotionGestureInput':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('CompleteMotionGestureInputToGameMotionGestureInput', instance)).

init(This) ->
        CommonStrings = 'CommonStrings':getInstance(),
        try
            'PreLogUtil':put("Compound Motion Gestures", This, erlang:get({CommonStrings, 'INIT'})),
            MotionGestureConfiguration = 'MotionGestureConfigurationFactory':getInstance(),
            TouchMotionGestureFactory = 'TouchMotionGestureFactory':getInstance(),
            erlang:put({local, ?MODULE, 'N66357', list}, 'BasicArrayListD':new()),
            (fun(Target_N66611) -> (erlang:get({Target_N66611, '$class'})):add(Target_N66611, erlang:get({TouchMotionGestureFactory, 'DIAGONAL_DOWN_LEFT'})) end)(erlang:get({local, ?MODULE, 'N66357', list})),
            (erlang:get({MotionGestureConfiguration, '$class'})):addMotionGestureAction(MotionGestureConfiguration, erlang:get({local, ?MODULE, 'N66357', list}), 'DiagonalDownLeftTouchInputToGameKeyEventAction':getInstance()),
            erlang:put({local, ?MODULE, 'N66357', list}, 'BasicArrayListD':new()),
            (fun(Target_N66726) -> (erlang:get({Target_N66726, '$class'})):add(Target_N66726, erlang:get({TouchMotionGestureFactory, 'DIAGONAL_DOWN_RIGHT'})) end)(erlang:get({local, ?MODULE, 'N66357', list})),
            (erlang:get({MotionGestureConfiguration, '$class'})):addMotionGestureAction(MotionGestureConfiguration, erlang:get({local, ?MODULE, 'N66357', list}), 'DiagonalDownRightTouchInputToGameKeyEventAction':getInstance()),
            erlang:put({local, ?MODULE, 'N66357', list}, 'BasicArrayListD':new()),
            (fun(Target_N66841) -> (erlang:get({Target_N66841, '$class'})):add(Target_N66841, erlang:get({TouchMotionGestureFactory, 'DIAGONAL_UP_LEFT'})) end)(erlang:get({local, ?MODULE, 'N66357', list})),
            (erlang:get({MotionGestureConfiguration, '$class'})):addMotionGestureAction(MotionGestureConfiguration, erlang:get({local, ?MODULE, 'N66357', list}), 'DiagonalUpLeftTouchInputToGameKeyEventAction':getInstance()),
            erlang:put({local, ?MODULE, 'N66357', list}, 'BasicArrayListD':new()),
            (fun(Target_N66956) -> (erlang:get({Target_N66956, '$class'})):add(Target_N66956, erlang:get({TouchMotionGestureFactory, 'DIAGONAL_UP_RIGHT'})) end)(erlang:get({local, ?MODULE, 'N66357', list})),
            (erlang:get({MotionGestureConfiguration, '$class'})):addMotionGestureAction(MotionGestureConfiguration, erlang:get({local, ?MODULE, 'N66357', list}), 'DiagonalUpRightTouchInputToGameKeyEventAction':getInstance()),
            erlang:put({local, ?MODULE, 'N66357', list}, 'BasicArrayListD':new()),
            (fun(Target_N67071) -> (erlang:get({Target_N67071, '$class'})):add(Target_N67071, erlang:get({TouchMotionGestureFactory, 'LEFT'})) end)(erlang:get({local, ?MODULE, 'N66357', list})),
            (erlang:get({MotionGestureConfiguration, '$class'})):addMotionGestureAction(MotionGestureConfiguration, erlang:get({local, ?MODULE, 'N66357', list}), 'LeftTouchInputToGameKeyEventAction':getInstance()),
            erlang:put({local, ?MODULE, 'N66357', list}, 'BasicArrayListD':new()),
            (fun(Target_N67186) -> (erlang:get({Target_N67186, '$class'})):add(Target_N67186, erlang:get({TouchMotionGestureFactory, 'RIGHT'})) end)(erlang:get({local, ?MODULE, 'N66357', list})),
            (erlang:get({MotionGestureConfiguration, '$class'})):addMotionGestureAction(MotionGestureConfiguration, erlang:get({local, ?MODULE, 'N66357', list}), 'RightTouchInputToGameKeyEventAction':getInstance()),
            erlang:put({local, ?MODULE, 'N66357', list}, 'BasicArrayListD':new()),
            (fun(Target_N67301) -> (erlang:get({Target_N67301, '$class'})):add(Target_N67301, erlang:get({TouchMotionGestureFactory, 'DOWN'})) end)(erlang:get({local, ?MODULE, 'N66357', list})),
            (erlang:get({MotionGestureConfiguration, '$class'})):addMotionGestureAction(MotionGestureConfiguration, erlang:get({local, ?MODULE, 'N66357', list}), 'DownTouchInputToGameKeyEventAction':getInstance()),
            erlang:put({local, ?MODULE, 'N66357', list}, 'BasicArrayListD':new()),
            (fun(Target_N67416) -> (erlang:get({Target_N67416, '$class'})):add(Target_N67416, erlang:get({TouchMotionGestureFactory, 'UP'})) end)(erlang:get({local, ?MODULE, 'N66357', list})),
            (erlang:get({MotionGestureConfiguration, '$class'})):addMotionGestureAction(MotionGestureConfiguration, erlang:get({local, ?MODULE, 'N66357', list}), 'UpTouchInputToGameKeyEventAction':getInstance()),
            erlang:put({local, ?MODULE, 'N66357', list}, 'BasicArrayListD':new()),
            (fun(Target_N67531) -> (erlang:get({Target_N67531, '$class'})):add(Target_N67531, erlang:get({TouchMotionGestureFactory, 'RELEASED'})) end)(erlang:get({local, ?MODULE, 'N66357', list})),
            (erlang:get({MotionGestureConfiguration, '$class'})):addMotionGestureAction(MotionGestureConfiguration, erlang:get({local, ?MODULE, 'N66357', list}), 'ReleaseTouchInputToGameKeyEventAction':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67629) -> (erlang:get({Target_N67629, '$class'})):put(Target_N67629, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'INIT'}), E) end)(erlang:get({This, logUtil}))
        end.

