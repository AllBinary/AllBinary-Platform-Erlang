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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, streetAddress, undefined),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    erlang:put({This, 'ALL'}, erlang:get({'CommonPhoneStrings':getInstance(), 'STAR'})),
    erlang:put({This, 'STATETAXPATH'}, "/generic/taxes/"),
    erlang:put({This, 'STATETAXFILE'}, "stateTaxation.xml"),
    allbinary_java:init_field(This, document, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getTaxRate(This, StreetAddress, StoreFrontInterface) ->
        try
        erlang:put({This, streetAddress}, StreetAddress),
        erlang:put({This, storeFrontInterface}, StoreFrontInterface),
        FileAbPath = 'AbPath':new(allbinary_java:string_concat([allbinary_java:string_concat([('URLGLOBALS':getMainPath() + erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})), (fun(Target_N66892) -> (erlang:get({Target_N66892, '$class'})):getName(Target_N66892) end)(erlang:get({This, storeFrontInterface}))]), erlang:get({This, 'STATETAXPATH'})]), erlang:get({This, 'STATETAXFILE'})),
        Data = (fun(Target_N66964) -> (erlang:get({Target_N66964, '$class'})):get(Target_N66964, FileAbPath) end)('CryptFileReader':new(erlang:get({'TransformInfoObjectConfigData':getInstance(), 'UNCRYPTED_EXTENSION'}), erlang:get({'TransformInfoObjectConfigData':getInstance(), 'ENCRYPTED_EXTENSION'}))),
        erlang:put({This, document}, 'DomDocumentHelper':create(Data)),
        case (fun(Target_N67112) -> (erlang:get({Target_N67112, '$class'})):contains(Target_N67112, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAX'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67171) -> (erlang:get({Target_N67171, '$class'})):putF(Target_N67171, allbinary_java:string_concat(["Tax Doc: ", 'XmlDocumentHelper':toString(erlang:get({This, document}))]), This, "getTaxRate") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66751', state}, (fun(Target_N67254) -> (erlang:get({Target_N67254, '$class'})):getState(Target_N67254) end)(erlang:get({This, streetAddress}))),
        Country = (fun(Target_N67300) -> (erlang:get({Target_N67300, '$class'})):getCountry(Target_N67300) end)(erlang:get({This, streetAddress})),
        erlang:put({local, ?MODULE, 'N66751', state}, string:uppercase(erlang:get({local, ?MODULE, 'N66751', state}))),
        NodeList = (fun(Target_N67379) -> (erlang:get({Target_N67379, '$class'})):getElementsByTagName(Target_N67379, erlang:get(allbinary_java:static_key('TaxData', 'NAME'))) end)(erlang:get({This, document})),
        lists:foreach(fun(Index) ->
            Node = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            TaxNodeChildren = (erlang:get({Node, '$class'})):getChildNodes(Node),
            StreetAddressNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('StreetAddressData', 'NAME')), TaxNodeChildren),
            TaxableStreetAddress = 'StreetAddress':new(StreetAddressNode),
            StringValidationUtil = 'StringValidationUtil':getInstance(),
            case (((not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, Country)) andalso (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, (erlang:get({TaxableStreetAddress, '$class'})):getCountry(TaxableStreetAddress)))) andalso ((erlang:get({Country, '$class'})):compareTo(Country, (erlang:get({TaxableStreetAddress, '$class'})):getCountry(TaxableStreetAddress)) =:= 0)) of
                true ->
                case (((erlang:get({local, ?MODULE, 'N66751', state}) =/= undefined) andalso ((erlang:get({TaxableStreetAddress, '$class'})):getState(TaxableStreetAddress) =/= undefined)) andalso ((fun(Target_N67891) -> (erlang:get({Target_N67891, '$class'})):compareTo(Target_N67891, (erlang:get({TaxableStreetAddress, '$class'})):getState(TaxableStreetAddress)) end)(erlang:get({local, ?MODULE, 'N66751', state})) =:= 0)) of
                    true ->
                    RateNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('TaxData', 'RATE')), TaxNodeChildren),
                    TaxRate = 'DomNodeHelper':getTextNodeValue(RateNode),
                    TaxRateFloat = ((erlang:get({TaxRate, '$class'})):floatValue(TaxRate) * 0.01),
                    throw({'$return', TaxRateFloat});
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1)),
        0
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isValid(This, StreetAddress, StoreFrontInterface) ->
        try
        try
            erlang:put({This, streetAddress}, StreetAddress),
            erlang:put({This, storeFrontInterface}, StoreFrontInterface),
            FileAbPath = 'AbPath':new(allbinary_java:string_concat([allbinary_java:string_concat([('URLGLOBALS':getMainPath() + erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})), (fun(Target_N68481) -> (erlang:get({Target_N68481, '$class'})):getName(Target_N68481) end)(erlang:get({This, storeFrontInterface}))]), erlang:get({This, 'STATETAXPATH'})]), erlang:get({This, 'STATETAXFILE'})),
            Data = (fun(Target_N68553) -> (erlang:get({Target_N68553, '$class'})):get(Target_N68553, FileAbPath) end)('CryptFileReader':new(erlang:get({'TransformInfoObjectConfigData':getInstance(), 'UNCRYPTED_EXTENSION'}), erlang:get({'TransformInfoObjectConfigData':getInstance(), 'ENCRYPTED_EXTENSION'}))),
            erlang:put({This, document}, 'DomDocumentHelper':create(Data)),
            case (fun(Target_N68701) -> (erlang:get({Target_N68701, '$class'})):contains(Target_N68701, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAX'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68760) -> (erlang:get({Target_N68760, '$class'})):putF(Target_N68760, allbinary_java:string_concat(["Tax Doc: ", 'XmlDocumentHelper':toString(erlang:get({This, document}))]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Country = (fun(Target_N68858) -> (erlang:get({Target_N68858, '$class'})):getCountry(Target_N68858) end)(erlang:get({This, streetAddress})),
            RootNode = (fun(Target_N68904) -> (erlang:get({Target_N68904, '$class'})):item(Target_N68904, 0) end)((fun(Target_N68911) -> (erlang:get({Target_N68911, '$class'})):getElementsByTagName(Target_N68911, erlang:get({'TransformInfoObjectConfigData':getInstance(), 'NAME'})) end)(erlang:get({This, document}))),
            NodeList = (fun(Target_N68992) -> (erlang:get({Target_N68992, '$class'})):getElementsByTagName(Target_N68992, erlang:get(allbinary_java:static_key('TaxData', 'NAME'))) end)(erlang:get({This, document})),
            lists:foreach(fun(Index) ->
                Node = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
                TaxNodeChildren = (erlang:get({Node, '$class'})):getChildNodes(Node),
                StreetAddressNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('StreetAddressData', 'NAME')), TaxNodeChildren),
                case (fun(Target_N69236) -> (erlang:get({Target_N69236, '$class'})):contains(Target_N69236, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAX'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    StringBuffer = 'StringMaker':new(),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "StreetAddress Node: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StreetAddressNode, '$class'})):getNodeName(StreetAddressNode)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Value: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StreetAddressNode, '$class'})):getNodeValue(StreetAddressNode)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Number Of Children: "),
                    (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N69517) -> (erlang:get({Target_N69517, '$class'})):getLength(Target_N69517) end)((erlang:get({StreetAddressNode, '$class'})):getChildNodes(StreetAddressNode)))),
                    (fun(Target_N69547) -> (erlang:get({Target_N69547, '$class'})):putF(Target_N69547, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                TaxableStreetAddress = 'StreetAddress':new(StreetAddressNode),
                StringValidationUtil = 'StringValidationUtil':getInstance(),
                case (((not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, Country)) andalso (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, (erlang:get({TaxableStreetAddress, '$class'})):getCountry(TaxableStreetAddress)))) andalso ((fun(Target_N69792) -> (erlang:get({Target_N69792, '$class'})):compareTo(Target_N69792, erlang:get({This, 'ALL'})) end)((erlang:get({TaxableStreetAddress, '$class'})):getCountry(TaxableStreetAddress)) =:= 0)) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end,
                case (((not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, Country)) andalso (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, (erlang:get({TaxableStreetAddress, '$class'})):getCountry(TaxableStreetAddress)))) andalso ((erlang:get({Country, '$class'})):compareTo(Country, (erlang:get({TaxableStreetAddress, '$class'})):getCountry(TaxableStreetAddress)) =:= 0)) of
                    true ->
                    State = (fun(Target_N70009) -> (erlang:get({Target_N70009, '$class'})):getState(Target_N70009) end)(erlang:get({This, streetAddress})),
                    case (State =/= undefined) of
                        true ->
                        throw({'$return', true});
                        false -> ok
                    end;
                    false -> ok
                end
            end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1)),
            throw({'$return', false})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70207) -> (erlang:get({Target_N70207, '$class'})):contains(Target_N70207, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70266) -> (erlang:get({Target_N70266, '$class'})):put(Target_N70266, "Failed to validate", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

