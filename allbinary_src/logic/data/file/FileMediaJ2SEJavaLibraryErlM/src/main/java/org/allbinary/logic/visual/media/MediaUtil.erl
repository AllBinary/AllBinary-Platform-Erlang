% Generated Code Do Not Modify
% package org.allbinary.logic.visual.media
% import java.awt.image.BufferedImage
% import java.awt.image.RenderedImage
% import java.util.HashMap
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.image.ImageUtil
% import org.allbinary.string.CommonLabels

-module('MediaUtil').
-allbinary_package('org.allbinary.logic.visual.media').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'MediaUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('MediaUtil', instance)).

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
saveImageFile(This, OriginalImageFile, NewImageFileName, Category, MediaData, NewWidth, NewHeight) when (is_list(NewImageFileName) orelse NewImageFileName =:= undefined), (is_list(Category) orelse Category =:= undefined), is_integer(NewWidth), is_integer(NewHeight) ->
        case ((OriginalImageFile =:= undefined) orelse (not (erlang:get({OriginalImageFile, '$class'})):isFile(OriginalImageFile))) of
            true ->
            erlang:error({'Exception', "Original Image File Does Not Exist."});
            false -> ok
        end,
        BufferedImage = 'ImageIOUtil':read(OriginalImageFile),
        case (BufferedImage =:= undefined) of
            true ->
            erlang:error({'Exception', "Unable to find ImageReader for this file."});
            false -> ok
        end,
        case (fun(Target_N66291) -> (erlang:get({Target_N66291, '$class'})):contains(Target_N66291, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            HashMap = (erlang:get({This, '$class'})):getImageBufferPropertyHashMap(This, BufferedImage),
            (fun(Target_N66399) -> (erlang:get({Target_N66399, '$class'})):putF(Target_N66399, allbinary_java:string_concat(["Image Properties: ", (erlang:get({HashMap, '$class'})):toString(HashMap)]), This, "saveImageFile()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        ImageFile = 'AbFile':createAbFile(allbinary_java:string_concat([Category, NewImageFileName])),
        (erlang:get({ImageFile, '$class'})):createNewFile(ImageFile),
        ImageUtil = 'ImageUtil':getInstance(),
        NewBufferedImage = (erlang:get({ImageUtil, '$class'})):createBufferedImageForSave(ImageUtil, BufferedImage, NewWidth, NewHeight),
        IsWritten = 'ImageIOUtil':write(NewBufferedImage, (erlang:get({MediaData, '$class'})):getName(MediaData), ImageFile),
        case (not IsWritten) of
            true ->
            erlang:error({'Exception', "Unable to write."});
            false -> ok
        end,
        case (fun(Target_N66807) -> (erlang:get({Target_N66807, '$class'})):contains(Target_N66807, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            CommonLabels = 'CommonLabels':getInstance(),
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Get Path: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({OriginalImageFile, '$class'})):getPath(OriginalImageFile)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nNewImageFileName: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, NewImageFileName),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nCategory: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Category),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nSave File Type: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({MediaData, '$class'})):getName(MediaData)),
            (fun(Target_N67210) -> (erlang:get({Target_N67210, '$class'})):append(Target_N67210, erlang:get({CommonLabels, 'WIDTH_LABEL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nNew")),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, NewWidth),
            (fun(Target_N67299) -> (erlang:get({Target_N67299, '$class'})):append(Target_N67299, erlang:get({CommonLabels, 'HEIGHT_LABEL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nNew")),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, NewHeight),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nFile Length: "),
            (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, (erlang:get({OriginalImageFile, '$class'})):length(OriginalImageFile)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nNew File Length: "),
            (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, (erlang:get({ImageFile, '$class'})):length(ImageFile)),
            (fun(Target_N67520) -> (erlang:get({Target_N67520, '$class'})):putF(Target_N67520, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "saveImageFile()") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

getImageBufferPropertyHashMap(BufferedImage) ->
        HashMap = (fun(Target_N67720) -> (erlang:get({Target_N67720, '$class'})):createHashMap(Target_N67720) end)('StdUtil':getInstance()),
        PropertyStringArray = (erlang:get({BufferedImage, '$class'})):getPropertyNames(BufferedImage),
        case (PropertyStringArray =/= undefined) of
            true ->
            lists:foreach(fun(Index) ->
                PropertyObject = (erlang:get({BufferedImage, '$class'})):getProperty(BufferedImage, array:get(Index, PropertyStringArray)),
                (erlang:get({HashMap, '$class'})):put(HashMap, array:get(Index, PropertyStringArray), (erlang:get({PropertyObject, '$class'})):toString(PropertyObject))
            end, lists:seq(0, array:size(PropertyStringArray) - 1));
            false -> ok
        end,
        HashMap.

