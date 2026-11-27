% 
% AllBinary Open License Version 1 
% Copyright (c) 2026 AllBinary 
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
% import java.io.File
% import java.io.FileInputStream
% import java.io.InputStream
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings

-module('AbFileSystem').
-allbinary_package('org.allbinary.logic.io.file').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AbFileSystem':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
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
        erlang:get(allbinary_java:static_key('AbFileSystem', instance)).

isDirectoryOrFile(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        File = 'JavaFile':new(Path),
        ((erlang:get({File, '$class'})):isDirectory(File) orelse (erlang:get({File, '$class'})):isFile(File)).

isDirectory(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        (fun(Target_N66133) -> (erlang:get({Target_N66133, '$class'})):isDirectory(Target_N66133) end)('JavaFile':new(Path)).

getFilesAsStringArrayForPath(This, CurrentDirPath) when (is_list(CurrentDirPath) orelse CurrentDirPath =:= undefined) ->
        try
        File = 'JavaFile':new(CurrentDirPath),
        case (erlang:get({File, '$class'})):exists(File) of
            true ->
            throw({'$return', (erlang:get({File, '$class'})):list(File)});
            false ->
            throw({'$return', (fun(Target_N66302) -> (erlang:get({Target_N66302, '$class'})):getArrayInstance(Target_N66302) end)('StringUtil':getInstance())})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

readAsString(This, FileName) when (is_list(FileName) orelse FileName =:= undefined) ->
        Bytes = array:new(1000000, {default, 0}),
        (erlang:get({This, '$class'})):readAsString(This, FileName, Bytes).

readAsString(This, FileName, Bytes) when (is_list(FileName) orelse FileName =:= undefined), (is_tuple(Bytes) orelse Bytes =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66556', bytes}, Bytes),
        try
        erlang:put({local, ?MODULE, 'N66556', closeable}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
        try
            IdFile = 'FileInputStream':new(FileName),
            erlang:put({local, ?MODULE, 'N66556', closeable}, IdFile),
            Size = (erlang:get({IdFile, '$class'})):read(IdFile, erlang:get({local, ?MODULE, 'N66556', bytes})),
            case (Size > 0) of
                true ->
                throw({'$return', allbinary_java:to_string(erlang:get({local, ?MODULE, 'N66556', bytes}), 0, Size)});
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66877) -> (erlang:get({Target_N66877, '$class'})):put(Target_N66877, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "readAsString", E) end)(erlang:get({This, logUtil}))
        after
            (erlang:get({This, '$class'})):close(This, erlang:get({local, ?MODULE, 'N66556', closeable}))
        end,
        erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

close(This, Closeable) ->
        try
        try
            case (Closeable =/= undefined) of
                true ->
                InputStream = (Closeable),
                (erlang:get({InputStream, '$class'})):close(InputStream);
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67210) -> (erlang:get({Target_N67210, '$class'})):put(Target_N67210, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CLOSE'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        IsDirectory = (fun(Target_N67376) -> (erlang:get({Target_N67376, '$class'})):isDirectory(Target_N67376, "c:") end)('AbFileSystem':getInstance()),
        io:format("~ts~n", [allbinary_java:to_string(allbinary_java:string_concat(["isDirectory: ", IsDirectory]))]).

