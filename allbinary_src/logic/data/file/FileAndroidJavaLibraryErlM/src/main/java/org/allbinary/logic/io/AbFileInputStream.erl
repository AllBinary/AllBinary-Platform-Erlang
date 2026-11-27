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
% import java.io.FileInputStream
% import java.io.FileNotFoundException
% import java.io.IOException
% import java.io.InputStream
% import java.nio.channels.FileChannel

-module('AbFileInputStream').
-allbinary_package('org.allbinary.logic.io').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['InputStream']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InputStream', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, fileInputStream, undefined),
    ok.


new(FileInputStream) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, FileInputStream),
    This.

'$init'(This, FileInputStream) ->
    'InputStream':'$init'(This),
    init_fields(This),
        erlang:put({This, fileInputStream}, FileInputStream).

mark(This, Readlimit) when is_integer(Readlimit) ->
        (fun(Target_N65837) -> (erlang:get({Target_N65837, '$class'})):mark(Target_N65837, Readlimit) end)(erlang:get({This, fileInputStream}));
mark(This, Argument1) ->
    'InputStream':mark(This, Argument1).

markSupported(This) ->
        (fun(Target_N65923) -> (erlang:get({Target_N65923, '$class'})):markSupported(Target_N65923) end)(erlang:get({This, fileInputStream})).

% throws IOException
reset(This) ->
        (fun(Target_N65983) -> (erlang:get({Target_N65983, '$class'})):reset(Target_N65983) end)(erlang:get({This, fileInputStream})).

% throws IOException
available(This) ->
        (fun(Target_N66057) -> (erlang:get({Target_N66057, '$class'})):available(Target_N66057) end)(erlang:get({This, fileInputStream})).

% throws IOException
close(This) ->
        (fun(Target_N66128) -> (erlang:get({Target_N66128, '$class'})):close(Target_N66128) end)(erlang:get({This, fileInputStream})).

getChannel(This) ->
        (fun(Target_N66198) -> (erlang:get({Target_N66198, '$class'})):getChannel(Target_N66198) end)(erlang:get({This, fileInputStream})).

% throws IOException
read(This) ->
        (fun(Target_N66251) -> (erlang:get({Target_N66251, '$class'})):read(Target_N66251) end)(erlang:get({This, fileInputStream})).

% throws IOException
read(This, B) when (is_tuple(B) orelse B =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66315', b}, B),
        (fun(Target_N66326) -> (erlang:get({Target_N66326, '$class'})):read(Target_N66326, erlang:get({local, ?MODULE, 'N66315', b})) end)(erlang:get({This, fileInputStream}));
read(This, Argument1) ->
    'InputStream':read(This, Argument1).

% throws IOException
read(This, Buffer, Offset, Count) when (is_tuple(Buffer) orelse Buffer =:= undefined), is_integer(Offset), is_integer(Count) ->
        erlang:put({local, ?MODULE, 'N66418', buffer}, Buffer),
        (fun(Target_N66429) -> (erlang:get({Target_N66429, '$class'})):read(Target_N66429, erlang:get({local, ?MODULE, 'N66418', buffer}), Offset, Count) end)(erlang:get({This, fileInputStream}));
read(This, Argument1, Argument2, Argument3) ->
    'InputStream':read(This, Argument1, Argument2, Argument3).

% throws IOException
skip(This, N) when is_integer(N) ->
        (fun(Target_N66574) -> (erlang:get({Target_N66574, '$class'})):skip(Target_N66574, N) end)(erlang:get({This, fileInputStream}));
skip(This, Argument1) ->
    'InputStream':skip(This, Argument1).

