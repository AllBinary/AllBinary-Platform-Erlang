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
% package org.osgi.framework

-module('BaseServiceReference').
-allbinary_package('org.osgi.framework').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ServiceReference
-allbinary_implements(['ServiceReference']).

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


getProperty(This, Key) when (is_list(Key) orelse Key =:= undefined) ->
        erlang:error({'RuntimeException'}).

getPropertyKeys(This) ->
        erlang:error({'RuntimeException'}).

compareTo(This, O) ->
        erlang:error({'RuntimeException'}).

