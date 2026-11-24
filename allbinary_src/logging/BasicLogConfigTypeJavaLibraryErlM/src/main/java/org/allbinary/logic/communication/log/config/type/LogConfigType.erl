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
    put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Description),
    This.

'$init'(This, Name, Description) when (is_list(Name) orelse Name =:= undefined), (is_list(Description) orelse Description =:= undefined) ->
    init_fields(This),
        put({This, name}, Name),
        put({This, description}, Description).

getName(This) ->
        get({This, name}).

getDescription(This) ->
        get({This, description}).

setName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, name}, Value).

setDescription(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, description}, Value).

