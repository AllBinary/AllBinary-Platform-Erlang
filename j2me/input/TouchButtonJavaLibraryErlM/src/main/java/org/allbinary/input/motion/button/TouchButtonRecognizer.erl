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
% import org.allbinary.graphics.GameRectangle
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
        case (fun(Target_N66178) -> (erlang:get({Target_N66178, '$class'})):isMultiTouch(Target_N66178) end)('TouchScreenFactory':getInstance()) of
            true ->
            erlang:put({This, releaseHelper}, 'MultitouchReleaseHelper':new(This));
            false ->
            erlang:put({This, releaseHelper}, 'ReleaseHelper':new(This))
        end.

% throws Exception
processRelease(This, TouchButtonInput, DeviceId) when is_integer(DeviceId) ->
        (fun(Target_N66326) -> (erlang:get({Target_N66326, '$class'})):release(Target_N66326, TouchButtonInput, DeviceId) end)(erlang:get({This, releaseHelper})),
        GameKeyEvent = (erlang:get({TouchButtonInput, '$class'})):getGameKeyEvent(TouchButtonInput),
        (fun(Target_N66426) -> (erlang:get({Target_N66426, '$class'})):fireEvent(Target_N66426, GameKeyEvent) end)(erlang:get({This, upGameKeyEventHandler})),
        (fun(Target_N66460) -> (erlang:get({Target_N66460, '$class'})):fireEvent(Target_N66460, GameKeyEvent) end)((fun(Target_N66467) -> (erlang:get({Target_N66467, '$class'})):getInstanceForDevice(Target_N66467, DeviceId) end)(erlang:get({This, upGameKeyEventHandler}))),
        (fun(Target_N66513) -> (erlang:get({Target_N66513, '$class'})):remove(Target_N66513, TouchButtonInput) end)(erlang:get({This, currentlyPressedTouchButtonSingleton})).

