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
% package views.generic.basket.mini
% import org.allbinary.business.user.commerce.inventory.basket.BasketData
% import org.allbinary.business.user.commerce.inventory.basket.BasketInterface
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.search.SearchData
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('MiniBasketView').
-allbinary_package('views.generic.basket.mini').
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
            BasketInterface = (fun(Target_N66165) -> (get({Target_N66165, '$class'})):getBasket(Target_N66165) end)((fun(Target_N66172) -> (get({Target_N66172, '$class'})):getOrder(Target_N66172) end)((get({This, '$class'})):getWeblisketSession(This))),
            BasketNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('BasketData', 'BASKET'))),
            TotalNumberNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('SearchData', 'TOTAL_NUMBER_ITEMS'))),
            TotalNumberTextNode = (get({Document, '$class'})):createTextNode(Document, (fun(Target_N66364) -> (get({Target_N66364, '$class'})):toString(Target_N66364) end)((get({BasketInterface, '$class'})):getNumberOfItems(BasketInterface))),
            (get({TotalNumberNode, '$class'})):appendChild(TotalNumberNode, TotalNumberTextNode),
            TotalWeightNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('BasketData', 'TOTALWEIGHT'))),
            TotalWeightTextNode = (get({Document, '$class'})):createTextNode(Document, (fun(Target_N66527) -> (get({Target_N66527, '$class'})):toString(Target_N66527) end)((get({BasketInterface, '$class'})):getTotalWeight(BasketInterface))),
            (get({TotalWeightNode, '$class'})):appendChild(TotalWeightNode, TotalWeightTextNode),
            SubTotalNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('BasketData', 'SUBTOTAL'))),
            SubTotalTextNode = (get({Document, '$class'})):createTextNode(Document, (fun(Target_N66690) -> (get({Target_N66690, '$class'})):toString(Target_N66690) end)((get({BasketInterface, '$class'})):getSubTotal(BasketInterface))),
            (get({SubTotalNode, '$class'})):appendChild(SubTotalNode, SubTotalTextNode),
            (get({BasketNode, '$class'})):appendChild(BasketNode, TotalNumberNode),
            (get({BasketNode, '$class'})):appendChild(BasketNode, TotalWeightNode),
            (get({BasketNode, '$class'})):appendChild(BasketNode, SubTotalNode),
            throw({'$return', BasketNode})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66883) -> (get({Target_N66883, '$class'})):contains(Target_N66883, get({'LogConfigTypeFactory':getInstance(), 'XSLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "toXmlNode", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addDomNodeInterfaces(This) ->
        (get({This, '$class'})):addDomNodeInterface(This, This).

% throws Exception
view(This) ->
        try
        try
            (get({This, '$class'})):addDomNodeInterfaces(This),
            throw({'$return', 'HttpStoreComponentView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67208) -> (get({Target_N67208, '$class'})):contains(Target_N67208, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

