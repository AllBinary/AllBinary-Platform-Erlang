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
% import java.awt.Dimension
% import java.awt.Rectangle
% import java.awt.image.BufferedImage
% import org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface

-module('MotionRectangleConstraints').
-allbinary_package('org.allbinary.input.automation.module').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements MotionRectangleConstraintsInterface
-allbinary_implements(['MotionRectangleConstraintsInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, minDimension, undefined),
    allbinary_java:init_field(This, maxDimension, undefined),
    allbinary_java:init_field(This, maxMotionRectangles, 0),
    allbinary_java:init_field(This, minArea, 0),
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

getMinDimension(This) ->
        erlang:get({This, minDimension}).

getMaxDimension(This) ->
        erlang:get({This, maxDimension}).

isTooSmall(This, Rectangle) ->
        try
        case ((erlang:get({Rectangle, width}) < erlang:get({(erlang:get({This, '$class'})):getMinDimension(This), width})) orelse (erlang:get({Rectangle, height}) < erlang:get({(erlang:get({This, '$class'})):getMinDimension(This), height}))) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isAreaTooSmall(This, Rectangle) ->
        try
        case ((erlang:get({Rectangle, width}) * erlang:get({Rectangle, height})) < (erlang:get({This, '$class'})):getMinArea(This)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isTooBig(This, Rectangle) ->
        try
        case ((erlang:get({Rectangle, width}) > erlang:get({(erlang:get({This, '$class'})):getMaxDimension(This), width})) orelse (erlang:get({Rectangle, height}) > erlang:get({(erlang:get({This, '$class'})):getMaxDimension(This), height}))) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
isValid(This, Frame, BufferedImage, Rectangle) ->
        erlang:error({'RuntimeException'}).

setMinDimension(This, MinDimension) ->
        erlang:put({This, minDimension}, MinDimension).

setMaxDimension(This, MaxDimension) ->
        erlang:put({This, maxDimension}, MaxDimension).

getMaxMotionRectangles(This) ->
        erlang:get({This, maxMotionRectangles}).

setMaxMotionRectangles(This, MaxMotionRectangles) when is_integer(MaxMotionRectangles) ->
        erlang:put({This, maxMotionRectangles}, MaxMotionRectangles).

getMinArea(This) ->
        erlang:get({This, minArea}).

setMinArea(This, MinArea) when is_integer(MinArea) ->
        erlang:put({This, minArea}, MinArea).

