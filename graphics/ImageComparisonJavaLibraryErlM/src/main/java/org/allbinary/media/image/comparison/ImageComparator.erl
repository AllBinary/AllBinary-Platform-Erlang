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
% package org.allbinary.media.image.comparison
% import java.awt.Color
% import java.awt.image.BufferedImage
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.color.ColorCacheFactory
% import org.allbinary.graphics.color.ColorCacheable
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.util.cache.AutomaticCacheInterface
% import org.allbinary.media.image.comparison.pixel.PixelDeltaFactory

-module('ImageComparator').
-allbinary_package('org.allbinary.media.image.comparison').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, imageComparatorConstraintsInterface, undefined),
    ok.


new(ImageComparatorConstraintsInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ImageComparatorConstraintsInterface),
    This.

'$init'(This, ImageComparatorConstraintsInterface) ->
    init_fields(This),
        erlang:put({This, imageComparatorConstraintsInterface}, ImageComparatorConstraintsInterface).

% throws Exception
process(This, ImageComparisonInfo, Point) ->
        IsCollsionWithAvoidRectangles = (fun(Target_N65981) -> (erlang:get({Target_N65981, '$class'})):isCollisionWithAvoidRectangles(Target_N65981, Point) end)(erlang:get({This, imageComparatorConstraintsInterface})),
        case (not IsCollsionWithAvoidRectangles) of
            true ->
            Rgb1 = (fun(Target_N66094) -> (erlang:get({Target_N66094, '$class'})):getRGB(Target_N66094, (erlang:get({Point, '$class'})):getX(Point), (erlang:get({Point, '$class'})):getY(Point)) end)(array:get(0, (erlang:get({ImageComparisonInfo, '$class'})):getBufferedImages(ImageComparisonInfo))),
            Rgb2 = (fun(Target_N66191) -> (erlang:get({Target_N66191, '$class'})):getRGB(Target_N66191, (erlang:get({Point, '$class'})):getX(Point), (erlang:get({Point, '$class'})):getY(Point)) end)(array:get(1, (erlang:get({ImageComparisonInfo, '$class'})):getBufferedImages(ImageComparisonInfo))),
            AutomaticCacheInterface = 'ColorCacheFactory':getInstance(),
            ColorInteger = allbinary_java:to_string(Rgb1),
            ColorCacheable = (erlang:get({AutomaticCacheInterface, '$class'})):get(AutomaticCacheInterface, ColorInteger),
            Color = (erlang:get({ColorCacheable, '$class'})):getColor(ColorCacheable),
            ColorInteger2 = allbinary_java:to_string(Rgb2),
            ColorCacheable2 = (erlang:get({AutomaticCacheInterface, '$class'})):get(AutomaticCacheInterface, ColorInteger),
            Color2 = (erlang:get({ColorCacheable, '$class'})):getColor(ColorCacheable),
            case ((fun(Target_N66703) -> (erlang:get({Target_N66703, '$class'})):isColorAllowed(Target_N66703, 0, Point, Color) end)(erlang:get({This, imageComparatorConstraintsInterface})) orelse (fun(Target_N66745) -> (erlang:get({Target_N66745, '$class'})):isColorAllowed(Target_N66745, 1, Point, Color2) end)(erlang:get({This, imageComparatorConstraintsInterface}))) of
                true ->
                case (erlang:abs((Rgb1 - Rgb2)) =< (erlang:get({ImageComparisonInfo, '$class'})):getTolerance(ImageComparisonInfo)) of
                    true ->
                    erlang:put({ImageComparisonInfo, pixelsThatMatch}, erlang:get({ImageComparisonInfo, pixelsThatMatch}) + 1);
                    false ->
                    (erlang:get({ImageComparisonInfo, '$class'})):add(ImageComparisonInfo, 'PixelDeltaFactory':getInstance((erlang:get({Point, '$class'})):getX(Point), (erlang:get({Point, '$class'})):getY(Point), Rgb1, Rgb2))
                end;
                false -> ok
            end;
            false ->
            erlang:put({ImageComparisonInfo, pixelsIgnored}, erlang:get({ImageComparisonInfo, pixelsIgnored}) + 1)
        end.

% throws Exception
compare(This, BufferedImage1, BufferedImage2, FrameOne, FrameTwo, Tolerance) when is_integer(Tolerance) ->
        (erlang:get({This, '$class'})):compare(This, BufferedImage1, BufferedImage2, FrameOne, FrameTwo, Tolerance, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})).

% throws Exception
compare(This, BufferedImage1, BufferedImage2, FrameOne, FrameTwo, Tolerance, Name) when is_integer(Tolerance), (is_list(Name) orelse Name =:= undefined) ->
        case ((BufferedImage1 =:= undefined) orelse (BufferedImage2 =:= undefined)) of
            true ->
            erlang:error({'Exception', "Input images must not be null."});
            false -> ok
        end,
        ImageComparisonInfo = 'ImageComparisonResult':new(Name, BufferedImage1, BufferedImage2, FrameOne, FrameTwo, Tolerance),
        lists:foreach(fun(IndexY) ->
            try lists:foreach(fun(IndexX) ->
                (erlang:get({This, '$class'})):process(This, ImageComparisonInfo, (fun(Target_N67537) -> (erlang:get({Target_N67537, '$class'})):createXY(Target_N67537, IndexX, IndexY) end)('PointFactory':getInstance())),
                case ((fun(Target_N67590) -> (erlang:get({Target_N67590, '$class'})):size(Target_N67590) end)((erlang:get({ImageComparisonInfo, '$class'})):getNonMatchingPixelVector(ImageComparisonInfo)) > (fun(Target_N67614) -> (erlang:get({Target_N67614, '$class'})):getMaxNonMatchingPixelDeltas(Target_N67614) end)(erlang:get({This, imageComparatorConstraintsInterface}))) of
                    true ->
                    throw('$break');
                    false -> ok
                end
            end, lists:seq(0, erlang:get({ImageComparisonInfo, imageWidth}) - 1)) catch throw:'$break' -> ok end
        end, lists:seq(0, erlang:get({ImageComparisonInfo, imageHeight}) - 1)),
        ImageComparisonInfo.

