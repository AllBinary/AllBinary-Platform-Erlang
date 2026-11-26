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
% package org.allbinary.media.image.analysis
% import java.awt.Color
% import java.awt.image.BufferedImage
% import org.allbinary.graphics.color.ColorCacheFactory
% import org.allbinary.graphics.color.ColorCacheable
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings

-module('ImageAnalysis').
-allbinary_package('org.allbinary.media.image.analysis').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageAnalysis':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ImageAnalysis', instance)).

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
process(This, BufferedImageArray, ColorRangeInterface) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined) ->
        CommonStrings = 'CommonStrings':getInstance(),
        (fun(Target_N66011) -> (erlang:get({Target_N66011, '$class'})):putF(Target_N66011, allbinary_java:string_concat([erlang:get({'CommonLabels':getInstance(), 'START'}), (erlang:get({ColorRangeInterface, '$class'})):toString(ColorRangeInterface)]), This, erlang:get({CommonStrings, 'PROCESS'})) end)(erlang:get({This, logUtil})),
        erlang:put({local, ?MODULE, 'N65950', imageAnalysisResultsArray}, array:new(array:size(BufferedImageArray), {default, undefined})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65950', imageAnalysisResultsArray}, array:set(Index, 'ImageAnalysis':process(array:get(Index, BufferedImageArray), ColorRangeInterface), erlang:get({local, ?MODULE, 'N65950', imageAnalysisResultsArray})))
        end, lists:seq(0, array:size(BufferedImageArray) - 1)),
        erlang:get({local, ?MODULE, 'N65950', imageAnalysisResultsArray}).

% throws Exception
process(BufferedImage, ColorRangeInterface) ->
        ImageAnalysisResults = 'ImageAnalysisResults':new(),
        erlang:put({local, ?MODULE, 'N66415', redTotal}, 0),
        erlang:put({local, ?MODULE, 'N66415', greenTotal}, 0),
        erlang:put({local, ?MODULE, 'N66415', blueTotal}, 0),
        lists:foreach(fun(IndexY) ->
            lists:foreach(fun(IndexX) ->
                KeyInteger = allbinary_java:to_string((erlang:get({BufferedImage, '$class'})):getRGB(BufferedImage, IndexX, IndexY)),
                ColorCacheable = (fun(Target_N66654) -> (erlang:get({Target_N66654, '$class'})):get(Target_N66654, KeyInteger) end)('ColorCacheFactory':getInstance()),
                Color = (erlang:get({ColorCacheable, '$class'})):getColor(ColorCacheable),
                'ImageAnalysis':processColorRangeResults(ImageAnalysisResults, ColorRangeInterface, Color),
                'ImageAnalysis':processImageColorResults((erlang:get({ImageAnalysisResults, '$class'})):getImageColorResults(ImageAnalysisResults), ColorRangeInterface, Color),
                erlang:put({local, ?MODULE, 'N66415', redTotal}, (erlang:get({local, ?MODULE, 'N66415', redTotal}) + (erlang:get({Color, '$class'})):getRed(Color))),
                erlang:put({local, ?MODULE, 'N66415', greenTotal}, (erlang:get({local, ?MODULE, 'N66415', greenTotal}) + (erlang:get({Color, '$class'})):getGreen(Color))),
                erlang:put({local, ?MODULE, 'N66415', blueTotal}, (erlang:get({local, ?MODULE, 'N66415', blueTotal}) + (erlang:get({Color, '$class'})):getBlue(Color)))
            end, lists:seq(0, (erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage) - 1))
        end, lists:seq(0, (erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage) - 1)),
        TotalPixels = (fun(Target_N67117) -> (erlang:get({Target_N67117, '$class'})):getTotalPixelsChecked(Target_N67117) end)((erlang:get({ImageAnalysisResults, '$class'})):getImageColorRangeResults(ImageAnalysisResults)),
        ColorAverage = (fun(Target_N67171) -> (erlang:get({Target_N67171, '$class'})):getColorAverage(Target_N67171) end)((erlang:get({ImageAnalysisResults, '$class'})):getImageColorResults(ImageAnalysisResults)),
        (erlang:get({ColorAverage, '$class'})):setAvgRed(ColorAverage, (float(erlang:get({local, ?MODULE, 'N66415', redTotal})) / float(TotalPixels))),
        (erlang:get({ColorAverage, '$class'})):setAvgGreen(ColorAverage, (float(erlang:get({local, ?MODULE, 'N66415', greenTotal})) / float(TotalPixels))),
        (erlang:get({ColorAverage, '$class'})):setAvgBlue(ColorAverage, (float(erlang:get({local, ?MODULE, 'N66415', blueTotal})) / float(TotalPixels))),
        ImageAnalysisResults.

