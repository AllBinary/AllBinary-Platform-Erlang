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
% package org.allbinary.business.user.commerce.money.tax.modules
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.address.StreetAddress
% import org.allbinary.business.user.address.StreetAddressData
% import org.allbinary.business.user.commerce.money.tax.components.TaxData
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.crypt.file.CryptFileReader
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('SimpleStateTaxModule').
-allbinary_package('org.allbinary.business.user.commerce.money.tax.modules').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TaxModuleInterface
-allbinary_implements(['TaxModuleInterface']).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, streetAddress, undefined),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    put({This, 'ALL'}, get({'CommonPhoneStrings':getInstance(), 'STAR'})),
    put({This, 'STATETAXPATH'}, "/generic/taxes/"),
    put({This, 'STATETAXFILE'}, "stateTaxation.xml"),
    allbinary_java:init_field(This, document, undefined),
    ok.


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
getTaxRate(This, StreetAddress, StoreFrontInterface) ->
        try
        put({This, streetAddress}, StreetAddress),
        put({This, storeFrontInterface}, StoreFrontInterface),
        FileAbPath = 'AbPath':new(allbinary_java:string_concat([allbinary_java:string_concat([('URLGLOBALS':getMainPath() + get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})), (get({get({This, storeFrontInterface}), '$class'})):getName(get({This, storeFrontInterface}))]), get({This, 'STATETAXPATH'})]), get({This, 'STATETAXFILE'})),
        Data = (fun(Target_N66964) -> (get({Target_N66964, '$class'})):get(Target_N66964, FileAbPath) end)('CryptFileReader':new(get({'TransformInfoObjectConfigData':getInstance(), 'UNCRYPTED_EXTENSION'}), get({'TransformInfoObjectConfigData':getInstance(), 'ENCRYPTED_EXTENSION'}))),
        put({This, document}, 'DomDocumentHelper':create(Data)),
        case (fun(Target_N67112) -> (get({Target_N67112, '$class'})):contains(Target_N67112, get({'LogConfigTypeFactory':getInstance(), 'TAX'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Tax Doc: ", 'XmlDocumentHelper':toString(get({This, document}))]), This, "getTaxRate");
            false -> ok
        end,
        put({local, state}, (get({get({This, streetAddress}), '$class'})):getState(get({This, streetAddress}))),
        Country = (get({get({This, streetAddress}), '$class'})):getCountry(get({This, streetAddress})),
        put({local, state}, string:uppercase(get({local, state}))),
        NodeList = (get({get({This, document}), '$class'})):getElementsByTagName(get({This, document}), get(allbinary_java:static_key('TaxData', 'NAME'))),
        lists:foreach(fun(Index) ->
            Node = (get({NodeList, '$class'})):item(NodeList, Index),
            TaxNodeChildren = (get({Node, '$class'})):getChildNodes(Node),
            StreetAddressNode = 'DomSearchHelper':getNode(get(allbinary_java:static_key('StreetAddressData', 'NAME')), TaxNodeChildren),
            TaxableStreetAddress = 'StreetAddress':new(StreetAddressNode),
            StringValidationUtil = 'StringValidationUtil':getInstance(),
            case (((not (get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, Country)) andalso (not (get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, (get({TaxableStreetAddress, '$class'})):getCountry(TaxableStreetAddress)))) andalso ((get({Country, '$class'})):compareTo(Country, (get({TaxableStreetAddress, '$class'})):getCountry(TaxableStreetAddress)) =:= 0)) of
                true ->
                case (((get({local, state}) =/= undefined) andalso ((get({TaxableStreetAddress, '$class'})):getState(TaxableStreetAddress) =/= undefined)) andalso ((get({get({local, state}), '$class'})):compareTo(get({local, state}), (get({TaxableStreetAddress, '$class'})):getState(TaxableStreetAddress)) =:= 0)) of
                    true ->
                    RateNode = 'DomSearchHelper':getNode(get(allbinary_java:static_key('TaxData', 'RATE')), TaxNodeChildren),
                    TaxRate = 'DomNodeHelper':getTextNodeValue(RateNode),
                    TaxRateFloat = ((get({TaxRate, '$class'})):floatValue(TaxRate) * 0.01),
                    throw({'$return', TaxRateFloat});
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, (get({NodeList, '$class'})):getLength(NodeList) - 1)),
        0
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isValid(This, StreetAddress, StoreFrontInterface) ->
        try
        try
            put({This, streetAddress}, StreetAddress),
            put({This, storeFrontInterface}, StoreFrontInterface),
            FileAbPath = 'AbPath':new(allbinary_java:string_concat([allbinary_java:string_concat([('URLGLOBALS':getMainPath() + get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})), (get({get({This, storeFrontInterface}), '$class'})):getName(get({This, storeFrontInterface}))]), get({This, 'STATETAXPATH'})]), get({This, 'STATETAXFILE'})),
            Data = (fun(Target_N68553) -> (get({Target_N68553, '$class'})):get(Target_N68553, FileAbPath) end)('CryptFileReader':new(get({'TransformInfoObjectConfigData':getInstance(), 'UNCRYPTED_EXTENSION'}), get({'TransformInfoObjectConfigData':getInstance(), 'ENCRYPTED_EXTENSION'}))),
            put({This, document}, 'DomDocumentHelper':create(Data)),
            case (fun(Target_N68701) -> (get({Target_N68701, '$class'})):contains(Target_N68701, get({'LogConfigTypeFactory':getInstance(), 'TAX'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Tax Doc: ", 'XmlDocumentHelper':toString(get({This, document}))]), This, get({get({This, commonStrings}), 'IS_VALID'}));
                false -> ok
            end,
            Country = (get({get({This, streetAddress}), '$class'})):getCountry(get({This, streetAddress})),
            RootNode = (fun(Target_N68904) -> (get({Target_N68904, '$class'})):item(Target_N68904, 0) end)((get({get({This, document}), '$class'})):getElementsByTagName(get({This, document}), get({'TransformInfoObjectConfigData':getInstance(), 'NAME'}))),
            NodeList = (get({get({This, document}), '$class'})):getElementsByTagName(get({This, document}), get(allbinary_java:static_key('TaxData', 'NAME'))),
            lists:foreach(fun(Index) ->
                Node = (get({NodeList, '$class'})):item(NodeList, Index),
                TaxNodeChildren = (get({Node, '$class'})):getChildNodes(Node),
                StreetAddressNode = 'DomSearchHelper':getNode(get(allbinary_java:static_key('StreetAddressData', 'NAME')), TaxNodeChildren),
                case (fun(Target_N69236) -> (get({Target_N69236, '$class'})):contains(Target_N69236, get({'LogConfigTypeFactory':getInstance(), 'TAX'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    StringBuffer = 'StringMaker':new(),
                    (get({StringBuffer, '$class'})):append(StringBuffer, "StreetAddress Node: "),
                    (get({StringBuffer, '$class'})):append(StringBuffer, (get({StreetAddressNode, '$class'})):getNodeName(StreetAddressNode)),
                    (get({StringBuffer, '$class'})):append(StringBuffer, " Value: "),
                    (get({StringBuffer, '$class'})):append(StringBuffer, (get({StreetAddressNode, '$class'})):getNodeValue(StreetAddressNode)),
                    (get({StringBuffer, '$class'})):append(StringBuffer, " Number Of Children: "),
                    (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N69517) -> (get({Target_N69517, '$class'})):getLength(Target_N69517) end)((get({StreetAddressNode, '$class'})):getChildNodes(StreetAddressNode)))),
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, get({get({This, commonStrings}), 'IS_VALID'}));
                    false -> ok
                end,
                TaxableStreetAddress = 'StreetAddress':new(StreetAddressNode),
                StringValidationUtil = 'StringValidationUtil':getInstance(),
                case (((not (get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, Country)) andalso (not (get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, (get({TaxableStreetAddress, '$class'})):getCountry(TaxableStreetAddress)))) andalso ((fun(Target_N69792) -> (get({Target_N69792, '$class'})):compareTo(Target_N69792, get({This, 'ALL'})) end)((get({TaxableStreetAddress, '$class'})):getCountry(TaxableStreetAddress)) =:= 0)) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end,
                case (((not (get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, Country)) andalso (not (get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, (get({TaxableStreetAddress, '$class'})):getCountry(TaxableStreetAddress)))) andalso ((get({Country, '$class'})):compareTo(Country, (get({TaxableStreetAddress, '$class'})):getCountry(TaxableStreetAddress)) =:= 0)) of
                    true ->
                    State = (get({get({This, streetAddress}), '$class'})):getState(get({This, streetAddress})),
                    case (State =/= undefined) of
                        true ->
                        throw({'$return', true});
                        false -> ok
                    end;
                    false -> ok
                end
            end, lists:seq(0, (get({NodeList, '$class'})):getLength(NodeList) - 1)),
            throw({'$return', false})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70207) -> (get({Target_N70207, '$class'})):contains(Target_N70207, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to validate", This, get({get({This, commonStrings}), 'IS_VALID'}), E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

