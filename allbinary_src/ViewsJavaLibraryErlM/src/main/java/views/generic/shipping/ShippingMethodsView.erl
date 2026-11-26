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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, shippingMethods, undefined),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        erlang:put({This, storeFrontInterface}, 'StoreFrontFactory':getInstance((fun(Target_N66673) -> (erlang:get({Target_N66673, '$class'})):getStoreName(Target_N66673) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)))),
        erlang:put({This, shippingMethods}, 'ShippingMethods':new(erlang:get({This, abeClientInformation}), erlang:get({This, storeFrontInterface}))).

% throws Exception
toXmlNode(This, Document) ->
        try
        try
            ShippingMethodsNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('ShippingMethodsData', 'SHIPPINGMETHODSORDERSUMMARIES'))),
            Order = (fun(Target_N66887) -> (erlang:get({Target_N66887, '$class'})):getOrder(Target_N66887) end)((erlang:get({This, '$class'})):getWeblisketSession(This)),
            Basket = (fun(Target_N66933) -> (erlang:get({Target_N66933, '$class'})):getBasket(Target_N66933) end)((fun(Target_N66940) -> (erlang:get({Target_N66940, '$class'})):getOrder(Target_N66940) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
            ShippingAddressesEntityInterface = (fun(Target_N66987) -> (erlang:get({Target_N66987, '$class'})):getInstance(Target_N66987, (fun(Target_N67012) -> (erlang:get({Target_N67012, '$class'})):getUserName(Target_N67012) end)((erlang:get({This, '$class'})):getWeblisketSession(This))) end)('ShippingAddressesEntityFactory':getInstance()),
            StreetAddress = (erlang:get({ShippingAddressesEntityInterface, '$class'})):getDefault(ShippingAddressesEntityInterface),
            ShippingVector = (fun(Target_N67103) -> (erlang:get({Target_N67103, '$class'})):get(Target_N67103) end)(erlang:get({This, shippingMethods})),
            Size = (erlang:get({ShippingVector, '$class'})):size(ShippingVector),
            lists:foreach(fun(Index) ->
                ShippingMethodNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('ShippingMethodsData', 'SHIPPINGMETHODORDERSUMMARY'))),
                Shipping = (erlang:get({ShippingVector, '$class'})):get(ShippingVector, Index),
                ShippingView = Shipping,
                (erlang:get({ShippingMethodNode, '$class'})):appendChild(ShippingMethodNode, (erlang:get({ShippingView, '$class'})):toXmlNode(ShippingView, Document)),
                ShippingCost = (erlang:get({Shipping, '$class'})):getCost(Shipping, Order),
                SubTotal = (erlang:get({Basket, '$class'})):getSubTotal(Basket),
                TaxRate = (fun(Target_N67525) -> (erlang:get({Target_N67525, '$class'})):getTaxRate(Target_N67525, StreetAddress, erlang:get({This, storeFrontInterface})) end)((fun(Target_N67532) -> (erlang:get({Target_N67532, '$class'})):getInstance(Target_N67532, erlang:get({This, abeClientInformation}), erlang:get({This, storeFrontInterface})) end)('TaxFactory':getInstance())),
                Tax = 'Money':new(),
                Total = 'Money':new(),
                (erlang:get({Total, '$class'})):add(Total, (erlang:get({ShippingCost, '$class'})):toString(ShippingCost)),
                (erlang:get({Total, '$class'})):add(Total, (erlang:get({SubTotal, '$class'})):toString(SubTotal)),
                (erlang:get({Tax, '$class'})):add(Tax, (erlang:get({Total, '$class'})):toString(Total)),
                (erlang:get({Tax, '$class'})):multiply(Tax, TaxRate),
                (erlang:get({Total, '$class'})):add(Total, (erlang:get({Tax, '$class'})):toString(Tax)),
                (erlang:get({ShippingMethodNode, '$class'})):appendChild(ShippingMethodNode, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('ShippingMethodsData', 'SHIPPINGCOST')), (erlang:get({ShippingCost, '$class'})):toString(ShippingCost))),
                (erlang:get({ShippingMethodNode, '$class'})):appendChild(ShippingMethodNode, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('ShippingMethodsData', 'TAXRATE')), (erlang:get({TaxRate, '$class'})):toString(TaxRate))),
                (erlang:get({ShippingMethodNode, '$class'})):appendChild(ShippingMethodNode, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('ShippingMethodsData', 'SUBTOTAL')), (erlang:get({SubTotal, '$class'})):toString(SubTotal))),
                (erlang:get({ShippingMethodNode, '$class'})):appendChild(ShippingMethodNode, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('ShippingMethodsData', 'TAX')), (erlang:get({Tax, '$class'})):toString(Tax))),
                (erlang:get({ShippingMethodNode, '$class'})):appendChild(ShippingMethodNode, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('ShippingMethodsData', 'TOTAL')), (erlang:get({Total, '$class'})):toString(Total))),
                (erlang:get({ShippingMethodNode, '$class'})):appendChild(ShippingMethodNode, 'ModDomHelper':createNameValueNodes(Document, erlang:get({'EntryData':getInstance(), 'DEFAULT'}), (fun(Target_N68358) -> (erlang:get({Target_N68358, '$class'})):getName(Target_N68358) end)((fun(Target_N68365) -> (erlang:get({Target_N68365, '$class'})):getDefault(Target_N68365) end)(erlang:get({This, shippingMethods}))))),
                (erlang:get({ShippingMethodsNode, '$class'})):appendChild(ShippingMethodsNode, ShippingMethodNode)
            end, lists:seq(0, Size - 1)),
            throw({'$return', ShippingMethodsNode})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68514) -> (erlang:get({Target_N68514, '$class'})):contains(Target_N68514, erlang:get({'LogConfigTypeFactory':getInstance(), 'XSLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68573) -> (erlang:get({Target_N68573, '$class'})):put(Target_N68573, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "toXmlNode", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addDomNodeInterfaces(This) ->
        (erlang:get({This, '$class'})):addDomNodeInterface(This, This).

view(This) ->
        try
        try
            (erlang:get({This, '$class'})):addDomNodeInterfaces(This),
            throw({'$return', 'HttpStoreComponentView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to view ShippingMethods",
            case (fun(Target_N68870) -> (erlang:get({Target_N68870, '$class'})):contains(Target_N68870, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68929) -> (erlang:get({Target_N68929, '$class'})):put(Target_N68929, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