processColorRangeResults(ImageAnalysisResults, ColorRangeInterface, Color) ->
        case (erlang:get({ColorRangeInterface, '$class'})):isInRange(ColorRangeInterface, Color) of
            true ->
            (fun(Target_N67502) -> (erlang:get({Target_N67502, '$class'})):addMatchingPixelsChecked(Target_N67502) end)((erlang:get({ImageAnalysisResults, '$class'})):getImageColorRangeResults(ImageAnalysisResults));
            false ->
            ok
        end,
        (fun(Target_N67533) -> (erlang:get({Target_N67533, '$class'})):addTotalPixelsChecked(Target_N67533) end)((erlang:get({ImageAnalysisResults, '$class'})):getImageColorRangeResults(ImageAnalysisResults)).

processImageColorResults(ImageColorResults, ColorRangeInterface, Color) ->
        case ((erlang:get({Color, '$class'})):getRed(Color) < (fun(Target_N67664) -> (erlang:get({Target_N67664, '$class'})):getMinRed(Target_N67664) end)((erlang:get({ImageColorResults, '$class'})):getColorRange(ImageColorResults))) of
            true ->
            (fun(Target_N67697) -> (erlang:get({Target_N67697, '$class'})):setMinRed(Target_N67697, (erlang:get({Color, '$class'})):getRed(Color)) end)((erlang:get({ImageColorResults, '$class'})):getColorRange(ImageColorResults));
            false -> ok
        end,
        case ((erlang:get({Color, '$class'})):getGreen(Color) < (fun(Target_N67767) -> (erlang:get({Target_N67767, '$class'})):getMinGreen(Target_N67767) end)((erlang:get({ImageColorResults, '$class'})):getColorRange(ImageColorResults))) of
            true ->
            (fun(Target_N67800) -> (erlang:get({Target_N67800, '$class'})):setMinGreen(Target_N67800, (erlang:get({Color, '$class'})):getGreen(Color)) end)((erlang:get({ImageColorResults, '$class'})):getColorRange(ImageColorResults));
            false -> ok
        end,
        case ((erlang:get({Color, '$class'})):getBlue(Color) < (fun(Target_N67870) -> (erlang:get({Target_N67870, '$class'})):getMinBlue(Target_N67870) end)((erlang:get({ImageColorResults, '$class'})):getColorRange(ImageColorResults))) of
            true ->
            (fun(Target_N67903) -> (erlang:get({Target_N67903, '$class'})):setMinBlue(Target_N67903, (erlang:get({Color, '$class'})):getBlue(Color)) end)((erlang:get({ImageColorResults, '$class'})):getColorRange(ImageColorResults));
            false -> ok
        end,
        case ((erlang:get({Color, '$class'})):getRed(Color) > (fun(Target_N67973) -> (erlang:get({Target_N67973, '$class'})):getMaxRed(Target_N67973) end)((erlang:get({ImageColorResults, '$class'})):getColorRange(ImageColorResults))) of
            true ->
            (fun(Target_N68006) -> (erlang:get({Target_N68006, '$class'})):setMaxRed(Target_N68006, (erlang:get({Color, '$class'})):getRed(Color)) end)((erlang:get({ImageColorResults, '$class'})):getColorRange(ImageColorResults));
            false -> ok
        end,
        case ((erlang:get({Color, '$class'})):getGreen(Color) > (fun(Target_N68076) -> (erlang:get({Target_N68076, '$class'})):getMaxGreen(Target_N68076) end)((erlang:get({ImageColorResults, '$class'})):getColorRange(ImageColorResults))) of
            true ->
            (fun(Target_N68109) -> (erlang:get({Target_N68109, '$class'})):setMaxGreen(Target_N68109, (erlang:get({Color, '$class'})):getGreen(Color)) end)((erlang:get({ImageColorResults, '$class'})):getColorRange(ImageColorResults));
            false -> ok
        end,
        case ((erlang:get({Color, '$class'})):getBlue(Color) > (fun(Target_N68179) -> (erlang:get({Target_N68179, '$class'})):getMaxBlue(Target_N68179) end)((erlang:get({ImageColorResults, '$class'})):getColorRange(ImageColorResults))) of
            true ->
            (fun(Target_N68212) -> (erlang:get({Target_N68212, '$class'})):setMaxBlue(Target_N68212, (erlang:get({Color, '$class'})):getBlue(Color)) end)((erlang:get({ImageColorResults, '$class'})):getColorRange(ImageColorResults));
            false -> ok
        end.

