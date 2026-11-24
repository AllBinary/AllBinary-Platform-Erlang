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
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PaymentGatewayView').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.gateway').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, paymentGatewayInterface, undefined),
    ok.


new(PaymentGatewayInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, PaymentGatewayInterface),
    This.

'$init'(This, PaymentGatewayInterface) ->
    init_fields(This),
        put({This, paymentGatewayInterface}, PaymentGatewayInterface).

getPaymentGatewayInterface(This) ->
        get({This, paymentGatewayInterface}).

% throws Exception
toHashMap(This) ->
        HashMap = (fun(Target_N66216) -> (get({Target_N66216, '$class'})):createHashMap(Target_N66216) end)('StdUtil':getInstance()),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        try
        try
            case (fun(Target_N66320) -> (get({Target_N66320, '$class'})):contains(Target_N66320, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "toXmlNode");
                false -> ok
            end,
            HashMap = (fun(Target_N66449) -> (get({Target_N66449, '$class'})):toHashMap(Target_N66449) end)('PaymentGatewayMapping':new(get({This, paymentGatewayInterface}))),
            (get({HashMap, '$class'})):putAll(HashMap, (get({This, '$class'})):toHashMap(This)),
            PaymentGatewayNode = 'ModDomHelper':createNodeWithValueNodes(Document, (fun(Target_N66576) -> (get({Target_N66576, '$class'})):toString(Target_N66576) end)(get(allbinary_java:static_key('PaymentGatewayData', 'NAME'))), HashMap),
            throw({'$return', PaymentGatewayNode})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66653) -> (get({Target_N66653, '$class'})):contains(Target_N66653, get({'LogConfigTypeFactory':getInstance(), 'XSLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "toXmlNode", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

