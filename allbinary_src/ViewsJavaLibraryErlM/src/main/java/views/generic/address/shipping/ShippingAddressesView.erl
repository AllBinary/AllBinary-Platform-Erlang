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
% package views.generic.address.shipping
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.user.address.ShippingAddressData
% import org.allbinary.business.user.address.StreetAddress
% import org.allbinary.business.user.address.StreetAddressData
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('ShippingAddressesView').
-allbinary_package('views.generic.address.shipping').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['HttpStoreComponentView']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, streetAddressList, undefined),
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
        HttpTransformInfoInterface = (erlang:get({This, '$class'})):getTransformInfoInterface(This),
        erlang:put({This, request}, (fun(Target_N66350) -> (erlang:get({Target_N66350, '$class'})):getRequest(Target_N66350) end)((erlang:get({HttpTransformInfoInterface, '$class'})):getPageContext(HttpTransformInfoInterface))).

getRequest(This) ->
        erlang:get({This, request}).

% throws Exception
toXmlNode(This, Document) ->
        try
        try
            BillingAddressesNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('ShippingAddressData', 'MULTIPLE'))),
            Size = (fun(Target_N66564) -> (erlang:get({Target_N66564, '$class'})):size(Target_N66564) end)(erlang:get({This, streetAddressList})),
            lists:foreach(fun(Index) ->
                StreetAddress = (fun(Target_N66617) -> (erlang:get({Target_N66617, '$class'})):get(Target_N66617, Index) end)(erlang:get({This, streetAddressList})),
                (erlang:get({BillingAddressesNode, '$class'})):appendChild(BillingAddressesNode, (erlang:get({StreetAddress, '$class'})):toXmlNode(StreetAddress, Document))
            end, lists:seq(0, Size - 1)),
            (erlang:get({BillingAddressesNode, '$class'})):appendChild(BillingAddressesNode, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('StreetAddressData', 'NUMBEROFADDRESSES')), (fun(Target_N66849) -> (erlang:get({Target_N66849, '$class'})):toString(Target_N66849) end)((fun(Target_N66869) -> (erlang:get({Target_N66869, '$class'})):size(Target_N66869) end)(erlang:get({This, streetAddressList}))))),
            throw({'$return', BillingAddressesNode})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66920) -> (erlang:get({Target_N66920, '$class'})):contains(Target_N66920, erlang:get({'LogConfigTypeFactory':getInstance(), 'XSLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66979) -> (erlang:get({Target_N66979, '$class'})):put(Target_N66979, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "toXmlNode", E) end)(erlang:get({This, logUtil}));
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
            case (fun(Target_N67245) -> (erlang:get({Target_N67245, '$class'})):contains(Target_N67245, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67304) -> (erlang:get({Target_N67304, '$class'})):put(Target_N67304, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

