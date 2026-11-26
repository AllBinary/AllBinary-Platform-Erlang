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
% package org.allbinary.business.user.role
% import java.io.Serializable

-module('BasicUserRole').
-allbinary_package('org.allbinary.business.user.role').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Serializable
-allbinary_implements(['Serializable']).

init_fields(This) ->
    allbinary_java:init_field(This, m_int_RoleId, 0),
    allbinary_java:init_field(This, role, undefined),
    allbinary_java:init_field(This, displayValue, undefined),
    allbinary_java:init_field(This, sessionTimeout, 0),
    allbinary_java:init_field(This, sessionInactivityTimeout, 0),
    ok.


new(ARole, A_int_RoleId, ASessionTimeout, ASessionInactivityTimeout) when (is_list(ARole) orelse ARole =:= undefined), is_integer(A_int_RoleId), is_integer(ASessionTimeout), is_integer(ASessionInactivityTimeout) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ARole, A_int_RoleId, ASessionTimeout, ASessionInactivityTimeout),
    This.

'$init'(This, ARole, A_int_RoleId, ASessionTimeout, ASessionInactivityTimeout) when (is_list(ARole) orelse ARole =:= undefined), is_integer(A_int_RoleId), is_integer(ASessionTimeout), is_integer(ASessionInactivityTimeout) ->
        '$init'(This, ARole, ARole, A_int_RoleId, ASessionTimeout, ASessionInactivityTimeout).

new(ARole, ADisplayValue, A_int_RoleId, ASessionTimeout, ASessionInactivityTimeout) when (is_list(ARole) orelse ARole =:= undefined), (is_list(ADisplayValue) orelse ADisplayValue =:= undefined), is_integer(A_int_RoleId), is_integer(ASessionTimeout), is_integer(ASessionInactivityTimeout) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ARole, ADisplayValue, A_int_RoleId, ASessionTimeout, ASessionInactivityTimeout),
    This.

'$init'(This, ARole, ADisplayValue, A_int_RoleId, ASessionTimeout, ASessionInactivityTimeout) when (is_list(ARole) orelse ARole =:= undefined), (is_list(ADisplayValue) orelse ADisplayValue =:= undefined), is_integer(A_int_RoleId), is_integer(ASessionTimeout), is_integer(ASessionInactivityTimeout) ->
    init_fields(This),
        erlang:put({This, m_int_RoleId}, A_int_RoleId),
        erlang:put({This, role}, ARole),
        erlang:put({This, displayValue}, ADisplayValue),
        erlang:put({This, sessionTimeout}, ASessionTimeout),
        erlang:put({This, sessionInactivityTimeout}, ASessionInactivityTimeout),
        (fun(Target_N66050) -> (erlang:get({Target_N66050, '$class'})):add(Target_N66050, This) end)(erlang:get({'BasicUserRoles':getInstance(), roleVector})).

getRoleId(This) ->
        erlang:get({This, m_int_RoleId}).

getRole(This) ->
        erlang:get({This, role}).

getSessionTimeout(This) ->
        erlang:get({This, sessionTimeout}).

getSessionInactivityTimeout(This) ->
        erlang:get({This, sessionInactivityTimeout}).

equals(This, BasicUserRole) ->
        try
        case ((erlang:get({This, '$class'})):getRoleId(This) =:= (erlang:get({BasicUserRole, '$class'})):getRoleId(BasicUserRole)) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toString(This) ->
        (erlang:get({This, '$class'})):getRole(This).

