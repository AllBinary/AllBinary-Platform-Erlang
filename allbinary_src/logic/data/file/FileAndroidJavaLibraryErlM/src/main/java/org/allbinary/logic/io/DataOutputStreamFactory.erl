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
% import org.allbinary.logic.io.file.AbFile

-module('DataOutputStreamFactory').
-allbinary_package('org.allbinary.logic.io').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'DataOutputStreamFactory':new()),
    ok.

init_fields(This) ->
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
        erlang:get(allbinary_java:static_key('DataOutputStreamFactory', instance)).

% throws Exception
getInstanceForAbFile(This, File) ->
        IdFileOutputStream = 'AbFileOutputStream':createFromAbFile(File),
        IdOutData = 'AbDataOutputStream':new(IdFileOutputStream),
        IdOutData.

% throws Exception
getInstance(This, FilePath, FileName) when (is_list(FilePath) orelse FilePath =:= undefined), (is_list(FileName) orelse FileName =:= undefined) ->
        FileStreamFactory = 'FileStreamFactory':getInstance(),
        FileOutputStream = (erlang:get({FileStreamFactory, '$class'})):getFileOutputStreamInstance(FileStreamFactory, FilePath, FileName),
        IdOutData = 'AbDataOutputStream':new(FileOutputStream),
        IdOutData.

