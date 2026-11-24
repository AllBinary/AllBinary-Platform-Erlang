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
% package org.allbinary.business.user.commerce.inventory.item
% import java.util.HashMap
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.user.address.ShippingAddressData
% import org.allbinary.business.user.address.StreetAddress
% import org.allbinary.business.user.address.StreetAddressData
% import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData
% import org.allbinary.business.user.commerce.money.MoneyException
% import org.allbinary.business.user.commerce.shipping.ShippingMethodData
% import org.allbinary.logic.string.StringUtil

-module('Item').
-allbinary_package('org.allbinary.business.user.commerce.inventory.item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements OrderItemInterface
-allbinary_super(['BasicItem']).
-allbinary_implements(['OrderItemInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicItem', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, group, undefined),
    allbinary_java:init_field(This, tax, undefined),
    allbinary_java:init_field(This, shippingType, undefined),
    allbinary_java:init_field(This, shippingCost, undefined),
    allbinary_java:init_field(This, shippedDate, undefined),
    allbinary_java:init_field(This, shippingAddress, undefined),
    allbinary_java:init_field(This, special, undefined),
    ok.


new(ItemHashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, ItemHashMap),
    This.

'$init'(This, ItemHashMap) ->
        'BasicItem':'$init'(This, ItemHashMap),
        init_fields(This),
        (get({This, '$class'})):setData(This, ItemHashMap).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BasicItem':'$init'(This),
    init_fields(This),
        EMPTY = get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
        put({This, group}, EMPTY),
        put({This, tax}, EMPTY),
        put({This, shippingType}, EMPTY),
        put({This, shippingCost}, EMPTY),
        put({This, shippingAddress}, 'StreetAddress':new()).

setData(This, ItemHashMap) ->
        put({This, group}, (get({ItemHashMap, '$class'})):get(ItemHashMap, get(allbinary_java:static_key('ShippingMethodData', 'GROUP')))),
        put({This, tax}, (get({ItemHashMap, '$class'})):get(ItemHashMap, get(allbinary_java:static_key('OrderHistoryData', 'TAX')))),
        put({This, shippingType}, (get({ItemHashMap, '$class'})):get(ItemHashMap, get(allbinary_java:static_key('ShippingMethodData', 'NAME')))),
        put({This, shippingCost}, (get({ItemHashMap, '$class'})):get(ItemHashMap, get(allbinary_java:static_key('ShippingMethodData', 'COST')))),
        put({This, shippedDate}, (get({ItemHashMap, '$class'})):get(ItemHashMap, get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATE')))),
        (get({ItemHashMap, '$class'})):put(ItemHashMap, get(allbinary_java:static_key('StreetAddressData', 'NAME')), (get({ItemHashMap, '$class'})):get(ItemHashMap, get(allbinary_java:static_key('ShippingAddressData', 'NAME')))),
        (get({ItemHashMap, '$class'})):put(ItemHashMap, get(allbinary_java:static_key('StreetAddressData', 'STREET')), (get({ItemHashMap, '$class'})):get(ItemHashMap, get(allbinary_java:static_key('ShippingAddressData', 'STREET')))),
        (get({ItemHashMap, '$class'})):put(ItemHashMap, get(allbinary_java:static_key('StreetAddressData', 'CITY')), (get({ItemHashMap, '$class'})):get(ItemHashMap, get(allbinary_java:static_key('ShippingAddressData', 'CITY')))),
        (get({ItemHashMap, '$class'})):put(ItemHashMap, get(allbinary_java:static_key('StreetAddressData', 'STATE')), (get({ItemHashMap, '$class'})):get(ItemHashMap, get(allbinary_java:static_key('ShippingAddressData', 'STATE')))),
        (get({ItemHashMap, '$class'})):put(ItemHashMap, get(allbinary_java:static_key('StreetAddressData', 'CODE')), (get({ItemHashMap, '$class'})):get(ItemHashMap, get(allbinary_java:static_key('ShippingAddressData', 'CODE')))),
        (get({ItemHashMap, '$class'})):put(ItemHashMap, get(allbinary_java:static_key('StreetAddressData', 'COUNTRY')), (get({ItemHashMap, '$class'})):get(ItemHashMap, get(allbinary_java:static_key('ShippingAddressData', 'COUNTRY')))),
        put({This, shippingAddress}, 'StreetAddress':new(ItemHashMap)).

setGroup(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, group}, Value);
setGroup(This, Argument1) ->
    'BasicItem':setGroup(This, Argument1).

setTax(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, tax}, Value);
setTax(This, Argument1) ->
    'BasicItem':setTax(This, Argument1).

setShippingType(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, shippingType}, Value);
setShippingType(This, Argument1) ->
    'BasicItem':setShippingType(This, Argument1).

setShippingCost(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, shippingCost}, Value);
setShippingCost(This, Argument1) ->
    'BasicItem':setShippingCost(This, Argument1).

setShippingAddress(This, Value) ->
        put({This, shippingAddress}, Value).

setSpecial(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, special}, Value);
setSpecial(This, Argument1) ->
    'BasicItem':setSpecial(This, Argument1).

getGroup(This) ->
        get({This, group}).

getTax(This) ->
        get({This, tax}).

getShippingType(This) ->
        get({This, shippingType}).

getShippingCost(This) ->
        get({This, shippingCost}).

getShippingAddress(This) ->
        get({This, shippingAddress}).

getSpecial(This) ->
        get({This, special}).

toHashMap(This) ->
        HashMap = 'BasicItem':toHashMap(This),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('ShippingMethodData', 'GROUP')), get({This, group})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('OrderHistoryData', 'TAX')), get({This, tax})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('ShippingMethodData', 'NAME')), get({This, shippingType})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('ShippingMethodData', 'COST')), get({This, shippingCost})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATE')), get({This, shippedDate})),
        (get({HashMap, '$class'})):put(HashMap, get({'EntryData':getInstance(), 'SPECIAL'}), get({This, special})),
        HashMap.

