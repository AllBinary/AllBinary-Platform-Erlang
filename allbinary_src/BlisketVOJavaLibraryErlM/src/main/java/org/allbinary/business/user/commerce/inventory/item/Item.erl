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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ItemHashMap),
    This.

'$init'(This, ItemHashMap) ->
        'BasicItem':'$init'(This, ItemHashMap),
        init_fields(This),
        (erlang:get({This, '$class'})):setData(This, ItemHashMap).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BasicItem':'$init'(This),
    init_fields(This),
        EMPTY = erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
        erlang:put({This, group}, EMPTY),
        erlang:put({This, tax}, EMPTY),
        erlang:put({This, shippingType}, EMPTY),
        erlang:put({This, shippingCost}, EMPTY),
        erlang:put({This, shippingAddress}, 'StreetAddress':new()).

setData(This, ItemHashMap) ->
        erlang:put({This, group}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get(allbinary_java:static_key('ShippingMethodData', 'GROUP')))),
        erlang:put({This, tax}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TAX')))),
        erlang:put({This, shippingType}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get(allbinary_java:static_key('ShippingMethodData', 'NAME')))),
        erlang:put({This, shippingCost}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get(allbinary_java:static_key('ShippingMethodData', 'COST')))),
        erlang:put({This, shippedDate}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATE')))),
        (erlang:get({ItemHashMap, '$class'})):put(ItemHashMap, erlang:get(allbinary_java:static_key('StreetAddressData', 'NAME')), (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get(allbinary_java:static_key('ShippingAddressData', 'NAME')))),
        (erlang:get({ItemHashMap, '$class'})):put(ItemHashMap, erlang:get(allbinary_java:static_key('StreetAddressData', 'STREET')), (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get(allbinary_java:static_key('ShippingAddressData', 'STREET')))),
        (erlang:get({ItemHashMap, '$class'})):put(ItemHashMap, erlang:get(allbinary_java:static_key('StreetAddressData', 'CITY')), (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get(allbinary_java:static_key('ShippingAddressData', 'CITY')))),
        (erlang:get({ItemHashMap, '$class'})):put(ItemHashMap, erlang:get(allbinary_java:static_key('StreetAddressData', 'STATE')), (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get(allbinary_java:static_key('ShippingAddressData', 'STATE')))),
        (erlang:get({ItemHashMap, '$class'})):put(ItemHashMap, erlang:get(allbinary_java:static_key('StreetAddressData', 'CODE')), (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get(allbinary_java:static_key('ShippingAddressData', 'CODE')))),
        (erlang:get({ItemHashMap, '$class'})):put(ItemHashMap, erlang:get(allbinary_java:static_key('StreetAddressData', 'COUNTRY')), (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get(allbinary_java:static_key('ShippingAddressData', 'COUNTRY')))),
        erlang:put({This, shippingAddress}, 'StreetAddress':new(ItemHashMap)).

setGroup(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, group}, Value);
setGroup(This, Argument1) ->
    'BasicItem':setGroup(This, Argument1).

setTax(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, tax}, Value);
setTax(This, Argument1) ->
    'BasicItem':setTax(This, Argument1).

setShippingType(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, shippingType}, Value);
setShippingType(This, Argument1) ->
    'BasicItem':setShippingType(This, Argument1).

setShippingCost(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, shippingCost}, Value);
setShippingCost(This, Argument1) ->
    'BasicItem':setShippingCost(This, Argument1).

setShippingAddress(This, Value) ->
        erlang:put({This, shippingAddress}, Value).

setSpecial(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, special}, Value);
setSpecial(This, Argument1) ->
    'BasicItem':setSpecial(This, Argument1).

getGroup(This) ->
        erlang:get({This, group}).

getTax(This) ->
        erlang:get({This, tax}).

getShippingType(This) ->
        erlang:get({This, shippingType}).

getShippingCost(This) ->
        erlang:get({This, shippingCost}).

getShippingAddress(This) ->
        erlang:get({This, shippingAddress}).

getSpecial(This) ->
        erlang:get({This, special}).

toHashMap(This) ->
        HashMap = 'BasicItem':toHashMap(This),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('ShippingMethodData', 'GROUP')), erlang:get({This, group})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TAX')), erlang:get({This, tax})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('ShippingMethodData', 'NAME')), erlang:get({This, shippingType})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('ShippingMethodData', 'COST')), erlang:get({This, shippingCost})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATE')), erlang:get({This, shippedDate})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'EntryData':getInstance(), 'SPECIAL'}), erlang:get({This, special})),
        HashMap.

