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
% package org.allbinary.thirdparty.store
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

-module('ThirdPartyStore').
-allbinary_package('org.allbinary.thirdparty.store').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, authorized, false),
    allbinary_java:init_field(This, name, undefined),
    ok.


new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        erlang:put({This, name}, Name).

authorize(This, ClientInformationInterface) ->
        ok.

isAuthorized(This) ->
        erlang:get({This, authorized}).

setAuthorized(This, Authorized) when is_boolean(Authorized) ->
        erlang:put({This, authorized}, Authorized).

getName(This) ->
        erlang:get({This, name}).

