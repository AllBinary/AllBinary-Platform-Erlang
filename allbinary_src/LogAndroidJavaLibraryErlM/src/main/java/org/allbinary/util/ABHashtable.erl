% 
% AllBinary Open License Version 1 
% Copyright (c) 2026 AllBinary 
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
% package org.allbinary.util
% import java.util.Hashtable

-module('ABHashtable').
-allbinary_package('org.allbinary.util').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Hashtable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Hashtable', Function, Arguments).

init_fields(This) ->
    ok.


new(InitialCapacity) when is_integer(InitialCapacity) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, InitialCapacity),
    This.

'$init'(This, InitialCapacity) when is_integer(InitialCapacity) ->
        'Hashtable':'$init'(This, InitialCapacity),
        init_fields(This).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'Hashtable':'$init'(This),
        init_fields(This).

