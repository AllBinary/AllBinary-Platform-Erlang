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
% package org.allbinary.business.context.modules.storefront.statistics.orders.history
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface
% import org.allbinary.business.user.commerce.money.Money
% import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory
% import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface
% import org.allbinary.logic.StdUtil

-module('StoreFrontOrdersHistoryStatistics').
-allbinary_package('org.allbinary.business.context.modules.storefront.statistics.orders.history').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements StoreFrontOrdersHistoryStatisticsInterface
-allbinary_implements(['StoreFrontOrdersHistoryStatisticsInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, numberOfOrdersLong, undefined),
    allbinary_java:init_field(This, subTotalMoney, undefined),
    allbinary_java:init_field(This, shippingCostMoney, undefined),
    allbinary_java:init_field(This, taxesMoney, undefined),
    allbinary_java:init_field(This, totalMoney, undefined),
    ok.


new(StoreFrontInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, StoreFrontInterface),
    This.

'$init'(This, StoreFrontInterface) ->
    init_fields(This),
        erlang:put({This, subTotalMoney}, 'Money':new()),
        erlang:put({This, shippingCostMoney}, 'Money':new()),
        erlang:put({This, taxesMoney}, 'Money':new()),
        erlang:put({This, totalMoney}, 'Money':new()),
        OrderHistoryEntityInterface = 'OrderHistoryEntityFactory':getInstance(),
        OrderHistoryInterfaceVector = (erlang:get({OrderHistoryEntityInterface, '$class'})):getStoreOrders(OrderHistoryEntityInterface, StoreFrontInterface),
        erlang:put({local, ?MODULE, 'N66093', numberOfOrders}, 0),
        erlang:put({local, ?MODULE, 'N66093', orderHistoryInterface}, undefined),
        Size = (erlang:get({OrderHistoryInterfaceVector, '$class'})):size(OrderHistoryInterfaceVector),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66093', orderHistoryInterface}, (erlang:get({OrderHistoryInterfaceVector, '$class'})):get(OrderHistoryInterfaceVector, Index)),
            erlang:put({local, ?MODULE, 'N66093', numberOfOrders}, (erlang:get({local, ?MODULE, 'N66093', numberOfOrders}) + 1)),
            (fun(Target_N66541) -> (erlang:get({Target_N66541, '$class'})):add(Target_N66541, (fun(Target_N66561) -> (erlang:get({Target_N66561, '$class'})):getSubTotal(Target_N66561) end)(erlang:get({local, ?MODULE, 'N66093', orderHistoryInterface}))) end)(erlang:get({This, subTotalMoney})),
            (fun(Target_N66583) -> (erlang:get({Target_N66583, '$class'})):add(Target_N66583, (fun(Target_N66603) -> (erlang:get({Target_N66603, '$class'})):getShippingCost(Target_N66603) end)(erlang:get({local, ?MODULE, 'N66093', orderHistoryInterface}))) end)(erlang:get({This, shippingCostMoney})),
            (fun(Target_N66625) -> (erlang:get({Target_N66625, '$class'})):add(Target_N66625, (fun(Target_N66645) -> (erlang:get({Target_N66645, '$class'})):getTaxes(Target_N66645) end)(erlang:get({local, ?MODULE, 'N66093', orderHistoryInterface}))) end)(erlang:get({This, taxesMoney})),
            (fun(Target_N66667) -> (erlang:get({Target_N66667, '$class'})):add(Target_N66667, (fun(Target_N66687) -> (erlang:get({Target_N66687, '$class'})):getTotal(Target_N66687) end)(erlang:get({local, ?MODULE, 'N66093', orderHistoryInterface}))) end)(erlang:get({This, totalMoney}))
        end, lists:seq(0, Size - 1)),
        erlang:put({This, numberOfOrdersLong}, erlang:get({local, ?MODULE, 'N66093', numberOfOrders})).

getNumberOfOrders(This) ->
        erlang:get({This, numberOfOrdersLong}).

getSubTotal(This) ->
        erlang:get({This, subTotalMoney}).

getShippingCost(This) ->
        erlang:get({This, shippingCostMoney}).

getTaxes(This) ->
        erlang:get({This, taxesMoney}).

getTotal(This) ->
        erlang:get({This, totalMoney}).

toHashMap(This) ->
        HashMap = (fun(Target_N67104) -> (erlang:get({Target_N67104, '$class'})):createHashMap(Target_N67104) end)('StdUtil':getInstance()),
        StoreFrontOrdersHistoryStatisticsData = 'StoreFrontOrdersHistoryStatisticsData':getInstance(),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({StoreFrontOrdersHistoryStatisticsData, 'NUMBEROFORDERS'}), (fun(Target_N67223) -> (erlang:get({Target_N67223, '$class'})):toString(Target_N67223) end)((erlang:get({This, '$class'})):getNumberOfOrders(This))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({StoreFrontOrdersHistoryStatisticsData, 'SUBTOTAL'}), (fun(Target_N67281) -> (erlang:get({Target_N67281, '$class'})):toString(Target_N67281) end)((erlang:get({This, '$class'})):getSubTotal(This))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({StoreFrontOrdersHistoryStatisticsData, 'SHIPPINGCOST'}), (fun(Target_N67339) -> (erlang:get({Target_N67339, '$class'})):toString(Target_N67339) end)((erlang:get({This, '$class'})):getShippingCost(This))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({StoreFrontOrdersHistoryStatisticsData, 'TAXES'}), (fun(Target_N67397) -> (erlang:get({Target_N67397, '$class'})):toString(Target_N67397) end)((erlang:get({This, '$class'})):getTaxes(This))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({StoreFrontOrdersHistoryStatisticsData, 'TOTAL'}), (fun(Target_N67455) -> (erlang:get({Target_N67455, '$class'})):toString(Target_N67455) end)((erlang:get({This, '$class'})):getTotal(This))),
        HashMap.

toVector(This) ->
        undefined.

getKey(This) ->
        undefined.

