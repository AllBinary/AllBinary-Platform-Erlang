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
% package org.allbinary.business.user.commerce.money.payment.gateway
% import org.allbinary.business.context.modules.storefront.StoreFront
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import java.io.Serializable

-module('PaymentGatewayPrimaryKey').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.gateway').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Serializable
-allbinary_implements(['Serializable']).

init_fields(This) ->
    allbinary_java:init_field(This, storeName, undefined),
    allbinary_java:init_field(This, name, undefined),
    ok.


new(StoreName, GatewayName) when (is_list(StoreName) orelse StoreName =:= undefined), (is_list(GatewayName) orelse GatewayName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, StoreName, GatewayName),
    This.

'$init'(This, StoreName, GatewayName) when (is_list(StoreName) orelse StoreName =:= undefined), (is_list(GatewayName) orelse GatewayName =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setStoreName(This, StoreName),
        (erlang:get({This, '$class'})):setName(This, GatewayName).

getStoreName(This) ->
        erlang:get({This, storeName}).

setStoreName(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        erlang:put({This, storeName}, StoreName).

getName(This) ->
        erlang:get({This, name}).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, name}, Name).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({'PaymentGatewayPrimaryKey', '$class'})):getName('PaymentGatewayPrimaryKey')),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({'StoreFront', '$class'})):getName('StoreFront')),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " ="),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getStoreName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({'PaymentGateway', '$class'})):getName('PaymentGateway')),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "="),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getName(This)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

