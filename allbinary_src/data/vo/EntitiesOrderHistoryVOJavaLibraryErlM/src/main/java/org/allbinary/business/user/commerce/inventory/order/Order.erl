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
% import java.io.Serializable
% import java.util.HashMap
% import java.util.Set
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.user.commerce.inventory.basket.BasketInterface
% import org.allbinary.business.user.commerce.money.payment.PaymentData
% import org.allbinary.business.user.commerce.shipping.ShippingMethodData
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('Order').
-allbinary_package('org.allbinary.business.user.commerce.inventory.order').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements OrderInterface
% implements Serializable
-allbinary_implements(['OrderInterface', 'Serializable']).

init_fields(This) ->
    allbinary_java:init_field(This, basket, undefined),
    allbinary_java:init_field(This, paymentMethod, undefined),
    allbinary_java:init_field(This, shippingType, undefined),
    allbinary_java:init_field(This, storeName, undefined),
    allbinary_java:init_field(This, special, undefined),
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, userComment, undefined),
    allbinary_java:init_field(This, userCancelComment, undefined),
    allbinary_java:init_field(This, storeComment, undefined),
    allbinary_java:init_field(This, storeCancelComment, undefined),
    ok.


new(Basket) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Basket),
    This.

'$init'(This, Basket) ->
    init_fields(This),
        erlang:put({This, basket}, Basket),
        erlang:put({This, id}, undefined),
        erlang:put({This, shippingType}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})).

new(StoreName, Basket, Id, ShippingType, Special, PaymentMethod) when (is_list(StoreName) orelse StoreName =:= undefined), (is_list(Id) orelse Id =:= undefined), (is_list(ShippingType) orelse ShippingType =:= undefined), (is_list(Special) orelse Special =:= undefined), (is_list(PaymentMethod) orelse PaymentMethod =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, StoreName, Basket, Id, ShippingType, Special, PaymentMethod),
    This.

'$init'(This, StoreName, Basket, Id, ShippingType, Special, PaymentMethod) when (is_list(StoreName) orelse StoreName =:= undefined), (is_list(Id) orelse Id =:= undefined), (is_list(ShippingType) orelse ShippingType =:= undefined), (is_list(Special) orelse Special =:= undefined), (is_list(PaymentMethod) orelse PaymentMethod =:= undefined) ->
    init_fields(This),
        erlang:put({This, storeName}, StoreName),
        erlang:put({This, basket}, Basket),
        erlang:put({This, id}, Id),
        erlang:put({This, shippingType}, ShippingType),
        erlang:put({This, special}, Special),
        erlang:put({This, paymentMethod}, PaymentMethod).

isIdValid(This) ->
        try
        case (((((erlang:get({This, '$class'})):getId(This) =:= undefined) orelse ((fun(Target_N66869) -> (erlang:get({Target_N66869, '$class'})):compareTo(Target_N66869, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})) end)((erlang:get({This, '$class'})):getId(This)) =:= 0)) orelse ((fun(Target_N66925) -> (erlang:get({Target_N66925, '$class'})):length(Target_N66925) end)((erlang:get({This, '$class'})):getId(This)) > erlang:get(allbinary_java:static_key('OrderHistoryData', 'MAXIDLEN')))) orelse (not (fun(Target_N66966) -> (erlang:get({Target_N66966, '$class'})):isNumber(Target_N66966, (erlang:get({This, '$class'})):getId(This)) end)('StringValidationUtil':getInstance()))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isValid(This) ->
        true.

getIdValidationInfo(This) ->
        try
        EMPTY_STRING = erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
        case (((((erlang:get({This, '$class'})):getId(This) =:= undefined) orelse ((fun(Target_N67234) -> (erlang:get({Target_N67234, '$class'})):compareTo(Target_N67234, EMPTY_STRING) end)((erlang:get({This, '$class'})):getId(This)) =:= 0)) orelse ((fun(Target_N67274) -> (erlang:get({Target_N67274, '$class'})):length(Target_N67274) end)((erlang:get({This, '$class'})):getId(This)) > erlang:get(allbinary_java:static_key('OrderHistoryData', 'MAXIDLEN')))) orelse (not (fun(Target_N67315) -> (erlang:get({Target_N67315, '$class'})):isNumber(Target_N67315, (erlang:get({This, '$class'})):getId(This)) end)('StringValidationUtil':getInstance()))) of
            true ->
            throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat(["Please enter a valid order Id < ", erlang:get(allbinary_java:static_key('OrderHistoryData', 'MAXIDLEN'))]), " digits in length.<br>"])});
            false -> ok
        end,
        EMPTY_STRING
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setShippingMethod(This, ShippingType) when (is_list(ShippingType) orelse ShippingType =:= undefined) ->
        erlang:put({This, shippingType}, ShippingType).

