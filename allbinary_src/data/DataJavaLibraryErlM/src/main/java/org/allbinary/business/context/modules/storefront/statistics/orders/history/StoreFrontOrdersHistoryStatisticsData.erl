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

-module('StoreFrontOrdersHistoryStatisticsData').
-allbinary_package('org.allbinary.business.context.modules.storefront.statistics.orders.history').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'StoreFrontOrdersHistoryStatisticsData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NAME'}, "STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME"),
    erlang:put({This, 'NUMBEROFORDERS'}, "STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS"),
    erlang:put({This, 'SUBTOTAL'}, "STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL"),
    erlang:put({This, 'SHIPPINGCOST'}, "STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST"),
    erlang:put({This, 'TAXES'}, "STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES"),
    erlang:put({This, 'TOTAL'}, "STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('StoreFrontOrdersHistoryStatisticsData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

