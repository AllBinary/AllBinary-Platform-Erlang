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
% import java.io.FileNotFoundException
% import java.io.FileOutputStream
% import java.io.IOException
% import java.io.OutputStream
% import java.nio.channels.FileChannel
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.AbFileNativeUtil

-module('AbFileOutputStream').
-allbinary_package('org.allbinary.logic.io').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['OutputStream']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('OutputStream', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, fileOutputStream, undefined),
    ok.


% throws FileNotFoundException
createFromAbFile(File) ->
        'AbFileOutputStream':new('FileOutputStream':new('AbFileNativeUtil':get(File))).

% throws FileNotFoundException
createFromAbFileAppend(File, Append) when is_boolean(Append) ->
        'AbFileOutputStream':new('FileOutputStream':new((erlang:get({File, '$class'})):getPath(File)));
createFromAbFileAppend(Argument1, Argument2) ->
    'OutputStream':createFromAbFileAppend(Argument1, Argument2).

% throws FileNotFoundException
createFromFilePath(Name) when (is_list(Name) orelse Name =:= undefined) ->
        'AbFileOutputStream':new('FileOutputStream':new(Name));
createFromFilePath(Argument1) ->
    'OutputStream':createFromFilePath(Argument1).

% throws FileNotFoundException
createFromFilePathAppend(Name, Append) when (is_list(Name) orelse Name =:= undefined), is_boolean(Append) ->
        'AbFileOutputStream':new('FileOutputStream':new(Name));
createFromFilePathAppend(Argument1, Argument2) ->
    'OutputStream':createFromFilePathAppend(Argument1, Argument2).

new(FileOutputStream) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, FileOutputStream),
    This.

'$init'(This, FileOutputStream) ->
    'OutputStream':'$init'(This),
    init_fields(This),
        erlang:put({This, fileOutputStream}, FileOutputStream).

% throws IOException
close(This) ->
        (fun(Target_N66430) -> (erlang:get({Target_N66430, '$class'})):close(Target_N66430) end)(erlang:get({This, fileOutputStream})).

getChannel(This) ->
        (fun(Target_N66500) -> (erlang:get({Target_N66500, '$class'})):getChannel(Target_N66500) end)(erlang:get({This, fileOutputStream})).

% throws IOException
write(This, Buffer) when (is_tuple(Buffer) orelse Buffer =:= undefined) ->
        (fun(Target_N66553) -> (erlang:get({Target_N66553, '$class'})):write(Target_N66553, Buffer) end)(erlang:get({This, fileOutputStream}));
% throws IOException
write(This, B) when is_integer(B) ->
        (fun(Target_N66803) -> (erlang:get({Target_N66803, '$class'})):write(Target_N66803, B) end)(erlang:get({This, fileOutputStream}));
write(This, Argument1) ->
    'OutputStream':write(This, Argument1).

% throws IOException
write(This, Buffer, Offset, Count) when (is_tuple(Buffer) orelse Buffer =:= undefined), is_integer(Offset), is_integer(Count) ->
        (fun(Target_N66659) -> (erlang:get({Target_N66659, '$class'})):write(Target_N66659, Buffer, Offset, Count) end)(erlang:get({This, fileOutputStream}));
write(This, Argument1, Argument2, Argument3) ->
    'OutputStream':write(This, Argument1, Argument2, Argument3).


