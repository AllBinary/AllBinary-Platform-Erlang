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
% package org.allbinary.game.displayable.canvas
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.game.input.GameInputStrings
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.string.CommonSeps
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList

-module('PopupMenuInputProcessor').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicMenuInputProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicMenuInputProcessor', Function, Arguments).

init_fields(This) ->
    erlang:put({This, rectangleCollisionUtil}, 'RectangleCollisionUtil':getInstance()),
    erlang:put({This, 'CLICK_DELAY'}, 120),
    erlang:put({This, clickTimeHelper}, 'TimeDelayHelper':new(erlang:get({This, 'CLICK_DELAY'}))),
    allbinary_java:init_field(This, rectangle, undefined),
    ok.


new(GameKeyEventList, PlayerInputId, GameCanvas, Rectangle) when is_integer(PlayerInputId) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameKeyEventList, PlayerInputId, GameCanvas, Rectangle),
    This.

'$init'(This, GameKeyEventList, PlayerInputId, GameCanvas, Rectangle) when is_integer(PlayerInputId) ->
        'BasicMenuInputProcessor':'$init'(This, GameKeyEventList, PlayerInputId, GameCanvas),
        init_fields(This),
        erlang:put({This, rectangle}, Rectangle).

init(This, Rectangle) ->
        erlang:put({This, rectangle}, Rectangle).

% throws Exception
processInput(This, Key) when is_integer(Key) ->
        try
        case (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_STAR'))) of
            true ->
            GameCanvas = (erlang:get({This, '$class'})):getCanvas(This),
            (erlang:get({GameCanvas, '$class'})):toggleMenu(GameCanvas),
            throw({'$return', 1});
            false -> ok
        end,
        0
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
processInput(This, Argument1) ->
    'BasicMenuInputProcessor':processInput(This, Argument1).

% throws Exception
processInputList(This) ->
        try
        try
            MotionInputsIndex = (erlang:get({This, '$class'})):processMotionInputs(This),
            List = (erlang:get({This, '$class'})):getGameKeyEventList(This),
            Size = (erlang:get({List, '$class'})):size(List),
            erlang:put({local, ?MODULE, 'N66682', key}, 0),
            erlang:put({local, ?MODULE, 'N66682', gameKeyEvent}, undefined),
            try lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66682', gameKeyEvent}, array:get(Index, erlang:get({List, objectArray}))),
                case (erlang:get({local, ?MODULE, 'N66682', gameKeyEvent}) =/= undefined) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66682', key}, (fun(Target_N66988) -> (erlang:get({Target_N66988, '$class'})):getKey(Target_N66988) end)(erlang:get({local, ?MODULE, 'N66682', gameKeyEvent}))),
                    case ((erlang:get({This, '$class'})):processInput(This, erlang:get({local, ?MODULE, 'N66682', key})) =:= 1) of
                        true ->
                        throw('$break');
                        false -> ok
                    end;
                    false -> ok
                end
            end, lists:seq(0, Size - 1)) catch throw:'$break' -> ok end,
            (erlang:get({This, '$class'})):clear(This),
            case ((Size > 0) orelse (MotionInputsIndex >= 0)) of
                true ->
                throw({'$return', 1});
                false ->
                throw({'$return', (-1)})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67228) -> (erlang:get({Target_N67228, '$class'})):put(Target_N67228, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'GameInputStrings':getInstance(), 'PROCESS_INPUT'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', (-1)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processMotionInputs(This) ->
        LastIndex = ((fun(Target_N67410) -> (erlang:get({Target_N67410, '$class'})):size(Target_N67410) end)(erlang:get({This, motionGestureEventList})) - 1),
        case (LastIndex >= 0) of
            true ->
            MotionGestureEvent = array:get(LastIndex, erlang:get({erlang:get({This, motionGestureEventList}), objectArray})),
            (erlang:get({This, '$class'})):processMotionInput(This, MotionGestureEvent);
            false -> ok
        end,
        (fun(Target_N67580) -> (erlang:get({Target_N67580, '$class'})):clear(Target_N67580) end)(erlang:get({This, motionGestureEventList})),
        LastIndex.

% throws Exception
processMotionInput(This, MotionGestureEvent) ->
        try
        case (MotionGestureEvent =:= undefined) of
            true ->
            (fun(Target_N67680) -> (erlang:get({Target_N67680, '$class'})):putF(Target_N67680, "Exception: Bug", This, erlang:get({erlang:get({This, gameInputStrings}), 'PROCESS_MOTION_INPUT'})) end)(erlang:get({This, logUtil})),
            throw({'$return', ok});
            false -> ok
        end,
        TouchMotionGestureFactory = 'TouchMotionGestureFactory':getInstance(),
        MotionGestureInput = (erlang:get({MotionGestureEvent, '$class'})):getMotionGesture(MotionGestureEvent),
        case (MotionGestureInput =:= erlang:get({TouchMotionGestureFactory, 'RELEASED'})) of
            true ->
            Point = (erlang:get({MotionGestureEvent, '$class'})):getCurrentPoint(MotionGestureEvent),
            RectPoint = (fun(Target_N67934) -> (erlang:get({Target_N67934, '$class'})):getPoint(Target_N67934) end)(erlang:get({This, rectangle})),
            case (fun(Target_N67976) -> (erlang:get({Target_N67976, '$class'})):isInside(Target_N67976, (erlang:get({RectPoint, '$class'})):getX(RectPoint), (erlang:get({RectPoint, '$class'})):getY(RectPoint), ((fun(Target_N68032) -> (erlang:get({Target_N68032, '$class'})):getMaxX(Target_N68032) end)(erlang:get({This, rectangle})) + 20), (fun(Target_N68060) -> (erlang:get({Target_N68060, '$class'})):getMaxY(Target_N68060) end)(erlang:get({This, rectangle})), (erlang:get({Point, '$class'})):getX(Point), (erlang:get({Point, '$class'})):getY(Point)) end)(erlang:get({This, rectangleCollisionUtil})) of
                true ->
                case (fun(Target_N68121) -> (erlang:get({Target_N68121, '$class'})):isTimeTNT(Target_N68121) end)(erlang:get({This, clickTimeHelper})) of
                    true ->
                    GameCanvas = (erlang:get({This, '$class'})):getCanvas(This),
                    (erlang:get({GameCanvas, '$class'})):toggleMenu(GameCanvas);
                    false -> ok
                end;
                false -> ok
            end;
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

