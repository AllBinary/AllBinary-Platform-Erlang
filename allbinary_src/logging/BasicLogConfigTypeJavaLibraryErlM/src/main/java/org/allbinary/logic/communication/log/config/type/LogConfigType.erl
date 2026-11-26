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
% package org.allbinary.logic.communication.log.config.type

-module('LogConfigType').
-allbinary_package('org.allbinary.logic.communication.log.config.type').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, description, undefined),
    ok.


new(Name, Description) when (is_list(Name) orelse Name =:= undefined), (is_list(Description) orelse Description =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Description),
    This.

'$init'(This, Name, Description) when (is_list(Name) orelse Name =:= undefined), (is_list(Description) orelse Description =:= undefined) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, description}, Description).

getName(This) ->
        erlang:get({This, name}).

getDescription(This) ->
        erlang:get({This, description}).

setName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, name}, Value).

setDescription(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, description}, Value).

