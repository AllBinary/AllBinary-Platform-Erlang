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
% import org.allbinary.game.input.event.DownGameKeyEventHandler
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.input.event.UpGameKeyEventHandler
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.Rectangle
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.util.BasicArrayList

-module('TouchButtonRecognizer').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, rectangleCollisionUtil}, 'RectangleCollisionUtil':getInstance()),
    erlang:put({This, upGameKeyEventHandler}, 'UpGameKeyEventHandler':getInstance()),
    erlang:put({This, downGameKeyEventHandler}, 'DownGameKeyEventHandler':getInstance()),
    erlang:put({This, lastPressedTouchButtonInput}, erlang:get({'BasicTouchInputFactory':getInstance(), 'NONE'})),
    erlang:put({This, currentlyPressedTouchButtonSingleton}, 'CurrentlyPressedTouchButtonSingleton':getInstance()),
    allbinary_java:init_field(This, releaseHelper, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        case (fun(Target_N66177) -> (erlang:get({Target_N66177, '$class'})):isMultiTouch(Target_N66177) end)('TouchScreenFactory':getInstance()) of
            true ->
            erlang:put({This, releaseHelper}, 'MultitouchReleaseHelper':new(This));
            false ->
            erlang:put({This, releaseHelper}, 'ReleaseHelper':new(This))
        end.

% throws Exception
processRelease(This, TouchButtonInput, DeviceId) when is_integer(DeviceId) ->
        (fun(Target_N66325) -> (erlang:get({Target_N66325, '$class'})):release(Target_N66325, TouchButtonInput, DeviceId) end)(erlang:get({This, releaseHelper})),
        GameKeyEvent = (erlang:get({TouchButtonInput, '$class'})):getGameKeyEvent(TouchButtonInput),
        (fun(Target_N66425) -> (erlang:get({Target_N66425, '$class'})):fireEvent(Target_N66425, GameKeyEvent) end)(erlang:get({This, upGameKeyEventHandler})),
        (fun(Target_N66459) -> (erlang:get({Target_N66459, '$class'})):fireEvent(Target_N66459, GameKeyEvent) end)((fun(Target_N66466) -> (erlang:get({Target_N66466, '$class'})):getInstanceForDevice(Target_N66466, DeviceId) end)(erlang:get({This, upGameKeyEventHandler}))),
        (fun(Target_N66512) -> (erlang:get({Target_N66512, '$class'})):remove(Target_N66512, TouchButtonInput) end)(erlang:get({This, currentlyPressedTouchButtonSingleton})).

% throws Exception
releaseTouchButtonInput(This, X, Y, DeviceId) when is_integer(X), is_integer(Y), is_integer(DeviceId) ->
        try
        erlang:put({local, ?MODULE, 'N66615', touchButtonInput}, erlang:get({This, lastPressedTouchButtonInput})),
        case (fun(Target_N66668) -> (erlang:get({Target_N66668, '$class'})):contains(Target_N66668, erlang:get({local, ?MODULE, 'N66615', touchButtonInput})) end)(erlang:get({This, currentlyPressedTouchButtonSingleton})) of
            true ->
            erlang:put({This, lastPressedTouchButtonInput}, erlang:get({'BasicTouchInputFactory':getInstance(), 'NONE'})),
            (erlang:get({This, '$class'})):processRelease(This, erlang:get({local, ?MODULE, 'N66615', touchButtonInput}), DeviceId),
            throw({'$return', true});
            false ->
            List = (fun(Target_N66725) -> (erlang:get({Target_N66725, '$class'})):getList(Target_N66725) end)('TouchButtonFactory':getInstance()),
            erlang:put({local, ?MODULE, 'N66615', rectangle}, undefined),
            erlang:put({local, ?MODULE, 'N66615', point}, undefined),
            erlang:put({local, ?MODULE, 'N66615', touchButton}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66615', touchButton}, array:get(Index, erlang:get({List, objectArray}))),
                erlang:put({local, ?MODULE, 'N66615', rectangle}, (fun(Target_N66926) -> (erlang:get({Target_N66926, '$class'})):getRectangle(Target_N66926) end)(erlang:get({local, ?MODULE, 'N66615', touchButton}))),
                erlang:put({local, ?MODULE, 'N66615', point}, (fun(Target_N66959) -> (erlang:get({Target_N66959, '$class'})):getPoint(Target_N66959) end)(erlang:get({local, ?MODULE, 'N66615', rectangle}))),
                case (fun(Target_N66980) -> (erlang:get({Target_N66980, '$class'})):isInside(Target_N66980, (fun(Target_N67000) -> (erlang:get({Target_N67000, '$class'})):getX(Target_N67000) end)(erlang:get({local, ?MODULE, 'N66615', point})), (fun(Target_N67016) -> (erlang:get({Target_N67016, '$class'})):getY(Target_N67016) end)(erlang:get({local, ?MODULE, 'N66615', point})), (fun(Target_N67032) -> (erlang:get({Target_N67032, '$class'})):getMaxX(Target_N67032) end)(erlang:get({local, ?MODULE, 'N66615', rectangle})), (fun(Target_N67048) -> (erlang:get({Target_N67048, '$class'})):getMaxY(Target_N67048) end)(erlang:get({local, ?MODULE, 'N66615', rectangle})), X, Y) end)(erlang:get({This, rectangleCollisionUtil})) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66615', touchButtonInput}, (fun(Target_N67102) -> (erlang:get({Target_N67102, '$class'})):getTouchButtonInput(Target_N67102) end)(erlang:get({local, ?MODULE, 'N66615', touchButton}))),
                    (erlang:get({This, '$class'})):processRelease(This, erlang:get({local, ?MODULE, 'N66615', touchButtonInput}), DeviceId),
                    throw({'$return', true});
                    false -> ok
                end
            end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1))
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
pressTouchButtonInput(This, X, Y, DeviceId) when is_integer(X), is_integer(Y), is_integer(DeviceId) ->
        try
        List = (fun(Target_N67465) -> (erlang:get({Target_N67465, '$class'})):getList(Target_N67465) end)('TouchButtonFactory':getInstance()),
        erlang:put({local, ?MODULE, 'N67439', rectangle}, undefined),
        erlang:put({local, ?MODULE, 'N67439', point}, undefined),
        erlang:put({local, ?MODULE, 'N67439', touchButton}, undefined),
        erlang:put({local, ?MODULE, 'N67439', touchButtonInput}, undefined),
        erlang:put({local, ?MODULE, 'N67439', gameKeyEvent}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67439', touchButton}, array:get(Index, erlang:get({List, objectArray}))),
            erlang:put({local, ?MODULE, 'N67439', rectangle}, (fun(Target_N67724) -> (erlang:get({Target_N67724, '$class'})):getRectangle(Target_N67724) end)(erlang:get({local, ?MODULE, 'N67439', touchButton}))),
            erlang:put({local, ?MODULE, 'N67439', point}, (fun(Target_N67757) -> (erlang:get({Target_N67757, '$class'})):getPoint(Target_N67757) end)(erlang:get({local, ?MODULE, 'N67439', rectangle}))),
            case (fun(Target_N67778) -> (erlang:get({Target_N67778, '$class'})):isInside(Target_N67778, (fun(Target_N67798) -> (erlang:get({Target_N67798, '$class'})):getX(Target_N67798) end)(erlang:get({local, ?MODULE, 'N67439', point})), (fun(Target_N67814) -> (erlang:get({Target_N67814, '$class'})):getY(Target_N67814) end)(erlang:get({local, ?MODULE, 'N67439', point})), (fun(Target_N67830) -> (erlang:get({Target_N67830, '$class'})):getMaxX(Target_N67830) end)(erlang:get({local, ?MODULE, 'N67439', rectangle})), (fun(Target_N67846) -> (erlang:get({Target_N67846, '$class'})):getMaxY(Target_N67846) end)(erlang:get({local, ?MODULE, 'N67439', rectangle})), X, Y) end)(erlang:get({This, rectangleCollisionUtil})) of
                true ->
                erlang:put({local, ?MODULE, 'N67439', touchButtonInput}, (fun(Target_N67900) -> (erlang:get({Target_N67900, '$class'})):getTouchButtonInput(Target_N67900) end)(erlang:get({local, ?MODULE, 'N67439', touchButton}))),
                case (not (fun(Target_N67925) -> (erlang:get({Target_N67925, '$class'})):contains(Target_N67925, erlang:get({local, ?MODULE, 'N67439', touchButtonInput})) end)(erlang:get({This, currentlyPressedTouchButtonSingleton}))) of
                    true ->
                    (fun(Target_N67964) -> (erlang:get({Target_N67964, '$class'})):release(Target_N67964, erlang:get({local, ?MODULE, 'N67439', touchButtonInput}), DeviceId) end)(erlang:get({This, releaseHelper})),
                    erlang:put({This, lastPressedTouchButtonInput}, erlang:get({local, ?MODULE, 'N67439', touchButtonInput})),
                    (fun(Target_N68038) -> (erlang:get({Target_N68038, '$class'})):add(Target_N68038, erlang:get({local, ?MODULE, 'N67439', touchButtonInput})) end)(erlang:get({This, currentlyPressedTouchButtonSingleton})),
                    erlang:put({local, ?MODULE, 'N67439', gameKeyEvent}, (fun(Target_N68084) -> (erlang:get({Target_N68084, '$class'})):getGameKeyEvent(Target_N68084) end)(erlang:get({local, ?MODULE, 'N67439', touchButtonInput}))),
                    (fun(Target_N68109) -> (erlang:get({Target_N68109, '$class'})):fireEvent(Target_N68109, erlang:get({local, ?MODULE, 'N67439', gameKeyEvent})) end)(erlang:get({This, downGameKeyEventHandler})),
                    (fun(Target_N68143) -> (erlang:get({Target_N68143, '$class'})):fireEvent(Target_N68143, erlang:get({local, ?MODULE, 'N67439', gameKeyEvent})) end)((fun(Target_N68150) -> (erlang:get({Target_N68150, '$class'})):getInstanceForDevice(Target_N68150, DeviceId) end)(erlang:get({This, downGameKeyEventHandler})));
                    false -> ok
                end,
                throw({'$return', true});
                false -> ok
            end
        end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

