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
% package org.allbinary.business.user.commerce.money.payment
% import java.util.HashMap
% import javax.servlet.ServletRequest
% import org.allbinary.business.entry.EntryData
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.control.crypt.SuperCrypt
% import org.allbinary.logic.string.StringUtil
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.business.user.commerce.money.payment.types.CreditCardType

-module('Payment').
-allbinary_package('org.allbinary.business.user.commerce.money.payment').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PaymentInterface
% implements DomNodeInterface
-allbinary_implements(['PaymentInterface', 'DomNodeInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, expiration, undefined),
    allbinary_java:init_field(This, encryption, undefined),
    allbinary_java:init_field(This, number, undefined),
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, type, undefined),
    allbinary_java:init_field(This, tenderType, undefined),
    allbinary_java:init_field(This, transactionType, undefined),
    allbinary_java:init_field(This, aba, undefined),
    allbinary_java:init_field(This, account, undefined),
    allbinary_java:init_field(This, accountType, undefined),
    allbinary_java:init_field(This, authorizationCode, undefined),
    allbinary_java:init_field(This, checkNumber, undefined),
    allbinary_java:init_field(This, checkType, undefined),
    allbinary_java:init_field(This, driversLicense, undefined),
    allbinary_java:init_field(This, magneticInkCheckReader, undefined),
    erlang:put({This, isDefault}, false),
    ok.


new(Payment) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Payment),
    This.

'$init'(This, Payment) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Payment, 'ServletRequest')), '$ctor_N67872'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66457} -> apply(?MODULE, AllBinaryCtor_N66457, [This, Payment]);
        false ->
    init_fields(This),
        erlang:put({This, name}, (erlang:get({Payment, '$class'})):get(Payment, erlang:get(allbinary_java:static_key('PaymentData', 'NAME')))),
        erlang:put({This, type}, (erlang:get({Payment, '$class'})):get(Payment, erlang:get(allbinary_java:static_key('PaymentData', 'TYPE')))),
        erlang:put({This, expiration}, (erlang:get({Payment, '$class'})):get(Payment, erlang:get(allbinary_java:static_key('PaymentData', 'EXPIRATION')))),
        erlang:put({This, encryption}, (erlang:get({Payment, '$class'})):get(Payment, erlang:get({'EntryData':getInstance(), 'ENCRYPTION'}))),
        erlang:put({This, number}, (fun(Target_N66762) -> (erlang:get({Target_N66762, '$class'})):decrypt(Target_N66762, (erlang:get({Payment, '$class'})):get(Payment, erlang:get(allbinary_java:static_key('PaymentData', 'NUMBER')))) end)('SuperCrypt':new((fun(Target_N66782) -> (erlang:get({Target_N66782, '$class'})):intValue(Target_N66782) end)(erlang:get({This, encryption}))))),
        erlang:put({This, id}, (erlang:get({Payment, '$class'})):get(Payment, erlang:get(allbinary_java:static_key('PaymentData', 'ID')))),
        Def = (erlang:get({Payment, '$class'})):get(Payment, erlang:get({'EntryData':getInstance(), 'DEFAULT'})),
        case ((Def =/= undefined) andalso ((erlang:get({Def, '$class'})):compareTo(Def, erlang:get({'EntryData':getInstance(), 'DEFAULT'})) =:= 0)) of
            true ->
            erlang:put({This, isDefault}, true);
            false ->
            erlang:put({This, isDefault}, false)
        end,
        erlang:put({This, tenderType}, (erlang:get({Payment, '$class'})):get(Payment, erlang:get(allbinary_java:static_key('PaymentData', 'TENDERTYPE')))),
        erlang:put({This, transactionType}, (erlang:get({Payment, '$class'})):get(Payment, erlang:get(allbinary_java:static_key('PaymentData', 'TRANSACTIONTYPE')))),
        erlang:put({This, aba}, (erlang:get({Payment, '$class'})):get(Payment, erlang:get(allbinary_java:static_key('PaymentData', 'ABA')))),
        erlang:put({This, account}, (erlang:get({Payment, '$class'})):get(Payment, erlang:get(allbinary_java:static_key('PaymentData', 'ACCOUNT')))),
        erlang:put({This, accountType}, (erlang:get({Payment, '$class'})):get(Payment, erlang:get(allbinary_java:static_key('PaymentData', 'ACCOUNTTYPE')))),
        erlang:put({This, authorizationCode}, (erlang:get({Payment, '$class'})):get(Payment, erlang:get(allbinary_java:static_key('PaymentData', 'AUTHORIZATIONCODE')))),
        erlang:put({This, checkNumber}, (erlang:get({Payment, '$class'})):get(Payment, erlang:get(allbinary_java:static_key('PaymentData', 'CHECKNUMBER')))),
        erlang:put({This, checkType}, (erlang:get({Payment, '$class'})):get(Payment, erlang:get(allbinary_java:static_key('PaymentData', 'CHECKTYPE')))),
        erlang:put({This, driversLicense}, (erlang:get({Payment, '$class'})):get(Payment, erlang:get(allbinary_java:static_key('PaymentData', 'DRIVERSLICENSE')))),
        erlang:put({This, magneticInkCheckReader}, (erlang:get({Payment, '$class'})):get(Payment, erlang:get(allbinary_java:static_key('PaymentData', 'MAGNETICINKCHECKREADER'))))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N67872'(This, Request) ->
    init_fields(This),
        erlang:put({This, name}, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('PaymentData', 'NAME')))),
        erlang:put({This, type}, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('PaymentData', 'TYPE')))),
        erlang:put({This, expiration}, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('PaymentData', 'EXPIRATION')))),
        erlang:put({This, number}, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('PaymentData', 'NUMBER')))),
        erlang:put({This, tenderType}, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('PaymentData', 'TENDERTYPE')))),
        erlang:put({This, transactionType}, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('PaymentData', 'TRANSACTIONTYPE')))),
        erlang:put({This, aba}, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('PaymentData', 'ABA')))),
        erlang:put({This, account}, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('PaymentData', 'ACCOUNT')))),
        erlang:put({This, accountType}, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('PaymentData', 'ACCOUNTTYPE')))),
        erlang:put({This, authorizationCode}, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('PaymentData', 'AUTHORIZATIONCODE')))),
        erlang:put({This, checkNumber}, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('PaymentData', 'CHECKNUMBER')))),
        erlang:put({This, checkType}, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('PaymentData', 'CHECKTYPE')))),
        erlang:put({This, driversLicense}, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('PaymentData', 'DRIVERSLICENSE')))),
        erlang:put({This, magneticInkCheckReader}, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('PaymentData', 'MAGNETICINKCHECKREADER')))).


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

