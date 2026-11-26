%
% AllBinary Open License Version 1
% Copyright (c) 2009 AllBinary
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
% package org.allbinary.android.input.motion
% import android.view.MotionEvent
% import org.allbinary.game.input.motion.action.SingleKeyPressGameKeyFromMotionGestureEventListener
% import org.allbinary.input.motion.trackball.action.DownTrackballInputToGameKeyEventAction
% import org.allbinary.input.motion.trackball.action.LeftTrackballInputToGameKeyEventAction
% import org.allbinary.input.motion.trackball.action.RightTrackballInputToGameKeyEventAction
% import org.allbinary.input.motion.trackball.action.UpTrackballInputToGameKeyEventAction
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('TrackballGameInputMotionEventProcessor').
-allbinary_package('org.allbinary.android.input.motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['MotionEventProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MotionEventProcessor', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'PROCESSOR'}, 'TrackballGameInputMotionEventProcessor':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, listener}, 'SingleKeyPressGameKeyFromMotionGestureEventListener':new()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TrackballGameInputMotionEventProcessor', 'PROCESSOR')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'MotionEventProcessor':'$init'(This),
    init_fields(This),
        ok.

process(This, MotionEvent) ->
        try
            X = (erlang:get({MotionEvent, '$class'})):getX(MotionEvent),
            Y = (erlang:get({MotionEvent, '$class'})):getY(MotionEvent),
            case (X < 0.0) of
                true ->
                (fun(Target_N66347) -> (erlang:get({Target_N66347, '$class'})):onCompleteMotionGestureInputEvent(Target_N66347, 'LeftTrackballInputToGameKeyEventAction':getInstance()) end)(erlang:get({This, listener}));
                false ->
                case (X > 0.0) of
                true ->
                (fun(Target_N66297) -> (erlang:get({Target_N66297, '$class'})):onCompleteMotionGestureInputEvent(Target_N66297, 'RightTrackballInputToGameKeyEventAction':getInstance()) end)(erlang:get({This, listener}));
                false -> ok
            end
            end,
            case (Y < 0.0) of
                true ->
                (fun(Target_N66491) -> (erlang:get({Target_N66491, '$class'})):onCompleteMotionGestureInputEvent(Target_N66491, 'UpTrackballInputToGameKeyEventAction':getInstance()) end)(erlang:get({This, listener}));
                false ->
                case (Y > 0.0) of
                true ->
                (fun(Target_N66441) -> (erlang:get({Target_N66441, '$class'})):onCompleteMotionGestureInputEvent(Target_N66441, 'DownTrackballInputToGameKeyEventAction':getInstance()) end)(erlang:get({This, listener}));
                false -> ok
            end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66548) -> (erlang:get({Target_N66548, '$class'})):put(Target_N66548, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end.

