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
% import java.io.InputStream
% import java.io.OutputStream
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.io.AbDataOutputStream
% import org.allbinary.logic.io.AbFileInputStream
% import org.allbinary.logic.io.AbFileLocalInputStream
% import org.allbinary.logic.io.AbIOSystem
% import org.allbinary.logic.io.DataOutputStreamFactory
% import org.allbinary.logic.io.FileStreamFactory
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.io.file.directory.Directory
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import java.io.File
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('FileUtil').
-allbinary_package('org.allbinary.logic.io.file').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'FileUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, directory}, 'Directory':getInstance()),
    erlang:put({This, logConfigTypeFactory}, 'LogConfigTypeFactory':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, streamUtil}, 'StreamUtil':getInstance()),
    erlang:put({This, 'WRITE_LABEL'}, "Write file: "),
    erlang:put({This, 'DATA_LABEL'}, " data: "),
    erlang:put({This, 'WRITE_METHOD'}, "write"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('FileUtil', instance)).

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
write(This, FilePath, String) when (is_list(FilePath) orelse FilePath =:= undefined), (is_list(String) orelse String =:= undefined) ->
        erlang:put({local, ?MODULE, 'N80494', dataOutputStream}, undefined),
        try
            'PreLogUtil':put((fun(Target_N80606) -> (erlang:get({Target_N80606, '$class'})):toString(Target_N80606) end)((fun(Target_N80613) -> (erlang:get({Target_N80613, '$class'})):append(Target_N80613, String) end)((fun(Target_N80620) -> (erlang:get({Target_N80620, '$class'})):append(Target_N80620, erlang:get({This, 'DATA_LABEL'})) end)((fun(Target_N80627) -> (erlang:get({Target_N80627, '$class'})):append(Target_N80627, FilePath) end)((fun(Target_N80634) -> (erlang:get({Target_N80634, '$class'})):append(Target_N80634, erlang:get({This, 'WRITE_LABEL'})) end)('StringMaker':new()))))), This, erlang:get({This, 'WRITE_METHOD'})),
            FileInputStreamFactory = 'FileStreamFactory':getInstance(),
            FileOutputStream = (erlang:get({FileInputStreamFactory, '$class'})):getFileOutputStreamInstance(FileInputStreamFactory, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), FilePath),
            erlang:put({local, ?MODULE, 'N80494', dataOutputStream}, 'AbDataOutputStream':new(FileOutputStream)),
            (fun(Target_N80907) -> (erlang:get({Target_N80907, '$class'})):write(Target_N80907, (erlang:get({String, '$class'})):getBytes(String), 0, string:length(String)) end)(erlang:get({local, ?MODULE, 'N80494', dataOutputStream})),
            (fun(Target_N80966) -> (erlang:get({Target_N80966, '$class'})):flush(Target_N80966) end)(erlang:get({local, ?MODULE, 'N80494', dataOutputStream}))
        after
            (fun(Target_N80543) -> (erlang:get({Target_N80543, '$class'})):close(Target_N80543, erlang:get({local, ?MODULE, 'N80494', dataOutputStream})) end)('StreamUtil':getInstance())
        end;
% throws Exception
write(This, InputStream, File) ->
        DataOutputStream = (fun(Target_N66687) -> (erlang:get({Target_N66687, '$class'})):getInstanceForAbFile(Target_N66687, File) end)('DataOutputStreamFactory':getInstance()),
        (erlang:get({This, '$class'})):write(This, InputStream, DataOutputStream)
% unreachable Java overload write(InputStream inputStream, AbDataOutputStream dataOutputStream) has the same guards as an earlier clause
.

% throws Exception
write__LInputStream_2LAbFile_2(This, InputStream, File) ->
        DataOutputStream = (fun(Target_N66687) -> (erlang:get({Target_N66687, '$class'})):getInstanceForAbFile(Target_N66687, File) end)('DataOutputStreamFactory':getInstance()),
        (erlang:get({This, '$class'})):write(This, InputStream, DataOutputStream).

% throws Exception
write__LInputStream_2LAbDataOutputStream_2(This, InputStream, DataOutputStream) ->
        erlang:put({local, ?MODULE, 'N66841', dataOutputStream}, DataOutputStream),
        try
            erlang:put({local, ?MODULE, 'N66841', dataOutputStream}, (fun(Target_N66921) -> (erlang:get({Target_N66921, '$class'})):get(Target_N66921, InputStream, erlang:get({local, ?MODULE, 'N66841', dataOutputStream}), array:new(16384, {default, 0})) end)('StreamUtil':getInstance())),
            (fun(Target_N66997) -> (erlang:get({Target_N66997, '$class'})):flush(Target_N66997) end)(erlang:get({local, ?MODULE, 'N66841', dataOutputStream}))
        after
            (fun(Target_N66860) -> (erlang:get({Target_N66860, '$class'})):close(Target_N66860, erlang:get({local, ?MODULE, 'N66841', dataOutputStream})) end)('StreamUtil':getInstance())
        end.

% throws Exception
write__LString_2LString_2(This, FilePath, String) when (is_list(FilePath) orelse FilePath =:= undefined), (is_list(String) orelse String =:= undefined) ->
        erlang:put({local, ?MODULE, 'N80494', dataOutputStream}, undefined),
        try
            'PreLogUtil':put((fun(Target_N80606) -> (erlang:get({Target_N80606, '$class'})):toString(Target_N80606) end)((fun(Target_N80613) -> (erlang:get({Target_N80613, '$class'})):append(Target_N80613, String) end)((fun(Target_N80620) -> (erlang:get({Target_N80620, '$class'})):append(Target_N80620, erlang:get({This, 'DATA_LABEL'})) end)((fun(Target_N80627) -> (erlang:get({Target_N80627, '$class'})):append(Target_N80627, FilePath) end)((fun(Target_N80634) -> (erlang:get({Target_N80634, '$class'})):append(Target_N80634, erlang:get({This, 'WRITE_LABEL'})) end)('StringMaker':new()))))), This, erlang:get({This, 'WRITE_METHOD'})),
            FileInputStreamFactory = 'FileStreamFactory':getInstance(),
            FileOutputStream = (erlang:get({FileInputStreamFactory, '$class'})):getFileOutputStreamInstance(FileInputStreamFactory, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), FilePath),
            erlang:put({local, ?MODULE, 'N80494', dataOutputStream}, 'AbDataOutputStream':new(FileOutputStream)),
            (fun(Target_N80907) -> (erlang:get({Target_N80907, '$class'})):write(Target_N80907, (erlang:get({String, '$class'})):getBytes(String), 0, string:length(String)) end)(erlang:get({local, ?MODULE, 'N80494', dataOutputStream})),
            (fun(Target_N80966) -> (erlang:get({Target_N80966, '$class'})):flush(Target_N80966) end)(erlang:get({local, ?MODULE, 'N80494', dataOutputStream}))
        after
            (fun(Target_N80543) -> (erlang:get({Target_N80543, '$class'})):close(Target_N80543, erlang:get({local, ?MODULE, 'N80494', dataOutputStream})) end)('StreamUtil':getInstance())
        end.


