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
    put({This, isDefault}, false),
    ok.


new(Payment) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Payment),
    This.

'$init'(This, Payment) ->
    init_fields(This),
        put({This, name}, (get({Payment, '$class'})):get(Payment, get(allbinary_java:static_key('PaymentData', 'NAME')))),
        put({This, type}, (get({Payment, '$class'})):get(Payment, get(allbinary_java:static_key('PaymentData', 'TYPE')))),
        put({This, expiration}, (get({Payment, '$class'})):get(Payment, get(allbinary_java:static_key('PaymentData', 'EXPIRATION')))),
        put({This, encryption}, (get({Payment, '$class'})):get(Payment, get({'EntryData':getInstance(), 'ENCRYPTION'}))),
        put({This, number}, (fun(Target_N66762) -> (get({Target_N66762, '$class'})):decrypt(Target_N66762, (get({Payment, '$class'})):get(Payment, get(allbinary_java:static_key('PaymentData', 'NUMBER')))) end)('SuperCrypt':new((get({get({This, encryption}), '$class'})):intValue(get({This, encryption}))))),
        put({This, id}, (get({Payment, '$class'})):get(Payment, get(allbinary_java:static_key('PaymentData', 'ID')))),
        Def = (get({Payment, '$class'})):get(Payment, get({'EntryData':getInstance(), 'DEFAULT'})),
        case ((Def =/= undefined) andalso ((get({Def, '$class'})):compareTo(Def, get({'EntryData':getInstance(), 'DEFAULT'})) =:= 0)) of
            true ->
            put({This, isDefault}, true);
            false ->
            put({This, isDefault}, false)
        end,
        put({This, tenderType}, (get({Payment, '$class'})):get(Payment, get(allbinary_java:static_key('PaymentData', 'TENDERTYPE')))),
        put({This, transactionType}, (get({Payment, '$class'})):get(Payment, get(allbinary_java:static_key('PaymentData', 'TRANSACTIONTYPE')))),
        put({This, aba}, (get({Payment, '$class'})):get(Payment, get(allbinary_java:static_key('PaymentData', 'ABA')))),
        put({This, account}, (get({Payment, '$class'})):get(Payment, get(allbinary_java:static_key('PaymentData', 'ACCOUNT')))),
        put({This, accountType}, (get({Payment, '$class'})):get(Payment, get(allbinary_java:static_key('PaymentData', 'ACCOUNTTYPE')))),
        put({This, authorizationCode}, (get({Payment, '$class'})):get(Payment, get(allbinary_java:static_key('PaymentData', 'AUTHORIZATIONCODE')))),
        put({This, checkNumber}, (get({Payment, '$class'})):get(Payment, get(allbinary_java:static_key('PaymentData', 'CHECKNUMBER')))),
        put({This, checkType}, (get({Payment, '$class'})):get(Payment, get(allbinary_java:static_key('PaymentData', 'CHECKTYPE')))),
        put({This, driversLicense}, (get({Payment, '$class'})):get(Payment, get(allbinary_java:static_key('PaymentData', 'DRIVERSLICENSE')))),
        put({This, magneticInkCheckReader}, (get({Payment, '$class'})):get(Payment, get(allbinary_java:static_key('PaymentData', 'MAGNETICINKCHECKREADER'))))
% unreachable Java constructor overload with the same guards as an earlier clause
.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

isValid(This) ->
        try
        StringUtil = 'StringUtil':getInstance(),
        AFalse = false,
        case ((get({This, name}) =:= undefined) orelse ((get({get({This, name}), '$class'})):compareTo(get({This, name}), get({StringUtil, 'EMPTY_STRING'})) =:= 0)) of
            true ->
            throw({'$return', AFalse});
            false -> ok
        end,
        case ((get({This, type}) =:= undefined) orelse ((get({get({This, type}), '$class'})):compareTo(get({This, type}), get({StringUtil, 'EMPTY_STRING'})) =:= 0)) of
            true ->
            throw({'$return', AFalse});
            false -> ok
        end,
        case ((get({This, expiration}) =:= undefined) orelse ((get({get({This, expiration}), '$class'})):compareTo(get({This, expiration}), get({StringUtil, 'EMPTY_STRING'})) =:= 0)) of
            true ->
            throw({'$return', AFalse});
            false -> ok
        end,
        case ((get({This, number}) =:= undefined) orelse ((get({get({This, number}), '$class'})):compareTo(get({This, number}), get({StringUtil, 'EMPTY_STRING'})) =:= 0)) of
            true ->
            throw({'$return', AFalse});
            false -> ok
        end,
        case (string:length(get({This, number})) > get(allbinary_java:static_key('CreditCardType', 'MAXLEN'))) of
            true ->
            throw({'$return', AFalse});
            false -> ok
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setTenderType(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, tenderType}, Value).

