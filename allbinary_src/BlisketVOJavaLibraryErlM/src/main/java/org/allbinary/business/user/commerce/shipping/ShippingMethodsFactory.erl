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
% package org.allbinary.business.user.commerce.shipping
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.DynamicObjectData
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModuleView
% import org.allbinary.business.user.commerce.shipping.modules.NoShippingModuleView
% import org.allbinary.business.user.commerce.shipping.modules.ShippingInterface
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.control.crypt.file.CryptFileReader
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.loader.AbeFactory
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('ShippingMethodsFactory').
-allbinary_package('org.allbinary.business.user.commerce.shipping').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SHIPPINGMETHODSFILEPATHSTRING'}, undefined),
    erlang:put({?MODULE, 'SHIPPINGMETHODSFILENAME'}, "shippingMethods.xml"),
        StringBuffer = 'StringMaker':new(),
        Sep = erlang:get({'AbPathData':getInstance(), 'SEPARATOR'}),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Sep),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "generic"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Sep),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "shipping"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Sep),
        erlang:put(allbinary_java:static_key('ShippingMethodsFactory', 'SHIPPINGMETHODSFILEPATHSTRING'), (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, defaultShippingMethodInterface, undefined),
    allbinary_java:init_field(This, document, undefined),
    allbinary_java:init_field(This, shippingVector, undefined),
    ok.


new(AbeClientInformation, StoreFrontInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, StoreFrontInterface),
    This.

'$init'(This, AbeClientInformation, StoreFrontInterface) ->
    init_fields(This),
        StringBuffer = 'StringMaker':new(),
        Sep = erlang:get({'AbPathData':getInstance(), 'SEPARATOR'}),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getMainPath()),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StoreFrontInterface, '$class'})):getName(StoreFrontInterface)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Sep),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('ShippingMethodsFactory', 'SHIPPINGMETHODSFILEPATHSTRING'))),
        AbPath = 'AbPath':new((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), erlang:get(allbinary_java:static_key(?MODULE, 'SHIPPINGMETHODSFILENAME'))),
        Data = (fun(Target_N67246) -> (erlang:get({Target_N67246, '$class'})):get(Target_N67246, AbPath) end)('CryptFileReader':new(erlang:get({'TransformInfoObjectConfigData':getInstance(), 'UNCRYPTED_EXTENSION'}), erlang:get({'TransformInfoObjectConfigData':getInstance(), 'ENCRYPTED_EXTENSION'}))),
        erlang:put({This, document}, 'DomDocumentHelper':create(Data)),
        erlang:put({This, shippingVector}, 'BasicArrayListD':new()),
        NodeList = (fun(Target_N67441) -> (erlang:get({Target_N67441, '$class'})):getElementsByTagName(Target_N67441, erlang:get(allbinary_java:static_key('ShippingMethodsData', 'NAME'))) end)(erlang:get({This, document})),
        lists:foreach(fun(Index) ->
            Node = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            ShippingMethodNodeChildren = (erlang:get({Node, '$class'})):getChildNodes(Node),
            ShippingMethodNameNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('ShippingMethodData', 'NAME')), ShippingMethodNodeChildren),
            ClassNameNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('DynamicObjectData', 'NAME')), (erlang:get({ShippingMethodNameNode, '$class'})):getChildNodes(ShippingMethodNameNode)),
            ShippingMethodClassName = 'DomNodeHelper':getTextNodeValue(ClassNameNode),
            ShippingMethodInterface = (fun(Target_N67858) -> (erlang:get({Target_N67858, '$class'})):getInstance(Target_N67858, AbeClientInformation, ShippingMethodClassName) end)('AbeFactory':getInstance()),
            (fun(Target_N67929) -> (erlang:get({Target_N67929, '$class'})):add(Target_N67929, ShippingMethodInterface) end)(erlang:get({This, shippingVector})),
            DefaultShippingMethodNameNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('ShippingMethodData', 'DEFAULT')), (erlang:get({ShippingMethodNameNode, '$class'})):getChildNodes(ShippingMethodNameNode)),
            DefaultShippingMethodNameNodeValue = 'DomNodeHelper':getTextNodeValue(DefaultShippingMethodNameNode),
            case ((DefaultShippingMethodNameNodeValue =/= undefined) andalso ((erlang:get({DefaultShippingMethodNameNodeValue, '$class'})):compareTo(DefaultShippingMethodNameNodeValue, erlang:get(allbinary_java:static_key('ShippingMethodData', 'DEFAULT'))) =:= 0)) of
                true ->
                erlang:put({This, defaultShippingMethodInterface}, ShippingMethodInterface);
                false -> ok
            end
        end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1)),
        case ((fun(Target_N68284) -> (erlang:get({Target_N68284, '$class'})):size(Target_N68284) end)(erlang:get({This, shippingVector})) < 1) of
            true ->
            erlang:put({This, defaultShippingMethodInterface}, 'BasicWeightShippingModuleView':new()),
            (fun(Target_N68348) -> (erlang:get({Target_N68348, '$class'})):add(Target_N68348, erlang:get({This, defaultShippingMethodInterface})) end)(erlang:get({This, shippingVector})),
            (fun(Target_N68385) -> (erlang:get({Target_N68385, '$class'})):add(Target_N68385, 'NoShippingModuleView':new()) end)(erlang:get({This, shippingVector}));
            false -> ok
        end.

% throws Exception
getInstance(This) ->
        erlang:get({This, shippingVector}).

getDefaultInstance(This) ->
        erlang:get({This, defaultShippingMethodInterface}).

