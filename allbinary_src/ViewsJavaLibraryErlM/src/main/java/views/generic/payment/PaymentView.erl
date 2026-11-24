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
% package views.generic.payment
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.user.commerce.money.payment.Payment
% import org.allbinary.business.user.commerce.money.payment.PaymentData
% import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityFactory
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PaymentView').
-allbinary_package('views.generic.payment').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['HttpStoreComponentView']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This).

% throws Exception
toXmlNode(This, Document) ->
        try
        try
            PaymentNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('PaymentData', 'PAYMENT'))),
            (get({Document, '$class'})):appendChild(Document, PaymentNode),
            PaymentVector = (fun(Target_N66314) -> (get({Target_N66314, '$class'})):get(Target_N66314, (fun(Target_N66347) -> (get({Target_N66347, '$class'})):getUserName(Target_N66347) end)((get({This, '$class'})):getWeblisketSession(This))) end)((fun(Target_N66321) -> (get({Target_N66321, '$class'})):getPaymentEntityInstance(Target_N66321) end)('PaymentEntityFactory':getInstance())),
            Size = (get({PaymentVector, '$class'})):size(PaymentVector),
            lists:foreach(fun(Index) ->
                Payment = (get({PaymentVector, '$class'})):get(PaymentVector, Index),
                (get({PaymentNode, '$class'})):appendChild(PaymentNode, (get({Payment, '$class'})):toXmlNode(Payment, Document))
            end, lists:seq(0, Size - 1)),
            throw({'$return', PaymentNode})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66640) -> (get({Target_N66640, '$class'})):contains(Target_N66640, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "toXmlNode", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addDomNodeInterfaces(This) ->
        (get({This, '$class'})):addDomNodeInterface(This, This).

view(This) ->
        try
        try
            (get({This, '$class'})):addDomNodeInterfaces(This),
            throw({'$return', 'HttpStoreComponentView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to view Payment",
            case (fun(Target_N66996) -> (get({Target_N66996, '$class'})):contains(Target_N66996, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

