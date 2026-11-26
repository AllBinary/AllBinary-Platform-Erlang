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
% package org.allbinary.business.user.commerce.money.payment.types
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewaysData
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.crypt.file.CryptFileReader
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PaymentTypeUtil').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.types').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PaymentTypeUtil':new()),
        ok,
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, 'PAYMENTGATEWAYFILEPATHSTRING', undefined),
    erlang:put({This, 'SHIPPINGMETHODSFILENAME'}, "paymentGatewayTypes.xml"),
    erlang:put({This, defaultName}, undefined),
    erlang:put({This, paymentTypeVector}, 'BasicArrayListD':new()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('PaymentTypeUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        StringBuffer = 'StringMaker':new(),
        Sep = erlang:get({'AbPathData':getInstance(), 'SEPARATOR'}),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Sep),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "generic"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Sep),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "user"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Sep),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "commerce"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Sep),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "money"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Sep),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "payment"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Sep),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "gateway"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Sep),
        erlang:put({This, 'PAYMENTGATEWAYFILEPATHSTRING'}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)).

add(This, PaymentType) ->
        (fun(Target_N67277) -> (erlang:get({Target_N67277, '$class'})):add(Target_N67277, PaymentType) end)(erlang:get({This, paymentTypeVector})).

% throws Exception
get(This, PaymentTypeString) when (is_list(PaymentTypeString) orelse PaymentTypeString =:= undefined) ->
        try
        Size = (fun(Target_N67364) -> (erlang:get({Target_N67364, '$class'})):size(Target_N67364) end)(erlang:get({This, paymentTypeVector})),
        lists:foreach(fun(I) ->
            PaymentType = (fun(Target_N67417) -> (erlang:get({Target_N67417, '$class'})):get(Target_N67417, I) end)(erlang:get({This, paymentTypeVector})),
            case ((fun(Target_N67479) -> (erlang:get({Target_N67479, '$class'})):compareTo(Target_N67479, PaymentTypeString) end)((fun(Target_N67486) -> (erlang:get({Target_N67486, '$class'})):getName(Target_N67486) end)((erlang:get({PaymentType, '$class'})):getBasicPaymentType(PaymentType))) =:= 0) of
                true ->
                throw({'$return', PaymentType});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        erlang:error({'Exception', allbinary_java:string_concat(["Unknown PaymentType: ", PaymentTypeString])})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
initDefault(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        case (fun(Target_N67713) -> (erlang:get({Target_N67713, '$class'})):contains(Target_N67713, erlang:get({'LogConfigTypeFactory':getInstance(), 'PAYMENT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67772) -> (erlang:get({Target_N67772, '$class'})):putF(Target_N67772, allbinary_java:string_concat(["initDefault Payment: ", erlang:get({This, defaultName})]), This, "initDefault") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        case (fun(Target_N67828) -> (erlang:get({Target_N67828, '$class'})):isEmpty(Target_N67828, erlang:get({This, defaultName})) end)('StringValidationUtil':getInstance()) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getMainPath()),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, StoreName),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'PAYMENTGATEWAYFILEPATHSTRING'})),
            AbPath = 'AbPath':new((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), erlang:get({This, 'SHIPPINGMETHODSFILENAME'})),
            Data = (fun(Target_N68200) -> (erlang:get({Target_N68200, '$class'})):get(Target_N68200, AbPath) end)('CryptFileReader':new(erlang:get({'TransformInfoObjectConfigData':getInstance(), 'UNCRYPTED_EXTENSION'}), erlang:get({'TransformInfoObjectConfigData':getInstance(), 'ENCRYPTED_EXTENSION'}))),
            Document = 'DomDocumentHelper':create(Data),
            NodeList = (erlang:get({Document, '$class'})):getElementsByTagName(Document, erlang:get(allbinary_java:static_key('PaymentGatewaysData', 'NAME'))),
            lists:foreach(fun(Index) ->
                Node = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
                DefaultPaymentGatewayNode = 'DomSearchHelper':getNode(erlang:get({'EntryData':getInstance(), 'DEFAULT'}), (erlang:get({Node, '$class'})):getChildNodes(Node)),
                DefaultPaymentGatewayNodeValue = 'DomNodeHelper':getTextNodeValue(DefaultPaymentGatewayNode),
                case (fun(Target_N68627) -> (erlang:get({Target_N68627, '$class'})):contains(Target_N68627, erlang:get({'LogConfigTypeFactory':getInstance(), 'PAYMENT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N68686) -> (erlang:get({Target_N68686, '$class'})):putF(Target_N68686, allbinary_java:string_concat(["DefaultPaymentGatewayNodeValue: ", DefaultPaymentGatewayNodeValue]), This, "initDefault") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                case (not (fun(Target_N68743) -> (erlang:get({Target_N68743, '$class'})):isEmpty(Target_N68743, DefaultPaymentGatewayNodeValue) end)('StringValidationUtil':getInstance())) of
                    true ->
                    erlang:put({This, defaultName}, DefaultPaymentGatewayNodeValue);
                    false -> ok
                end
            end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1));
            false -> ok
        end.

% throws Exception
getDefault(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        try
        case (fun(Target_N68951) -> (erlang:get({Target_N68951, '$class'})):contains(Target_N68951, erlang:get({'LogConfigTypeFactory':getInstance(), 'PAYMENT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N69010) -> (erlang:get({Target_N69010, '$class'})):putF(Target_N69010, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "getDefault") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):initDefault(This, StoreName),
        case (not (fun(Target_N69095) -> (erlang:get({Target_N69095, '$class'})):isEmpty(Target_N69095, erlang:get({This, defaultName})) end)('StringValidationUtil':getInstance())) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):get(This, erlang:get({This, defaultName}))});
            false -> ok
        end,
        erlang:error({'Exception', allbinary_java:string_concat(["No Default: ", erlang:get({This, defaultName})])})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isContain(This, PaymentType) ->
        (fun(Target_N69274) -> (erlang:get({Target_N69274, '$class'})):contains(Target_N69274, PaymentType) end)(erlang:get({This, paymentTypeVector})).

difference(This, A_PaymentTypeVector) ->
        Diff = 'BasicArrayListD':new(),
        Size = (fun(Target_N69401) -> (erlang:get({Target_N69401, '$class'})):size(Target_N69401) end)(erlang:get({This, paymentTypeVector})),
        lists:foreach(fun(I) ->
            PaymentType = (fun(Target_N69454) -> (erlang:get({Target_N69454, '$class'})):get(Target_N69454, I) end)(erlang:get({This, paymentTypeVector})),
            case (not (erlang:get({A_PaymentTypeVector, '$class'})):contains(A_PaymentTypeVector, PaymentType)) of
                true ->
                (erlang:get({Diff, '$class'})):add(Diff, PaymentType);
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        Diff.

