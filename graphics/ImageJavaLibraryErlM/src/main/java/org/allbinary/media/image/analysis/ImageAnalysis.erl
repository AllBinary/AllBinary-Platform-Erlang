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
    put({?MODULE, instance}, 'ImageAnalysis':new()),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        get(allbinary_java:static_key('ImageAnalysis', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
process(This, BufferedImageArray, ColorRangeInterface) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined) ->
        CommonStrings = 'CommonStrings':getInstance(),
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([get({'CommonLabels':getInstance(), 'START'}), (get({ColorRangeInterface, '$class'})):toString(ColorRangeInterface)]), This, get({CommonStrings, 'PROCESS'})),
        ImageAnalysisResultsArray = array:new(array:size(BufferedImageArray), {default, undefined}),
        lists:foreach(fun(Index) ->
            array:set(Index, 'ImageAnalysis':process(array:get(Index, BufferedImageArray), ColorRangeInterface), ImageAnalysisResultsArray)
        end, lists:seq(0, array:size(BufferedImageArray) - 1)),
        ImageAnalysisResultsArray.

% throws Exception
process(BufferedImage, ColorRangeInterface) ->
        ImageAnalysisResults = 'ImageAnalysisResults':new(),
        put({local, redTotal}, 0),
        put({local, greenTotal}, 0),
        put({local, blueTotal}, 0),
        lists:foreach(fun(IndexY) ->
            lists:foreach(fun(IndexX) ->
                KeyInteger = allbinary_java:to_string((get({BufferedImage, '$class'})):getRGB(BufferedImage, IndexX, IndexY)),
                ColorCacheable = (fun(Target_N66654) -> (get({Target_N66654, '$class'})):get(Target_N66654, KeyInteger) end)('ColorCacheFactory':getInstance()),
                Color = (get({ColorCacheable, '$class'})):getColor(ColorCacheable),
                'ImageAnalysis':processColorRangeResults(ImageAnalysisResults, ColorRangeInterface, Color),
                'ImageAnalysis':processImageColorResults((get({ImageAnalysisResults, '$class'})):getImageColorResults(ImageAnalysisResults), ColorRangeInterface, Color),
                put({local, redTotal}, (get({local, redTotal}) + (get({Color, '$class'})):getRed(Color))),
                put({local, greenTotal}, (get({local, greenTotal}) + (get({Color, '$class'})):getGreen(Color))),
                put({local, blueTotal}, (get({local, blueTotal}) + (get({Color, '$class'})):getBlue(Color)))
            end, lists:seq(0, (get({BufferedImage, '$class'})):getWidth(BufferedImage) - 1))
        end, lists:seq(0, (get({BufferedImage, '$class'})):getHeight(BufferedImage) - 1)),
        TotalPixels = (fun(Target_N67117) -> (get({Target_N67117, '$class'})):getTotalPixelsChecked(Target_N67117) end)((get({ImageAnalysisResults, '$class'})):getImageColorRangeResults(ImageAnalysisResults)),
        ColorAverage = (fun(Target_N67171) -> (get({Target_N67171, '$class'})):getColorAverage(Target_N67171) end)((get({ImageAnalysisResults, '$class'})):getImageColorResults(ImageAnalysisResults)),
        (get({ColorAverage, '$class'})):setAvgRed(ColorAverage, (float(get({local, redTotal})) / float(TotalPixels))),
        (get({ColorAverage, '$class'})):setAvgGreen(ColorAverage, (float(get({local, greenTotal})) / float(TotalPixels))),
        (get({ColorAverage, '$class'})):setAvgBlue(ColorAverage, (float(get({local, blueTotal})) / float(TotalPixels))),
        ImageAnalysisResults.

