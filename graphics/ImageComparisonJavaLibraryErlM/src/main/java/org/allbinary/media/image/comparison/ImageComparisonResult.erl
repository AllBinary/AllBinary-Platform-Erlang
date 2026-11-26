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
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.image.ImageUtil
% import org.allbinary.media.image.comparison.pixel.PixelDelta
% import org.allbinary.string.CommonStrings

-module('ImageComparisonResult').
-allbinary_package('org.allbinary.media.image.comparison').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, bufferedImages}, array:new(2, {default, undefined})),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, isSameHeight, false),
    allbinary_java:init_field(This, isSameWidth, false),
    allbinary_java:init_field(This, imageHeight, 0),
    allbinary_java:init_field(This, imageWidth, 0),
    allbinary_java:init_field(This, nonMatchingPixelVector, undefined),
    allbinary_java:init_field(This, frameOne, undefined),
    allbinary_java:init_field(This, frameTwo, undefined),
    allbinary_java:init_field(This, pixelsThatMatch, 0),
    allbinary_java:init_field(This, pixelsIgnored, 0),
    allbinary_java:init_field(This, tolerance, 0),
    erlang:put({This, matchingPercent}, float((-1))),
    ok.


new(Name, BufferedImage, BufferedImage2, FrameOne, FrameTwo, Tolerance) when (is_list(Name) orelse Name =:= undefined), is_integer(Tolerance) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, BufferedImage, BufferedImage2, FrameOne, FrameTwo, Tolerance),
    This.

'$init'(This, Name, BufferedImage, BufferedImage2, FrameOne, FrameTwo, Tolerance) when (is_list(Name) orelse Name =:= undefined), is_integer(Tolerance) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, nonMatchingPixelVector}, 'BasicArrayListD':new()),
        erlang:put({This, bufferedImages}, array:set(0, BufferedImage, erlang:get({This, bufferedImages}))),
        erlang:put({This, bufferedImages}, array:set(1, BufferedImage2, erlang:get({This, bufferedImages}))),
        erlang:put({This, frameOne}, FrameOne),
        erlang:put({This, frameTwo}, FrameTwo),
        (erlang:get({This, '$class'})):setTolerance(This, 0),
        erlang:put({local, ?MODULE, 'N66379', imageHeight}, (erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage)),
        erlang:put({local, ?MODULE, 'N66379', imageWidth}, (erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage)),
        case ((erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage) =/= (erlang:get({BufferedImage2, '$class'})):getHeight(BufferedImage2)) of
            true ->
            erlang:put({This, isSameHeight}, false),
            case (erlang:get({local, ?MODULE, 'N66379', imageHeight}) > (erlang:get({BufferedImage2, '$class'})):getHeight(BufferedImage2)) of
                true ->
                erlang:put({local, ?MODULE, 'N66379', imageHeight}, (erlang:get({BufferedImage2, '$class'})):getHeight(BufferedImage2));
                false -> ok
            end;
            false ->
            erlang:put({This, isSameHeight}, true)
        end,
        case ((erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage) =/= (erlang:get({BufferedImage2, '$class'})):getWidth(BufferedImage2)) of
            true ->
            erlang:put({This, isSameWidth}, false),
            case (erlang:get({local, ?MODULE, 'N66379', imageWidth}) > (erlang:get({BufferedImage2, '$class'})):getWidth(BufferedImage2)) of
                true ->
                erlang:put({local, ?MODULE, 'N66379', imageWidth}, (erlang:get({BufferedImage2, '$class'})):getWidth(BufferedImage2));
                false -> ok
            end;
            false ->
            erlang:put({This, isSameWidth}, true)
        end,
        erlang:put({This, imageWidth}, erlang:get({local, ?MODULE, 'N66379', imageWidth})),
        erlang:put({This, imageHeight}, erlang:get({local, ?MODULE, 'N66379', imageHeight})),
        case ((not erlang:get({This, isSameWidth})) orelse (not erlang:get({This, isSameHeight}))) of
            true ->
            ImageUtil = 'ImageUtil':getInstance(),
            (fun(Target_N67181) -> (erlang:get({Target_N67181, '$class'})):putF(Target_N67181, "Images were not the same size? Most likely a resolution change.", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N67233) -> (erlang:get({Target_N67233, '$class'})):putF(Target_N67233, allbinary_java:string_concat(["1: ", (erlang:get({ImageUtil, '$class'})):toString(ImageUtil, BufferedImage)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N67317) -> (erlang:get({Target_N67317, '$class'})):putF(Target_N67317, allbinary_java:string_concat(["2: ", (erlang:get({ImageUtil, '$class'})):toString(ImageUtil, BufferedImage2)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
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
        (fun(Target_N67721) -> (erlang:get({Target_N67721, '$class'})):add(Target_N67721, Pixel) end)(erlang:get({This, nonMatchingPixelVector})).

getNonMatchingPixelVector(This) ->
        erlang:get({This, nonMatchingPixelVector}).

toString(This) ->
        (fun(Target_N67845) -> (erlang:get({Target_N67845, '$class'})):toString(Target_N67845) end)((fun(Target_N67852) -> (erlang:get({Target_N67852, '$class'})):appendfloat(Target_N67852, (erlang:get({This, '$class'})):getMatchingPercent(This)) end)((fun(Target_N67859) -> (erlang:get({Target_N67859, '$class'})):append(Target_N67859, "\nMatching Percentage: ") end)((fun(Target_N67866) -> (erlang:get({Target_N67866, '$class'})):appendint(Target_N67866, erlang:get({This, pixelsIgnored})) end)((fun(Target_N67873) -> (erlang:get({Target_N67873, '$class'})):append(Target_N67873, "\nNumber Of Pixels Ignored: ") end)((fun(Target_N67880) -> (erlang:get({Target_N67880, '$class'})):appendint(Target_N67880, (fun(Target_N67990) -> (erlang:get({Target_N67990, '$class'})):size(Target_N67990) end)((erlang:get({This, '$class'})):getNonMatchingPixelVector(This))) end)((fun(Target_N67887) -> (erlang:get({Target_N67887, '$class'})):append(Target_N67887, "\nNumber Of Non-Matching Pixels: ") end)((fun(Target_N67894) -> (erlang:get({Target_N67894, '$class'})):appendint(Target_N67894, erlang:get({This, pixelsThatMatch})) end)((fun(Target_N67901) -> (erlang:get({Target_N67901, '$class'})):append(Target_N67901, " Number Of Matching Pixels: ") end)((fun(Target_N67908) -> (erlang:get({Target_N67908, '$class'})):append(Target_N67908, erlang:get({This, name})) end)((fun(Target_N67915) -> (erlang:get({Target_N67915, '$class'})):append(Target_N67915, "ImageComparisonInfo: ") end)('StringMaker':new()))))))))))).

getBufferedImages(This) ->
        erlang:get({This, bufferedImages}).

getTolerance(This) ->
        erlang:get({This, tolerance}).

setTolerance(This, Tolerance) when is_integer(Tolerance) ->
        erlang:put({This, tolerance}, Tolerance).

getFrameOne(This) ->
        erlang:get({This, frameOne}).

getFrameTwo(This) ->
        erlang:get({This, frameTwo}).

