% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% import java.io.IOException
% import java.io.OutputStream

-module('NullOutputStream').
-allbinary_package('org.allbinary.logic.io').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['OutputStream']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('OutputStream', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_OUTPUT_STREAM'}, 'NullOutputStream':new()),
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
    'OutputStream':'$init'(This),
    init_fields(This).


% throws IOException
write(This, B) when is_integer(B) ->
        ok;
write(This, Argument1) ->
    'OutputStream':write(This, Argument1).

% throws IOException
write(This, B, Off, Len) when (is_tuple(B) orelse B =:= undefined), is_integer(Off), is_integer(Len) ->
        ok;
write(This, Argument1, Argument2, Argument3) ->
    'OutputStream':write(This, Argument1, Argument2, Argument3).

close(This) ->
        ok.

