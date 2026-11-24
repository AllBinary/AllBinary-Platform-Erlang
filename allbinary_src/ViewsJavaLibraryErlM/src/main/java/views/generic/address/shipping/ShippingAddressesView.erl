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
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, streetAddressList, undefined),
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
        HttpTransformInfoInterface = (get({This, '$class'})):getTransformInfoInterface(This),
        put({This, request}, (fun(Target_N66350) -> (get({Target_N66350, '$class'})):getRequest(Target_N66350) end)((get({HttpTransformInfoInterface, '$class'})):getPageContext(HttpTransformInfoInterface))).

getRequest(This) ->
        get({This, request}).

% throws Exception
toXmlNode(This, Document) ->
        try
        try
            BillingAddressesNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('ShippingAddressData', 'MULTIPLE'))),
            Size = (get({get({This, streetAddressList}), '$class'})):size(get({This, streetAddressList})),
            lists:foreach(fun(Index) ->
                StreetAddress = (get({get({This, streetAddressList}), '$class'})):get(get({This, streetAddressList}), Index),
                (get({BillingAddressesNode, '$class'})):appendChild(BillingAddressesNode, (get({StreetAddress, '$class'})):toXmlNode(StreetAddress, Document))
            end, lists:seq(0, Size - 1)),
            (get({BillingAddressesNode, '$class'})):appendChild(BillingAddressesNode, 'ModDomHelper':createNameValueNodes(Document, get(allbinary_java:static_key('StreetAddressData', 'NUMBEROFADDRESSES')), (fun(Target_N66849) -> (get({Target_N66849, '$class'})):toString(Target_N66849) end)((get({get({This, streetAddressList}), '$class'})):size(get({This, streetAddressList}))))),
            throw({'$return', BillingAddressesNode})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66920) -> (get({Target_N66920, '$class'})):contains(Target_N66920, get({'LogConfigTypeFactory':getInstance(), 'XSLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            case (fun(Target_N67245) -> (get({Target_N67245, '$class'})):contains(Target_N67245, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

