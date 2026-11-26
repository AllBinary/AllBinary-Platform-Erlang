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
% package org.allbinary.media.image.search
% import java.awt.image.BufferedImage
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.media.image.ImageUtil
% import org.allbinary.media.image.comparison.pixel.PixelDelta
% import org.allbinary.string.CommonStrings

-module('ImageComparisonSearch').
-allbinary_package('org.allbinary.media.image.search').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, isSameHeight, false),
    allbinary_java:init_field(This, isSameWidth, false),
    allbinary_java:init_field(This, pixelsThatMatch, 0),
    allbinary_java:init_field(This, pixelsIgnored, 0),
    allbinary_java:init_field(This, imageHeight, 0),
    allbinary_java:init_field(This, imageWidth, 0),
    allbinary_java:init_field(This, tolerance, 0),
    allbinary_java:init_field(This, nonMatchingPixelVector, undefined),
    allbinary_java:init_field(This, bufferedImages, undefined),
    erlang:put({This, matchingPercent}, float((-1))),
    ok.


new(BufferedImage, BufferedImage2, Tolerance) when is_integer(Tolerance) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BufferedImage, BufferedImage2, Tolerance),
    This.

'$init'(This, BufferedImage, BufferedImage2, Tolerance) when is_integer(Tolerance) ->
    init_fields(This),
        erlang:put({This, nonMatchingPixelVector}, 'BasicArrayListD':new()),
        (erlang:get({This, '$class'})):setBufferedImages(This, array:new(2, {default, undefined})),
        array:set(0, BufferedImage, (erlang:get({This, '$class'})):getBufferedImages(This)),
        array:set(1, BufferedImage2, (erlang:get({This, '$class'})):getBufferedImages(This)),
        erlang:put({This, imageHeight}, (erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage)),
        erlang:put({This, imageWidth}, (erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage)),
        case ((erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage) =/= (erlang:get({BufferedImage2, '$class'})):getHeight(BufferedImage2)) of
            true ->
            erlang:put({This, isSameHeight}, false),
            case (erlang:get({This, imageHeight}) > (erlang:get({BufferedImage2, '$class'})):getHeight(BufferedImage2)) of
                true ->
                erlang:put({This, imageHeight}, (erlang:get({BufferedImage2, '$class'})):getHeight(BufferedImage2));
                false -> ok
            end;
            false ->
            erlang:put({This, isSameHeight}, true)
        end,
        case ((erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage) =/= (erlang:get({BufferedImage2, '$class'})):getWidth(BufferedImage2)) of
            true ->
            erlang:put({This, isSameWidth}, false),
            case (erlang:get({This, imageWidth}) > (erlang:get({BufferedImage2, '$class'})):getWidth(BufferedImage2)) of
                true ->
                erlang:put({This, imageWidth}, (erlang:get({BufferedImage2, '$class'})):getWidth(BufferedImage2));
                false -> ok
            end;
            false ->
            erlang:put({This, isSameWidth}, true)
        end,
        case ((not erlang:get({This, isSameWidth})) orelse (not erlang:get({This, isSameHeight}))) of
            true ->
            ImageUtil = 'ImageUtil':getInstance(),
            (fun(Target_N66887) -> (erlang:get({Target_N66887, '$class'})):putF(Target_N66887, "Images were not the same size? Most likely a resolution change.", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N66939) -> (erlang:get({Target_N66939, '$class'})):putF(Target_N66939, allbinary_java:string_concat(["1: ", (erlang:get({ImageUtil, '$class'})):toString(ImageUtil, BufferedImage)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N67023) -> (erlang:get({Target_N67023, '$class'})):putF(Target_N67023, allbinary_java:string_concat(["2: ", (erlang:get({ImageUtil, '$class'})):toString(ImageUtil, BufferedImage2)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

getMatchingPercent(This) ->
        case (erlang:get({This, matchingPercent}) == float((-1))) of
            true ->
            erlang:put({This, matchingPercent}, (float(erlang:get({This, pixelsThatMatch})) / float(((erlang:get({This, imageWidth}) * erlang:get({This, imageHeight}))))));
            false -> ok
        end,
        erlang:get({This, matchingPercent}).

add(This, Pixel) ->
        (fun(Target_N67334) -> (erlang:get({Target_N67334, '$class'})):add(Target_N67334, Pixel) end)(erlang:get({This, nonMatchingPixelVector})).

getNonMatchingPixelVector(This) ->
        erlang:get({This, nonMatchingPixelVector}).

toString(This) ->
        allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["ImageComparisonInfo: ", " Number Of Matching Pixels: "]), erlang:get({This, pixelsThatMatch})]), "\nNumber Of Non-Matching Pixels: "]), (fun(Target_N67516) -> (erlang:get({Target_N67516, '$class'})):size(Target_N67516) end)((erlang:get({This, '$class'})):getNonMatchingPixelVector(This))]), "\nNumber Of Pixels Ignored: "]), erlang:get({This, pixelsIgnored})]), "\nMatching Percentage: "]), (erlang:get({This, '$class'})):getMatchingPercent(This)]).

getBufferedImages(This) ->
        erlang:get({This, bufferedImages}).

setBufferedImages(This, BufferedImages) when (is_tuple(BufferedImages) orelse BufferedImages =:= undefined) ->
        erlang:put({This, bufferedImages}, BufferedImages).

getTolerance(This) ->
        erlang:get({This, tolerance}).

setTolerance(This, Tolerance) when is_integer(Tolerance) ->
        erlang:put({This, tolerance}, Tolerance).

