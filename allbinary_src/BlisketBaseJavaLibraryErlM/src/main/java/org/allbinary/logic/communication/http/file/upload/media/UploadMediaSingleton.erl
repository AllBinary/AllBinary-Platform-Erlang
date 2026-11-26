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
% package org.allbinary.logic.communication.http.file.upload.media
% import java.util.HashMap
% import java.util.Set
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.media.MediaData
% import org.allbinary.logic.visual.media.MediaIOUtil
% import org.allbinary.logic.visual.media.MediaTypeData
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('UploadMediaSingleton').
-allbinary_package('org.allbinary.logic.communication.http.file.upload.media').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, uploadMedia}, undefined),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, readerFileTypesHashMap, undefined),
    allbinary_java:init_field(This, writerFileTypesHashMap, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, readerFileTypesHashMap}, (fun(Target_N66173) -> (erlang:get({Target_N66173, '$class'})):createHashMap(Target_N66173) end)('StdUtil':getInstance())),
        erlang:put({This, writerFileTypesHashMap}, (fun(Target_N66217) -> (erlang:get({Target_N66217, '$class'})):createHashMap(Target_N66217) end)('StdUtil':getInstance())),
        HashMap = 'MediaData':toHashMap(),
        Set = (erlang:get({HashMap, '$class'})):keySet(HashMap),
        MediaDataNameArray = (erlang:get({Set, '$class'})):toArray(Set),
        Size = array:size(MediaDataNameArray),
        lists:foreach(fun(Index) ->
            MediaDataName = array:get(Index, MediaDataNameArray),
            MediaData = (erlang:get({HashMap, '$class'})):get(HashMap, MediaDataName),
            (fun(Target_N66580) -> (erlang:get({Target_N66580, '$class'})):put(Target_N66580, (erlang:get({MediaData, '$class'})):getName(MediaData), (erlang:get({MediaData, '$class'})):getType(MediaData)) end)(erlang:get({This, readerFileTypesHashMap}))
        end, lists:seq(0, Size - 1)),
        MediaIOUtil = 'MediaIOUtil':getInstance(),
        RESIZABLE_MEDIA = erlang:get({'MediaTypeData':getInstance(), 'RESIZABLE_MEDIA'}),
        ReaderFileTypes = (erlang:get({MediaIOUtil, '$class'})):getReaderFormatNames(MediaIOUtil),
        lists:foreach(fun(Index) ->
            (fun(Target_N66861) -> (erlang:get({Target_N66861, '$class'})):put(Target_N66861, array:get(Index, ReaderFileTypes), RESIZABLE_MEDIA) end)(erlang:get({This, readerFileTypesHashMap}))
        end, lists:seq(0, array:size(ReaderFileTypes) - 1)),
        WriterFileTypes = (erlang:get({MediaIOUtil, '$class'})):getWriterFormatNames(MediaIOUtil),
        lists:foreach(fun(Index) ->
            (fun(Target_N67049) -> (erlang:get({Target_N67049, '$class'})):put(Target_N67049, array:get(Index, WriterFileTypes), RESIZABLE_MEDIA) end)(erlang:get({This, writerFileTypesHashMap}))
        end, lists:seq(0, array:size(WriterFileTypes) - 1)),
        case (fun(Target_N67181) -> (erlang:get({Target_N67181, '$class'})):contains(Target_N67181, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Supported Media Readers: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67323) -> (erlang:get({Target_N67323, '$class'})):toString(Target_N67323) end)(erlang:get({This, readerFileTypesHashMap}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Writers: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67392) -> (erlang:get({Target_N67392, '$class'})):toString(Target_N67392) end)(erlang:get({This, writerFileTypesHashMap}))),
            (fun(Target_N67417) -> (erlang:get({Target_N67417, '$class'})):putF(Target_N67417, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

getInstance() ->
        case (erlang:get(allbinary_java:static_key('UploadMediaSingleton', uploadMedia)) =:= undefined) of
            true ->
            erlang:put(allbinary_java:static_key('UploadMediaSingleton', uploadMedia), 'UploadMediaSingleton':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('UploadMediaSingleton', uploadMedia)).

isReaderSupported(This, MediaFileType) when (is_list(MediaFileType) orelse MediaFileType =:= undefined) ->
        (fun(Target_N67636) -> (erlang:get({Target_N67636, '$class'})):containsKey(Target_N67636, MediaFileType) end)(erlang:get({This, readerFileTypesHashMap})).

isWriterSupported(This, MediaFileType) when (is_list(MediaFileType) orelse MediaFileType =:= undefined) ->
        (fun(Target_N67716) -> (erlang:get({Target_N67716, '$class'})):containsKey(Target_N67716, MediaFileType) end)(erlang:get({This, readerFileTypesHashMap})).

isSupported(This, MediaFileType) when (is_list(MediaFileType) orelse MediaFileType =:= undefined) ->
        ((erlang:get({This, '$class'})):isReaderSupported(This, MediaFileType) andalso (erlang:get({This, '$class'})):isWriterSupported(This, MediaFileType)).

isMedia(This, MediaFileType, AMediaType) when (is_list(MediaFileType) orelse MediaFileType =:= undefined), (is_list(AMediaType) orelse AMediaType =:= undefined) ->
        ((erlang:get({This, '$class'})):isReaderMedia(This, MediaFileType, AMediaType) andalso (erlang:get({This, '$class'})):isWriterMedia(This, MediaFileType, AMediaType)).

isReaderMedia(This, MediaFileType, AMediaType) when (is_list(MediaFileType) orelse MediaFileType =:= undefined), (is_list(AMediaType) orelse AMediaType =:= undefined) ->
        (erlang:get({This, '$class'})):isMedia(This, MediaFileType, AMediaType, erlang:get({This, readerFileTypesHashMap})).

isWriterMedia(This, MediaFileType, AMediaType) when (is_list(MediaFileType) orelse MediaFileType =:= undefined), (is_list(AMediaType) orelse AMediaType =:= undefined) ->
        (erlang:get({This, '$class'})):isMedia(This, MediaFileType, AMediaType, erlang:get({This, writerFileTypesHashMap})).

isMedia(This, MediaFileType, AMediaType, HashMap) when (is_list(MediaFileType) orelse MediaFileType =:= undefined), (is_list(AMediaType) orelse AMediaType =:= undefined) ->
        try
        case (erlang:get({HashMap, '$class'})):containsKey(HashMap, MediaFileType) of
            true ->
            MediaType = (erlang:get({HashMap, '$class'})):get(HashMap, MediaFileType),
            case ((erlang:get({MediaType, '$class'})):compareTo(MediaType, AMediaType) =:= 0) of
                true ->
                throw({'$return', true});
                false ->
                throw({'$return', false})
            end;
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

