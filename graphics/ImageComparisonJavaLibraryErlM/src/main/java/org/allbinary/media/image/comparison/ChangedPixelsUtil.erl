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
% import java.awt.image.BufferedImage
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.util.cache.PoolInterface
% import org.allbinary.media.image.cache.BufferedImageCacheable
% import org.allbinary.media.image.cache.BufferedImageInfo
% import org.allbinary.media.image.cache.BufferedImageInfoFactory
% import org.allbinary.media.image.cache.BufferedImagePoolSingleton
% import org.allbinary.media.image.comparison.pixel.PixelDelta

-module('ChangedPixelsUtil').
-allbinary_package('org.allbinary.media.image.comparison').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'START_X'}, 0),
    erlang:put({?MODULE, 'START_Y'}, 0),
    erlang:put({?MODULE, 'OFFSET'}, 0),
    erlang:put({?MODULE, 'SCAN_SIZE'}, 0),
    erlang:put({?MODULE, 'CLEAR_INT_ARRAY'}, array:new((1800 * 1600), {default, 0})),
    ok.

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

% throws Exception
generateBufferedImageChacheables(ImageComparisonInfo) ->
        erlang:put({local, ?MODULE, 'N66119', bufferedImageCacheables}, undefined),
        OriginalBufferedImage = array:get(0, (erlang:get({ImageComparisonInfo, '$class'})):getBufferedImages(ImageComparisonInfo)),
        erlang:put({local, ?MODULE, 'N66119', bufferedImageCacheables}, array:new(2, {default, undefined})),
        BufferedImageInfo = 'BufferedImageInfoFactory':getInstance(erlang:get({ImageComparisonInfo, imageWidth}), erlang:get({ImageComparisonInfo, imageHeight}), (erlang:get({OriginalBufferedImage, '$class'})):getType(OriginalBufferedImage)),
        PoolInterface = 'BufferedImagePoolSingleton':getInstance(),
        lists:foreach(fun(Index) ->
            BufferedImageCacheable = (erlang:get({PoolInterface, '$class'})):remove(PoolInterface, BufferedImageInfo),
            erlang:put({local, ?MODULE, 'N66119', bufferedImageCacheables}, array:set(Index, BufferedImageCacheable, erlang:get({local, ?MODULE, 'N66119', bufferedImageCacheables}))),
            (fun(Target_N66501) -> (erlang:get({Target_N66501, '$class'})):setRGB(Target_N66501, erlang:get(allbinary_java:static_key('ChangedPixelsUtil', 'START_X')), erlang:get(allbinary_java:static_key('ChangedPixelsUtil', 'START_Y')), (erlang:get({BufferedImageInfo, '$class'})):getWidth(BufferedImageInfo), (erlang:get({BufferedImageInfo, '$class'})):getHeight(BufferedImageInfo), erlang:get(allbinary_java:static_key('ChangedPixelsUtil', 'CLEAR_INT_ARRAY')), erlang:get(allbinary_java:static_key('ChangedPixelsUtil', 'OFFSET')), erlang:get(allbinary_java:static_key('ChangedPixelsUtil', 'SCAN_SIZE'))) end)((fun(Target_N66508) -> (erlang:get({Target_N66508, '$class'})):getBufferedImage(Target_N66508) end)(array:get(Index, erlang:get({local, ?MODULE, 'N66119', bufferedImageCacheables}))))
        end, lists:seq(0, array:size(erlang:get({local, ?MODULE, 'N66119', bufferedImageCacheables})) - 1)),
        Vector = (erlang:get({ImageComparisonInfo, '$class'})):getNonMatchingPixelVector(ImageComparisonInfo),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            PixelDelta = (erlang:get({Vector, '$class'})):get(Vector, Index),
            case ((erlang:get({PixelDelta, '$class'})):getColorDelta(PixelDelta) =:= undefined) of
                true ->
                io:format("~ts", [allbinary_java:to_string("ColorDelta")]),
                erlang:halt(0);
                false -> ok
            end,
            (fun(Target_N67001) -> (erlang:get({Target_N67001, '$class'})):setRGB(Target_N67001, (fun(Target_N67034) -> (erlang:get({Target_N67034, '$class'})):getX(Target_N67034) end)((erlang:get({PixelDelta, '$class'})):getPoint(PixelDelta)), (fun(Target_N67058) -> (erlang:get({Target_N67058, '$class'})):getY(Target_N67058) end)((erlang:get({PixelDelta, '$class'})):getPoint(PixelDelta)), (fun(Target_N67082) -> (erlang:get({Target_N67082, '$class'})):getRgb1(Target_N67082) end)((erlang:get({PixelDelta, '$class'})):getColorDelta(PixelDelta))) end)((fun(Target_N67008) -> (erlang:get({Target_N67008, '$class'})):getBufferedImage(Target_N67008) end)(array:get(0, erlang:get({local, ?MODULE, 'N66119', bufferedImageCacheables})))),
            (fun(Target_N67112) -> (erlang:get({Target_N67112, '$class'})):setRGB(Target_N67112, (fun(Target_N67145) -> (erlang:get({Target_N67145, '$class'})):getX(Target_N67145) end)((erlang:get({PixelDelta, '$class'})):getPoint(PixelDelta)), (fun(Target_N67169) -> (erlang:get({Target_N67169, '$class'})):getY(Target_N67169) end)((erlang:get({PixelDelta, '$class'})):getPoint(PixelDelta)), (fun(Target_N67193) -> (erlang:get({Target_N67193, '$class'})):getRgb2(Target_N67193) end)((erlang:get({PixelDelta, '$class'})):getColorDelta(PixelDelta))) end)((fun(Target_N67119) -> (erlang:get({Target_N67119, '$class'})):getBufferedImage(Target_N67119) end)(array:get(1, erlang:get({local, ?MODULE, 'N66119', bufferedImageCacheables}))))
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N66119', bufferedImageCacheables}).

