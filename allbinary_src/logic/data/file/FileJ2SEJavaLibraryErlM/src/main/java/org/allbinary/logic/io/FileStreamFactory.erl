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
% package org.allbinary.logic.io
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.path.AbPath

-module('FileStreamFactory').
-allbinary_package('org.allbinary.logic.io').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('FileStreamFactory', 'SINGLETON')) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('FileStreamFactory', 'SINGLETON'), 'FileStreamFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('FileStreamFactory', 'SINGLETON')).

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
getFileInputStreamInstance(This, Path, FileName) when (is_list(Path) orelse Path =:= undefined), (is_list(FileName) orelse FileName =:= undefined) ->
        FILEABPATH = 'AbPath':new(Path, FileName),
        File = 'AbFile':createAbFileFromAbPath(FILEABPATH),
        'AbFileInputStream':createFromAbFile(File).

% throws Exception
getFileOutputStreamInstance(This, Path, FileName) when (is_list(Path) orelse Path =:= undefined), (is_list(FileName) orelse FileName =:= undefined) ->
        FILEABPATH = 'AbPath':new(Path, FileName),
        File = 'AbFile':createAbFileFromAbPath(FILEABPATH),
        case (erlang:get({File, '$class'})):exists(File) of
            true ->
            (erlang:get({File, '$class'})):delete(File),
            (erlang:get({File, '$class'})):createNewFile(File);
            false -> ok
        end,
        'AbFileOutputStream':createFromAbFile(File).

% throws Exception
delete(This, Path, FileName) when (is_list(Path) orelse Path =:= undefined), (is_list(FileName) orelse FileName =:= undefined) ->
        FILEABPATH = 'AbPath':new(Path, FileName),
        File = 'AbFile':createAbFileFromAbPath(FILEABPATH),
        (erlang:get({File, '$class'})):delete(File).

