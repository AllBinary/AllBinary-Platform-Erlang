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
% package org.allbinary.business.user.commerce.money.payment.gateway.transaction
% import java.util.HashMap
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.tokens.Tokenizer
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('TransactionResult').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.gateway.transaction').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TransactionResultInterface
-allbinary_implements(['TransactionResultInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, keyValuePairs, undefined),
    allbinary_java:init_field(This, result, undefined),
    ok.


new(Result) when (is_list(Result) orelse Result =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Result),
    This;
new(KeyValuePairs) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, KeyValuePairs),
    This.

'$init'(This, Result) when (is_list(Result) orelse Result =:= undefined) ->
    init_fields(This),
        try
            erlang:put({This, result}, Result),
            Tokenizer = 'Tokenizer':new(erlang:get({'CommonSeps':getInstance(), 'AMPERSAND'})),
            Tokens = (erlang:get({Tokenizer, '$class'})):getTokensFromString(Tokenizer, Result, 'BasicArrayListD':new()),
            Tokenizer2 = 'Tokenizer':new(erlang:get({'CommonSeps':getInstance(), 'EQUALS'})),
            Hashtable = (erlang:get({Tokenizer2, '$class'})):getTokens(Tokenizer2, Tokens),
            (fun(Target_N66342) -> (erlang:get({Target_N66342, '$class'})):putAll(Target_N66342, Hashtable) end)(erlang:get({This, keyValuePairs}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            ExceptionMessage = "TransactionResult Constructor Failed",
            (fun(Target_N66423) -> (erlang:get({Target_N66423, '$class'})):putF(Target_N66423, ExceptionMessage, This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        end;
'$init'(This, KeyValuePairs) ->
    init_fields(This),
        erlang:put({local, ?MODULE, 'N66547', keyValuePairs}, KeyValuePairs),
        erlang:put({local, ?MODULE, 'N66547', keyValuePairs}, erlang:get({local, ?MODULE, 'N66547', keyValuePairs})),
        erlang:put({This, result}, "Needs to have the hashmap converted to string for other constructor").


toString(This) ->
        erlang:get({This, result}).

toHashMap(This) ->
        erlang:get({This, keyValuePairs}).

getAllPossibleKeys(This) ->
        PaymentTransactionKeysFactory = 'PaymentTransactionKeysFactory':getInstance(),
        VerisignResponseKeys = 'BasicArrayListD':new(),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N66838) -> (erlang:get({Target_N66838, '$class'})):toString(Target_N66838) end)(erlang:get({PaymentTransactionKeysFactory, 'RESULT'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N66885) -> (erlang:get({Target_N66885, '$class'})):toString(Target_N66885) end)(erlang:get({PaymentTransactionKeysFactory, 'PNREF'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N66932) -> (erlang:get({Target_N66932, '$class'})):toString(Target_N66932) end)(erlang:get({PaymentTransactionKeysFactory, 'RESPMSG'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N66979) -> (erlang:get({Target_N66979, '$class'})):toString(Target_N66979) end)(erlang:get({PaymentTransactionKeysFactory, 'AUTHCODE'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N67026) -> (erlang:get({Target_N67026, '$class'})):toString(Target_N67026) end)(erlang:get({PaymentTransactionKeysFactory, 'AVSADDR'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N67073) -> (erlang:get({Target_N67073, '$class'})):toString(Target_N67073) end)(erlang:get({PaymentTransactionKeysFactory, 'AVSZIP'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N67120) -> (erlang:get({Target_N67120, '$class'})):toString(Target_N67120) end)(erlang:get({PaymentTransactionKeysFactory, 'ORIGRESULT'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N67167) -> (erlang:get({Target_N67167, '$class'})):toString(Target_N67167) end)(erlang:get({PaymentTransactionKeysFactory, 'STATUS'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N67214) -> (erlang:get({Target_N67214, '$class'})):toString(Target_N67214) end)(erlang:get({PaymentTransactionKeysFactory, 'FRAUDCODE'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N67261) -> (erlang:get({Target_N67261, '$class'})):toString(Target_N67261) end)(erlang:get({PaymentTransactionKeysFactory, 'FRAUDMSG'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N67308) -> (erlang:get({Target_N67308, '$class'})):toString(Target_N67308) end)(erlang:get({PaymentTransactionKeysFactory, 'ERRCODE'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N67355) -> (erlang:get({Target_N67355, '$class'})):toString(Target_N67355) end)(erlang:get({PaymentTransactionKeysFactory, 'SCORE'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N67402) -> (erlang:get({Target_N67402, '$class'})):toString(Target_N67402) end)(erlang:get({PaymentTransactionKeysFactory, 'REASON1'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N67449) -> (erlang:get({Target_N67449, '$class'})):toString(Target_N67449) end)(erlang:get({PaymentTransactionKeysFactory, 'REASON2'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N67496) -> (erlang:get({Target_N67496, '$class'})):toString(Target_N67496) end)(erlang:get({PaymentTransactionKeysFactory, 'REASON3'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N67543) -> (erlang:get({Target_N67543, '$class'})):toString(Target_N67543) end)(erlang:get({PaymentTransactionKeysFactory, 'EXCEPTION1'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N67590) -> (erlang:get({Target_N67590, '$class'})):toString(Target_N67590) end)(erlang:get({PaymentTransactionKeysFactory, 'EXCEPTION2'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N67637) -> (erlang:get({Target_N67637, '$class'})):toString(Target_N67637) end)(erlang:get({PaymentTransactionKeysFactory, 'EXCEPTION3'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N67684) -> (erlang:get({Target_N67684, '$class'})):toString(Target_N67684) end)(erlang:get({PaymentTransactionKeysFactory, 'EXCEPTION4'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N67731) -> (erlang:get({Target_N67731, '$class'})):toString(Target_N67731) end)(erlang:get({PaymentTransactionKeysFactory, 'EXCEPTION5'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N67778) -> (erlang:get({Target_N67778, '$class'})):toString(Target_N67778) end)(erlang:get({PaymentTransactionKeysFactory, 'EXCEPTION6'}))),
        (erlang:get({VerisignResponseKeys, '$class'})):add(VerisignResponseKeys, (fun(Target_N67825) -> (erlang:get({Target_N67825, '$class'})):toString(Target_N67825) end)(erlang:get({PaymentTransactionKeysFactory, 'EXCEPTION7'}))),
        VerisignResponseKeys.

getValues(This) ->
        KeyVector = (erlang:get({This, '$class'})):getAllPossibleKeys(This),
        ValueVector = 'BasicArrayListD':new(),
        Size = (erlang:get({KeyVector, '$class'})):size(KeyVector),
        lists:foreach(fun(I) ->
            Key = (erlang:get({KeyVector, '$class'})):get(KeyVector, I),
            case (fun(Target_N68087) -> (erlang:get({Target_N68087, '$class'})):containsKey(Target_N68087, Key) end)(erlang:get({This, keyValuePairs})) of
                true ->
                (erlang:get({ValueVector, '$class'})):add(ValueVector, (fun(Target_N68238) -> (erlang:get({Target_N68238, '$class'})):get(Target_N68238, Key) end)(erlang:get({This, keyValuePairs})));
                false ->
                StringUtil = 'StringUtil':getInstance(),
                (erlang:get({ValueVector, '$class'})):add(ValueVector, erlang:get({StringUtil, 'EMPTY_STRING'}))
            end
        end, lists:seq(0, Size - 1)),
        ValueVector.

getPnRef(This) ->
        (fun(Target_N68388) -> (erlang:get({Target_N68388, '$class'})):get(Target_N68388, (fun(Target_N68408) -> (erlang:get({Target_N68408, '$class'})):toString(Target_N68408) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'PNREF'}))) end)(erlang:get({This, keyValuePairs})).

getRespMsg(This) ->
        (fun(Target_N68488) -> (erlang:get({Target_N68488, '$class'})):get(Target_N68488, (fun(Target_N68508) -> (erlang:get({Target_N68508, '$class'})):toString(Target_N68508) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'RESPMSG'}))) end)(erlang:get({This, keyValuePairs})).

getResult(This) ->
        (fun(Target_N68588) -> (erlang:get({Target_N68588, '$class'})):get(Target_N68588, (fun(Target_N68608) -> (erlang:get({Target_N68608, '$class'})):toString(Target_N68608) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'RESULT'}))) end)(erlang:get({This, keyValuePairs})).

getScore(This) ->
        (fun(Target_N68688) -> (erlang:get({Target_N68688, '$class'})):get(Target_N68688, (fun(Target_N68708) -> (erlang:get({Target_N68708, '$class'})):toString(Target_N68708) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'SCORE'}))) end)(erlang:get({This, keyValuePairs})).

getStatus(This) ->
        (fun(Target_N68788) -> (erlang:get({Target_N68788, '$class'})):get(Target_N68788, (fun(Target_N68808) -> (erlang:get({Target_N68808, '$class'})):toString(Target_N68808) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'STATUS'}))) end)(erlang:get({This, keyValuePairs})).

getFraudCode(This) ->
        (fun(Target_N68888) -> (erlang:get({Target_N68888, '$class'})):get(Target_N68888, (fun(Target_N68908) -> (erlang:get({Target_N68908, '$class'})):toString(Target_N68908) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'FRAUDCODE'}))) end)(erlang:get({This, keyValuePairs})).

getFraudMsg(This) ->
        (fun(Target_N68988) -> (erlang:get({Target_N68988, '$class'})):get(Target_N68988, (fun(Target_N69008) -> (erlang:get({Target_N69008, '$class'})):toString(Target_N69008) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'FRAUDMSG'}))) end)(erlang:get({This, keyValuePairs})).

getOrigResult(This) ->
        (fun(Target_N69088) -> (erlang:get({Target_N69088, '$class'})):get(Target_N69088, (fun(Target_N69108) -> (erlang:get({Target_N69108, '$class'})):toString(Target_N69108) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'ORIGRESULT'}))) end)(erlang:get({This, keyValuePairs})).

getAvsAddr(This) ->
        (fun(Target_N69188) -> (erlang:get({Target_N69188, '$class'})):get(Target_N69188, (fun(Target_N69208) -> (erlang:get({Target_N69208, '$class'})):toString(Target_N69208) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'AVSADDR'}))) end)(erlang:get({This, keyValuePairs})).

getAvsZip(This) ->
        (fun(Target_N69288) -> (erlang:get({Target_N69288, '$class'})):get(Target_N69288, (fun(Target_N69308) -> (erlang:get({Target_N69308, '$class'})):toString(Target_N69308) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'AVSZIP'}))) end)(erlang:get({This, keyValuePairs})).

getErrCode(This) ->
        (fun(Target_N69388) -> (erlang:get({Target_N69388, '$class'})):get(Target_N69388, (fun(Target_N69408) -> (erlang:get({Target_N69408, '$class'})):toString(Target_N69408) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'ERRCODE'}))) end)(erlang:get({This, keyValuePairs})).