% throws Exception
write(This, InputStream, DataOutputStream, Buffer) when (is_tuple(Buffer) orelse Buffer =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67082', dataOutputStream}, DataOutputStream),
        try
            erlang:put({local, ?MODULE, 'N67082', dataOutputStream}, (fun(Target_N67162) -> (erlang:get({Target_N67162, '$class'})):get(Target_N67162, InputStream, erlang:get({local, ?MODULE, 'N67082', dataOutputStream}), Buffer) end)('StreamUtil':getInstance())),
            (fun(Target_N67227) -> (erlang:get({Target_N67227, '$class'})):flush(Target_N67227) end)(erlang:get({local, ?MODULE, 'N67082', dataOutputStream}))
        after
            (fun(Target_N67101) -> (erlang:get({Target_N67101, '$class'})):close(Target_N67101, erlang:get({local, ?MODULE, 'N67082', dataOutputStream})) end)('StreamUtil':getInstance())
        end.

% throws Exception
copy(This, DataInputStream, DataOutputStream) ->
        erlang:put({local, ?MODULE, 'N67330', dataOutputStream}, DataOutputStream),
        try
            erlang:put({local, ?MODULE, 'N67330', dataOutputStream}, (fun(Target_N67449) -> (erlang:get({Target_N67449, '$class'})):get(Target_N67449, DataInputStream, erlang:get({local, ?MODULE, 'N67330', dataOutputStream}), array:new(16384, {default, 0})) end)('StreamUtil':getInstance())),
            (fun(Target_N67525) -> (erlang:get({Target_N67525, '$class'})):flush(Target_N67525) end)(erlang:get({local, ?MODULE, 'N67330', dataOutputStream}))
        after
            (fun(Target_N67349) -> (erlang:get({Target_N67349, '$class'})):close(Target_N67349, erlang:get({local, ?MODULE, 'N67330', dataOutputStream})) end)('StreamUtil':getInstance()),
            (fun(Target_N67388) -> (erlang:get({Target_N67388, '$class'})):close(Target_N67388, DataInputStream) end)('StreamUtil':getInstance())
        end
% unreachable Java overload copy(AbPath fromAbPath, AbPath to) has the same guards as an earlier clause
.

% throws Exception
copy__LAbFileInputStream_2LAbDataOutputStream_2(This, DataInputStream, DataOutputStream) ->
        erlang:put({local, ?MODULE, 'N67330', dataOutputStream}, DataOutputStream),
        try
            erlang:put({local, ?MODULE, 'N67330', dataOutputStream}, (fun(Target_N67449) -> (erlang:get({Target_N67449, '$class'})):get(Target_N67449, DataInputStream, erlang:get({local, ?MODULE, 'N67330', dataOutputStream}), array:new(16384, {default, 0})) end)('StreamUtil':getInstance())),
            (fun(Target_N67525) -> (erlang:get({Target_N67525, '$class'})):flush(Target_N67525) end)(erlang:get({local, ?MODULE, 'N67330', dataOutputStream}))
        after
            (fun(Target_N67349) -> (erlang:get({Target_N67349, '$class'})):close(Target_N67349, erlang:get({local, ?MODULE, 'N67330', dataOutputStream})) end)('StreamUtil':getInstance()),
            (fun(Target_N67388) -> (erlang:get({Target_N67388, '$class'})):close(Target_N67388, DataInputStream) end)('StreamUtil':getInstance())
        end.

% throws Exception
copy__LAbPath_2LAbPath_2(This, FromAbPath, To) ->
        try
        COPY = "copy",
        try
            case (fun(Target_N77189) -> (erlang:get({Target_N77189, '$class'})):contains(Target_N77189, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N77132', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N77289) -> (erlang:get({Target_N77289, '$class'})):append(Target_N77289, "Copying AbPaths from: ") end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                (fun(Target_N77316) -> (erlang:get({Target_N77316, '$class'})):append(Target_N77316, (erlang:get({FromAbPath, '$class'})):toString(FromAbPath)) end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                (fun(Target_N77355) -> (erlang:get({Target_N77355, '$class'})):append(Target_N77355, " to: ") end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                (fun(Target_N77382) -> (erlang:get({Target_N77382, '$class'})):append(Target_N77382, (erlang:get({To, '$class'})):toString(To)) end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                (fun(Target_N77421) -> (erlang:get({Target_N77421, '$class'})):putF(Target_N77421, (fun(Target_N77441) -> (erlang:get({Target_N77441, '$class'})):toString(Target_N77441) end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})), getInstance(), COPY) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (FromAbPath =:= undefined) of
                true ->
                erlang:error({'Exception', "Cannot Copy From A Null Location"});
                false -> ok
            end,
            case (To =:= undefined) of
                true ->
                erlang:error({'Exception', "Cannot Copy To A Null Location"});
                false -> ok
            end,
            FromLocationFile = 'AbFile':createAbFileFromAbPath(FromAbPath),
            ToLocationFile = 'AbFile':createAbFileFromAbPath(To),
            case (erlang:get({FromLocationFile, '$class'})):isFile(FromLocationFile) of
                true ->
                case (erlang:get({ToLocationFile, '$class'})):isDirectory(ToLocationFile) of
                    true ->
                    erlang:put({local, ?MODULE, 'N77132', file}, 'AbFile':createAbFileWithChild(ToLocationFile, (erlang:get({FromLocationFile, '$class'})):getName(FromLocationFile))),
                    (erlang:get({This, '$class'})):copyFile(This, FromLocationFile, erlang:get({local, ?MODULE, 'N77132', file})),
                    case (fun(Target_N79237) -> (erlang:get({Target_N79237, '$class'})):contains(Target_N79237, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N77132', stringBuffer}, 'StringMaker':new()),
                        (fun(Target_N79330) -> (erlang:get({Target_N79330, '$class'})):append(Target_N79330, "Copied file=") end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                        (fun(Target_N79357) -> (erlang:get({Target_N79357, '$class'})):append(Target_N79357, (erlang:get({FromLocationFile, '$class'})):getName(FromLocationFile)) end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                        (fun(Target_N79396) -> (erlang:get({Target_N79396, '$class'})):append(Target_N79396, " from: ") end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                        (fun(Target_N79423) -> (erlang:get({Target_N79423, '$class'})):append(Target_N79423, (erlang:get({FromLocationFile, '$class'})):getPath(FromLocationFile)) end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                        (fun(Target_N79462) -> (erlang:get({Target_N79462, '$class'})):append(Target_N79462, " to: ") end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                        (fun(Target_N79489) -> (erlang:get({Target_N79489, '$class'})):append(Target_N79489, (erlang:get({ToLocationFile, '$class'})):getPath(ToLocationFile)) end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                        (fun(Target_N79528) -> (erlang:get({Target_N79528, '$class'})):putF(Target_N79528, (fun(Target_N79548) -> (erlang:get({Target_N79548, '$class'})):toString(Target_N79548) end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})), getInstance(), COPY) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end;
                    false ->
                    (erlang:get({This, '$class'})):copyFile(This, FromLocationFile, ToLocationFile),
                    case (fun(Target_N78809) -> (erlang:get({Target_N78809, '$class'})):contains(Target_N78809, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N77132', stringBuffer}, 'StringMaker':new()),
                        (fun(Target_N78902) -> (erlang:get({Target_N78902, '$class'})):append(Target_N78902, "Copied file with new name ") end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                        (fun(Target_N78929) -> (erlang:get({Target_N78929, '$class'})):append(Target_N78929, " from: ") end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                        (fun(Target_N78956) -> (erlang:get({Target_N78956, '$class'})):append(Target_N78956, (erlang:get({FromLocationFile, '$class'})):getPath(FromLocationFile)) end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                        (fun(Target_N78995) -> (erlang:get({Target_N78995, '$class'})):append(Target_N78995, " to: ") end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                        (fun(Target_N79022) -> (erlang:get({Target_N79022, '$class'})):append(Target_N79022, (erlang:get({ToLocationFile, '$class'})):getPath(ToLocationFile)) end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                        (fun(Target_N79061) -> (erlang:get({Target_N79061, '$class'})):putF(Target_N79061, (fun(Target_N79081) -> (erlang:get({Target_N79081, '$class'})):toString(Target_N79081) end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})), getInstance(), COPY) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end
                end;
                false ->
                case ((erlang:get({FromLocationFile, '$class'})):isDirectory(FromLocationFile) andalso (erlang:get({ToLocationFile, '$class'})):isDirectory(ToLocationFile)) of
                true ->
                case ((fun(Target_N77772) -> (erlang:get({Target_N77772, '$class'})):charAt(Target_N77772, ((fun(Target_N77801) -> (erlang:get({Target_N77801, '$class'})):length(Target_N77801) end)((erlang:get({FromAbPath, '$class'})):toFileSystemString(FromAbPath)) - 1)) end)((erlang:get({FromAbPath, '$class'})):toFileSystemString(FromAbPath)) =:= 'JavaFile':separatorChar()) of
                    true ->
                    case (fun(Target_N78104) -> (erlang:get({Target_N78104, '$class'})):contains(Target_N78104, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N78158) -> (erlang:get({Target_N78158, '$class'})):putF(Target_N78158, "Copying subdirectories", getInstance(), COPY) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    FileArray = 'FileWrapperUtil':wrapFiles((erlang:get({FromLocationFile, '$class'})):listFiles(FromLocationFile)),
                    lists:foreach(fun(Index) ->
                        erlang:put({local, ?MODULE, 'N77132', file}, array:get(Index, FileArray)),
                        case (fun(Target_N78329) -> (erlang:get({Target_N78329, '$class'})):isFile(Target_N78329) end)(erlang:get({local, ?MODULE, 'N77132', file})) of
                            true ->
                            AFile = 'AbFile':createAbFileWithChild(ToLocationFile, (fun(Target_N78477) -> (erlang:get({Target_N78477, '$class'})):getName(Target_N78477) end)(erlang:get({local, ?MODULE, 'N77132', file}))),
                            (erlang:get({This, '$class'})):copyFile(This, erlang:get({local, ?MODULE, 'N77132', file}), AFile);
                            false ->
                            case (fun(Target_N78348) -> (erlang:get({Target_N78348, '$class'})):isDirectory(Target_N78348) end)(erlang:get({local, ?MODULE, 'N77132', file})) of
                            true ->
                            (erlang:get({This, '$class'})):copyDirectory(This, erlang:get({local, ?MODULE, 'N77132', file}), ToLocationFile);
                            false ->
                            erlang:error({'Exception', "File Copy Error"})
                        end
                        end
                    end, lists:seq(0, array:size(FileArray) - 1)),
                    case (fun(Target_N78625) -> (erlang:get({Target_N78625, '$class'})):contains(Target_N78625, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N78679) -> (erlang:get({Target_N78679, '$class'})):putF(Target_N78679, "Copied subdirectories", getInstance(), COPY) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end;
                    false ->
                    case (fun(Target_N77857) -> (erlang:get({Target_N77857, '$class'})):contains(Target_N77857, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N77911) -> (erlang:get({Target_N77911, '$class'})):putF(Target_N77911, "Copyinhg directory", getInstance(), COPY) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    (erlang:get({This, '$class'})):copyDirectory(This, FromLocationFile, ToLocationFile),
                    case (fun(Target_N77994) -> (erlang:get({Target_N77994, '$class'})):contains(Target_N77994, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N78048) -> (erlang:get({Target_N78048, '$class'})):putF(Target_N78048, "Copied directory", getInstance(), COPY) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end
                end;
                false -> ok
            end
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N79619) -> (erlang:get({Target_N79619, '$class'})):contains(Target_N79619, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILEERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N77132', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N79719) -> (erlang:get({Target_N79719, '$class'})):append(Target_N79719, "Error Copying fromAbPath: ") end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                (fun(Target_N79746) -> (erlang:get({Target_N79746, '$class'})):append(Target_N79746, (erlang:get({FromAbPath, '$class'})):toString(FromAbPath)) end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                (fun(Target_N79785) -> (erlang:get({Target_N79785, '$class'})):append(Target_N79785, " to: ") end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                (fun(Target_N79812) -> (erlang:get({Target_N79812, '$class'})):append(Target_N79812, (erlang:get({To, '$class'})):toString(To)) end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})),
                (fun(Target_N79851) -> (erlang:get({Target_N79851, '$class'})):put(Target_N79851, (fun(Target_N79871) -> (erlang:get({Target_N79871, '$class'})):toString(Target_N79871) end)(erlang:get({local, ?MODULE, 'N77132', stringBuffer})), getInstance(), COPY, E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
fixPath(This, File, Path, RealPath, Cloud) when (is_list(Cloud) orelse Cloud =:= undefined) ->
        BeginIndex = ((fun(Target_N67633) -> (erlang:get({Target_N67633, '$class'})):indexOf(Target_N67633, Cloud) end)((erlang:get({File, '$class'})):getPath(File)) + string:length(Cloud)),
        EndIndex = (fun(Target_N67708) -> (erlang:get({Target_N67708, '$class'})):indexOf(Target_N67708, (erlang:get({File, '$class'})):getName(File)) end)((erlang:get({File, '$class'})):getPath(File)),
        FixedPathString = allbinary_java:string_concat([(erlang:get({RealPath, '$class'})):toFileSystemString(RealPath), (fun(Target_N67798) -> (erlang:get({Target_N67798, '$class'})):substring(Target_N67798, BeginIndex, EndIndex) end)((erlang:get({File, '$class'})):getPath(File))]),
        FixedPath = 'AbPath':new(FixedPathString, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        (fun(Target_N67935) -> (erlang:get({Target_N67935, '$class'})):create(Target_N67935, FixedPath) end)(erlang:get({This, directory})),
        String = (erlang:get({FixedPath, '$class'})):toFileSystemString(FixedPath),
        case (fun(Target_N68019) -> (erlang:get({Target_N68019, '$class'})):contains(Target_N68019, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68073) -> (erlang:get({Target_N68073, '$class'})):putF(Target_N68073, String, This, "fixPath") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        OutPath = 'AbPath':new(String, (erlang:get({File, '$class'})):getName(File)),
        OutPath.

% throws Exception
copyToCloud(This, File, OutFile, OverwriteNewer, OverwriteAll) when is_boolean(OverwriteNewer), is_boolean(OverwriteAll) ->
        try
        try
            erlang:put({local, ?MODULE, 'N69680', stringBuffer}, 'StringMaker':new()),
            case (not (erlang:get({This, '$class'})):copyPrepare(This, File, OutFile, OverwriteNewer, OverwriteAll)) of
                true ->
                throw({'$return', ok});
                false ->
                case (fun(Target_N69797) -> (erlang:get({Target_N69797, '$class'})):contains(Target_N69797, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N69851) -> (erlang:get({Target_N69851, '$class'})):delete(Target_N69851, 0, (fun(Target_N69872) -> (erlang:get({Target_N69872, '$class'})):length(Target_N69872) end)(erlang:get({local, ?MODULE, 'N69680', stringBuffer}))) end)(erlang:get({local, ?MODULE, 'N69680', stringBuffer})),
                    (fun(Target_N69894) -> (erlang:get({Target_N69894, '$class'})):append(Target_N69894, "Out File: ") end)(erlang:get({local, ?MODULE, 'N69680', stringBuffer})),
                    (fun(Target_N69921) -> (erlang:get({Target_N69921, '$class'})):append(Target_N69921, (erlang:get({OutFile, '$class'})):getPath(OutFile)) end)(erlang:get({local, ?MODULE, 'N69680', stringBuffer})),
                    (fun(Target_N69960) -> (erlang:get({Target_N69960, '$class'})):append(Target_N69960, " In File: ") end)(erlang:get({local, ?MODULE, 'N69680', stringBuffer})),
                    (fun(Target_N69987) -> (erlang:get({Target_N69987, '$class'})):append(Target_N69987, (erlang:get({File, '$class'})):getPath(File)) end)(erlang:get({local, ?MODULE, 'N69680', stringBuffer})),
                    (fun(Target_N70026) -> (erlang:get({Target_N70026, '$class'})):append(Target_N70026, " to cloud.") end)(erlang:get({local, ?MODULE, 'N69680', stringBuffer})),
                    (fun(Target_N70053) -> (erlang:get({Target_N70053, '$class'})):putF(Target_N70053, (fun(Target_N70073) -> (erlang:get({Target_N70073, '$class'})):toString(Target_N70073) end)(erlang:get({local, ?MODULE, 'N69680', stringBuffer})), getInstance(), "copyToCloud") end)(erlang:get({This, logUtil}));
                    false -> ok
                end
            end,
            DataOutputStream = (fun(Target_N70135) -> (erlang:get({Target_N70135, '$class'})):getInstanceForAbFile(Target_N70135, OutFile) end)('DataOutputStreamFactory':getInstance()),
            FileInputStream = 'AbFileLocalInputStream':new(File),
            (erlang:get({This, '$class'})):copy(This, FileInputStream, DataOutputStream)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70289) -> (erlang:get({Target_N70289, '$class'})):contains(Target_N70289, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILEERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N69680', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N70382) -> (erlang:get({Target_N70382, '$class'})):append(Target_N70382, "Error Copying File File: ") end)(erlang:get({local, ?MODULE, 'N69680', stringBuffer})),
                (fun(Target_N70409) -> (erlang:get({Target_N70409, '$class'})):append(Target_N70409, (erlang:get({File, '$class'})):toString(File)) end)(erlang:get({local, ?MODULE, 'N69680', stringBuffer})),
                (fun(Target_N70448) -> (erlang:get({Target_N70448, '$class'})):append(Target_N70448, " to cloud.") end)(erlang:get({local, ?MODULE, 'N69680', stringBuffer})),
                (fun(Target_N70475) -> (erlang:get({Target_N70475, '$class'})):put(Target_N70475, (fun(Target_N70495) -> (erlang:get({Target_N70495, '$class'})):toString(Target_N70495) end)(erlang:get({local, ?MODULE, 'N69680', stringBuffer})), getInstance(), "copyToCloud", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
% throws Exception
copyToCloud(This, File, Path, RealPath, Cloud) when (is_list(Cloud) orelse Cloud =:= undefined) ->
        (erlang:get({This, '$class'})):copyToCloud(This, File, Path, RealPath, Cloud, false, false).

% throws Exception
copyToCloud(This, File, Path, RealPath, Cloud, OverwriteNewer, OverwriteAll) when (is_list(Cloud) orelse Cloud =:= undefined), is_boolean(OverwriteNewer), is_boolean(OverwriteAll) ->
        try
        try
            OutPath = (erlang:get({This, '$class'})):fixPath(This, File, Path, RealPath, Cloud),
            OutFile = 'AbFile':createAbFileFromAbPath(OutPath),
            case (not (erlang:get({This, '$class'})):copyPrepare(This, File, OutFile, OverwriteNewer, OverwriteAll)) of
                true ->
                throw({'$return', ok});
                false ->
                case (fun(Target_N68670) -> (erlang:get({Target_N68670, '$class'})):contains(Target_N68670, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N68465', stringBuffer}, 'StringMaker':new()),
                    (fun(Target_N68763) -> (erlang:get({Target_N68763, '$class'})):append(Target_N68763, "Out File: ") end)(erlang:get({local, ?MODULE, 'N68465', stringBuffer})),
                    (fun(Target_N68790) -> (erlang:get({Target_N68790, '$class'})):append(Target_N68790, (erlang:get({OutFile, '$class'})):getPath(OutFile)) end)(erlang:get({local, ?MODULE, 'N68465', stringBuffer})),
                    (fun(Target_N68829) -> (erlang:get({Target_N68829, '$class'})):append(Target_N68829, " In File: ") end)(erlang:get({local, ?MODULE, 'N68465', stringBuffer})),
                    (fun(Target_N68856) -> (erlang:get({Target_N68856, '$class'})):append(Target_N68856, (erlang:get({File, '$class'})):getPath(File)) end)(erlang:get({local, ?MODULE, 'N68465', stringBuffer})),
                    (fun(Target_N68895) -> (erlang:get({Target_N68895, '$class'})):append(Target_N68895, " to cloud.") end)(erlang:get({local, ?MODULE, 'N68465', stringBuffer})),
                    (fun(Target_N68922) -> (erlang:get({Target_N68922, '$class'})):putF(Target_N68922, (fun(Target_N68942) -> (erlang:get({Target_N68942, '$class'})):toString(Target_N68942) end)(erlang:get({local, ?MODULE, 'N68465', stringBuffer})), getInstance(), "copyToCloud") end)(erlang:get({This, logUtil}));
                    false -> ok
                end
            end,
            DataOutputStream = (fun(Target_N69004) -> (erlang:get({Target_N69004, '$class'})):getInstanceForAbFile(Target_N69004, OutFile) end)('DataOutputStreamFactory':getInstance()),
            FileInputStream = 'AbFileLocalInputStream':new(File),
            (erlang:get({This, '$class'})):copy(This, FileInputStream, DataOutputStream)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69158) -> (erlang:get({Target_N69158, '$class'})):contains(Target_N69158, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILEERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N68465', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N69251) -> (erlang:get({Target_N69251, '$class'})):append(Target_N69251, "Error Copying File File: ") end)(erlang:get({local, ?MODULE, 'N68465', stringBuffer})),
                (fun(Target_N69278) -> (erlang:get({Target_N69278, '$class'})):append(Target_N69278, (erlang:get({File, '$class'})):toString(File)) end)(erlang:get({local, ?MODULE, 'N68465', stringBuffer})),
                (fun(Target_N69317) -> (erlang:get({Target_N69317, '$class'})):append(Target_N69317, " to cloud.") end)(erlang:get({local, ?MODULE, 'N68465', stringBuffer})),
                (fun(Target_N69344) -> (erlang:get({Target_N69344, '$class'})):put(Target_N69344, (fun(Target_N69364) -> (erlang:get({Target_N69364, '$class'})):toString(Target_N69364) end)(erlang:get({local, ?MODULE, 'N68465', stringBuffer})), getInstance(), "copyToCloud", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
copyToCloud(This, File, OutFile) ->
        (erlang:get({This, '$class'})):copyToCloud(This, File, OutFile, false, false).


% throws Exception
copyPrepare(This, FromFile, ToFile, OverwriteNewer, OverwriteAll) when is_boolean(OverwriteNewer), is_boolean(OverwriteAll) ->
        try
        case (erlang:get({ToFile, '$class'})):exists(ToFile) of
            true ->
            StringBuffer = 'StringMaker':new(),
            case OverwriteAll of
                true ->
                case (fun(Target_N71584) -> (erlang:get({Target_N71584, '$class'})):contains(Target_N71584, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Overwriting File: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({ToFile, '$class'})):getPath(ToFile)),
                    (fun(Target_N71747) -> (erlang:get({Target_N71747, '$class'})):putF(Target_N71747, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), getInstance(), "copyFile") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({ToFile, '$class'})):delete(ToFile),
                (erlang:get({ToFile, '$class'})):createNewFile(ToFile);
                false ->
                case (((erlang:get({ToFile, '$class'})):lastModified(ToFile) < (erlang:get({FromFile, '$class'})):lastModified(FromFile)) andalso OverwriteNewer) of
                true ->
                case (fun(Target_N71198) -> (erlang:get({Target_N71198, '$class'})):contains(Target_N71198, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Newer by: "),
                    (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, trunc(((erlang:get({FromFile, '$class'})):lastModified(FromFile) - (erlang:get({ToFile, '$class'})):lastModified(ToFile)))),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "ms "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Copying File: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({ToFile, '$class'})):getPath(ToFile)),
                    (fun(Target_N71475) -> (erlang:get({Target_N71475, '$class'})):putF(Target_N71475, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), getInstance(), "copyFile") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({ToFile, '$class'})):delete(ToFile),
                (erlang:get({ToFile, '$class'})):createNewFile(ToFile);
                false ->
                case (fun(Target_N70836) -> (erlang:get({Target_N70836, '$class'})):contains(Target_N70836, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "File Already Exists"),
                    case OverwriteNewer of
                        true ->
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " And Is Not Older");
                        false ->
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " And Not A In Overwrite Mode")
                    end,
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonLabels':getInstance(), 'COLON_SEP'})),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({ToFile, '$class'})):getPath(ToFile)),
                    (fun(Target_N71126) -> (erlang:get({Target_N71126, '$class'})):putF(Target_N71126, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), getInstance(), "copyFile") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false})
            end
            end;
            false ->
            (erlang:get({ToFile, '$class'})):createNewFile(ToFile)
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
copyFile(This, FromFile, ToFile) ->
        (erlang:get({This, '$class'})):copyFile(This, FromFile, ToFile, false, false).

% throws Exception
copyFile(This, FromFile, ToFile, OverwriteNewer, OverwriteAll) when is_boolean(OverwriteNewer), is_boolean(OverwriteAll) ->
        try
        try
            case (fun(Target_N72085) -> (erlang:get({Target_N72085, '$class'})):contains(Target_N72085, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N72066', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N72178) -> (erlang:get({Target_N72178, '$class'})):append(Target_N72178, "Copying ") end)(erlang:get({local, ?MODULE, 'N72066', stringBuffer})),
                (fun(Target_N72205) -> (erlang:get({Target_N72205, '$class'})):appendlong(Target_N72205, (erlang:get({FromFile, '$class'})):length(FromFile)) end)(erlang:get({local, ?MODULE, 'N72066', stringBuffer})),
                (fun(Target_N72244) -> (erlang:get({Target_N72244, '$class'})):append(Target_N72244, " bytes from File: ") end)(erlang:get({local, ?MODULE, 'N72066', stringBuffer})),
                (fun(Target_N72271) -> (erlang:get({Target_N72271, '$class'})):append(Target_N72271, (erlang:get({FromFile, '$class'})):getPath(FromFile)) end)(erlang:get({local, ?MODULE, 'N72066', stringBuffer})),
                (fun(Target_N72310) -> (erlang:get({Target_N72310, '$class'})):append(Target_N72310, " to: ") end)(erlang:get({local, ?MODULE, 'N72066', stringBuffer})),
                (fun(Target_N72337) -> (erlang:get({Target_N72337, '$class'})):append(Target_N72337, (erlang:get({ToFile, '$class'})):getPath(ToFile)) end)(erlang:get({local, ?MODULE, 'N72066', stringBuffer})),
                (fun(Target_N72376) -> (erlang:get({Target_N72376, '$class'})):putF(Target_N72376, (fun(Target_N72396) -> (erlang:get({Target_N72396, '$class'})):toString(Target_N72396) end)(erlang:get({local, ?MODULE, 'N72066', stringBuffer})), getInstance(), "copyFile") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (not (erlang:get({This, '$class'})):copyPrepare(This, FromFile, ToFile, OverwriteNewer, OverwriteAll)) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            DataOutputStream = (fun(Target_N72506) -> (erlang:get({Target_N72506, '$class'})):getInstanceForAbFile(Target_N72506, ToFile) end)('DataOutputStreamFactory':getInstance()),
            FileInputStream = 'AbFileInputStream':createFromAbFile(FromFile),
            (erlang:get({This, '$class'})):copy(This, FileInputStream, DataOutputStream)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N72664) -> (erlang:get({Target_N72664, '$class'})):contains(Target_N72664, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILEERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N72066', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N72757) -> (erlang:get({Target_N72757, '$class'})):append(Target_N72757, "Error Copying File fromFile: ") end)(erlang:get({local, ?MODULE, 'N72066', stringBuffer})),
                (fun(Target_N72784) -> (erlang:get({Target_N72784, '$class'})):append(Target_N72784, (erlang:get({FromFile, '$class'})):toString(FromFile)) end)(erlang:get({local, ?MODULE, 'N72066', stringBuffer})),
                (fun(Target_N72823) -> (erlang:get({Target_N72823, '$class'})):append(Target_N72823, " to: ") end)(erlang:get({local, ?MODULE, 'N72066', stringBuffer})),
                (fun(Target_N72850) -> (erlang:get({Target_N72850, '$class'})):append(Target_N72850, (erlang:get({ToFile, '$class'})):toString(ToFile)) end)(erlang:get({local, ?MODULE, 'N72066', stringBuffer})),
                (fun(Target_N72889) -> (erlang:get({Target_N72889, '$class'})):put(Target_N72889, (fun(Target_N72909) -> (erlang:get({Target_N72909, '$class'})):toString(Target_N72909) end)(erlang:get({local, ?MODULE, 'N72066', stringBuffer})), getInstance(), "copyFile", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getNewDirectory(FromFile) ->
        erlang:put({local, ?MODULE, 'N73076', newDirectory}, (erlang:get({FromFile, '$class'})):getPath(FromFile)),
        erlang:put({local, ?MODULE, 'N73076', separatorChar}, erlang:get({'FilePathData':getInstance(), 'PATH_START'})),
        case (fun(Target_N73181) -> (erlang:get({Target_N73181, '$class'})):isType(Target_N73181, "com.vobject.appengine.java.io") end)('AbIOSystem':getInstance()) of
            true ->
            erlang:put({local, ?MODULE, 'N73076', separatorChar}, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'}));
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N73076', lastIndex}, allbinary_java:last_index_of(erlang:get({local, ?MODULE, 'N73076', newDirectory}), erlang:get({local, ?MODULE, 'N73076', separatorChar}))),
        case (erlang:get({local, ?MODULE, 'N73076', lastIndex}) >= string:length(erlang:get({local, ?MODULE, 'N73076', newDirectory}))) of
            true ->
            erlang:put({local, ?MODULE, 'N73076', newDirectory}, string:slice(erlang:get({local, ?MODULE, 'N73076', newDirectory}), 0, ((string:length(erlang:get({local, ?MODULE, 'N73076', newDirectory})) - 1)) - (0))),
            erlang:put({local, ?MODULE, 'N73076', lastIndex}, allbinary_java:last_index_of(erlang:get({local, ?MODULE, 'N73076', newDirectory}), erlang:get({local, ?MODULE, 'N73076', separatorChar})));
            false -> ok
        end,
        string:slice(erlang:get({local, ?MODULE, 'N73076', newDirectory}), erlang:get({local, ?MODULE, 'N73076', lastIndex}), (string:length(erlang:get({local, ?MODULE, 'N73076', newDirectory}))) - (erlang:get({local, ?MODULE, 'N73076', lastIndex}))).

% throws Exception
copyDirectoryPortion(This, FromDirectoryAbPath, ToDirectoryAbPath, OverwriteNewer, OverwriteAll, Current, Total) when is_boolean(OverwriteNewer), is_boolean(OverwriteAll), is_integer(Current), is_integer(Total) ->
        File = 'AbFile':createAbFileFromAbPath(FromDirectoryAbPath),
        case (not (erlang:get({File, '$class'})):isDirectory(File)) of
            true ->
            erlang:error({'Exception', allbinary_java:string_concat(["Not a directory: ", (erlang:get({File, '$class'})):getPath(File)])});
            false -> ok
        end,
        FileList = (fun(Target_N73723) -> (erlang:get({Target_N73723, '$class'})):search(Target_N73723, File, true) end)(erlang:get({This, directory})),
        Size = (erlang:get({FileList, '$class'})):size(FileList),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Searched: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({File, '$class'})):getPath(File)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Total: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Size),
        Portion = ((Size div Total) + 1),
        Start = (Portion * Current),
        erlang:put({local, ?MODULE, 'N73560', 'end'}, (Start + Portion)),
        case (erlang:get({local, ?MODULE, 'N73560', 'end'}) > Size) of
            true ->
            erlang:put({local, ?MODULE, 'N73560', 'end'}, Size);
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Section: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Start),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " - "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({local, ?MODULE, 'N73560', 'end'})),
        case (fun(Target_N74324) -> (erlang:get({Target_N74324, '$class'})):contains(Target_N74324, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N74378) -> (erlang:get({Target_N74378, '$class'})):putF(Target_N74378, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), getInstance(), "copySomeFilesToDirectory()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N73560', nextFile}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N73560', nextFile}, (erlang:get({FileList, '$class'})):get(FileList, Index)),
            case (fun(Target_N74530) -> (erlang:get({Target_N74530, '$class'})):isDirectory(Target_N74530) end)(erlang:get({local, ?MODULE, 'N73560', nextFile})) of
                true ->
                ok;
                false ->
                Path = (fun(Target_N74562) -> (erlang:get({Target_N74562, '$class'})):getPath(Target_N74562) end)('AbPath':new((fun(Target_N74582) -> (erlang:get({Target_N74582, '$class'})):getPath(Target_N74582) end)(erlang:get({local, ?MODULE, 'N73560', nextFile})), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
                erlang:put({local, ?MODULE, 'N73560', beginIndex}, (fun(Target_N74652) -> (erlang:get({Target_N74652, '$class'})):length(Target_N74652) end)((erlang:get({FromDirectoryAbPath, '$class'})):getPath(FromDirectoryAbPath))),
                case ((erlang:get({Path, '$class'})):indexOf(Path, 'URLGLOBALS':getWebappPath()) < 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N73560', beginIndex}, (erlang:get({local, ?MODULE, 'N73560', beginIndex}) - (fun(Target_N74759) -> (erlang:get({Target_N74759, '$class'})):length(Target_N74759) end)((fun(Target_N74766) -> (erlang:get({Target_N74766, '$class'})):getPath(Target_N74766) end)('AbPath':new('URLGLOBALS':getWebappPath(), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))))));
                    false -> ok
                end,
                NewPath = allbinary_java:string_concat([(erlang:get({ToDirectoryAbPath, '$class'})):toFileSystemString(ToDirectoryAbPath), (erlang:get({Path, '$class'})):substring(Path, erlang:get({local, ?MODULE, 'N73560', beginIndex}))]),
                ToFile = 'AbFile':createAbFileFromAbPath('AbPath':new(NewPath, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
                (erlang:get({This, '$class'})):copyFile(This, erlang:get({local, ?MODULE, 'N73560', nextFile}), ToFile, OverwriteNewer, OverwriteAll)
            end
        end, lists:seq(Start, erlang:get({local, ?MODULE, 'N73560', 'end'}) - 1)).

% throws Exception
copyDirectory(This, FromFile, To) ->
        try
            case (fun(Target_N75319) -> (erlang:get({Target_N75319, '$class'})):contains(Target_N75319, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N75300', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N75419) -> (erlang:get({Target_N75419, '$class'})):append(Target_N75419, "Copying Directory from: ") end)(erlang:get({local, ?MODULE, 'N75300', stringBuffer})),
                (fun(Target_N75446) -> (erlang:get({Target_N75446, '$class'})):append(Target_N75446, (erlang:get({FromFile, '$class'})):getPath(FromFile)) end)(erlang:get({local, ?MODULE, 'N75300', stringBuffer})),
                (fun(Target_N75485) -> (erlang:get({Target_N75485, '$class'})):append(Target_N75485, " to: ") end)(erlang:get({local, ?MODULE, 'N75300', stringBuffer})),
                (fun(Target_N75512) -> (erlang:get({Target_N75512, '$class'})):append(Target_N75512, (erlang:get({To, '$class'})):getPath(To)) end)(erlang:get({local, ?MODULE, 'N75300', stringBuffer})),
                (fun(Target_N75551) -> (erlang:get({Target_N75551, '$class'})):putF(Target_N75551, (fun(Target_N75571) -> (erlang:get({Target_N75571, '$class'})):toString(Target_N75571) end)(erlang:get({local, ?MODULE, 'N75300', stringBuffer})), getInstance(), "copyDirectory") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            NewDirectory = 'FileUtil':getNewDirectory(FromFile),
            NewDirectoryAbPath = 'AbPath':new(allbinary_java:string_concat([((erlang:get({To, '$class'})):getPath(To) + erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})), NewDirectory]), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            case (not (fun(Target_N75808) -> (erlang:get({Target_N75808, '$class'})):create(Target_N75808, NewDirectoryAbPath) end)(erlang:get({This, directory}))) of
                true ->
                erlang:error({'Exception', allbinary_java:string_concat(["Failed to create directory: ", NewDirectoryAbPath])});
                false -> ok
            end,
            FileArray = 'FileWrapperUtil':wrapFiles((erlang:get({FromFile, '$class'})):listFiles(FromFile)),
            Size = array:size(FileArray),
            case (fun(Target_N76010) -> (erlang:get({Target_N76010, '$class'})):contains(Target_N76010, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N75300', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N76110) -> (erlang:get({Target_N76110, '$class'})):append(Target_N76110, "Copying ") end)(erlang:get({local, ?MODULE, 'N75300', stringBuffer})),
                (fun(Target_N76137) -> (erlang:get({Target_N76137, '$class'})):appendint(Target_N76137, Size) end)(erlang:get({local, ?MODULE, 'N75300', stringBuffer})),
                (fun(Target_N76168) -> (erlang:get({Target_N76168, '$class'})):append(Target_N76168, " files from: ") end)(erlang:get({local, ?MODULE, 'N75300', stringBuffer})),
                (fun(Target_N76195) -> (erlang:get({Target_N76195, '$class'})):append(Target_N76195, (erlang:get({FromFile, '$class'})):getPath(FromFile)) end)(erlang:get({local, ?MODULE, 'N75300', stringBuffer})),
                (fun(Target_N76234) -> (erlang:get({Target_N76234, '$class'})):append(Target_N76234, " to: ") end)(erlang:get({local, ?MODULE, 'N75300', stringBuffer})),
                (fun(Target_N76261) -> (erlang:get({Target_N76261, '$class'})):append(Target_N76261, (erlang:get({To, '$class'})):getPath(To)) end)(erlang:get({local, ?MODULE, 'N75300', stringBuffer})),
                (fun(Target_N76300) -> (erlang:get({Target_N76300, '$class'})):putF(Target_N76300, (fun(Target_N76320) -> (erlang:get({Target_N76320, '$class'})):toString(Target_N76320) end)(erlang:get({local, ?MODULE, 'N75300', stringBuffer})), getInstance(), "copyDirectory") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N75300', file}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N75300', file}, array:get(Index, FileArray)),
                case (fun(Target_N76429) -> (erlang:get({Target_N76429, '$class'})):isFile(Target_N76429) end)(erlang:get({local, ?MODULE, 'N75300', file})) of
                    true ->
                    (erlang:get({This, '$class'})):copyFile(This, erlang:get({local, ?MODULE, 'N75300', file}), 'AbFile':createAbFilePathAndName((erlang:get({NewDirectoryAbPath, '$class'})):toString(NewDirectoryAbPath), (fun(Target_N76616) -> (erlang:get({Target_N76616, '$class'})):getName(Target_N76616) end)(erlang:get({local, ?MODULE, 'N75300', file}))));
                    false ->
                    case (fun(Target_N76448) -> (erlang:get({Target_N76448, '$class'})):isDirectory(Target_N76448) end)(erlang:get({local, ?MODULE, 'N75300', file})) of
                    true ->
                    (erlang:get({This, '$class'})):copyDirectory(This, erlang:get({local, ?MODULE, 'N75300', file}), 'AbFile':createAbFileFromAbPath(NewDirectoryAbPath));
                    false ->
                    erlang:error({'Exception', "File Copy Error"})
                end
                end
            end, lists:seq(0, Size - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N76721) -> (erlang:get({Target_N76721, '$class'})):contains(Target_N76721, erlang:get({erlang:get({This, logConfigTypeFactory}), 'FILEERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N75300', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N76821) -> (erlang:get({Target_N76821, '$class'})):append(Target_N76821, "Error Copying Directory fromFile: ") end)(erlang:get({local, ?MODULE, 'N75300', stringBuffer})),
                (fun(Target_N76848) -> (erlang:get({Target_N76848, '$class'})):append(Target_N76848, (erlang:get({FromFile, '$class'})):toString(FromFile)) end)(erlang:get({local, ?MODULE, 'N75300', stringBuffer})),
                (fun(Target_N76887) -> (erlang:get({Target_N76887, '$class'})):append(Target_N76887, " to: ") end)(erlang:get({local, ?MODULE, 'N75300', stringBuffer})),
                (fun(Target_N76914) -> (erlang:get({Target_N76914, '$class'})):append(Target_N76914, (erlang:get({To, '$class'})):toString(To)) end)(erlang:get({local, ?MODULE, 'N75300', stringBuffer})),
                (fun(Target_N76953) -> (erlang:get({Target_N76953, '$class'})):put(Target_N76953, (fun(Target_N76973) -> (erlang:get({Target_N76973, '$class'})):toString(Target_N76973) end)(erlang:get({local, ?MODULE, 'N75300', stringBuffer})), getInstance(), "copyDirectory", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end.


shouldSkip(This, File, SkipFiles) when (is_tuple(SkipFiles) orelse SkipFiles =:= undefined) ->
        try
        Size = array:size(SkipFiles),
        erlang:put({local, ?MODULE, 'N80039', skipFile}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N80039', skipFile}, array:get(Index, SkipFiles)),
            case ((fun(Target_N80172) -> (erlang:get({Target_N80172, '$class'})):compareTo(Target_N80172, erlang:get({local, ?MODULE, 'N80039', skipFile})) end)((erlang:get({File, '$class'})):getPath(File)) =:= 0) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


loadFileAsList(This, File, Max, ByteArray1) when is_integer(Max), (is_tuple(ByteArray1) orelse ByteArray1 =:= undefined) ->
        (fun(Target_N81076) -> (erlang:get({Target_N81076, '$class'})):loadFileAsList(Target_N81076, File, Max, ByteArray1) end)('FileUtil2':getInstance()).

