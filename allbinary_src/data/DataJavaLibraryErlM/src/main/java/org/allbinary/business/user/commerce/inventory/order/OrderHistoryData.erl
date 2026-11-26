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
% package org.allbinary.business.user.commerce.inventory.order

-module('OrderHistoryData').
-allbinary_package('org.allbinary.business.user.commerce.inventory.order').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'MAXIDLEN'}, 19),
    erlang:put({?MODULE, 'DATEDELTA'}, "DATE_DELTA"),
    erlang:put({?MODULE, 'DATETYPE'}, "DATE_TYPE"),
    erlang:put({?MODULE, 'TYPELONG'}, "TYPE_LONG"),
    erlang:put({?MODULE, 'TYPECAESAR'}, "TYPE_CAESAR"),
    erlang:put({?MODULE, 'TODATE'}, "TO_DATE"),
    erlang:put({?MODULE, 'FROMHOUR'}, "FROM_HOUR"),
    erlang:put({?MODULE, 'FROMDAY'}, "FROM_DAY"),
    erlang:put({?MODULE, 'FROMMONTH'}, "FROM_MONTH"),
    erlang:put({?MODULE, 'FROMYEAR'}, "FROM_YEAR"),
    erlang:put({?MODULE, 'TOHOUR'}, "TO_HOUR"),
    erlang:put({?MODULE, 'TODAY'}, "TO_DAY"),
    erlang:put({?MODULE, 'TOMONTH'}, "TO_MONTH"),
    erlang:put({?MODULE, 'TOYEAR'}, "TO_YEAR"),
    erlang:put({?MODULE, 'ORDERHISTORY'}, "ORDERHISTORY"),
    erlang:put({?MODULE, 'SHIPPEDDATE'}, "ORDERHISTORY_SHIPPED_DATE"),
    erlang:put({?MODULE, 'ORDERDATE'}, "ORDERHISTORY_ORDER_DATE"),
    erlang:put({?MODULE, 'TRANSDATE'}, "ORDERHISTORY_TRANS_DATE"),
    erlang:put({?MODULE, 'CANCELDATE'}, "ORDERHISTORY_CANCEL_DATE"),
    erlang:put({?MODULE, 'SHIPPEDDATEFORMATTED'}, "ORDERHISTORY_SHIPPED_DATE_FORMATTED"),
    erlang:put({?MODULE, 'ORDERDATEFORMATTED'}, "ORDERHISTORY_ORDER_DATE_FORMATTED"),
    erlang:put({?MODULE, 'TRANSDATEFORMATTED'}, "ORDERHISTORY_TRANS_DATE_FORMATTED"),
    erlang:put({?MODULE, 'CANCELDATEFORMATTED'}, "ORDERHISTORY_CANCEL_DATE_FORMATTED"),
    erlang:put({?MODULE, 'SUBTOTAL'}, "ORDERHISTORY_SUB_TOTAL"),
    erlang:put({?MODULE, 'SHIPPINGCOST'}, "ORDERHISTORY_SHIPPING_COST"),
    erlang:put({?MODULE, 'TAX'}, "ORDERHISTORY_TAX"),
    erlang:put({?MODULE, 'TOTAL'}, "ORDERHISTORY_TOTAL"),
    erlang:put({?MODULE, 'CANCELINFO'}, "ORDERHISTORY_CANCEL_INFO"),
    erlang:put({?MODULE, 'CANCELTYPE'}, "ORDERHISTORY_CANCEL_TYPE"),
    erlang:put({?MODULE, 'STATUS'}, "ORDERHISTORY_STATUS"),
    erlang:put({?MODULE, 'PREPROCESSINGNAME'}, "PREPROCESSING"),
    erlang:put({?MODULE, 'PROCESSINGNAME'}, "PROCESSING"),
    erlang:put({?MODULE, 'CANCELLEDNAME'}, "CANCELLED"),
    erlang:put({?MODULE, 'PARTIALLYSHIPPEDNAME'}, "PARTIALLYSHIPPED"),
    erlang:put({?MODULE, 'SHIPPEDNAME'}, "SHIPPED"),
    erlang:put({?MODULE, 'PREPROCESSING'}, "Order Preprocessing"),
    erlang:put({?MODULE, 'PROCESSING'}, "Order Processing"),
    erlang:put({?MODULE, 'CANCELLED'}, "Order Cancelled"),
    erlang:put({?MODULE, 'PARTIALLYSHIPPED'}, "Order Partially Shipped"),
    erlang:put({?MODULE, 'SHIPPED'}, "Order Shipped"),
    erlang:put({?MODULE, 'SETSTATUS'}, "Set Status"),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


