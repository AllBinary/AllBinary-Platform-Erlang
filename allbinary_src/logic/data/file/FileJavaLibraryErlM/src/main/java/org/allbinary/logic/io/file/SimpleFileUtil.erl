% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% package org.allbinary.logic.io.file
% import java.io.ByteArrayOutputStream
% import java.io.InputStream
% import java.io.OutputStream
% import java.io.Reader
% import java.io.Writer
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.NullOutputStream
% import org.allbinary.logic.io.NullReader
% import org.allbinary.logic.io.NullWriter
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('SimpleFileUtil').
-allbinary_package('org.allbinary.logic.io.file').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'SimpleFileUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'NULL_WRITER'}, 'SimpleFileUtil':nullWriter()),
    erlang:put({This, 'NULL_READER'}, 'SimpleFileUtil':nullReader()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, nullUtil}, 'NullUtil':getInstance()),
    erlang:put({This, streamUtil}, 'StreamUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('SimpleFileUtil', instance)).

nullOutputStream() ->
        erlang:get(allbinary_java:static_key('NullOutputStream', 'NULL_OUTPUT_STREAM')).

nullWriter() ->
        erlang:get(allbinary_java:static_key('NullWriter', 'NULL_WRITER')).

nullReader() ->
        erlang:get(allbinary_java:static_key('NullReader', 'NULL_READER')).

loadFileAsList(This, InputStream, Max, ByteArray1) when is_integer(Max), (is_tuple(ByteArray1) orelse ByteArray1 =:= undefined) ->
        (erlang:get({This, '$class'})):loadFileAsListReturnLine(This, InputStream, Max, ByteArray1, 0).

loadFileAsListReturnLine(This, InputStream, Max, ByteArray1, IncludeReturnLine) when is_integer(Max), (is_tuple(ByteArray1) orelse ByteArray1 =:= undefined), is_integer(IncludeReturnLine) ->
        try
        StringList = 'BasicArrayListD':new(),
        case (InputStream =:= undefined) of
            true ->
            throw({'$return', StringList});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66695', byteArray}, erlang:get({erlang:get({This, nullUtil}), 'NULL_BYTE_ARRAY'})),
        try
            OutputStream2 = 'ByteArrayOutputStream':new(Max),
            erlang:put({local, ?MODULE, 'N66695', byteArray}, (fun(Target_N66915) -> (erlang:get({Target_N66915, '$class'})):getByteArray(Target_N66915, InputStream, OutputStream2, ByteArray1) end)(erlang:get({This, streamUtil}))),
            (fun(Target_N66966) -> (erlang:get({Target_N66966, '$class'})):close(Target_N66966, InputStream) end)(erlang:get({This, streamUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67012) -> (erlang:get({Target_N67012, '$class'})):close(Target_N67012, InputStream) end)(erlang:get({This, streamUtil})),
            (fun(Target_N67046) -> (erlang:get({Target_N67046, '$class'})):put(Target_N67046, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'ADD'}), E) end)(erlang:get({This, logUtil}))
        end,
        case (erlang:get({local, ?MODULE, 'N66695', byteArray}) =:= undefined) of
            true ->
            throw({'$return', StringList});
            false -> ok
        end,
        Size = array:size(erlang:get({local, ?MODULE, 'N66695', byteArray})),
        erlang:put({local, ?MODULE, 'N66695', index}, 0),
        erlang:put({local, ?MODULE, 'N66695', startIndex}, 0),
        erlang:put({local, ?MODULE, 'N66695', returnLine}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66695', index}) < Size) of true ->
            erlang:put({local, ?MODULE, 'N66695', startIndex}, erlang:get({local, ?MODULE, 'N66695', index})),
            (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N66695', index}) < (Size - 1)) andalso (array:get(erlang:get({local, ?MODULE, 'N66695', index}), erlang:get({local, ?MODULE, 'N66695', byteArray})) =/= $\n)) of true ->
                erlang:put({local, ?MODULE, 'N66695', index}, erlang:get({local, ?MODULE, 'N66695', index}) + 1),
                Loop();
            false -> ok end end)(),
            case (IncludeReturnLine =:= 0) of
                true ->
                case ((erlang:get({local, ?MODULE, 'N66695', index}) > 0) andalso (array:get((erlang:get({local, ?MODULE, 'N66695', index}) - 1), erlang:get({local, ?MODULE, 'N66695', byteArray})) =:= $\r)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66695', returnLine}, 1);
                    false ->
                    erlang:put({local, ?MODULE, 'N66695', returnLine}, 0)
                end;
                false -> ok
            end,
            S = allbinary_java:to_string(erlang:get({local, ?MODULE, 'N66695', byteArray}), erlang:get({local, ?MODULE, 'N66695', startIndex}), ((((erlang:get({local, ?MODULE, 'N66695', index}) + IncludeReturnLine) - erlang:get({local, ?MODULE, 'N66695', returnLine})) - erlang:get({local, ?MODULE, 'N66695', startIndex})))),
            (erlang:get({StringList, '$class'})):add(StringList, S),
            erlang:put({local, ?MODULE, 'N66695', index}, erlang:get({local, ?MODULE, 'N66695', index}) + 1),
            Loop();
        false -> ok end end)(),
        StringList
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

createStringFromArrayOfStrings(This, StringArray) when (is_tuple(StringArray) orelse StringArray =:= undefined) ->
        StringMaker = 'StringMaker':new(),
        Size = array:size(StringArray),
        lists:foreach(fun(Index) ->
            (erlang:get({StringMaker, '$class'})):append(StringMaker, array:get(Index, StringArray))
        end, lists:seq(0, Size - 1)),
        (erlang:get({StringMaker, '$class'})):toString(StringMaker).

