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
        'AbFile':new('JavaFile':new((fun(Target_N66056) -> (erlang:get({Target_N66056, '$class'})):toFileSystemString(Target_N66056) end)('AbPath':new(FilePath, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))))).

% throws Exception
createAbFilePathAndName(FilePath, FileName) when (is_list(FilePath) orelse FilePath =:= undefined), (is_list(FileName) orelse FileName =:= undefined) ->
        'AbFile':new('JavaFile':new((fun(Target_N66217) -> (erlang:get({Target_N66217, '$class'})):toFileSystemString(Target_N66217) end)('AbPath':new(FilePath, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))), FileName)).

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
        (fun(Target_N66751) -> (erlang:get({Target_N66751, '$class'})):getName(Target_N66751) end)(erlang:get({This, file})).

getParent(This) ->
        (fun(Target_N66804) -> (erlang:get({Target_N66804, '$class'})):getParent(Target_N66804) end)(erlang:get({This, file})).

getParentFile(This) ->
        (fun(Target_N66868) -> (erlang:get({Target_N66868, '$class'})):getParentFile(Target_N66868) end)(erlang:get({This, file})).

getPath(This) ->
        (fun(Target_N66921) -> (erlang:get({Target_N66921, '$class'})):getPath(Target_N66921) end)(erlang:get({This, file})).

isAbsolute(This) ->
        (fun(Target_N66985) -> (erlang:get({Target_N66985, '$class'})):isAbsolute(Target_N66985) end)(erlang:get({This, file})).

getAbsolutePath(This) ->
        (fun(Target_N67045) -> (erlang:get({Target_N67045, '$class'})):getAbsolutePath(Target_N67045) end)(erlang:get({This, file})).

getAbsoluteFile(This) ->
        (fun(Target_N67109) -> (erlang:get({Target_N67109, '$class'})):getAbsoluteFile(Target_N67109) end)(erlang:get({This, file})).

% throws IOException
getCanonicalPath(This) ->
        (fun(Target_N67162) -> (erlang:get({Target_N67162, '$class'})):getCanonicalPath(Target_N67162) end)(erlang:get({This, file})).

% throws IOException
getCanonicalFile(This) ->
        (fun(Target_N67237) -> (erlang:get({Target_N67237, '$class'})):getCanonicalFile(Target_N67237) end)(erlang:get({This, file})).

toURI(This) ->
        (fun(Target_N67301) -> (erlang:get({Target_N67301, '$class'})):toURI(Target_N67301) end)(erlang:get({This, file})).

canRead(This) ->
        (fun(Target_N67369) -> (erlang:get({Target_N67369, '$class'})):canRead(Target_N67369) end)(erlang:get({This, file})).

canWrite(This) ->
        (fun(Target_N67429) -> (erlang:get({Target_N67429, '$class'})):canWrite(Target_N67429) end)(erlang:get({This, file})).

exists(This) ->
        (fun(Target_N67489) -> (erlang:get({Target_N67489, '$class'})):exists(Target_N67489) end)(erlang:get({This, file})).

isDirectory(This) ->
        (fun(Target_N67549) -> (erlang:get({Target_N67549, '$class'})):isDirectory(Target_N67549) end)(erlang:get({This, file})).

isFile(This) ->
        (fun(Target_N67609) -> (erlang:get({Target_N67609, '$class'})):isFile(Target_N67609) end)(erlang:get({This, file})).

isHidden(This) ->
        (fun(Target_N67669) -> (erlang:get({Target_N67669, '$class'})):isHidden(Target_N67669) end)(erlang:get({This, file})).

lastModified(This) ->
        (fun(Target_N67729) -> (erlang:get({Target_N67729, '$class'})):lastModified(Target_N67729) end)(erlang:get({This, file})).

length(This) ->
        (fun(Target_N67789) -> (erlang:get({Target_N67789, '$class'})):length(Target_N67789) end)(erlang:get({This, file})).

% throws IOException
createNewFile(This) ->
        (fun(Target_N67849) -> (erlang:get({Target_N67849, '$class'})):createNewFile(Target_N67849) end)(erlang:get({This, file})).

% throws IOException
delete(This) ->
        (fun(Target_N67920) -> (erlang:get({Target_N67920, '$class'})):delete(Target_N67920) end)(erlang:get({This, file})).

deleteOnExit(This) ->
        (fun(Target_N67995) -> (erlang:get({Target_N67995, '$class'})):deleteOnExit(Target_N67995) end)(erlang:get({This, file})).

list(This) ->
        (fun(Target_N68054) -> (erlang:get({Target_N68054, '$class'})):list(Target_N68054) end)(erlang:get({This, file})).

listWithFilter(This, Filter) ->
        (fun(Target_N68123) -> (erlang:get({Target_N68123, '$class'})):list(Target_N68123, Filter) end)(erlang:get({This, file})).

