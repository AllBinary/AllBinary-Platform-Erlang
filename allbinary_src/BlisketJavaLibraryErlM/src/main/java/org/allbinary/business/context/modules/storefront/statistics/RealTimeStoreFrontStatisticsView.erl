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
% package org.allbinary.business.context.modules.storefront.statistics
% import org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsInterface
% import org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsView
% import org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface
% import org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsView
% import org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface
% import org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsView
% import org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface
% import org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsView
% import org.allbinary.business.user.role.UserRole
% import org.allbinary.business.user.role.UserRoleFactory
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('RealTimeStoreFrontStatisticsView').
-allbinary_package('org.allbinary.business.context.modules.storefront.statistics').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, storeFrontStatisticsInterface, undefined),
    allbinary_java:init_field(This, userRole, undefined),
    ok.


new(StoreFrontStatisticsInterface, UserRole) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, StoreFrontStatisticsInterface, UserRole),
    This.

'$init'(This, StoreFrontStatisticsInterface, UserRole) ->
    init_fields(This),
        erlang:put({This, storeFrontStatisticsInterface}, StoreFrontStatisticsInterface),
        erlang:put({This, userRole}, UserRole).

% throws Exception
toXmlNode(This, Document) ->
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get({'StoreFrontStatisticsData':getInstance(), 'NAME'})),
        StoreFrontAdvertisementsStatisticsInterface = (fun(Target_N66457) -> (erlang:get({Target_N66457, '$class'})):getAdvertisements(Target_N66457) end)(erlang:get({This, storeFrontStatisticsInterface})),
        StoreFrontAdvertisementsStatisticsDomNodeInterface = 'StoreFrontAdvertisementsStatisticsView':new(StoreFrontAdvertisementsStatisticsInterface),
        (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({StoreFrontAdvertisementsStatisticsDomNodeInterface, '$class'})):toXmlNode(StoreFrontAdvertisementsStatisticsDomNodeInterface, Document)),
        StoreFrontInventoryStatisticsInterface = (fun(Target_N66607) -> (erlang:get({Target_N66607, '$class'})):getInventory(Target_N66607) end)(erlang:get({This, storeFrontStatisticsInterface})),
        StoreFrontInventoryStatisticsDomNodeInterface = 'StoreFrontInventoryStatisticsView':new(StoreFrontInventoryStatisticsInterface),
        (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({StoreFrontInventoryStatisticsDomNodeInterface, '$class'})):toXmlNode(StoreFrontInventoryStatisticsDomNodeInterface, Document)),
        StoreFrontOrdersHistoryStatisticsInterface = (fun(Target_N66753) -> (erlang:get({Target_N66753, '$class'})):getOrders(Target_N66753) end)(erlang:get({This, storeFrontStatisticsInterface})),
        StoreFrontOrdersHistoryStatisticsDomNodeInterface = 'StoreFrontOrdersHistoryStatisticsView':new(StoreFrontOrdersHistoryStatisticsInterface),
        (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({StoreFrontOrdersHistoryStatisticsDomNodeInterface, '$class'})):toXmlNode(StoreFrontOrdersHistoryStatisticsDomNodeInterface, Document)),
        case (erlang:get({This, userRole}) =:= erlang:get({'UserRoleFactory':getInstance(), 'ADMINISTRATOR'})) of
            true ->
            StoreFrontUsersStatisticsInterface = (fun(Target_N66947) -> (erlang:get({Target_N66947, '$class'})):getUsers(Target_N66947) end)(erlang:get({This, storeFrontStatisticsInterface})),
            StoreFrontUsersStatisticsDomNodeInterface = 'StoreFrontUsersStatisticsView':new(StoreFrontUsersStatisticsInterface),
            (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({StoreFrontUsersStatisticsDomNodeInterface, '$class'})):toXmlNode(StoreFrontUsersStatisticsDomNodeInterface, Document));
            false -> ok
        end,
        Node.