isValid(This) ->
        try
        StringUtil = 'StringUtil':getInstance(),
        AFalse = false,
        case ((erlang:get({This, name}) =:= undefined) orelse ((fun(Target_N68833) -> (erlang:get({Target_N68833, '$class'})):compareTo(Target_N68833, erlang:get({StringUtil, 'EMPTY_STRING'})) end)(erlang:get({This, name})) =:= 0)) of
            true ->
            throw({'$return', AFalse});
            false -> ok
        end,
        case ((erlang:get({This, type}) =:= undefined) orelse ((fun(Target_N68927) -> (erlang:get({Target_N68927, '$class'})):compareTo(Target_N68927, erlang:get({StringUtil, 'EMPTY_STRING'})) end)(erlang:get({This, type})) =:= 0)) of
            true ->
            throw({'$return', AFalse});
            false -> ok
        end,
        case ((erlang:get({This, expiration}) =:= undefined) orelse ((fun(Target_N69021) -> (erlang:get({Target_N69021, '$class'})):compareTo(Target_N69021, erlang:get({StringUtil, 'EMPTY_STRING'})) end)(erlang:get({This, expiration})) =:= 0)) of
            true ->
            throw({'$return', AFalse});
            false -> ok
        end,
        case ((erlang:get({This, number}) =:= undefined) orelse ((fun(Target_N69115) -> (erlang:get({Target_N69115, '$class'})):compareTo(Target_N69115, erlang:get({StringUtil, 'EMPTY_STRING'})) end)(erlang:get({This, number})) =:= 0)) of
            true ->
            throw({'$return', AFalse});
            false -> ok
        end,
        case (string:length(erlang:get({This, number})) > erlang:get(allbinary_java:static_key('CreditCardType', 'MAXLEN'))) of
            true ->
            throw({'$return', AFalse});
            false -> ok
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setTenderType(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, tenderType}, Value).

