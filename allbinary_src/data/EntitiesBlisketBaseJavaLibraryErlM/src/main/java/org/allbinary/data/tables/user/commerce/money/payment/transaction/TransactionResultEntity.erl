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
% package org.allbinary.data.tables.user.commerce.money.payment.transaction
% import java.util.Calendar
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.UserDbInitInfo
% import org.allbinary.business.user.UserData
% import org.allbinary.business.user.commerce.inventory.order.OrderData
% import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory
% import org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResult
% import org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransactionResultEntity').
-allbinary_package('org.allbinary.data.tables.user.commerce.money.payment.transaction').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TransactionResultEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['TransactionResultEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, tableName}, "vresults"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'UserDbInitInfo':new()),
        init_fields(This),
        (erlang:get({This, '$class'})):setTableName(This, erlang:get({This, tableName})).

remove(This, UserName, OrderNumber) when (is_list(UserName) orelse UserName =:= undefined), (is_list(OrderNumber) orelse OrderNumber =:= undefined) ->
        try
            WhereHashMap = (fun(Target_N66426) -> (erlang:get({Target_N66426, '$class'})):createHashMap(Target_N66426) end)('StdUtil':getInstance()),
            (erlang:get({WhereHashMap, '$class'})):put(WhereHashMap, erlang:get(allbinary_java:static_key('OrderData', 'ID')), OrderNumber),
            (erlang:get({WhereHashMap, '$class'})):put(WhereHashMap, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), UserName),
            'AbSqlBean':deleteWhere(This, WhereHashMap),
            case (fun(Target_N66601) -> (erlang:get({Target_N66601, '$class'})):contains(Target_N66601, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66660) -> (erlang:get({Target_N66660, '$class'})):putF(Target_N66660, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, "remove") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66727) -> (erlang:get({Target_N66727, '$class'})):contains(Target_N66727, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66786) -> (erlang:get({Target_N66786, '$class'})):put(Target_N66786, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "remove", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
remove(This, Argument1, Argument2) ->
    'AbSqlBean':remove(This, Argument1, Argument2).

add(This, UserName, OrderNumber, TransactionResultInterface) when (is_list(UserName) orelse UserName =:= undefined), (is_list(OrderNumber) orelse OrderNumber =:= undefined) ->
        try
            Values = 'BasicArrayListD':new(),
            (erlang:get({Values, '$class'})):add(Values, OrderNumber),
            (erlang:get({Values, '$class'})):add(Values, UserName),
            (erlang:get({Values, '$class'})):addAllList(Values, (erlang:get({TransactionResultInterface, '$class'})):getValues(TransactionResultInterface)),
            Calendar = 'JavaCalendar':getInstance(),
            Time = (fun(Target_N67132) -> (erlang:get({Target_N67132, '$class'})):toString(Target_N67132) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar)),
            (erlang:get({Values, '$class'})):add(Values, Time),
            (erlang:get({Values, '$class'})):add(Values, Time),
            'AbSqlBean':insert(This, Values),
            case (fun(Target_N67278) -> (erlang:get({Target_N67278, '$class'})):contains(Target_N67278, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67337) -> (erlang:get({Target_N67337, '$class'})):putF(Target_N67337, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, "add") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67404) -> (erlang:get({Target_N67404, '$class'})):contains(Target_N67404, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67463) -> (erlang:get({Target_N67463, '$class'})):put(Target_N67463, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "add", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
add(This, Argument1, Argument2, Argument3) ->
    'AbSqlBean':add(This, Argument1, Argument2, Argument3).

getTransactionResultInterface(This, OrderNumber) when (is_list(OrderNumber) orelse OrderNumber =:= undefined) ->
        try
        try
            erlang:put({local, ?MODULE, 'N67616', resultHashMap}, (fun(Target_N67643) -> (erlang:get({Target_N67643, '$class'})):createHashMap(Target_N67643) end)('StdUtil':getInstance())),
            UpdateKeyAndValue = (fun(Target_N67694) -> (erlang:get({Target_N67694, '$class'})):createHashMap(Target_N67694) end)('StdUtil':getInstance()),
            (erlang:get({UpdateKeyAndValue, '$class'})):put(UpdateKeyAndValue, erlang:get(allbinary_java:static_key('OrderData', 'ID')), OrderNumber),
            erlang:put({local, ?MODULE, 'N67616', resultHashMap}, 'AbSqlBean':getRow(This, UpdateKeyAndValue)),
            case (erlang:get({local, ?MODULE, 'N67616', resultHashMap}) =/= undefined) of
                true ->
                TransactionResult = 'TransactionResult':new(erlang:get({local, ?MODULE, 'N67616', resultHashMap})),
                case (fun(Target_N67911) -> (erlang:get({Target_N67911, '$class'})):contains(Target_N67911, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67970) -> (erlang:get({Target_N67970, '$class'})):putF(Target_N67970, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, "getTransactionResultInterface") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', TransactionResult});
                false ->
                throw({'$return', undefined})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68064) -> (erlang:get({Target_N68064, '$class'})):contains(Target_N68064, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68123) -> (erlang:get({Target_N68123, '$class'})):put(Target_N68123, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "getTransactionResultInterface", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getTransactionResultInterface(This, Argument1) ->
    'AbSqlBean':getTransactionResultInterface(This, Argument1).

createTableStatement(This) ->
        PaymentTransactionKeysFactory = 'PaymentTransactionKeysFactory':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N68361) -> (erlang:get({Target_N68361, '$class'})):append(Target_N68361, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68368) -> (erlang:get({Target_N68368, '$class'})):append(Target_N68368, erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))) end)((fun(Target_N68375) -> (erlang:get({Target_N68375, '$class'})):append(Target_N68375, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68382) -> (erlang:get({Target_N68382, '$class'})):append(Target_N68382, erlang:get(allbinary_java:static_key('OrderData', 'ID'))) end)((fun(Target_N68389) -> (erlang:get({Target_N68389, '$class'})):append(Target_N68389, erlang:get({erlang:get({This, sqlStrings}), 'START'})) end)((fun(Target_N68396) -> (erlang:get({Target_N68396, '$class'})):append(Target_N68396, erlang:get({This, tableName})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'})))))))),
        (fun(Target_N68566) -> (erlang:get({Target_N68566, '$class'})):append(Target_N68566, erlang:get({erlang:get({This, sqlTypeStrings}), 'TWELVE_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68573) -> (erlang:get({Target_N68573, '$class'})):append(Target_N68573, (fun(Target_N68655) -> (erlang:get({Target_N68655, '$class'})):toString(Target_N68655) end)(erlang:get({PaymentTransactionKeysFactory, 'PNREF'}))) end)((fun(Target_N68580) -> (erlang:get({Target_N68580, '$class'})):append(Target_N68580, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_INT_NOT_NULL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68604) -> (erlang:get({Target_N68604, '$class'})):toString(Target_N68604) end)(erlang:get({PaymentTransactionKeysFactory, 'RESULT'})))))),
        (fun(Target_N68712) -> (erlang:get({Target_N68712, '$class'})):append(Target_N68712, erlang:get({erlang:get({This, sqlTypeStrings}), 'ONE_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68719) -> (erlang:get({Target_N68719, '$class'})):append(Target_N68719, (fun(Target_N68866) -> (erlang:get({Target_N68866, '$class'})):toString(Target_N68866) end)(erlang:get({PaymentTransactionKeysFactory, 'AVSADDR'}))) end)((fun(Target_N68726) -> (erlang:get({Target_N68726, '$class'})):append(Target_N68726, erlang:get({erlang:get({This, sqlTypeStrings}), 'SIX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68733) -> (erlang:get({Target_N68733, '$class'})):append(Target_N68733, (fun(Target_N68815) -> (erlang:get({Target_N68815, '$class'})):toString(Target_N68815) end)(erlang:get({PaymentTransactionKeysFactory, 'AUTHCODE'}))) end)((fun(Target_N68740) -> (erlang:get({Target_N68740, '$class'})):append(Target_N68740, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68764) -> (erlang:get({Target_N68764, '$class'})):toString(Target_N68764) end)(erlang:get({PaymentTransactionKeysFactory, 'RESPMSG'})))))))),
        (fun(Target_N68923) -> (erlang:get({Target_N68923, '$class'})):append(Target_N68923, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68930) -> (erlang:get({Target_N68930, '$class'})):append(Target_N68930, (fun(Target_N69077) -> (erlang:get({Target_N69077, '$class'})):toString(Target_N69077) end)(erlang:get({PaymentTransactionKeysFactory, 'STATUS'}))) end)((fun(Target_N68937) -> (erlang:get({Target_N68937, '$class'})):append(Target_N68937, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68944) -> (erlang:get({Target_N68944, '$class'})):append(Target_N68944, (fun(Target_N69026) -> (erlang:get({Target_N69026, '$class'})):toString(Target_N69026) end)(erlang:get({PaymentTransactionKeysFactory, 'ORIGRESULT'}))) end)((fun(Target_N68951) -> (erlang:get({Target_N68951, '$class'})):append(Target_N68951, erlang:get({erlang:get({This, sqlTypeStrings}), 'ONE_CHAR_COLUMN_NOT_NULL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68975) -> (erlang:get({Target_N68975, '$class'})):toString(Target_N68975) end)(erlang:get({PaymentTransactionKeysFactory, 'AVSZIP'})))))))),
        (fun(Target_N69134) -> (erlang:get({Target_N69134, '$class'})):append(Target_N69134, erlang:get({erlang:get({This, sqlTypeStrings}), 'TWO_INT_NOT_NULL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69158) -> (erlang:get({Target_N69158, '$class'})):toString(Target_N69158) end)(erlang:get({PaymentTransactionKeysFactory, 'FRAUDCODE'})))),
        (fun(Target_N69215) -> (erlang:get({Target_N69215, '$class'})):append(Target_N69215, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_INT_NOT_NULL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69239) -> (erlang:get({Target_N69239, '$class'})):toString(Target_N69239) end)(erlang:get({PaymentTransactionKeysFactory, 'FRAUDMSG'})))),
        (fun(Target_N69296) -> (erlang:get({Target_N69296, '$class'})):append(Target_N69296, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_INT_NOT_NULL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69320) -> (erlang:get({Target_N69320, '$class'})):toString(Target_N69320) end)(erlang:get({PaymentTransactionKeysFactory, 'ERRCODE'})))),
        (fun(Target_N69377) -> (erlang:get({Target_N69377, '$class'})):append(Target_N69377, erlang:get({erlang:get({This, sqlTypeStrings}), 'THREE_INT_NOT_NULL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69401) -> (erlang:get({Target_N69401, '$class'})):toString(Target_N69401) end)(erlang:get({PaymentTransactionKeysFactory, 'SCORE'})))),
        (fun(Target_N69458) -> (erlang:get({Target_N69458, '$class'})):append(Target_N69458, (fun(Target_N69605) -> (erlang:get({Target_N69605, '$class'})):toString(Target_N69605) end)(erlang:get({PaymentTransactionKeysFactory, 'REASON3'}))) end)((fun(Target_N69465) -> (erlang:get({Target_N69465, '$class'})):append(Target_N69465, erlang:get({erlang:get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'})) end)((fun(Target_N69472) -> (erlang:get({Target_N69472, '$class'})):append(Target_N69472, (fun(Target_N69554) -> (erlang:get({Target_N69554, '$class'})):toString(Target_N69554) end)(erlang:get({PaymentTransactionKeysFactory, 'REASON2'}))) end)((fun(Target_N69479) -> (erlang:get({Target_N69479, '$class'})):append(Target_N69479, erlang:get({erlang:get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69503) -> (erlang:get({Target_N69503, '$class'})):toString(Target_N69503) end)(erlang:get({PaymentTransactionKeysFactory, 'REASON1'}))))))),
        (fun(Target_N69639) -> (erlang:get({Target_N69639, '$class'})):append(Target_N69639, erlang:get({erlang:get({This, sqlStrings}), 'END'})) end)((fun(Target_N69646) -> (erlang:get({Target_N69646, '$class'})):append(Target_N69646, erlang:get(allbinary_java:static_key('OrderData', 'ID'))) end)((fun(Target_N69653) -> (erlang:get({Target_N69653, '$class'})):append(Target_N69653, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N69660) -> (erlang:get({Target_N69660, '$class'})):append(Target_N69660, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N69667) -> (erlang:get({Target_N69667, '$class'})):append(Target_N69667, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N69674) -> (erlang:get({Target_N69674, '$class'})):append(Target_N69674, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N69681) -> (erlang:get({Target_N69681, '$class'})):append(Target_N69681, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)((fun(Target_N69688) -> (erlang:get({Target_N69688, '$class'})):append(Target_N69688, erlang:get({erlang:get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'})) end)((fun(Target_N69695) -> (erlang:get({Target_N69695, '$class'})):append(Target_N69695, (fun(Target_N70132) -> (erlang:get({Target_N70132, '$class'})):toString(Target_N70132) end)(erlang:get({PaymentTransactionKeysFactory, 'EXCEPTION7'}))) end)((fun(Target_N69702) -> (erlang:get({Target_N69702, '$class'})):append(Target_N69702, erlang:get({erlang:get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'})) end)((fun(Target_N69709) -> (erlang:get({Target_N69709, '$class'})):append(Target_N69709, (fun(Target_N70081) -> (erlang:get({Target_N70081, '$class'})):toString(Target_N70081) end)(erlang:get({PaymentTransactionKeysFactory, 'EXCEPTION6'}))) end)((fun(Target_N69716) -> (erlang:get({Target_N69716, '$class'})):append(Target_N69716, erlang:get({erlang:get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'})) end)((fun(Target_N69723) -> (erlang:get({Target_N69723, '$class'})):append(Target_N69723, (fun(Target_N70030) -> (erlang:get({Target_N70030, '$class'})):toString(Target_N70030) end)(erlang:get({PaymentTransactionKeysFactory, 'EXCEPTION5'}))) end)((fun(Target_N69730) -> (erlang:get({Target_N69730, '$class'})):append(Target_N69730, erlang:get({erlang:get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'})) end)((fun(Target_N69737) -> (erlang:get({Target_N69737, '$class'})):append(Target_N69737, (fun(Target_N69979) -> (erlang:get({Target_N69979, '$class'})):toString(Target_N69979) end)(erlang:get({PaymentTransactionKeysFactory, 'EXCEPTION4'}))) end)((fun(Target_N69744) -> (erlang:get({Target_N69744, '$class'})):append(Target_N69744, erlang:get({erlang:get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'})) end)((fun(Target_N69751) -> (erlang:get({Target_N69751, '$class'})):append(Target_N69751, (fun(Target_N69928) -> (erlang:get({Target_N69928, '$class'})):toString(Target_N69928) end)(erlang:get({PaymentTransactionKeysFactory, 'EXCEPTION3'}))) end)((fun(Target_N69758) -> (erlang:get({Target_N69758, '$class'})):append(Target_N69758, erlang:get({erlang:get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'})) end)((fun(Target_N69765) -> (erlang:get({Target_N69765, '$class'})):append(Target_N69765, (fun(Target_N69877) -> (erlang:get({Target_N69877, '$class'})):toString(Target_N69877) end)(erlang:get({PaymentTransactionKeysFactory, 'EXCEPTION2'}))) end)((fun(Target_N69772) -> (erlang:get({Target_N69772, '$class'})):append(Target_N69772, erlang:get({erlang:get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'})) end)((fun(Target_N69779) -> (erlang:get({Target_N69779, '$class'})):append(Target_N69779, (fun(Target_N69826) -> (erlang:get({Target_N69826, '$class'})):toString(Target_N69826) end)(erlang:get({PaymentTransactionKeysFactory, 'EXCEPTION1'}))) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'}))))))))))))))))))))))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