setPaymentMethod(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, paymentMethod}, Value).

setSpecial(This, Special) when (is_list(Special) orelse Special =:= undefined) ->
        erlang:put({This, special}, Special).

setId(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, id}, Value).

setStoreName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, storeName}, Value).

setUserComments(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, userComment}, Value).

setUserCancelComments(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, userCancelComment}, Value).

setStoreComments(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, storeComment}, Value).

setStoreCancelComments(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, storeCancelComment}, Value).

getBasket(This) ->
        erlang:get({This, basket}).

getShippingMethod(This) ->
        erlang:get({This, shippingType}).

getPaymentMethod(This) ->
        erlang:get({This, paymentMethod}).

getSpecial(This) ->
        erlang:get({This, special}).

getId(This) ->
        erlang:get({This, id}).

getStoreName(This) ->
        erlang:get({This, storeName}).

getUserComments(This) ->
        erlang:get({This, userComment}).

getUserCancelComments(This) ->
        erlang:get({This, userCancelComment}).

getStoreComments(This) ->
        erlang:get({This, storeComment}).

getStoreCancelComments(This) ->
        erlang:get({This, storeCancelComment}).

reviewOrder(This, PaymentMethod) when (is_list(PaymentMethod) orelse PaymentMethod =:= undefined) ->
        "Create your own Order.reviewOrder".

viewOrder(This, PaymentMethod) when (is_list(PaymentMethod) orelse PaymentMethod =:= undefined) ->
        "Create your own Order.viewOrder".

emailOrder(This, UserName, PaymentMethod, StoreFrontInterface) when (is_list(UserName) orelse UserName =:= undefined), (is_list(PaymentMethod) orelse PaymentMethod =:= undefined) ->
        "Create your own Order.emailOrder".

toHashMapOrder(This) ->
        HashMap = (fun(Target_N68773) -> (erlang:get({Target_N68773, '$class'})):createHashMap(Target_N68773) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('PaymentData', 'METHOD')), erlang:get({This, paymentMethod})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('ShippingMethodData', 'NAME')), erlang:get({This, shippingType})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), erlang:get({This, storeName})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'EntryData':getInstance(), 'SPECIAL'}), erlang:get({This, special})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderData', 'ID')), erlang:get({This, id})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderData', 'CUSTOMERCOMMENT')), erlang:get({This, userComment})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderData', 'CUSTOMERCANCELCOMMENT')), erlang:get({This, userCancelComment})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderData', 'STORECOMMENT')), erlang:get({This, storeComment})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderData', 'STORECANCELCOMMENT')), erlang:get({This, storeCancelComment})),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        HashMap = (erlang:get({This, '$class'})):toHashMapOrder(This),
        KeySet = (erlang:get({HashMap, '$class'})):keySet(HashMap),
        KeyArray = (erlang:get({KeySet, '$class'})):toArray(KeySet),
        Size = array:size(KeyArray),
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('OrderData', 'ORDER'))),
        lists:foreach(fun(I) ->
            Name = array:get(I, KeyArray),
            erlang:put({local, ?MODULE, 'N69313', value}, (erlang:get({HashMap, '$class'})):get(HashMap, Name)),
            erlang:put({local, ?MODULE, 'N69313', value}, (fun(Target_N69699) -> (erlang:get({Target_N69699, '$class'})):getNonNull(Target_N69699, erlang:get({local, ?MODULE, 'N69313', value})) end)('StringUtil':getInstance())),
            (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, Name, erlang:get({local, ?MODULE, 'N69313', value})))
        end, lists:seq(0, Size - 1)),
        Node.

