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
% package org.allbinary.logic.io.file
% import java.nio.channels.FileChannel
% import java.nio.channels.FileLock
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.AbFileOutputStream
% import org.allbinary.logic.io.StreamUtil

-module('FileLockUtil').
-allbinary_package('org.allbinary.logic.io.file').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'FileLockUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('FileLockUtil', instance)).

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
getAll(This, Vector, IsReturnOnFailure) when is_boolean(IsReturnOnFailure) ->
        try
        FileLockVector = 'BasicArrayListD':new(),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            File = (erlang:get({Vector, '$class'})):get(Vector, Index),
            FileLock = (erlang:get({This, '$class'})):getLock(This, File),
            case (FileLock =/= undefined) of
                true ->
                (fun(Target_N66312) -> (erlang:get({Target_N66312, '$class'})):putF(Target_N66312, allbinary_java:string_concat(["File Lock Obtained: ", (erlang:get({File, '$class'})):getAbsolutePath(File)]), This, "getAll") end)(erlang:get({This, logUtil})),
                (erlang:get({FileLockVector, '$class'})):add(FileLockVector, FileLock);
                false ->
                case IsReturnOnFailure of
                true ->
                (fun(Target_N66234) -> (erlang:get({Target_N66234, '$class'})):putF(Target_N66234, allbinary_java:string_concat(["Total Locks Obtained: ", (erlang:get({FileLockVector, '$class'})):size(FileLockVector)]), This, "getAll") end)(erlang:get({This, logUtil})),
                throw({'$return', FileLockVector});
                false -> ok
            end
            end
        end, lists:seq(0, Size - 1)),
        (fun(Target_N66470) -> (erlang:get({Target_N66470, '$class'})):putF(Target_N66470, allbinary_java:string_concat(["Total Locks Obtained: ", (erlang:get({FileLockVector, '$class'})):size(FileLockVector)]), This, "getAll") end)(erlang:get({This, logUtil})),
        FileLockVector
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getAllPossible(This, Vector) ->
        (erlang:get({This, '$class'})):getAll(This, Vector, false).

% throws Exception
getAllOrNone(This, Vector) ->
        try
        FileLockVector = (erlang:get({This, '$class'})):getAll(This, Vector, true),
        case ((erlang:get({Vector, '$class'})):size(Vector) =/= (erlang:get({FileLockVector, '$class'})):size(FileLockVector)) of
            true ->
            throw({'$return', 'BasicArrayListD':new()});
            false ->
            throw({'$return', FileLockVector})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getLock(This, File) ->
        try
        try
            throw({'$return', (erlang:get({This, '$class'})):getLock(This, 'AbFileOutputStream':createFromAbFileAppend(File, true))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66974) -> (erlang:get({Target_N66974, '$class'})):put(Target_N66974, "Exception returns null", This, "getLock", E) end)(erlang:get({This, logUtil})),
            throw({'$return', undefined})
        after
            ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
% unreachable Java overload getLock(AbFileOutputStream fileOutputStream) has the same guards as an earlier clause

% unreachable Java overload getLock(FileChannel fileChannel) has the same guards as an earlier clause
.

% throws Exception
getLock__LAbFile_2(This, File) ->
        try
        try
            throw({'$return', (erlang:get({This, '$class'})):getLock(This, 'AbFileOutputStream':createFromAbFileAppend(File, true))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66974) -> (erlang:get({Target_N66974, '$class'})):put(Target_N66974, "Exception returns null", This, "getLock", E) end)(erlang:get({This, logUtil})),
            throw({'$return', undefined})
        after
            ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getLock__LAbFileOutputStream_2(This, FileOutputStream) ->
        try
        try
            FileLock = (erlang:get({This, '$class'})):getLock(This, (erlang:get({FileOutputStream, '$class'})):getChannel(FileOutputStream)),
            throw({'$return', FileLock})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67281) -> (erlang:get({Target_N67281, '$class'})):put(Target_N67281, "Exception returns null", This, "getLock", E) end)(erlang:get({This, logUtil})),
            throw({'$return', undefined})
        after
            (fun(Target_N67117) -> (erlang:get({Target_N67117, '$class'})):putF(Target_N67117, "Finally - Closing FileOutputStream", This, "getLock") end)(erlang:get({This, logUtil})),
            (fun(Target_N67154) -> (erlang:get({Target_N67154, '$class'})):close(Target_N67154, FileOutputStream) end)('StreamUtil':getInstance())
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getLock__LFileChannel_2(This, FileChannel) ->
        try
        try
            FileLock = (erlang:get({FileChannel, '$class'})):tryLock(FileChannel),
            throw({'$return', FileLock})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67559) -> (erlang:get({Target_N67559, '$class'})):put(Target_N67559, "Exception returns null", This, "getLock", E) end)(erlang:get({This, logUtil})),
            throw({'$return', undefined})
        after
            (fun(Target_N67424) -> (erlang:get({Target_N67424, '$class'})):putF(Target_N67424, "Finally - Closing FileChannel", This, "getLock") end)(erlang:get({This, logUtil})),
            (erlang:get({FileChannel, '$class'})):close(FileChannel)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.



