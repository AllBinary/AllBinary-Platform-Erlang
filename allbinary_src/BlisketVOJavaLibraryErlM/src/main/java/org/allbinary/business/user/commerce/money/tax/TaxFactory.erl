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
% package org.allbinary.business.user.commerce.money.tax
% import org.allbinary.business.DynamicObjectData
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.commerce.money.tax.components.TaxData
% import org.allbinary.business.user.commerce.money.tax.modules.SimpleStateTaxModule
% import org.allbinary.business.user.commerce.money.tax.modules.TaxModuleInterface
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.crypt.file.CryptFileReader
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.loader.AbeFactory
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TaxFactory').
-allbinary_package('org.allbinary.business.user.commerce.money.tax').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'TaxFactory':new()),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    put({This, 'TAXATIONFILENAME'}, "taxationMethod.xml"),
    ok.


getInstance() ->
        get(allbinary_java:static_key('TaxFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getInstance(This, AbeClientInformation, StoreFrontInterface) ->
        try
        StringBuffer = 'StringMaker':new(),
        (get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getMainPath()),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, (get({StoreFrontInterface, '$class'})):getName(StoreFrontInterface)),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({'AbPathData':getInstance(), 'SEPARATOR'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, "generic"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({'AbPathData':getInstance(), 'SEPARATOR'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, "taxes"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({'AbPathData':getInstance(), 'SEPARATOR'})),
        AbPath = 'AbPath':new((get({StringBuffer, '$class'})):toString(StringBuffer), get({This, 'TAXATIONFILENAME'})),
        TransformInfoObjectConfigData = 'TransformInfoObjectConfigData':getInstance(),
        Data = (fun(Target_N67233) -> (get({Target_N67233, '$class'})):get(Target_N67233, AbPath) end)('CryptFileReader':new(get({TransformInfoObjectConfigData, 'UNCRYPTED_EXTENSION'}), get({TransformInfoObjectConfigData, 'ENCRYPTED_EXTENSION'}))),
        Document = 'DomDocumentHelper':create(Data),
        TaxNameNodeList = (get({Document, '$class'})):getElementsByTagName(Document, get(allbinary_java:static_key('TaxData', 'NAME'))),
        lists:foreach(fun(Index) ->
            Node = (get({TaxNameNodeList, '$class'})):item(TaxNameNodeList, Index),
            NodeList = (get({Node, '$class'})):getChildNodes(Node),
            case (NodeList =/= undefined) of
                true ->
                ClassNameNode = 'DomSearchHelper':getNode(get(allbinary_java:static_key('DynamicObjectData', 'NAME')), NodeList),
                case (ClassNameNode =/= undefined) of
                    true ->
                    ClassName = 'DomNodeHelper':getTextNodeValue(ClassNameNode),
                    throw({'$return', (fun(Target_N68002) -> (get({Target_N68002, '$class'})):getInstance(Target_N68002, AbeClientInformation, ClassName) end)('AbeFactory':getInstance())});
                    false ->
                    case (fun(Target_N67817) -> (get({Target_N67817, '$class'})):contains(Target_N67817, get({'LogConfigTypeFactory':getInstance(), 'TAX'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Class Node Null", This, get({get({This, commonStrings}), 'GET_INSTANCE'}));
                        false -> ok
                    end
                end;
                false ->
                case (fun(Target_N67595) -> (get({Target_N67595, '$class'})):contains(Target_N67595, get({'LogConfigTypeFactory':getInstance(), 'TAX'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Tax Name Node Node Children", This, get({get({This, commonStrings}), 'GET_INSTANCE'}));
                    false -> ok
                end
            end
        end, lists:seq(0, (get({TaxNameNodeList, '$class'})):getLength(TaxNameNodeList) - 1)),
        'SimpleStateTaxModule':new()
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

