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
% package org.allbinary.input.media.image.capture
% import java.awt.image.BufferedImage
% import org.allbinary.input.automation.ImageOutputData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.number.LongUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.cache.AutomaticCacheInterface
% import org.allbinary.logic.visual.media.MediaDataFactory
% import org.allbinary.media.image.ImagePersistanceUtil
% import org.allbinary.media.image.ImageUtil
% import org.allbinary.media.image.cache.BufferedImageFrameCacheable
% import org.allbinary.media.image.io.ImageIOInterface
% import org.allbinary.string.CommonStrings

-module('CapturedImageInputOutput').
-allbinary_package('org.allbinary.input.media.image.capture').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ImageIOInterface
-allbinary_implements(['ImageIOInterface']).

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
    init_fields(This).


% throws Exception
save(This, Frame) ->
        CommonStrings = 'CommonStrings':getInstance(),
        CapturedBufferedImageCacheable = ((fun(Target_N66116) -> (erlang:get({Target_N66116, '$class'})):get(Target_N66116, Frame) end)(('CapturedBufferedImagesCacheSingleton':getInstance()))),
        (fun(Target_N66196) -> (erlang:get({Target_N66196, '$class'})):putF(Target_N66196, (allbinary_java:string_concat(["Saving: ", (erlang:get({CapturedBufferedImageCacheable, '$class'})):toString(CapturedBufferedImageCacheable)])), This, erlang:get({CommonStrings, 'SAVE'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):save(This, (erlang:get({CapturedBufferedImageCacheable, '$class'})):getBufferedImage(CapturedBufferedImageCacheable), Frame).

save(This, BufferedImage, Frame) ->
        CommonStrings = 'CommonStrings':getInstance(),
        ImageUtil = 'ImageUtil':getInstance(),
        FilePathStringBuffer = 'StringMaker':new(),
        (erlang:get({FilePathStringBuffer, '$class'})):append(FilePathStringBuffer, erlang:get(allbinary_java:static_key('ImageOutputData', 'SAVE_PATH'))),
        (erlang:get({FilePathStringBuffer, '$class'})):append(FilePathStringBuffer, 'LongUtil':fillIn((erlang:get({Frame, '$class'})):toString(Frame))),
        (erlang:get({FilePathStringBuffer, '$class'})):append(FilePathStringBuffer, (fun(Target_N66628) -> (erlang:get({Target_N66628, '$class'})):getExtension(Target_N66628) end)(erlang:get({'MediaDataFactory':getInstance(), 'JPG'}))),
        FilePath = (erlang:get({FilePathStringBuffer, '$class'})):toString(FilePathStringBuffer),
        (fun(Target_N66709) -> (erlang:get({Target_N66709, '$class'})):putF(Target_N66709, (allbinary_java:string_concat([allbinary_java:string_concat(["Image File Path: ", FilePath]), (erlang:get({ImageUtil, '$class'})):toString(ImageUtil, BufferedImage)])), This, erlang:get({CommonStrings, 'SAVE'})) end)(erlang:get({This, logUtil})),
        ImagePersistanceUtil = 'ImagePersistanceUtil':getInstance(),
        (erlang:get({ImagePersistanceUtil, '$class'})):saveWithImageIO(ImagePersistanceUtil, FilePath, BufferedImage).

