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
% package org.allbinary.input.automation.module
% import java.awt.Color
% import java.awt.Rectangle
% import java.awt.image.BufferedImage
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.collision.RectangleCollisionUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface

-module('ImageComparatorConstraints').
-allbinary_package('org.allbinary.input.automation.module').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ImageComparatorConstraintsInterface
-allbinary_implements(['ImageComparatorConstraintsInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, avoidVector, undefined),
    allbinary_java:init_field(This, maxNonMatchingPixelDeltas, 0),
    allbinary_java:init_field(This, doImageComparisonEveryNthFrame, 0),
    ok.


new(DoImageComparisonEveryNthFrame) when is_integer(DoImageComparisonEveryNthFrame) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DoImageComparisonEveryNthFrame),
    This.

'$init'(This, DoImageComparisonEveryNthFrame) when is_integer(DoImageComparisonEveryNthFrame) ->
    init_fields(This),
        erlang:put({This, doImageComparisonEveryNthFrame}, DoImageComparisonEveryNthFrame),
        (erlang:get({This, '$class'})):setAvoidVector(This, 'BasicArrayListD':new()).

getAvoidVector(This) ->
        erlang:get({This, avoidVector}).

isColorAllowed(This, Frame, Point, Color) when is_integer(Frame) ->
        erlang:error({'RuntimeException'}).

isCollisionWithAvoidRectangles(This, Rectangle) ->
        erlang:put({local, ?MODULE, 'N66199', isCollsionWithAvoidRectangles}, false),
        AvoidVector = (erlang:get({This, '$class'})):getAvoidVector(This),
        Size = (erlang:get({AvoidVector, '$class'})):size(AvoidVector),
        lists:foreach(fun(Index) ->
            AvoidRectangle = (erlang:get({AvoidVector, '$class'})):get(AvoidVector, Index),
            case 'RectangleCollisionUtil':isCollision(AvoidRectangle, Rectangle) of
                true ->
                erlang:put({local, ?MODULE, 'N66199', isCollsionWithAvoidRectangles}, true);
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N66199', isCollsionWithAvoidRectangles})
% unreachable Java overload isCollisionWithAvoidRectangles(GPoint point) has the same guards as an earlier clause
.

isCollisionWithAvoidRectangles__LRectangle_2(This, Rectangle) ->
        erlang:put({local, ?MODULE, 'N66199', isCollsionWithAvoidRectangles}, false),
        AvoidVector = (erlang:get({This, '$class'})):getAvoidVector(This),
        Size = (erlang:get({AvoidVector, '$class'})):size(AvoidVector),
        lists:foreach(fun(Index) ->
            AvoidRectangle = (erlang:get({AvoidVector, '$class'})):get(AvoidVector, Index),
            case 'RectangleCollisionUtil':isCollision(AvoidRectangle, Rectangle) of
                true ->
                erlang:put({local, ?MODULE, 'N66199', isCollsionWithAvoidRectangles}, true);
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N66199', isCollsionWithAvoidRectangles}).

isCollisionWithAvoidRectangles__LGPoint_2(This, Point) ->
        erlang:put({local, ?MODULE, 'N66586', isCollsionWithAvoidRectangles}, false),
        AvoidVector = (erlang:get({This, '$class'})):getAvoidVector(This),
        Size = (erlang:get({AvoidVector, '$class'})):size(AvoidVector),
        try lists:foreach(fun(Index) ->
            AvoidRectangle = (erlang:get({AvoidVector, '$class'})):get(AvoidVector, Index),
            case 'RectangleCollisionUtil':isCollision(AvoidRectangle, Point) of
                true ->
                erlang:put({local, ?MODULE, 'N66586', isCollsionWithAvoidRectangles}, true),
                throw('$break');
                false -> ok
            end
        end, lists:seq(0, Size - 1)) catch throw:'$break' -> ok end,
        erlang:get({local, ?MODULE, 'N66586', isCollsionWithAvoidRectangles}).


setAvoidVector(This, AvoidVector) ->
        erlang:put({This, avoidVector}, AvoidVector).

getMaxNonMatchingPixelDeltas(This) ->
        erlang:get({This, maxNonMatchingPixelDeltas}).

setMaxNonMatchingPixelDeltas(This, MaxNonMatchingPixelDeltas) when is_integer(MaxNonMatchingPixelDeltas) ->
        erlang:put({This, maxNonMatchingPixelDeltas}, MaxNonMatchingPixelDeltas).

isFrameAllowed(This, Frame) when is_integer(Frame) ->
        try
        Remainder = ((((Frame + 1)) rem erlang:get({This, doImageComparisonEveryNthFrame}))),
        (fun(Target_N67234) -> (erlang:get({Target_N67234, '$class'})):putF(Target_N67234, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([" Frame: ", Frame]), " remainder: "]), Remainder]), " this.doImageComparisonEveryNthFrame: "]), erlang:get({This, doImageComparisonEveryNthFrame})]), This, "isCollisionWithAvoidRectangles") end)(erlang:get({This, logUtil})),
        case (Remainder =:= 0) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
isImageValid(This, BufferedImage) ->
        erlang:error({'RuntimeException'}).

log(This) ->
        AvoidVector = (erlang:get({This, '$class'})):getAvoidVector(This),
        Size = (erlang:get({AvoidVector, '$class'})):size(AvoidVector),
        lists:foreach(fun(Index) ->
            AvoidRectangle = (erlang:get({AvoidVector, '$class'})):get(AvoidVector, Index),
            (fun(Target_N67662) -> (erlang:get({Target_N67662, '$class'})):putF(Target_N67662, allbinary_java:string_concat(["Avoid Rectangle: ", AvoidRectangle]), This, "log") end)(erlang:get({This, logUtil}))
        end, lists:seq(0, Size - 1)).

