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
% package views.generic.shipping
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.user.address.StreetAddress
% import org.allbinary.business.user.commerce.inventory.basket.BasketInterface
% import org.allbinary.business.user.commerce.inventory.order.OrderInterface
% import org.allbinary.business.user.commerce.money.Money
% import org.allbinary.business.user.commerce.money.tax.TaxFactory
% import org.allbinary.business.user.commerce.shipping.ShippingMethods
% import org.allbinary.business.user.commerce.shipping.ShippingMethodsData
% import org.allbinary.business.user.commerce.shipping.modules.ShippingInterface
% import org.allbinary.data.tables.user.address.StreetAddressesEntityInterface
% import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('ShippingMethodsView').
-allbinary_package('views.generic.shipping').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['HttpStoreComponentView']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, shippingMethods, undefined),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        put({This, storeFrontInterface}, 'StoreFrontFactory':getInstance((fun(Target_N66673) -> (get({Target_N66673, '$class'})):getStoreName(Target_N66673) end)((get({This, '$class'})):getTransformInfoInterface(This)))),
        put({This, shippingMethods}, 'ShippingMethods':new(get({This, abeClientInformation}), get({This, storeFrontInterface}))).

% throws Exception
toXmlNode(This, Document) ->
        try
        try
            ShippingMethodsNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('ShippingMethodsData', 'SHIPPINGMETHODSORDERSUMMARIES'))),
            Order = (fun(Target_N66887) -> (get({Target_N66887, '$class'})):getOrder(Target_N66887) end)((get({This, '$class'})):getWeblisketSession(This)),
            Basket = (fun(Target_N66933) -> (get({Target_N66933, '$class'})):getBasket(Target_N66933) end)((fun(Target_N66940) -> (get({Target_N66940, '$class'})):getOrder(Target_N66940) end)((get({This, '$class'})):getWeblisketSession(This))),
            ShippingAddressesEntityInterface = (fun(Target_N66987) -> (get({Target_N66987, '$class'})):getInstance(Target_N66987, (fun(Target_N67012) -> (get({Target_N67012, '$class'})):getUserName(Target_N67012) end)((get({This, '$class'})):getWeblisketSession(This))) end)('ShippingAddressesEntityFactory':getInstance()),
            StreetAddress = (get({ShippingAddressesEntityInterface, '$class'})):getDefault(ShippingAddressesEntityInterface),
            ShippingVector = (get({get({This, shippingMethods}), '$class'})):get(get({This, shippingMethods})),
            Size = (get({ShippingVector, '$class'})):size(ShippingVector),
            lists:foreach(fun(Index) ->
                ShippingMethodNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('ShippingMethodsData', 'SHIPPINGMETHODORDERSUMMARY'))),
                Shipping = (get({ShippingVector, '$class'})):get(ShippingVector, Index),
                ShippingView = Shipping,
                (get({ShippingMethodNode, '$class'})):appendChild(ShippingMethodNode, (get({ShippingView, '$class'})):toXmlNode(ShippingView, Document)),
                ShippingCost = (get({Shipping, '$class'})):getCost(Shipping, Order),
                SubTotal = (get({Basket, '$class'})):getSubTotal(Basket),
                TaxRate = (fun(Target_N67525) -> (get({Target_N67525, '$class'})):getTaxRate(Target_N67525, StreetAddress, get({This, storeFrontInterface})) end)((fun(Target_N67532) -> (get({Target_N67532, '$class'})):getInstance(Target_N67532, get({This, abeClientInformation}), get({This, storeFrontInterface})) end)('TaxFactory':getInstance())),
                Tax = 'Money':new(),
                Total = 'Money':new(),
                (get({Total, '$class'})):add(Total, (get({ShippingCost, '$class'})):toString(ShippingCost)),
                (get({Total, '$class'})):add(Total, (get({SubTotal, '$class'})):toString(SubTotal)),
                (get({Tax, '$class'})):add(Tax, (get({Total, '$class'})):toString(Total)),
                (get({Tax, '$class'})):multiply(Tax, TaxRate),
                (get({Total, '$class'})):add(Total, (get({Tax, '$class'})):toString(Tax)),
                (get({ShippingMethodNode, '$class'})):appendChild(ShippingMethodNode, 'ModDomHelper':createNameValueNodes(Document, get(allbinary_java:static_key('ShippingMethodsData', 'SHIPPINGCOST')), (get({ShippingCost, '$class'})):toString(ShippingCost))),
                (get({ShippingMethodNode, '$class'})):appendChild(ShippingMethodNode, 'ModDomHelper':createNameValueNodes(Document, get(allbinary_java:static_key('ShippingMethodsData', 'TAXRATE')), (get({TaxRate, '$class'})):toString(TaxRate))),
                (get({ShippingMethodNode, '$class'})):appendChild(ShippingMethodNode, 'ModDomHelper':createNameValueNodes(Document, get(allbinary_java:static_key('ShippingMethodsData', 'SUBTOTAL')), (get({SubTotal, '$class'})):toString(SubTotal))),
                (get({ShippingMethodNode, '$class'})):appendChild(ShippingMethodNode, 'ModDomHelper':createNameValueNodes(Document, get(allbinary_java:static_key('ShippingMethodsData', 'TAX')), (get({Tax, '$class'})):toString(Tax))),
                (get({ShippingMethodNode, '$class'})):appendChild(ShippingMethodNode, 'ModDomHelper':createNameValueNodes(Document, get(allbinary_java:static_key('ShippingMethodsData', 'TOTAL')), (get({Total, '$class'})):toString(Total))),
                (get({ShippingMethodNode, '$class'})):appendChild(ShippingMethodNode, 'ModDomHelper':createNameValueNodes(Document, get({'EntryData':getInstance(), 'DEFAULT'}), (fun(Target_N68358) -> (get({Target_N68358, '$class'})):getName(Target_N68358) end)((get({get({This, shippingMethods}), '$class'})):getDefault(get({This, shippingMethods}))))),
                (get({ShippingMethodsNode, '$class'})):appendChild(ShippingMethodsNode, ShippingMethodNode)
            end, lists:seq(0, Size - 1)),
            throw({'$return', ShippingMethodsNode})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68514) -> (get({Target_N68514, '$class'})):contains(Target_N68514, get({'LogConfigTypeFactory':getInstance(), 'XSLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            Error = "Failed to view ShippingMethods",
            case (fun(Target_N68870) -> (get({Target_N68870, '$class'})):contains(Target_N68870, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

