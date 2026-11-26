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
% import java.io.File
% import java.io.FileFilter
% import java.io.FilenameFilter
% import java.io.IOException
% import java.net.URI
% import org.allbinary.TsUtil
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.string.StringUtil

-module('AbFile').
-allbinary_package('org.allbinary.logic.io.file').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AbFileInterface
-allbinary_implements(['AbFileInterface']).

static_init() ->
    erlang:put({?MODULE, 'NULL_FILE'}, 'AbFile':createAbFileFromRawPath(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, file, undefined),
    ok.


% throws Exception
createAbFileWithChild(File, ChildPathName) when (is_list(ChildPathName) orelse ChildPathName =:= undefined) ->
        'AbFile':new('JavaFile':new((erlang:get({File, '$class'})):getFile(File), ChildPathName)).

% throws Exception
createAbFile(FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        'AbFile':new('JavaFile':new((fun(Target_N66042) -> (erlang:get({Target_N66042, '$class'})):toFileSystemString(Target_N66042) end)('AbPath':new(FilePath, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))))).

% throws Exception
createAbFilePathAndName(FilePath, FileName) when (is_list(FilePath) orelse FilePath =:= undefined), (is_list(FileName) orelse FileName =:= undefined) ->
        'AbFile':new('JavaFile':new((fun(Target_N66196) -> (erlang:get({Target_N66196, '$class'})):toFileSystemString(Target_N66196) end)('AbPath':new(FilePath, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))), FileName)).

createAbFileFromAbPath(AbPath) ->
        'AbFile':new('JavaFile':new((erlang:get({AbPath, '$class'})):toFileSystemString(AbPath))).

createAbFileFromRawPath(FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        'AbFile':new('JavaFile':new(FilePath)).

new(File) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, File),
    This.

'$init'(This, File) ->
    init_fields(This),
        erlang:put({This, file}, File).

getFile(This) ->
        erlang:get({This, file}).

getName(This) ->
        (fun(Target_N66709) -> (erlang:get({Target_N66709, '$class'})):getName(Target_N66709) end)(erlang:get({This, file})).

getParent(This) ->
        (fun(Target_N66762) -> (erlang:get({Target_N66762, '$class'})):getParent(Target_N66762) end)(erlang:get({This, file})).

getParentFile(This) ->
        (fun(Target_N66826) -> (erlang:get({Target_N66826, '$class'})):getParentFile(Target_N66826) end)(erlang:get({This, file})).

getPath(This) ->
        (fun(Target_N66879) -> (erlang:get({Target_N66879, '$class'})):getPath(Target_N66879) end)(erlang:get({This, file})).

isAbsolute(This) ->
        (fun(Target_N66943) -> (erlang:get({Target_N66943, '$class'})):isAbsolute(Target_N66943) end)(erlang:get({This, file})).

getAbsolutePath(This) ->
        (fun(Target_N67003) -> (erlang:get({Target_N67003, '$class'})):getAbsolutePath(Target_N67003) end)(erlang:get({This, file})).

getAbsoluteFile(This) ->
        (fun(Target_N67067) -> (erlang:get({Target_N67067, '$class'})):getAbsoluteFile(Target_N67067) end)(erlang:get({This, file})).

% throws IOException
getCanonicalPath(This) ->
        (fun(Target_N67120) -> (erlang:get({Target_N67120, '$class'})):getCanonicalPath(Target_N67120) end)(erlang:get({This, file})).

% throws IOException
getCanonicalFile(This) ->
        (fun(Target_N67195) -> (erlang:get({Target_N67195, '$class'})):getCanonicalFile(Target_N67195) end)(erlang:get({This, file})).

toURI(This) ->
        (fun(Target_N67259) -> (erlang:get({Target_N67259, '$class'})):toURI(Target_N67259) end)(erlang:get({This, file})).

canRead(This) ->
        (fun(Target_N67327) -> (erlang:get({Target_N67327, '$class'})):canRead(Target_N67327) end)(erlang:get({This, file})).

canWrite(This) ->
        (fun(Target_N67387) -> (erlang:get({Target_N67387, '$class'})):canWrite(Target_N67387) end)(erlang:get({This, file})).

exists(This) ->
        (fun(Target_N67447) -> (erlang:get({Target_N67447, '$class'})):exists(Target_N67447) end)(erlang:get({This, file})).

