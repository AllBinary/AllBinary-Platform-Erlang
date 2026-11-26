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
% package org.allbinary.collision
% import java.awt.Rectangle
% import org.allbinary.graphics.GPoint

-module('RectangleCollisionUtil').
-allbinary_package('org.allbinary.collision').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

isCollision(Rectangle, Point) ->
        try
        case (((((erlang:get({Point, '$class'})):getX(Point) > ((trunc(erlang:get({Rectangle, x})) + (erlang:get({Rectangle, '$class'})):getWidth(Rectangle)))) orelse ((erlang:get({Point, '$class'})):getY(Point) > ((trunc(erlang:get({Rectangle, y})) + (erlang:get({Rectangle, '$class'})):getHeight(Rectangle))))) orelse ((erlang:get({Point, '$class'})):getX(Point) < erlang:get({Rectangle, x}))) orelse ((erlang:get({Point, '$class'})):getY(Point) < erlang:get({Rectangle, y}))) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
% unreachable Java overload isCollision(Rectangle rectangle1, Rectangle rectangle2) has the same guards as an earlier clause
.

isCollision__LRectangle_2LGPoint_2(Rectangle, Point) ->
        try
        case (((((erlang:get({Point, '$class'})):getX(Point) > ((trunc(erlang:get({Rectangle, x})) + (erlang:get({Rectangle, '$class'})):getWidth(Rectangle)))) orelse ((erlang:get({Point, '$class'})):getY(Point) > ((trunc(erlang:get({Rectangle, y})) + (erlang:get({Rectangle, '$class'})):getHeight(Rectangle))))) orelse ((erlang:get({Point, '$class'})):getX(Point) < erlang:get({Rectangle, x}))) orelse ((erlang:get({Point, '$class'})):getY(Point) < erlang:get({Rectangle, y}))) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isCollision__LRectangle_2LRectangle_2(Rectangle1, Rectangle2) ->
        'RectangleCollisionUtil':isCollision(erlang:get({Rectangle1, x}), erlang:get({Rectangle1, y}), (erlang:get({Rectangle1, x}) + erlang:get({Rectangle1, width})), (erlang:get({Rectangle1, y}) + erlang:get({Rectangle1, height})), erlang:get({Rectangle2, x}), erlang:get({Rectangle2, y}), (erlang:get({Rectangle2, x}) + erlang:get({Rectangle2, width})), (erlang:get({Rectangle2, y}) + erlang:get({Rectangle2, height}))).


isCollision(RectX1, RectY1, RectX2, RectY2, Rect2X1, Rect2Y1, Rect2X2, Rect2Y2) when is_integer(RectX1), is_integer(RectY1), is_integer(RectX2), is_integer(RectY2), is_integer(Rect2X1), is_integer(Rect2Y1), is_integer(Rect2X2), is_integer(Rect2Y2) ->
        try
        case ((((Rect2X1 >= RectX2) orelse (Rect2Y1 >= RectY2)) orelse (Rect2X2 =< RectX1)) orelse (Rect2Y2 =< RectY1)) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

