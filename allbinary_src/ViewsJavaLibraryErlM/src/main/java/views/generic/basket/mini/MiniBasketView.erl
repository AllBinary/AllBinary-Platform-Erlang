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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This).

% throws Exception
toXmlNode(This, Document) ->
        try
        try
            BasketInterface = (fun(Target_N66165) -> (erlang:get({Target_N66165, '$class'})):getBasket(Target_N66165) end)((fun(Target_N66172) -> (erlang:get({Target_N66172, '$class'})):getOrder(Target_N66172) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
            BasketNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('BasketData', 'BASKET'))),
            TotalNumberNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('SearchData', 'TOTAL_NUMBER_ITEMS'))),
            TotalNumberTextNode = (erlang:get({Document, '$class'})):createTextNode(Document, (fun(Target_N66364) -> (erlang:get({Target_N66364, '$class'})):toString(Target_N66364) end)((erlang:get({BasketInterface, '$class'})):getNumberOfItems(BasketInterface))),
            (erlang:get({TotalNumberNode, '$class'})):appendChild(TotalNumberNode, TotalNumberTextNode),
            TotalWeightNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('BasketData', 'TOTALWEIGHT'))),
            TotalWeightTextNode = (erlang:get({Document, '$class'})):createTextNode(Document, (fun(Target_N66527) -> (erlang:get({Target_N66527, '$class'})):toString(Target_N66527) end)((erlang:get({BasketInterface, '$class'})):getTotalWeight(BasketInterface))),
            (erlang:get({TotalWeightNode, '$class'})):appendChild(TotalWeightNode, TotalWeightTextNode),
            SubTotalNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('BasketData', 'SUBTOTAL'))),
            SubTotalTextNode = (erlang:get({Document, '$class'})):createTextNode(Document, (fun(Target_N66690) -> (erlang:get({Target_N66690, '$class'})):toString(Target_N66690) end)((erlang:get({BasketInterface, '$class'})):getSubTotal(BasketInterface))),
            (erlang:get({SubTotalNode, '$class'})):appendChild(SubTotalNode, SubTotalTextNode),
            (erlang:get({BasketNode, '$class'})):appendChild(BasketNode, TotalNumberNode),
            (erlang:get({BasketNode, '$class'})):appendChild(BasketNode, TotalWeightNode),
            (erlang:get({BasketNode, '$class'})):appendChild(BasketNode, SubTotalNode),
            throw({'$return', BasketNode})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66883) -> (erlang:get({Target_N66883, '$class'})):contains(Target_N66883, erlang:get({'LogConfigTypeFactory':getInstance(), 'XSLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66942) -> (erlang:get({Target_N66942, '$class'})):put(Target_N66942, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "toXmlNode", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addDomNodeInterfaces(This) ->
        (erlang:get({This, '$class'})):addDomNodeInterface(This, This).

% throws Exception
view(This) ->
        try
        try
            (erlang:get({This, '$class'})):addDomNodeInterfaces(This),
            throw({'$return', 'HttpStoreComponentView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67208) -> (erlang:get({Target_N67208, '$class'})):contains(Target_N67208, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67267) -> (erlang:get({Target_N67267, '$class'})):put(Target_N67267, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