getException1(This) ->
        (fun(Target_N69488) -> (erlang:get({Target_N69488, '$class'})):get(Target_N69488, (fun(Target_N69508) -> (erlang:get({Target_N69508, '$class'})):toString(Target_N69508) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'EXCEPTION1'}))) end)(erlang:get({This, keyValuePairs})).

getException2(This) ->
        (fun(Target_N69588) -> (erlang:get({Target_N69588, '$class'})):get(Target_N69588, (fun(Target_N69608) -> (erlang:get({Target_N69608, '$class'})):toString(Target_N69608) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'EXCEPTION2'}))) end)(erlang:get({This, keyValuePairs})).

getException3(This) ->
        (fun(Target_N69688) -> (erlang:get({Target_N69688, '$class'})):get(Target_N69688, (fun(Target_N69708) -> (erlang:get({Target_N69708, '$class'})):toString(Target_N69708) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'EXCEPTION3'}))) end)(erlang:get({This, keyValuePairs})).

getException4(This) ->
        (fun(Target_N69788) -> (erlang:get({Target_N69788, '$class'})):get(Target_N69788, (fun(Target_N69808) -> (erlang:get({Target_N69808, '$class'})):toString(Target_N69808) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'EXCEPTION4'}))) end)(erlang:get({This, keyValuePairs})).