listFiles(This) ->
        (fun(Target_N68233) -> (erlang:get({Target_N68233, '$class'})):listFiles(Target_N68233) end)(erlang:get({This, file})).

listFilesFileNameFilter(This, Filter) ->
        (fun(Target_N68308) -> (erlang:get({Target_N68308, '$class'})):listFiles(Target_N68308, Filter) end)(erlang:get({This, file})).

listFilesFileFilter(This, Filter) ->
        (fun(Target_N68421) -> (erlang:get({Target_N68421, '$class'})):listFiles(Target_N68421, Filter) end)(erlang:get({This, file})).

mkdir(This) ->
        (fun(Target_N68531) -> (erlang:get({Target_N68531, '$class'})):mkdir(Target_N68531) end)(erlang:get({This, file})).

mkdirs(This) ->
        (fun(Target_N68591) -> (erlang:get({Target_N68591, '$class'})):mkdirs(Target_N68591) end)(erlang:get({This, file})).

renameTo(This, Dest) ->
        (fun(Target_N68651) -> (erlang:get({Target_N68651, '$class'})):renameTo(Target_N68651, (erlang:get({Dest, '$class'})):getFile(Dest)) end)(erlang:get({This, file})).

setLastModified(This, Time) when is_integer(Time) ->
        (fun(Target_N68746) -> (erlang:get({Target_N68746, '$class'})):setLastModified(Target_N68746, Time) end)(erlang:get({This, file})).

setReadOnly(This) ->
        (fun(Target_N68840) -> (erlang:get({Target_N68840, '$class'})):setReadOnly(Target_N68840) end)(erlang:get({This, file})).

setWritable(This, Writable, OwnerOnly) when is_boolean(Writable), is_boolean(OwnerOnly) ->
        (fun(Target_N68900) -> (erlang:get({Target_N68900, '$class'})):setExecutable(Target_N68900, Writable, OwnerOnly) end)(erlang:get({This, file})).

setWritable(This, Writable) when is_boolean(Writable) ->
        (fun(Target_N69011) -> (erlang:get({Target_N69011, '$class'})):setWritable(Target_N69011, Writable) end)(erlang:get({This, file})).

setReadable(This, Readable, OwnerOnly) when is_boolean(Readable), is_boolean(OwnerOnly) ->
        (fun(Target_N69094) -> (erlang:get({Target_N69094, '$class'})):setReadable(Target_N69094, Readable, OwnerOnly) end)(erlang:get({This, file})).

setReadable(This, Readable) when is_boolean(Readable) ->
        (fun(Target_N69205) -> (erlang:get({Target_N69205, '$class'})):setReadable(Target_N69205, Readable) end)(erlang:get({This, file})).

setExecutable(This, Executable, OwnerOnly) when is_boolean(Executable), is_boolean(OwnerOnly) ->
        (fun(Target_N69288) -> (erlang:get({Target_N69288, '$class'})):setExecutable(Target_N69288, Executable, OwnerOnly) end)(erlang:get({This, file})).

setExecutable(This, Executable) when is_boolean(Executable) ->
        (fun(Target_N69399) -> (erlang:get({Target_N69399, '$class'})):setExecutable(Target_N69399, Executable) end)(erlang:get({This, file})).

canExecute(This) ->
        (fun(Target_N69482) -> (erlang:get({Target_N69482, '$class'})):canExecute(Target_N69482) end)(erlang:get({This, file})).

getTotalSpace(This) ->
        (fun(Target_N69531) -> (erlang:get({Target_N69531, '$class'})):getTotalSpace(Target_N69531) end)(erlang:get({This, file})).

getFreeSpace(This) ->
        (fun(Target_N69580) -> (erlang:get({Target_N69580, '$class'})):getFreeSpace(Target_N69580) end)(erlang:get({This, file})).

getUsableSpace(This) ->
        (fun(Target_N69629) -> (erlang:get({Target_N69629, '$class'})):getUsableSpace(Target_N69629) end)(erlang:get({This, file})).

compareTo(This, Pathname) ->
        (fun(Target_N69678) -> (erlang:get({Target_N69678, '$class'})):compareTo(Target_N69678, Pathname) end)(erlang:get({This, file})).

equals(This, Obj) ->
        (fun(Target_N69765) -> (erlang:get({Target_N69765, '$class'})):equalsNotstring(Target_N69765, erlang:get({This, file}), Obj) end)('TsUtil':getInstance()).

hashCode(This) ->
        (fun(Target_N69879) -> (erlang:get({Target_N69879, '$class'})):hashCode(Target_N69879) end)(erlang:get({This, file})).

toString(This) ->
        (fun(Target_N69939) -> (erlang:get({Target_N69939, '$class'})):toString(Target_N69939) end)(erlang:get({This, file})).

