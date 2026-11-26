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

-module('AdminRoleFactory').
-allbinary_package('org.allbinary.business.user.role').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AdminRoleFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, adminRoles}, 'BasicArrayListD':new()),
    erlang:put({This, storeAdminRoles}, 'BasicArrayListD':new()),
    erlang:put({This, storeManagementRoles}, 'BasicArrayListD':new()),
    erlang:put({This, productManagementRoles}, 'BasicArrayListD':new()),
    erlang:put({This, reviewManagementRoles}, 'BasicArrayListD':new()),
    erlang:put({This, customerManagementRoles}, 'BasicArrayListD':new()),
    erlang:put({This, workflowManagementRoles}, 'BasicArrayListD':new()),
    erlang:put({This, orderManagementRoles}, 'BasicArrayListD':new()),
    erlang:put({This, adjusterManagementRoles}, 'BasicArrayListD':new()),
    erlang:put({This, shippingManagementRoles}, 'BasicArrayListD':new()),
    erlang:put({This, webManagementRoles}, 'BasicArrayListD':new()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('AdminRoleFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        BasicUserRoleFactory = 'BasicUserRoleFactory':getInstance(),
        (fun(Target_N66309) -> (erlang:get({Target_N66309, '$class'})):add(Target_N66309, erlang:get({BasicUserRoleFactory, 'ADMINISTRATOR'})) end)(erlang:get({This, adminRoles})),
        (fun(Target_N66351) -> (erlang:get({Target_N66351, '$class'})):add(Target_N66351, erlang:get({BasicUserRoleFactory, 'ADMINISTRATOR'})) end)(erlang:get({This, storeAdminRoles})),
        (fun(Target_N66393) -> (erlang:get({Target_N66393, '$class'})):add(Target_N66393, erlang:get({BasicUserRoleFactory, 'STOREMANAGER'})) end)(erlang:get({This, storeAdminRoles})),
        (fun(Target_N66435) -> (erlang:get({Target_N66435, '$class'})):add(Target_N66435, erlang:get({BasicUserRoleFactory, 'ADMINISTRATOR'})) end)(erlang:get({This, storeManagementRoles})),
        (fun(Target_N66477) -> (erlang:get({Target_N66477, '$class'})):add(Target_N66477, erlang:get({BasicUserRoleFactory, 'STOREMANAGER'})) end)(erlang:get({This, storeManagementRoles})),
        (fun(Target_N66519) -> (erlang:get({Target_N66519, '$class'})):add(Target_N66519, erlang:get({BasicUserRoleFactory, 'CUSTOMERMANAGER'})) end)(erlang:get({This, storeManagementRoles})),
        (fun(Target_N66561) -> (erlang:get({Target_N66561, '$class'})):add(Target_N66561, erlang:get({BasicUserRoleFactory, 'ADJUSTER'})) end)(erlang:get({This, storeManagementRoles})),
        (fun(Target_N66603) -> (erlang:get({Target_N66603, '$class'})):add(Target_N66603, erlang:get({BasicUserRoleFactory, 'PRODUCTMANAGER'})) end)(erlang:get({This, storeManagementRoles})),
        (fun(Target_N66645) -> (erlang:get({Target_N66645, '$class'})):add(Target_N66645, erlang:get({BasicUserRoleFactory, 'REVIEWER'})) end)(erlang:get({This, storeManagementRoles})),
        (fun(Target_N66687) -> (erlang:get({Target_N66687, '$class'})):add(Target_N66687, erlang:get({BasicUserRoleFactory, 'SHIPPING'})) end)(erlang:get({This, storeManagementRoles})),
        (fun(Target_N66729) -> (erlang:get({Target_N66729, '$class'})):add(Target_N66729, erlang:get({BasicUserRoleFactory, 'ADMINISTRATOR'})) end)(erlang:get({This, productManagementRoles})),
        (fun(Target_N66775) -> (erlang:get({Target_N66775, '$class'})):add(Target_N66775, erlang:get({BasicUserRoleFactory, 'STOREMANAGER'})) end)(erlang:get({This, productManagementRoles})),
        (fun(Target_N66817) -> (erlang:get({Target_N66817, '$class'})):add(Target_N66817, erlang:get({BasicUserRoleFactory, 'PRODUCTMANAGER'})) end)(erlang:get({This, productManagementRoles})),
        (fun(Target_N66859) -> (erlang:get({Target_N66859, '$class'})):add(Target_N66859, erlang:get({BasicUserRoleFactory, 'ADMINISTRATOR'})) end)(erlang:get({This, reviewManagementRoles})),
        (fun(Target_N66901) -> (erlang:get({Target_N66901, '$class'})):add(Target_N66901, erlang:get({BasicUserRoleFactory, 'STOREMANAGER'})) end)(erlang:get({This, reviewManagementRoles})),
        (fun(Target_N66943) -> (erlang:get({Target_N66943, '$class'})):add(Target_N66943, erlang:get({BasicUserRoleFactory, 'REVIEWER'})) end)(erlang:get({This, reviewManagementRoles})),
        (fun(Target_N66985) -> (erlang:get({Target_N66985, '$class'})):add(Target_N66985, erlang:get({BasicUserRoleFactory, 'ADMINISTRATOR'})) end)(erlang:get({This, customerManagementRoles})),
        (fun(Target_N67027) -> (erlang:get({Target_N67027, '$class'})):add(Target_N67027, erlang:get({BasicUserRoleFactory, 'STOREMANAGER'})) end)(erlang:get({This, customerManagementRoles})),
        (fun(Target_N67069) -> (erlang:get({Target_N67069, '$class'})):add(Target_N67069, erlang:get({BasicUserRoleFactory, 'CUSTOMERMANAGER'})) end)(erlang:get({This, customerManagementRoles})),
        (fun(Target_N67111) -> (erlang:get({Target_N67111, '$class'})):add(Target_N67111, erlang:get({BasicUserRoleFactory, 'ADMINISTRATOR'})) end)(erlang:get({This, workflowManagementRoles})),
        (fun(Target_N67153) -> (erlang:get({Target_N67153, '$class'})):add(Target_N67153, erlang:get({BasicUserRoleFactory, 'STOREMANAGER'})) end)(erlang:get({This, workflowManagementRoles})),
        (fun(Target_N67195) -> (erlang:get({Target_N67195, '$class'})):add(Target_N67195, erlang:get({BasicUserRoleFactory, 'WORKFLOWEDITOR'})) end)(erlang:get({This, workflowManagementRoles})),
        (fun(Target_N67237) -> (erlang:get({Target_N67237, '$class'})):add(Target_N67237, erlang:get({BasicUserRoleFactory, 'ADMINISTRATOR'})) end)(erlang:get({This, orderManagementRoles})),
        (fun(Target_N67279) -> (erlang:get({Target_N67279, '$class'})):add(Target_N67279, erlang:get({BasicUserRoleFactory, 'STOREMANAGER'})) end)(erlang:get({This, orderManagementRoles})),
        (fun(Target_N67321) -> (erlang:get({Target_N67321, '$class'})):add(Target_N67321, erlang:get({BasicUserRoleFactory, 'ADMINISTRATOR'})) end)(erlang:get({This, adjusterManagementRoles})),
        (fun(Target_N67367) -> (erlang:get({Target_N67367, '$class'})):add(Target_N67367, erlang:get({BasicUserRoleFactory, 'STOREMANAGER'})) end)(erlang:get({This, adjusterManagementRoles})),
        (fun(Target_N67409) -> (erlang:get({Target_N67409, '$class'})):add(Target_N67409, erlang:get({BasicUserRoleFactory, 'ADJUSTER'})) end)(erlang:get({This, adjusterManagementRoles})),
        (fun(Target_N67451) -> (erlang:get({Target_N67451, '$class'})):add(Target_N67451, erlang:get({BasicUserRoleFactory, 'ADMINISTRATOR'})) end)(erlang:get({This, shippingManagementRoles})),
        (fun(Target_N67493) -> (erlang:get({Target_N67493, '$class'})):add(Target_N67493, erlang:get({BasicUserRoleFactory, 'STOREMANAGER'})) end)(erlang:get({This, shippingManagementRoles})),
        (fun(Target_N67535) -> (erlang:get({Target_N67535, '$class'})):add(Target_N67535, erlang:get({BasicUserRoleFactory, 'SHIPPING'})) end)(erlang:get({This, shippingManagementRoles})),
        (fun(Target_N67577) -> (erlang:get({Target_N67577, '$class'})):add(Target_N67577, erlang:get({BasicUserRoleFactory, 'ADMINISTRATOR'})) end)(erlang:get({This, webManagementRoles})),
        (fun(Target_N67619) -> (erlang:get({Target_N67619, '$class'})):add(Target_N67619, erlang:get({BasicUserRoleFactory, 'STOREMANAGER'})) end)(erlang:get({This, webManagementRoles})),
        (fun(Target_N67661) -> (erlang:get({Target_N67661, '$class'})):add(Target_N67661, erlang:get({BasicUserRoleFactory, 'WEBMANAGER'})) end)(erlang:get({This, webManagementRoles})),
        (fun(Target_N67703) -> (erlang:get({Target_N67703, '$class'})):add(Target_N67703, erlang:get({BasicUserRoleFactory, 'WORKFLOWEDITOR'})) end)(erlang:get({This, webManagementRoles})),
        (fun(Target_N67745) -> (erlang:get({Target_N67745, '$class'})):add(Target_N67745, erlang:get({BasicUserRoleFactory, 'VIEWEDITOR'})) end)(erlang:get({This, webManagementRoles})).

getProductManagementRoles(This) ->
        erlang:get({This, productManagementRoles}).

getAdminRoles(This) ->
        erlang:get({This, adminRoles}).

getStoreAdminRoles(This) ->
        erlang:get({This, storeAdminRoles}).

getStoreManagementRoles(This) ->
        erlang:get({This, storeManagementRoles}).

getReviewManagementRoles(This) ->
        erlang:get({This, reviewManagementRoles}).

getCustomerManagementRoles(This) ->
        erlang:get({This, customerManagementRoles}).

getWorkflowManagementRoles(This) ->
        erlang:get({This, workflowManagementRoles}).

getWebManagementRoles(This) ->
        erlang:get({This, webManagementRoles}).

getShippingManagementRoles(This) ->
        erlang:get({This, shippingManagementRoles}).

getAdjusterManagementRoles(This) ->
        erlang:get({This, adjusterManagementRoles}).

getOrderManagementRoles(This) ->
        erlang:get({This, orderManagementRoles}).