processColorRangeResults(ImageAnalysisResults, ColorRangeInterface, Color) ->
        case (get({ColorRangeInterface, '$class'})):isInRange(ColorRangeInterface, Color) of
            true ->
            (fun(Target_N67502) -> (get({Target_N67502, '$class'})):addMatchingPixelsChecked(Target_N67502) end)((get({ImageAnalysisResults, '$class'})):getImageColorRangeResults(ImageAnalysisResults));
            false ->
            ok
        end,
        (fun(Target_N67533) -> (get({Target_N67533, '$class'})):addTotalPixelsChecked(Target_N67533) end)((get({ImageAnalysisResults, '$class'})):getImageColorRangeResults(ImageAnalysisResults)).

processImageColorResults(ImageColorResults, ColorRangeInterface, Color) ->
        case ((get({Color, '$class'})):getRed(Color) < (fun(Target_N67664) -> (get({Target_N67664, '$class'})):getMinRed(Target_N67664) end)((get({ImageColorResults, '$class'})):getColorRange(ImageColorResults))) of
            true ->
            (fun(Target_N67697) -> (get({Target_N67697, '$class'})):setMinRed(Target_N67697, (get({Color, '$class'})):getRed(Color)) end)((get({ImageColorResults, '$class'})):getColorRange(ImageColorResults));
            false -> ok
        end,
        case ((get({Color, '$class'})):getGreen(Color) < (fun(Target_N67767) -> (get({Target_N67767, '$class'})):getMinGreen(Target_N67767) end)((get({ImageColorResults, '$class'})):getColorRange(ImageColorResults))) of
            true ->
            (fun(Target_N67800) -> (get({Target_N67800, '$class'})):setMinGreen(Target_N67800, (get({Color, '$class'})):getGreen(Color)) end)((get({ImageColorResults, '$class'})):getColorRange(ImageColorResults));
            false -> ok
        end,
        case ((get({Color, '$class'})):getBlue(Color) < (fun(Target_N67870) -> (get({Target_N67870, '$class'})):getMinBlue(Target_N67870) end)((get({ImageColorResults, '$class'})):getColorRange(ImageColorResults))) of
            true ->
            (fun(Target_N67903) -> (get({Target_N67903, '$class'})):setMinBlue(Target_N67903, (get({Color, '$class'})):getBlue(Color)) end)((get({ImageColorResults, '$class'})):getColorRange(ImageColorResults));
            false -> ok
        end,
        case ((get({Color, '$class'})):getRed(Color) > (fun(Target_N67973) -> (get({Target_N67973, '$class'})):getMaxRed(Target_N67973) end)((get({ImageColorResults, '$class'})):getColorRange(ImageColorResults))) of
            true ->
            (fun(Target_N68006) -> (get({Target_N68006, '$class'})):setMaxRed(Target_N68006, (get({Color, '$class'})):getRed(Color)) end)((get({ImageColorResults, '$class'})):getColorRange(ImageColorResults));
            false -> ok
        end,
        case ((get({Color, '$class'})):getGreen(Color) > (fun(Target_N68076) -> (get({Target_N68076, '$class'})):getMaxGreen(Target_N68076) end)((get({ImageColorResults, '$class'})):getColorRange(ImageColorResults))) of
            true ->
            (fun(Target_N68109) -> (get({Target_N68109, '$class'})):setMaxGreen(Target_N68109, (get({Color, '$class'})):getGreen(Color)) end)((get({ImageColorResults, '$class'})):getColorRange(ImageColorResults));
            false -> ok
        end,
        case ((get({Color, '$class'})):getBlue(Color) > (fun(Target_N68179) -> (get({Target_N68179, '$class'})):getMaxBlue(Target_N68179) end)((get({ImageColorResults, '$class'})):getColorRange(ImageColorResults))) of
            true ->
            (fun(Target_N68212) -> (get({Target_N68212, '$class'})):setMaxBlue(Target_N68212, (get({Color, '$class'})):getBlue(Color)) end)((get({ImageColorResults, '$class'})):getColorRange(ImageColorResults));
            false -> ok
        end.

