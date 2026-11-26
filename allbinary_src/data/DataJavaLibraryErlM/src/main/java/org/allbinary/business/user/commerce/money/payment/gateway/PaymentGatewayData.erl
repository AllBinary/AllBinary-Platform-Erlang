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

-module('PaymentGatewayData').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.gateway').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'CRYPTNUM'}, 5),
    erlang:put({?MODULE, 'ID'}, 'PaymentGatewayData':new("PAYMENTGATEWAY_ID")),
    erlang:put({?MODULE, 'NAME'}, 'PaymentGatewayData':new("PAYMENTGATEWAY_NAME")),
    erlang:put({?MODULE, 'VALUE'}, 'PaymentGatewayData':new("PAYMENTGATEWAY_VALUE")),
    erlang:put({?MODULE, 'PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE'}, 'PaymentGatewayData':new("PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE")),
    erlang:put({?MODULE, 'PAYMENTPROCESSORINTERFACEFACTORYINTERFACE'}, 'PaymentGatewayData':new("PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE")),
    erlang:put({?MODULE, 'MODE'}, 'PaymentGatewayData':new("MODE")),
    erlang:put({?MODULE, 'SERVERPROTOCOL'}, 'PaymentGatewayData':new("SERVERPROTOCOL")),
    erlang:put({?MODULE, 'SERVER'}, 'PaymentGatewayData':new("SERVER")),
    erlang:put({?MODULE, 'SERVERPORT'}, 'PaymentGatewayData':new("SERVERPORT")),
    erlang:put({?MODULE, 'SERVERPATH'}, 'PaymentGatewayData':new("SERVERPATH")),
    erlang:put({?MODULE, 'TESTPROTOCOL'}, 'PaymentGatewayData':new("TESTSERVERPROTOCOL")),
    erlang:put({?MODULE, 'TESTSERVER'}, 'PaymentGatewayData':new("TESTSERVER")),
    erlang:put({?MODULE, 'TESTPORT'}, 'PaymentGatewayData':new("TESTPORT")),
    erlang:put({?MODULE, 'TESTPATH'}, 'PaymentGatewayData':new("TESTSERVERPATH")),
    erlang:put({?MODULE, 'TIMEOUT'}, 'PaymentGatewayData':new("TIMEOUT")),
    erlang:put({?MODULE, 'PROXYPROTOCOL'}, 'PaymentGatewayData':new("PROXYPROTOCOL")),
    erlang:put({?MODULE, 'PROXYSERVER'}, 'PaymentGatewayData':new("PROXYSERVER")),
    erlang:put({?MODULE, 'PROXYPATH'}, 'PaymentGatewayData':new("PROXYPATH")),
    erlang:put({?MODULE, 'PROXYUSERNAME'}, 'PaymentGatewayData':new("PROXYUSERNAME")),
    erlang:put({?MODULE, 'PROXYPASSWORD'}, 'PaymentGatewayData':new("PROXYPASSWORD")),
    erlang:put({?MODULE, 'PROXYPORT'}, 'PaymentGatewayData':new("PROXYPORT")),
    erlang:put({?MODULE, 'PROXYTIMEOUT'}, 'PaymentGatewayData':new("PROXYTIMEOUT")),
    erlang:put({?MODULE, 'SPECIAL1'}, 'PaymentGatewayData':new("SPECIAL1")),
    erlang:put({?MODULE, 'SPECIAL2'}, 'PaymentGatewayData':new("SPECIAL2")),
    erlang:put({?MODULE, 'SPECIAL3'}, 'PaymentGatewayData':new("SPECIAL3")),
    erlang:put({?MODULE, 'SPECIAL4'}, 'PaymentGatewayData':new("SPECIAL4")),
    erlang:put({?MODULE, 'SPECIAL5'}, 'PaymentGatewayData':new("SPECIAL5")),
    erlang:put({?MODULE, 'SPECIAL6'}, 'PaymentGatewayData':new("SPECIAL6")),
    erlang:put({?MODULE, 'SPECIAL7'}, 'PaymentGatewayData':new("SPECIAL7")),
    erlang:put({?MODULE, 'SPECIAL8'}, 'PaymentGatewayData':new("SPECIAL8")),
    erlang:put({?MODULE, 'SPECIAL9'}, 'PaymentGatewayData':new("SPECIAL9")),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, key, undefined),
    ok.


new(Value) when (is_list(Value) orelse Value =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Value),
    This.

'$init'(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
    init_fields(This),
        erlang:put({This, key}, Value).

toString(This) ->
        erlang:get({This, key}).

