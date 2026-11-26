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
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('StoreRoleFactory').
-allbinary_package('org.allbinary.business.user.role').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'StoreRoleFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, roles}, 'BasicArrayListD':new()),
    erlang:put({This, subscriberRoles}, 'BasicArrayListD':new()),
    erlang:put({This, wholesaleRoles}, 'BasicArrayListD':new()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('StoreRoleFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        BasicUserRoleFactory = 'BasicUserRoleFactory':getInstance(),
        (fun(Target_N65949) -> (erlang:get({Target_N65949, '$class'})):add(Target_N65949, erlang:get({BasicUserRoleFactory, 'CUSTOMER'})) end)(erlang:get({This, roles})),
        (fun(Target_N65991) -> (erlang:get({Target_N65991, '$class'})):add(Target_N65991, erlang:get({BasicUserRoleFactory, 'SUBSCRIBERCUSTOMER'})) end)(erlang:get({This, roles})),
        (fun(Target_N66033) -> (erlang:get({Target_N66033, '$class'})):add(Target_N66033, erlang:get({BasicUserRoleFactory, 'WHOLESALECUSTOMER'})) end)(erlang:get({This, roles})),
        (fun(Target_N66075) -> (erlang:get({Target_N66075, '$class'})):add(Target_N66075, erlang:get({BasicUserRoleFactory, 'SUBSCRIBERCUSTOMER'})) end)(erlang:get({This, subscriberRoles})),
        (fun(Target_N66117) -> (erlang:get({Target_N66117, '$class'})):add(Target_N66117, erlang:get({BasicUserRoleFactory, 'WHOLESALECUSTOMER'})) end)(erlang:get({This, wholesaleRoles})).

getRoles(This) ->
        erlang:get({This, roles}).

getSubscriberRoles(This) ->
        erlang:get({This, subscriberRoles}).

getWholesaleRoles(This) ->
        erlang:get({This, wholesaleRoles}).