getException5(This) ->
        (fun(Target_N69888) -> (erlang:get({Target_N69888, '$class'})):get(Target_N69888, (fun(Target_N69908) -> (erlang:get({Target_N69908, '$class'})):toString(Target_N69908) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'EXCEPTION5'}))) end)(erlang:get({This, keyValuePairs})).

getException6(This) ->
        (fun(Target_N69988) -> (erlang:get({Target_N69988, '$class'})):get(Target_N69988, (fun(Target_N70008) -> (erlang:get({Target_N70008, '$class'})):toString(Target_N70008) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'EXCEPTION6'}))) end)(erlang:get({This, keyValuePairs})).

getException7(This) ->
        (fun(Target_N70088) -> (erlang:get({Target_N70088, '$class'})):get(Target_N70088, (fun(Target_N70108) -> (erlang:get({Target_N70108, '$class'})):toString(Target_N70108) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'EXCEPTION7'}))) end)(erlang:get({This, keyValuePairs})).

getReason1(This) ->
        (fun(Target_N70188) -> (erlang:get({Target_N70188, '$class'})):get(Target_N70188, (fun(Target_N70208) -> (erlang:get({Target_N70208, '$class'})):toString(Target_N70208) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'REASON1'}))) end)(erlang:get({This, keyValuePairs})).

getReason2(This) ->
        (fun(Target_N70288) -> (erlang:get({Target_N70288, '$class'})):get(Target_N70288, (fun(Target_N70308) -> (erlang:get({Target_N70308, '$class'})):toString(Target_N70308) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'REASON2'}))) end)(erlang:get({This, keyValuePairs})).

getReason3(This) ->
        (fun(Target_N70388) -> (erlang:get({Target_N70388, '$class'})):get(Target_N70388, (fun(Target_N70408) -> (erlang:get({Target_N70408, '$class'})):toString(Target_N70408) end)(erlang:get({'PaymentTransactionKeysFactory':getInstance(), 'REASON3'}))) end)(erlang:get({This, keyValuePairs})).