setTransactionType(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, transactionType}, Value).

setAuthorizationCode(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, authorizationCode}, Value).

setCheckType(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, checkType}, Value).

setCheckNumber(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, checkNumber}, Value).

setDriversLicense(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, driversLicense}, Value).

setMagneticInkCheckReader(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, magneticInkCheckReader}, Value).

setAba(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, aba}, Value).

setAccountType(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, accountType}, Value).

setName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, name}, Value).

setType(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, type}, Value).

setExpiration(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, expiration}, Value).

setNumber(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, number}, Value).

getId(This) ->
        erlang:get({This, id}).

getName(This) ->
        erlang:get({This, name}).

getType(This) ->
        erlang:get({This, type}).

getExpiration(This) ->
        erlang:get({This, expiration}).

getEncryption(This) ->
        erlang:get({This, encryption}).

getNumber(This) ->
        erlang:get({This, number}).

getTenderType(This) ->
        erlang:get({This, tenderType}).

getTransactionType(This) ->
        erlang:get({This, transactionType}).

getAba(This) ->
        erlang:get({This, aba}).

getAccount(This) ->
        erlang:get({This, account}).

getAccountType(This) ->
        erlang:get({This, accountType}).

getAuthorizationCode(This) ->
        erlang:get({This, authorizationCode}).

getCheckNumber(This) ->
        erlang:get({This, checkNumber}).

getCheckType(This) ->
        erlang:get({This, checkType}).

getDriversLicense(This) ->
        erlang:get({This, driversLicense}).

getMagneticInkCheckReader(This) ->
        erlang:get({This, magneticInkCheckReader}).

getLastFour(This) ->
        try
        case ((string:length(erlang:get({This, number})) > erlang:get(allbinary_java:static_key('PaymentData', 'MIN'))) andalso (string:length(erlang:get({This, number})) =< erlang:get(allbinary_java:static_key('PaymentData', 'MAX')))) of
            true ->
            throw({'$return', string:slice(erlang:get({This, number}), (string:length(erlang:get({This, number})) - 4))});
            false ->
            throw({'$return', "Invalid #"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isDefault(This) ->
        erlang:get({This, isDefault}).

toHashMap(This) ->
        HashMap = (fun(Target_N71216) -> (erlang:get({Target_N71216, '$class'})):createHashMap(Target_N71216) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('PaymentData', 'NAME')), erlang:get({This, name})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('PaymentData', 'TYPE')), erlang:get({This, type})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('PaymentData', 'EXPIRATION')), erlang:get({This, expiration})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('PaymentData', 'NUMBER')), (erlang:get({This, '$class'})):getLastFour(This)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('PaymentData', 'TENDERTYPE')), erlang:get({This, tenderType})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('PaymentData', 'TRANSACTIONTYPE')), erlang:get({This, transactionType})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('PaymentData', 'ABA')), erlang:get({This, aba})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('PaymentData', 'ACCOUNT')), erlang:get({This, account})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('PaymentData', 'ACCOUNTTYPE')), erlang:get({This, accountType})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('PaymentData', 'AUTHORIZATIONCODE')), erlang:get({This, authorizationCode})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('PaymentData', 'CHECKNUMBER')), erlang:get({This, checkNumber})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('PaymentData', 'DRIVERSLICENSE')), erlang:get({This, driversLicense})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('PaymentData', 'MAGNETICINKCHECKREADER')), erlang:get({This, magneticInkCheckReader})),
        case erlang:get({This, isDefault}) of
            true ->
            (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'EntryData':getInstance(), 'DEFAULT'}), erlang:get({'EntryData':getInstance(), 'DEFAULT'}));
            false ->
            (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'EntryData':getInstance(), 'DEFAULT'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))
        end,
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        HashMap = (erlang:get({This, '$class'})):toHashMap(This),
        Node = 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('PaymentData', 'PAYMENT')), HashMap),
        Node.

toXmlDoc(This) ->
        undefined.

view(This) ->
        undefined.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

validationInfo(This) ->
        undefined.

