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
% package org.allbinary.business.user.role
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('BasicUserRoles').
-allbinary_package('org.allbinary.business.user.role').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'BasicUserRoles':new()),
    ok.

init_fields(This) ->
    erlang:put({This, roleVector}, 'BasicArrayListD':new()),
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
        erlang:get(allbinary_java:static_key('BasicUserRoles', instance)).

% throws Exception
getRole(This, Role) when (is_list(Role) orelse Role =:= undefined) ->
        try
        RoleVector = (erlang:get({This, '$class'})):getAll(This),
        Size = (erlang:get({RoleVector, '$class'})):size(RoleVector),
        lists:foreach(fun(Index) ->
            UserRole = (erlang:get({RoleVector, '$class'})):get(RoleVector, Index),
            case ((erlang:get({Role, '$class'})):compareTo(Role, (erlang:get({UserRole, '$class'})):toString(UserRole)) =:= 0) of
                true ->
                throw({'$return', UserRole});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        erlang:error({'Exception', "Unable to get role - Unknown Role"})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getAll(This) ->
        erlang:get({This, roleVector}).