% throws Exception
releaseTouchButtonInput(This, X, Y, DeviceId) when is_integer(X), is_integer(Y), is_integer(DeviceId) ->
        try
        erlang:put({local, ?MODULE, 'N66616', touchButtonInput}, erlang:get({This, lastPressedTouchButtonInput})),
        case (fun(Target_N66669) -> (erlang:get({Target_N66669, '$class'})):contains(Target_N66669, erlang:get({local, ?MODULE, 'N66616', touchButtonInput})) end)(erlang:get({This, currentlyPressedTouchButtonSingleton})) of
            true ->
            erlang:put({This, lastPressedTouchButtonInput}, erlang:get({'BasicTouchInputFactory':getInstance(), 'NONE'})),
            (erlang:get({This, '$class'})):processRelease(This, erlang:get({local, ?MODULE, 'N66616', touchButtonInput}), DeviceId),
            throw({'$return', true});
            false ->
            List = (fun(Target_N66726) -> (erlang:get({Target_N66726, '$class'})):getList(Target_N66726) end)('TouchButtonFactory':getInstance()),
            erlang:put({local, ?MODULE, 'N66616', rectangle}, undefined),
            erlang:put({local, ?MODULE, 'N66616', point}, undefined),
            erlang:put({local, ?MODULE, 'N66616', touchButton}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66616', touchButton}, array:get(Index, erlang:get({List, objectArray}))),
                erlang:put({local, ?MODULE, 'N66616', rectangle}, (fun(Target_N66928) -> (erlang:get({Target_N66928, '$class'})):getRectangle(Target_N66928) end)(erlang:get({local, ?MODULE, 'N66616', touchButton}))),
                erlang:put({local, ?MODULE, 'N66616', point}, (fun(Target_N66961) -> (erlang:get({Target_N66961, '$class'})):getPoint(Target_N66961) end)(erlang:get({local, ?MODULE, 'N66616', rectangle}))),
                case (fun(Target_N66982) -> (erlang:get({Target_N66982, '$class'})):isInside(Target_N66982, (fun(Target_N67002) -> (erlang:get({Target_N67002, '$class'})):getX(Target_N67002) end)(erlang:get({local, ?MODULE, 'N66616', point})), (fun(Target_N67018) -> (erlang:get({Target_N67018, '$class'})):getY(Target_N67018) end)(erlang:get({local, ?MODULE, 'N66616', point})), (fun(Target_N67034) -> (erlang:get({Target_N67034, '$class'})):getMaxX(Target_N67034) end)(erlang:get({local, ?MODULE, 'N66616', rectangle})), (fun(Target_N67050) -> (erlang:get({Target_N67050, '$class'})):getMaxY(Target_N67050) end)(erlang:get({local, ?MODULE, 'N66616', rectangle})), X, Y) end)(erlang:get({This, rectangleCollisionUtil})) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66616', touchButtonInput}, (fun(Target_N67104) -> (erlang:get({Target_N67104, '$class'})):getTouchButtonInput(Target_N67104) end)(erlang:get({local, ?MODULE, 'N66616', touchButton}))),
                    (erlang:get({This, '$class'})):processRelease(This, erlang:get({local, ?MODULE, 'N66616', touchButtonInput}), DeviceId),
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
        List = (fun(Target_N67467) -> (erlang:get({Target_N67467, '$class'})):getList(Target_N67467) end)('TouchButtonFactory':getInstance()),
        erlang:put({local, ?MODULE, 'N67441', rectangle}, undefined),
        erlang:put({local, ?MODULE, 'N67441', point}, undefined),
        erlang:put({local, ?MODULE, 'N67441', touchButton}, undefined),
        erlang:put({local, ?MODULE, 'N67441', touchButtonInput}, undefined),
        erlang:put({local, ?MODULE, 'N67441', gameKeyEvent}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67441', touchButton}, array:get(Index, erlang:get({List, objectArray}))),
            erlang:put({local, ?MODULE, 'N67441', rectangle}, (fun(Target_N67727) -> (erlang:get({Target_N67727, '$class'})):getRectangle(Target_N67727) end)(erlang:get({local, ?MODULE, 'N67441', touchButton}))),
            erlang:put({local, ?MODULE, 'N67441', point}, (fun(Target_N67760) -> (erlang:get({Target_N67760, '$class'})):getPoint(Target_N67760) end)(erlang:get({local, ?MODULE, 'N67441', rectangle}))),
            case (fun(Target_N67781) -> (erlang:get({Target_N67781, '$class'})):isInside(Target_N67781, (fun(Target_N67801) -> (erlang:get({Target_N67801, '$class'})):getX(Target_N67801) end)(erlang:get({local, ?MODULE, 'N67441', point})), (fun(Target_N67817) -> (erlang:get({Target_N67817, '$class'})):getY(Target_N67817) end)(erlang:get({local, ?MODULE, 'N67441', point})), (fun(Target_N67833) -> (erlang:get({Target_N67833, '$class'})):getMaxX(Target_N67833) end)(erlang:get({local, ?MODULE, 'N67441', rectangle})), (fun(Target_N67849) -> (erlang:get({Target_N67849, '$class'})):getMaxY(Target_N67849) end)(erlang:get({local, ?MODULE, 'N67441', rectangle})), X, Y) end)(erlang:get({This, rectangleCollisionUtil})) of
                true ->
                erlang:put({local, ?MODULE, 'N67441', touchButtonInput}, (fun(Target_N67903) -> (erlang:get({Target_N67903, '$class'})):getTouchButtonInput(Target_N67903) end)(erlang:get({local, ?MODULE, 'N67441', touchButton}))),
                case (not (fun(Target_N67928) -> (erlang:get({Target_N67928, '$class'})):contains(Target_N67928, erlang:get({local, ?MODULE, 'N67441', touchButtonInput})) end)(erlang:get({This, currentlyPressedTouchButtonSingleton}))) of
                    true ->
                    (fun(Target_N67967) -> (erlang:get({Target_N67967, '$class'})):release(Target_N67967, erlang:get({local, ?MODULE, 'N67441', touchButtonInput}), DeviceId) end)(erlang:get({This, releaseHelper})),
                    erlang:put({This, lastPressedTouchButtonInput}, erlang:get({local, ?MODULE, 'N67441', touchButtonInput})),
                    (fun(Target_N68041) -> (erlang:get({Target_N68041, '$class'})):add(Target_N68041, erlang:get({local, ?MODULE, 'N67441', touchButtonInput})) end)(erlang:get({This, currentlyPressedTouchButtonSingleton})),
                    erlang:put({local, ?MODULE, 'N67441', gameKeyEvent}, (fun(Target_N68087) -> (erlang:get({Target_N68087, '$class'})):getGameKeyEvent(Target_N68087) end)(erlang:get({local, ?MODULE, 'N67441', touchButtonInput}))),
                    (fun(Target_N68112) -> (erlang:get({Target_N68112, '$class'})):fireEvent(Target_N68112, erlang:get({local, ?MODULE, 'N67441', gameKeyEvent})) end)(erlang:get({This, downGameKeyEventHandler})),
                    (fun(Target_N68146) -> (erlang:get({Target_N68146, '$class'})):fireEvent(Target_N68146, erlang:get({local, ?MODULE, 'N67441', gameKeyEvent})) end)((fun(Target_N68153) -> (erlang:get({Target_N68153, '$class'})):getInstanceForDevice(Target_N68153, DeviceId) end)(erlang:get({This, downGameKeyEventHandler})));
                    false -> ok
                end,
                throw({'$return', true});
                false -> ok
            end
        end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