setTransactionType(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, transactionType}, Value).

setAuthorizationCode(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, authorizationCode}, Value).

setCheckType(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, checkType}, Value).

setCheckNumber(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, checkNumber}, Value).

setDriversLicense(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, driversLicense}, Value).

setMagneticInkCheckReader(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, magneticInkCheckReader}, Value).

setAba(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, aba}, Value).

setAccountType(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, accountType}, Value).

setName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, name}, Value).

setType(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, type}, Value).

setExpiration(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, expiration}, Value).

setNumber(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, number}, Value).

getId(This) ->
        get({This, id}).

getName(This) ->
        get({This, name}).

getType(This) ->
        get({This, type}).

getExpiration(This) ->
        get({This, expiration}).

getEncryption(This) ->
        get({This, encryption}).

getNumber(This) ->
        get({This, number}).

getTenderType(This) ->
        get({This, tenderType}).

getTransactionType(This) ->
        get({This, transactionType}).

getAba(This) ->
        get({This, aba}).

getAccount(This) ->
        get({This, account}).

getAccountType(This) ->
        get({This, accountType}).

getAuthorizationCode(This) ->
        get({This, authorizationCode}).

getCheckNumber(This) ->
        get({This, checkNumber}).

getCheckType(This) ->
        get({This, checkType}).

getDriversLicense(This) ->
        get({This, driversLicense}).

getMagneticInkCheckReader(This) ->
        get({This, magneticInkCheckReader}).

getLastFour(This) ->
        try
        case ((string:length(get({This, number})) > get(allbinary_java:static_key('PaymentData', 'MIN'))) andalso (string:length(get({This, number})) =< get(allbinary_java:static_key('PaymentData', 'MAX')))) of
            true ->
            throw({'$return', string:slice(get({This, number}), (string:length(get({This, number})) - 4))});
            false ->
            throw({'$return', "Invalid #"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isDefault(This) ->
        get({This, isDefault}).

toHashMap(This) ->
        HashMap = (fun(Target_N71216) -> (get({Target_N71216, '$class'})):createHashMap(Target_N71216) end)('StdUtil':getInstance()),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('PaymentData', 'NAME')), get({This, name})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('PaymentData', 'TYPE')), get({This, type})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('PaymentData', 'EXPIRATION')), get({This, expiration})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('PaymentData', 'NUMBER')), (get({This, '$class'})):getLastFour(This)),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('PaymentData', 'TENDERTYPE')), get({This, tenderType})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('PaymentData', 'TRANSACTIONTYPE')), get({This, transactionType})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('PaymentData', 'ABA')), get({This, aba})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('PaymentData', 'ACCOUNT')), get({This, account})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('PaymentData', 'ACCOUNTTYPE')), get({This, accountType})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('PaymentData', 'AUTHORIZATIONCODE')), get({This, authorizationCode})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('PaymentData', 'CHECKNUMBER')), get({This, checkNumber})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('PaymentData', 'DRIVERSLICENSE')), get({This, driversLicense})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('PaymentData', 'MAGNETICINKCHECKREADER')), get({This, magneticInkCheckReader})),
        case get({This, isDefault}) of
            true ->
            (get({HashMap, '$class'})):put(HashMap, get({'EntryData':getInstance(), 'DEFAULT'}), get({'EntryData':getInstance(), 'DEFAULT'}));
            false ->
            (get({HashMap, '$class'})):put(HashMap, get({'EntryData':getInstance(), 'DEFAULT'}), get({'StringUtil':getInstance(), 'EMPTY_STRING'}))
        end,
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        HashMap = (get({This, '$class'})):toHashMap(This),
        Node = 'ModDomHelper':createNameValueNodes(Document, get(allbinary_java:static_key('PaymentData', 'PAYMENT')), HashMap),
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