isDirectory(This) ->
        (fun(Target_N67507) -> (erlang:get({Target_N67507, '$class'})):isDirectory(Target_N67507) end)(erlang:get({This, file})).

isFile(This) ->
        (fun(Target_N67567) -> (erlang:get({Target_N67567, '$class'})):isFile(Target_N67567) end)(erlang:get({This, file})).

isHidden(This) ->
        (fun(Target_N67627) -> (erlang:get({Target_N67627, '$class'})):isHidden(Target_N67627) end)(erlang:get({This, file})).

lastModified(This) ->
        (fun(Target_N67687) -> (erlang:get({Target_N67687, '$class'})):lastModified(Target_N67687) end)(erlang:get({This, file})).

length(This) ->
        (fun(Target_N67747) -> (erlang:get({Target_N67747, '$class'})):length(Target_N67747) end)(erlang:get({This, file})).

% throws IOException
createNewFile(This) ->
        (fun(Target_N67807) -> (erlang:get({Target_N67807, '$class'})):createNewFile(Target_N67807) end)(erlang:get({This, file})).

% throws IOException
delete(This) ->
        (fun(Target_N67878) -> (erlang:get({Target_N67878, '$class'})):delete(Target_N67878) end)(erlang:get({This, file})).

deleteOnExit(This) ->
        (fun(Target_N67953) -> (erlang:get({Target_N67953, '$class'})):deleteOnExit(Target_N67953) end)(erlang:get({This, file})).

list(This) ->
        (fun(Target_N68012) -> (erlang:get({Target_N68012, '$class'})):list(Target_N68012) end)(erlang:get({This, file})).

listWithFilter(This, Filter) ->
        (fun(Target_N68081) -> (erlang:get({Target_N68081, '$class'})):list(Target_N68081, Filter) end)(erlang:get({This, file})).

listFiles(This) ->
        (fun(Target_N68191) -> (erlang:get({Target_N68191, '$class'})):listFiles(Target_N68191) end)(erlang:get({This, file})).

listFilesFileNameFilter(This, Filter) ->
        (fun(Target_N68266) -> (erlang:get({Target_N68266, '$class'})):listFiles(Target_N68266, Filter) end)(erlang:get({This, file})).

listFilesFileFilter(This, Filter) ->
        (fun(Target_N68379) -> (erlang:get({Target_N68379, '$class'})):listFiles(Target_N68379, Filter) end)(erlang:get({This, file})).

mkdir(This) ->
        (fun(Target_N68489) -> (erlang:get({Target_N68489, '$class'})):mkdir(Target_N68489) end)(erlang:get({This, file})).

mkdirs(This) ->
        (fun(Target_N68549) -> (erlang:get({Target_N68549, '$class'})):mkdirs(Target_N68549) end)(erlang:get({This, file})).

renameTo(This, Dest) ->
        (fun(Target_N68609) -> (erlang:get({Target_N68609, '$class'})):renameTo(Target_N68609, (erlang:get({Dest, '$class'})):getFile(Dest)) end)(erlang:get({This, file})).

setLastModified(This, Time) when is_integer(Time) ->
        (fun(Target_N68704) -> (erlang:get({Target_N68704, '$class'})):setLastModified(Target_N68704, Time) end)(erlang:get({This, file})).

setReadOnly(This) ->
        (fun(Target_N68798) -> (erlang:get({Target_N68798, '$class'})):setReadOnly(Target_N68798) end)(erlang:get({This, file})).

compareTo(This, Pathname) ->
        (fun(Target_N68858) -> (erlang:get({Target_N68858, '$class'})):compareTo(Target_N68858, Pathname) end)(erlang:get({This, file})).

equals(This, Obj) ->
        (fun(Target_N68945) -> (erlang:get({Target_N68945, '$class'})):equalsNotstring(Target_N68945, erlang:get({This, file}), Obj) end)('TsUtil':getInstance()).

hashCode(This) ->
        (fun(Target_N69059) -> (erlang:get({Target_N69059, '$class'})):hashCode(Target_N69059) end)(erlang:get({This, file})).

toString(This) ->
        (fun(Target_N69119) -> (erlang:get({Target_N69119, '$class'})):toString(Target_N69119) end)(erlang:get({This, file})).

