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
% import org.allbinary.input.automation.ImageOutputData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.number.LongUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.cache.AutomaticCacheInterface
% import org.allbinary.logic.visual.media.MediaDataFactory
% import org.allbinary.media.image.ImagePersistanceUtil
% import org.allbinary.media.image.cache.BufferedImageCacheable
% import org.allbinary.media.image.io.ImageIOInterface
% import org.allbinary.string.CommonStrings

-module('ComparisonImageInputOutput').
-allbinary_package('org.allbinary.media.image.comparison').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ImageIOInterface
-allbinary_implements(['ImageIOInterface']).

static_init() ->
    erlang:put({?MODULE, 'ROOT_NAME'}, "_Changed_"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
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
        case (Frame > 0) of
            true ->
            ImageComparisonResultFrameCacheable = (fun(Target_N66232) -> (erlang:get({Target_N66232, '$class'})):get(Target_N66232, Frame) end)(('ImageComparisonResultCacheSingleton':getInstance())),
            case (ImageComparisonResultFrameCacheable =/= undefined) of
                true ->
                ImageComparisonResult = (erlang:get({ImageComparisonResultFrameCacheable, '$class'})):getImageComparisonResult(ImageComparisonResultFrameCacheable),
                (erlang:get({This, '$class'})):save(This, ImageComparisonResult, (erlang:get({ImageComparisonResultFrameCacheable, '$class'})):getFrame(ImageComparisonResultFrameCacheable));
                false ->
                (fun(Target_N66335) -> (erlang:get({Target_N66335, '$class'})):putF(Target_N66335, allbinary_java:string_concat(["Comparison Results Not Available for Output: ", Frame]), This, erlang:get({CommonStrings, 'SAVE'})) end)(erlang:get({This, logUtil}))
            end;
            false ->
            (fun(Target_N66145) -> (erlang:get({Target_N66145, '$class'})):putF(Target_N66145, allbinary_java:string_concat(["No Comparison Results: for first frame: ", Frame]), This, erlang:get({CommonStrings, 'SAVE'})) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
save(This, ImageComparisonResult, Frame) ->
        CommonStrings = 'CommonStrings':getInstance(),
        FilePathStringBuffer = 'StringMaker':new(),
        (erlang:get({FilePathStringBuffer, '$class'})):append(FilePathStringBuffer, erlang:get(allbinary_java:static_key('ImageOutputData', 'SAVE_PATH'))),
        (erlang:get({FilePathStringBuffer, '$class'})):append(FilePathStringBuffer, 'LongUtil':fillIn((erlang:get({Frame, '$class'})):toString(Frame))),
        (erlang:get({FilePathStringBuffer, '$class'})):append(FilePathStringBuffer, erlang:get(allbinary_java:static_key('ComparisonImageInputOutput', 'ROOT_NAME'))),
        FilePathStringBuffer1 = 'StringMaker':new(),
        (erlang:get({FilePathStringBuffer1, '$class'})):append(FilePathStringBuffer1, (erlang:get({FilePathStringBuffer, '$class'})):toString(FilePathStringBuffer)),
        (erlang:get({FilePathStringBuffer1, '$class'})):append(FilePathStringBuffer1, "_1"),
        (erlang:get({FilePathStringBuffer1, '$class'})):append(FilePathStringBuffer1, (fun(Target_N66926) -> (erlang:get({Target_N66926, '$class'})):getExtension(Target_N66926) end)(erlang:get({'MediaDataFactory':getInstance(), 'JPG'}))),
        FilePath1 = (erlang:get({FilePathStringBuffer1, '$class'})):toString(FilePathStringBuffer1),
        FilePathStringBuffer2 = 'StringMaker':new(),
        (erlang:get({FilePathStringBuffer2, '$class'})):append(FilePathStringBuffer2, (erlang:get({FilePathStringBuffer, '$class'})):toString(FilePathStringBuffer)),
        (erlang:get({FilePathStringBuffer2, '$class'})):append(FilePathStringBuffer2, "_2"),
        (erlang:get({FilePathStringBuffer2, '$class'})):append(FilePathStringBuffer2, (fun(Target_N67136) -> (erlang:get({Target_N67136, '$class'})):getExtension(Target_N67136) end)(erlang:get({'MediaDataFactory':getInstance(), 'JPG'}))),
        FilePath2 = (erlang:get({FilePathStringBuffer2, '$class'})):toString(FilePathStringBuffer2),
        BufferedImageCacheables = 'ChangedPixelsUtil':generateBufferedImageChacheables(ImageComparisonResult),
        (fun(Target_N67283) -> (erlang:get({Target_N67283, '$class'})):putF(Target_N67283, allbinary_java:string_concat(["Comparison Image File Path 1: ", FilePath1]), This, erlang:get({CommonStrings, 'SAVE'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N67345) -> (erlang:get({Target_N67345, '$class'})):putF(Target_N67345, allbinary_java:string_concat(["Comparison Image File Path 2: ", FilePath2]), This, erlang:get({CommonStrings, 'SAVE'})) end)(erlang:get({This, logUtil})),
        erlang:put({local, ?MODULE, 'N66554', bufferedImageArray}, array:new(2, {default, undefined})),
        erlang:put({local, ?MODULE, 'N66554', bufferedImageArray}, array:set(0, (fun(Target_N67489) -> (erlang:get({Target_N67489, '$class'})):getBufferedImage(Target_N67489) end)(array:get(0, BufferedImageCacheables)), erlang:get({local, ?MODULE, 'N66554', bufferedImageArray}))),
        erlang:put({local, ?MODULE, 'N66554', bufferedImageArray}, array:set(1, (fun(Target_N67538) -> (erlang:get({Target_N67538, '$class'})):getBufferedImage(Target_N67538) end)(array:get(1, BufferedImageCacheables)), erlang:get({local, ?MODULE, 'N66554', bufferedImageArray}))),
        ImagePersistanceUtil = 'ImagePersistanceUtil':getInstance(),
        (erlang:get({ImagePersistanceUtil, '$class'})):saveWithImageIO(ImagePersistanceUtil, FilePath1, array:get(0, erlang:get({local, ?MODULE, 'N66554', bufferedImageArray}))),
        (erlang:get({ImagePersistanceUtil, '$class'})):saveWithImageIO(ImagePersistanceUtil, FilePath2, array:get(1, erlang:get({local, ?MODULE, 'N66554', bufferedImageArray}))).

