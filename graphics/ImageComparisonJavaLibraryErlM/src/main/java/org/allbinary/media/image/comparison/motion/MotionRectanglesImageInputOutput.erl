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
% package org.allbinary.media.image.comparison.motion
% import java.awt.Graphics
% import java.awt.Rectangle
% import java.awt.Color
% import java.awt.image.BufferedImage
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.input.automation.ImageOutputData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.number.LongUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.cache.AutomaticCacheInterface
% import org.allbinary.logic.util.cache.PoolInterface
% import org.allbinary.logic.visual.media.MediaDataFactory
% import org.allbinary.media.image.ImagePersistanceUtil
% import org.allbinary.media.image.cache.BufferedImageCacheable
% import org.allbinary.media.image.cache.BufferedImageInfo
% import org.allbinary.media.image.cache.BufferedImageInfoFactory
% import org.allbinary.media.image.cache.BufferedImagePoolSingleton
% import org.allbinary.media.image.comparison.ImageComparisonResult
% import org.allbinary.media.image.io.ImageIOInterface
% import org.allbinary.string.CommonStrings

-module('MotionRectanglesImageInputOutput').
-allbinary_package('org.allbinary.media.image.comparison.motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ImageIOInterface
-allbinary_implements(['ImageIOInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'NUMBER_OF_IMAGES'}, 1),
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
save(This, Frame) ->
        CommonStrings = 'CommonStrings':getInstance(),
        erlang:put({local, ?MODULE, 'N66331', motionRectanglesResultsFrameCacheable}, (fun(Target_N66403) -> (erlang:get({Target_N66403, '$class'})):get(Target_N66403, Frame) end)(('AllMotionRectanglesResultsCacheSingleton':getInstance()))),
        case (erlang:get({local, ?MODULE, 'N66331', motionRectanglesResultsFrameCacheable}) =/= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N66331', motionRectangles}, (fun(Target_N66583) -> (erlang:get({Target_N66583, '$class'})):getMotionRectangles(Target_N66583) end)(erlang:get({local, ?MODULE, 'N66331', motionRectanglesResultsFrameCacheable}))),
            (erlang:get({This, '$class'})):save(This, erlang:get({local, ?MODULE, 'N66331', motionRectangles}), Frame),
            erlang:put({local, ?MODULE, 'N66331', motionRectanglesResultsFrameCacheable}, (fun(Target_N66667) -> (erlang:get({Target_N66667, '$class'})):get(Target_N66667, Frame) end)(('ConsolidatedMotionRectanglesResultsCacheSingleton':getInstance()))),
            erlang:put({local, ?MODULE, 'N66331', motionRectangles}, (fun(Target_N66744) -> (erlang:get({Target_N66744, '$class'})):getMotionRectangles(Target_N66744) end)(erlang:get({local, ?MODULE, 'N66331', motionRectanglesResultsFrameCacheable}))),
            (erlang:get({This, '$class'})):save(This, erlang:get({local, ?MODULE, 'N66331', motionRectangles}), Frame),
            erlang:put({local, ?MODULE, 'N66331', motionRectanglesResultsFrameCacheable}, (fun(Target_N66814) -> (erlang:get({Target_N66814, '$class'})):get(Target_N66814, Frame) end)(('ConstrainedMotionRectanglesResultsCacheSingleton':getInstance()))),
            erlang:put({local, ?MODULE, 'N66331', motionRectangles}, (fun(Target_N66891) -> (erlang:get({Target_N66891, '$class'})):getMotionRectangles(Target_N66891) end)(erlang:get({local, ?MODULE, 'N66331', motionRectanglesResultsFrameCacheable}))),
            (erlang:get({This, '$class'})):save(This, erlang:get({local, ?MODULE, 'N66331', motionRectangles}), Frame);
            false ->
            (fun(Target_N66506) -> (erlang:get({Target_N66506, '$class'})):putF(Target_N66506, allbinary_java:string_concat(["No Motion Rectangle Results for Frame: ", Frame]), This, erlang:get({CommonStrings, 'SAVE'})) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
save(This, MotionRectangles, Frame) ->
        CommonStrings = 'CommonStrings':getInstance(),
        FilePathStringBuffer = 'StringMaker':new(),
        (erlang:get({FilePathStringBuffer, '$class'})):append(FilePathStringBuffer, erlang:get(allbinary_java:static_key('ImageOutputData', 'SAVE_PATH'))),
        (erlang:get({FilePathStringBuffer, '$class'})):append(FilePathStringBuffer, 'LongUtil':fillIn((erlang:get({Frame, '$class'})):toString(Frame))),
        (erlang:get({FilePathStringBuffer, '$class'})):append(FilePathStringBuffer, "_"),
        (erlang:get({FilePathStringBuffer, '$class'})):append(FilePathStringBuffer, (erlang:get({MotionRectangles, '$class'})):getName(MotionRectangles)),
        FilePathStringBuffer1 = 'StringMaker':new(),
        (erlang:get({FilePathStringBuffer1, '$class'})):append(FilePathStringBuffer1, (erlang:get({FilePathStringBuffer, '$class'})):toString(FilePathStringBuffer)),
        (erlang:get({FilePathStringBuffer1, '$class'})):append(FilePathStringBuffer1, "_1"),
        (erlang:get({FilePathStringBuffer1, '$class'})):append(FilePathStringBuffer1, (fun(Target_N67386) -> (erlang:get({Target_N67386, '$class'})):getExtension(Target_N67386) end)(erlang:get({'MediaDataFactory':getInstance(), 'JPG'}))),
        FilePathStringBuffer2 = 'StringMaker':new(),
        (erlang:get({FilePathStringBuffer2, '$class'})):append(FilePathStringBuffer2, (erlang:get({FilePathStringBuffer, '$class'})):toString(FilePathStringBuffer)),
        (erlang:get({FilePathStringBuffer2, '$class'})):append(FilePathStringBuffer2, "_2"),
        (erlang:get({FilePathStringBuffer2, '$class'})):append(FilePathStringBuffer2, (fun(Target_N67546) -> (erlang:get({Target_N67546, '$class'})):getExtension(Target_N67546) end)(erlang:get({'MediaDataFactory':getInstance(), 'JPG'}))),
        FilePathStringBuffer3 = 'StringMaker':new(),
        (erlang:get({FilePathStringBuffer3, '$class'})):append(FilePathStringBuffer3, (erlang:get({FilePathStringBuffer, '$class'})):toString(FilePathStringBuffer)),
        (erlang:get({FilePathStringBuffer3, '$class'})):append(FilePathStringBuffer3, (fun(Target_N67679) -> (erlang:get({Target_N67679, '$class'})):getExtension(Target_N67679) end)(erlang:get({'MediaDataFactory':getInstance(), 'JPG'}))),
        (fun(Target_N67717) -> (erlang:get({Target_N67717, '$class'})):putF(Target_N67717, allbinary_java:string_concat(["Motion Image File Path 1: ", (erlang:get({FilePathStringBuffer1, '$class'})):toString(FilePathStringBuffer1)]), This, erlang:get({CommonStrings, 'SAVE'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N67787) -> (erlang:get({Target_N67787, '$class'})):putF(Target_N67787, allbinary_java:string_concat(["Motion Image File Path 2: ", (erlang:get({FilePathStringBuffer2, '$class'})):toString(FilePathStringBuffer2)]), This, erlang:get({CommonStrings, 'SAVE'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N67857) -> (erlang:get({Target_N67857, '$class'})):putF(Target_N67857, allbinary_java:string_concat(["Motion Image File Path 2: ", (erlang:get({FilePathStringBuffer3, '$class'})):toString(FilePathStringBuffer3)]), This, erlang:get({CommonStrings, 'SAVE'})) end)(erlang:get({This, logUtil})),
        erlang:put({local, ?MODULE, 'N66994', bufferedImageCacheables}, array:new(erlang:get({This, 'NUMBER_OF_IMAGES'}), {default, undefined})),
        ImageComparisonInfo = (erlang:get({MotionRectangles, '$class'})):getImageComparisonResult(MotionRectangles),
        OriginalBufferedImage = array:get(0, (erlang:get({ImageComparisonInfo, '$class'})):getBufferedImages(ImageComparisonInfo)),
        BufferedImageInfo = 'BufferedImageInfoFactory':getInstance(erlang:get({ImageComparisonInfo, imageWidth}), erlang:get({ImageComparisonInfo, imageHeight}), (erlang:get({OriginalBufferedImage, '$class'})):getType(OriginalBufferedImage)),
        PoolInterface = 'BufferedImagePoolSingleton':getInstance(),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66994', bufferedImageCacheables}, array:set(Index, (erlang:get({PoolInterface, '$class'})):remove(PoolInterface, BufferedImageInfo), erlang:get({local, ?MODULE, 'N66994', bufferedImageCacheables})))
        end, lists:seq(0, erlang:get({This, 'NUMBER_OF_IMAGES'}) - 1)),
        (fun(Target_N68365) -> (erlang:get({Target_N68365, '$class'})):setData(Target_N68365, (fun(Target_N68398) -> (erlang:get({Target_N68398, '$class'})):getData(Target_N68398) end)(array:get(1, (erlang:get({ImageComparisonInfo, '$class'})):getBufferedImages(ImageComparisonInfo)))) end)((fun(Target_N68372) -> (erlang:get({Target_N68372, '$class'})):getBufferedImage(Target_N68372) end)(array:get(0, erlang:get({local, ?MODULE, 'N66994', bufferedImageCacheables})))),
        case (erlang:get({This, 'NUMBER_OF_IMAGES'}) > 1) of
            true ->
            (fun(Target_N68464) -> (erlang:get({Target_N68464, '$class'})):setData(Target_N68464, (fun(Target_N68497) -> (erlang:get({Target_N68497, '$class'})):getData(Target_N68497) end)(array:get(1, (erlang:get({ImageComparisonInfo, '$class'})):getBufferedImages(ImageComparisonInfo)))) end)((fun(Target_N68471) -> (erlang:get({Target_N68471, '$class'})):getBufferedImage(Target_N68471) end)(array:get(1, erlang:get({local, ?MODULE, 'N66994', bufferedImageCacheables}))));
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66994', bufferedImageGraphicsArray}, undefined),
        erlang:put({local, ?MODULE, 'N66994', bufferedImageGraphicsArray}, array:new(erlang:get({This, 'NUMBER_OF_IMAGES'}), {default, undefined})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66994', bufferedImageGraphicsArray}, array:set(Index, (fun(Target_N68653) -> (erlang:get({Target_N68653, '$class'})):getGraphics(Target_N68653) end)((fun(Target_N68660) -> (erlang:get({Target_N68660, '$class'})):getBufferedImage(Target_N68660) end)(array:get(Index, erlang:get({local, ?MODULE, 'N66994', bufferedImageCacheables})))), erlang:get({local, ?MODULE, 'N66994', bufferedImageGraphicsArray})))
        end, lists:seq(0, erlang:get({This, 'NUMBER_OF_IMAGES'}) - 1)),
        RectangelList = (erlang:get({MotionRectangles, '$class'})):getVector(MotionRectangles),
        Size = (erlang:get({RectangelList, '$class'})):size(RectangelList),
        lists:foreach(fun(Index2) ->
            MotionRectangle = (erlang:get({RectangelList, '$class'})):get(RectangelList, Index2),
            Rectangle = (erlang:get({MotionRectangle, '$class'})):getRectangle(MotionRectangle),
            lists:foreach(fun(Index) ->
                (fun(Target_N68984) -> (erlang:get({Target_N68984, '$class'})):setColor(Target_N68984, erlang:get(allbinary_java:static_key('Color', 'ORANGE'))) end)(array:get(Index, erlang:get({local, ?MODULE, 'N66994', bufferedImageGraphicsArray}))),
                (fun(Target_N69035) -> (erlang:get({Target_N69035, '$class'})):drawRect(Target_N69035, erlang:get({Rectangle, x}), erlang:get({Rectangle, y}), erlang:get({Rectangle, width}), erlang:get({Rectangle, height})) end)(array:get(Index, erlang:get({local, ?MODULE, 'N66994', bufferedImageGraphicsArray})))
            end, lists:seq(0, erlang:get({This, 'NUMBER_OF_IMAGES'}) - 1))
        end, lists:seq(0, Size - 1)),
        ImagePersistanceUtil = 'ImagePersistanceUtil':getInstance(),
        case (erlang:get({This, 'NUMBER_OF_IMAGES'}) > 1) of
            true ->
            (erlang:get({ImagePersistanceUtil, '$class'})):saveWithImageIO(ImagePersistanceUtil, (erlang:get({FilePathStringBuffer1, '$class'})):toString(FilePathStringBuffer1), (fun(Target_N69380) -> (erlang:get({Target_N69380, '$class'})):getBufferedImage(Target_N69380) end)(array:get(1, erlang:get({local, ?MODULE, 'N66994', bufferedImageCacheables}))));
            false -> ok
        end,
        (erlang:get({ImagePersistanceUtil, '$class'})):saveWithImageIO(ImagePersistanceUtil, (erlang:get({FilePathStringBuffer2, '$class'})):toString(FilePathStringBuffer2), (fun(Target_N69446) -> (erlang:get({Target_N69446, '$class'})):getBufferedImage(Target_N69446) end)(array:get(0, erlang:get({local, ?MODULE, 'N66994', bufferedImageCacheables})))),
        case (erlang:get({This, 'NUMBER_OF_IMAGES'}) > 2) of
            true ->
            (erlang:get({ImagePersistanceUtil, '$class'})):saveWithImageIO(ImagePersistanceUtil, (erlang:get({FilePathStringBuffer3, '$class'})):toString(FilePathStringBuffer3), (fun(Target_N69541) -> (erlang:get({Target_N69541, '$class'})):getBufferedImage(Target_N69541) end)(array:get(2, erlang:get({local, ?MODULE, 'N66994', bufferedImageCacheables}))));
            false -> ok
        end.

