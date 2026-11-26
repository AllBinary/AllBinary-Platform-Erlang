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
% package org.allbinary.logic.io.file.zip
% import java.util.zip.ZipEntry
% import java.util.zip.ZipInputStream
% import java.util.zip.ZipOutputStream
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.AbDataOutputStream
% import org.allbinary.logic.io.AbFileInputStream
% import org.allbinary.logic.io.AbFileOutputStream
% import org.allbinary.logic.io.DataOutputStreamFactory
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.FileUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList

-module('ZipFileUtil').
-allbinary_package('org.allbinary.logic.io.file.zip').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ZipFileUtil':new()),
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
        erlang:get(allbinary_java:static_key('ZipFileUtil', instance)).

create(This, OutFilename, FileBasicArrayList) when (is_list(OutFilename) orelse OutFilename =:= undefined) ->
        try
            ZipFile = 'AbFile':createAbFile(OutFilename),
            case (erlang:get({ZipFile, '$class'})):exists(ZipFile) of
                true ->
                (erlang:get({ZipFile, '$class'})):delete(ZipFile);
                false -> ok
            end,
            (erlang:get({ZipFile, '$class'})):createNewFile(ZipFile),
            OutputStream = 'ZipOutputStream':new('AbFileOutputStream':createFromAbFile(ZipFile)),
            StreamUtil = 'StreamUtil':getInstance(),
            StringBuffer = 'StringMaker':new(),
            ByteArray = array:new(16384, {default, 0}),
            erlang:put({local, ?MODULE, 'N66215', fileInputStream}, undefined),
            Size = (erlang:get({FileBasicArrayList, '$class'})):size(FileBasicArrayList),
            erlang:put({local, ?MODULE, 'N66215', current}, 0),
            lists:foreach(fun(I) ->
                File = (erlang:get({FileBasicArrayList, '$class'})):get(FileBasicArrayList, I),
                case (erlang:get({File, '$class'})):isDirectory(File) of
                    true ->
                    ok;
                    false ->
                    case (erlang:get({File, '$class'})):isFile(File) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                    (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({local, ?MODULE, 'N66215', current})),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Creating Zip File Entry: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({File, '$class'})):getPath(File)),
                    (fun(Target_N66945) -> (erlang:get({Target_N66945, '$class'})):putF(Target_N66945, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "create()") end)(erlang:get({This, logUtil})),
                    try
                        erlang:put({local, ?MODULE, 'N66215', fileInputStream}, 'AbFileInputStream':createFromAbFile(File)),
                        (erlang:get({OutputStream, '$class'})):putNextEntry(OutputStream, 'ZipEntry':new((erlang:get({File, '$class'})):getPath(File))),
                        (erlang:get({StreamUtil, '$class'})):get(StreamUtil, erlang:get({local, ?MODULE, 'N66215', fileInputStream}), OutputStream, ByteArray),
                        (erlang:get({OutputStream, '$class'})):closeEntry(OutputStream),
                        (erlang:get({StreamUtil, '$class'})):close(StreamUtil, erlang:get({local, ?MODULE, 'N66215', fileInputStream}))
                    catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                        (fun(Target_N67210) -> (erlang:get({Target_N67210, '$class'})):putF(Target_N67210, allbinary_java:string_concat(["Skipping File (Probably Local): ", (erlang:get({File, '$class'})):getPath(File)]), This, "create()") end)(erlang:get({This, logUtil}))
                    end;
                    false -> ok
                end
                end,
                erlang:put({local, ?MODULE, 'N66215', current}, erlang:get({local, ?MODULE, 'N66215', current}) + 1)
            end, lists:seq(0, Size - 1)),
            (erlang:get({StreamUtil, '$class'})):close(StreamUtil, OutputStream)
        catch _:E_N67412 when E_N67412 =/= '$break', E_N67412 =/= '$continue', (not is_tuple(E_N67412) orelse element(1, E_N67412) =/= '$return') ->
            (fun(Target_N67423) -> (erlang:get({Target_N67423, '$class'})):put(Target_N67423, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "create", E_N67412) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
unzip(This, Path, ZipFile, FileName) when (is_list(Path) orelse Path =:= undefined), (is_list(FileName) orelse FileName =:= undefined) ->
        Buffer = array:new(16384, {default, 0}),
        erlang:put({local, ?MODULE, 'N67556', inputStream}, undefined),
        try
            erlang:put({local, ?MODULE, 'N67556', inputStream}, 'ZipInputStream':new('AbFileInputStream':createFromAbFile(ZipFile))),
            erlang:put({local, ?MODULE, 'N67556', zipEntry}, undefined),
            StringBuffer = 'StringMaker':new(),
            FileUtil = 'FileUtil':getInstance(),
            (fun Loop() -> case ((begin erlang:put({local, ?MODULE, 'N67556', zipEntry}, (fun(Target_N68523) -> (erlang:get({Target_N68523, '$class'})):getNextEntry(Target_N68523) end)(erlang:get({local, ?MODULE, 'N67556', inputStream}))), erlang:get({local, ?MODULE, 'N67556', zipEntry}) end) =/= undefined) of true ->
                EntryName = (fun(Target_N67896) -> (erlang:get({Target_N67896, '$class'})):getName(Target_N67896) end)(erlang:get({local, ?MODULE, 'N67556', zipEntry})),
                case (fun(Target_N67931) -> (erlang:get({Target_N67931, '$class'})):isDirectory(Target_N67931) end)(erlang:get({local, ?MODULE, 'N67556', zipEntry})) of
                    true ->
                    ok;
                    false ->
                    EntryFile = 'AbFile':createAbFile(allbinary_java:string_concat([Path, EntryName])),
                    (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "ZipEntry Name: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, EntryName),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " isFile: "),
                    (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({EntryFile, '$class'})):isFile(EntryFile)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " isDirectory: "),
                    (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({EntryFile, '$class'})):isDirectory(EntryFile)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " getParent: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({EntryFile, '$class'})):getParent(EntryFile)),
                    (fun(Target_N68321) -> (erlang:get({Target_N68321, '$class'})):putF(Target_N68321, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "unzip") end)(erlang:get({This, logUtil})),
                    DataOutputStream = (fun(Target_N68378) -> (erlang:get({Target_N68378, '$class'})):getInstanceForAbFile(Target_N68378, EntryFile) end)('DataOutputStreamFactory':getInstance()),
                    (erlang:get({FileUtil, '$class'})):write(FileUtil, erlang:get({local, ?MODULE, 'N67556', inputStream}), DataOutputStream, Buffer)
                end,
                (fun(Target_N68485) -> (erlang:get({Target_N68485, '$class'})):closeEntry(Target_N68485) end)(erlang:get({local, ?MODULE, 'N67556', inputStream})),
                Loop();
            false -> ok end end)()
        after
            (fun(Target_N67652) -> (erlang:get({Target_N67652, '$class'})):close(Target_N67652, erlang:get({local, ?MODULE, 'N67556', inputStream})) end)('StreamUtil':getInstance())
        end.

