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
% package org.allbinary.business.user.commerce.shipping.modules
% import org.allbinary.business.user.commerce.shipping.ShippingMethodData
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasicWeightShippingModuleView').
-allbinary_package('org.allbinary.business.user.commerce.shipping.modules').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['BasicWeightShippingModule']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicWeightShippingModule', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BasicWeightShippingModule':'$init'(This),
    init_fields(This),
        ok.

isValid(This) ->
        undefined.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

validationInfo(This) ->
        undefined.

toXmlNode(This, Document) ->
        try
        try
            ShippingMethodNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('ShippingMethodData', 'NAME'))),
            (erlang:get({ShippingMethodNode, '$class'})):appendChild(ShippingMethodNode, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('ShippingMethodData', 'NAME')), (erlang:get({This, '$class'})):getName(This))),
            (erlang:get({ShippingMethodNode, '$class'})):appendChild(ShippingMethodNode, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('ShippingMethodData', 'DESCRIPTION')), (erlang:get({This, '$class'})):getDescription(This))),
            throw({'$return', ShippingMethodNode})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66440) -> (erlang:get({Target_N66440, '$class'})):contains(Target_N66440, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66499) -> (erlang:get({Target_N66499, '$class'})):put(Target_N66499, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "toXmlNode", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toXmlDoc(This) ->
        try
        try
            Document = 'DomDocumentHelper':create(),
            throw({'$return', Document})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66724) -> (erlang:get({Target_N66724, '$class'})):contains(Target_N66724, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66783) -> (erlang:get({Target_N66783, '$class'})):put(Target_N66783, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "toXmlDoc", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

view(This) ->
        try
        try
            throw({'$return', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66949) -> (erlang:get({Target_N66949, '$class'})):contains(Target_N66949, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67008) -> (erlang:get({Target_N67008, '$class'})):put(Target_N67008, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

