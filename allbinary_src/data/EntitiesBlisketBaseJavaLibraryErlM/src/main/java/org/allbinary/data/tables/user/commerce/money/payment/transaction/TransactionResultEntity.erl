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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, tableName}, "vresults"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'UserDbInitInfo':new()),
        init_fields(This),
        (get({This, '$class'})):setTableName(This, get({This, tableName})).

remove(This, UserName, OrderNumber) when (is_list(UserName) orelse UserName =:= undefined), (is_list(OrderNumber) orelse OrderNumber =:= undefined) ->
        try
            WhereHashMap = (fun(Target_N66426) -> (get({Target_N66426, '$class'})):createHashMap(Target_N66426) end)('StdUtil':getInstance()),
            (get({WhereHashMap, '$class'})):put(WhereHashMap, get(allbinary_java:static_key('OrderData', 'ID')), OrderNumber),
            (get({WhereHashMap, '$class'})):put(WhereHashMap, get(allbinary_java:static_key('UserData', 'USERNAME')), UserName),
            'AbSqlBean':deleteWhere(This, WhereHashMap),
            case (fun(Target_N66601) -> (get({Target_N66601, '$class'})):contains(Target_N66601, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, "remove");
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66727) -> (get({Target_N66727, '$class'})):contains(Target_N66727, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "remove", E);
                false -> ok
            end
        end;
remove(This, Argument1, Argument2) ->
    'AbSqlBean':remove(This, Argument1, Argument2).

add(This, UserName, OrderNumber, TransactionResultInterface) when (is_list(UserName) orelse UserName =:= undefined), (is_list(OrderNumber) orelse OrderNumber =:= undefined) ->
        try
            Values = 'BasicArrayListD':new(),
            (get({Values, '$class'})):add(Values, OrderNumber),
            (get({Values, '$class'})):add(Values, UserName),
            (get({Values, '$class'})):addAllList(Values, (get({TransactionResultInterface, '$class'})):getValues(TransactionResultInterface)),
            Calendar = 'JavaCalendar':getInstance(),
            Time = (fun(Target_N67132) -> (get({Target_N67132, '$class'})):toString(Target_N67132) end)((get({Calendar, '$class'})):getTimeInMillis(Calendar)),
            (get({Values, '$class'})):add(Values, Time),
            (get({Values, '$class'})):add(Values, Time),
            'AbSqlBean':insert(This, Values),
            case (fun(Target_N67278) -> (get({Target_N67278, '$class'})):contains(Target_N67278, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, "add");
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67404) -> (get({Target_N67404, '$class'})):contains(Target_N67404, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "add", E);
                false -> ok
            end
        end;
add(This, Argument1, Argument2, Argument3) ->
    'AbSqlBean':add(This, Argument1, Argument2, Argument3).

getTransactionResultInterface(This, OrderNumber) when (is_list(OrderNumber) orelse OrderNumber =:= undefined) ->
        try
        try
            put({local, resultHashMap}, (fun(Target_N67643) -> (get({Target_N67643, '$class'})):createHashMap(Target_N67643) end)('StdUtil':getInstance())),
            UpdateKeyAndValue = (fun(Target_N67694) -> (get({Target_N67694, '$class'})):createHashMap(Target_N67694) end)('StdUtil':getInstance()),
            (get({UpdateKeyAndValue, '$class'})):put(UpdateKeyAndValue, get(allbinary_java:static_key('OrderData', 'ID')), OrderNumber),
            put({local, resultHashMap}, 'AbSqlBean':getRow(This, UpdateKeyAndValue)),
            case (get({local, resultHashMap}) =/= undefined) of
                true ->
                TransactionResult = 'TransactionResult':new(get({local, resultHashMap})),
                case (fun(Target_N67911) -> (get({Target_N67911, '$class'})):contains(Target_N67911, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, "getTransactionResultInterface");
                    false -> ok
                end,
                throw({'$return', TransactionResult});
                false ->
                throw({'$return', undefined})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68064) -> (get({Target_N68064, '$class'})):contains(Target_N68064, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "getTransactionResultInterface", E);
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
        (fun(Target_N68361) -> (get({Target_N68361, '$class'})):append(Target_N68361, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68368) -> (get({Target_N68368, '$class'})):append(Target_N68368, get(allbinary_java:static_key('UserData', 'USERNAME'))) end)((fun(Target_N68375) -> (get({Target_N68375, '$class'})):append(Target_N68375, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68382) -> (get({Target_N68382, '$class'})):append(Target_N68382, get(allbinary_java:static_key('OrderData', 'ID'))) end)((fun(Target_N68389) -> (get({Target_N68389, '$class'})):append(Target_N68389, get({get({This, sqlStrings}), 'START'})) end)((fun(Target_N68396) -> (get({Target_N68396, '$class'})):append(Target_N68396, get({This, tableName})) end)((get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'CREATE_TABLE'})))))))),
        (fun(Target_N68566) -> (get({Target_N68566, '$class'})):append(Target_N68566, get({get({This, sqlTypeStrings}), 'TWELVE_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68573) -> (get({Target_N68573, '$class'})):append(Target_N68573, (get({get({PaymentTransactionKeysFactory, 'PNREF'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'PNREF'}))) end)((fun(Target_N68580) -> (get({Target_N68580, '$class'})):append(Target_N68580, get({get({This, sqlTypeStrings}), 'MAX_INT_NOT_NULL'})) end)((get({StringBuffer, '$class'})):append(StringBuffer, (get({get({PaymentTransactionKeysFactory, 'RESULT'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'RESULT'})))))),
        (fun(Target_N68712) -> (get({Target_N68712, '$class'})):append(Target_N68712, get({get({This, sqlTypeStrings}), 'ONE_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68719) -> (get({Target_N68719, '$class'})):append(Target_N68719, (get({get({PaymentTransactionKeysFactory, 'AVSADDR'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'AVSADDR'}))) end)((fun(Target_N68726) -> (get({Target_N68726, '$class'})):append(Target_N68726, get({get({This, sqlTypeStrings}), 'SIX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68733) -> (get({Target_N68733, '$class'})):append(Target_N68733, (get({get({PaymentTransactionKeysFactory, 'AUTHCODE'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'AUTHCODE'}))) end)((fun(Target_N68740) -> (get({Target_N68740, '$class'})):append(Target_N68740, get({get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})) end)((get({StringBuffer, '$class'})):append(StringBuffer, (get({get({PaymentTransactionKeysFactory, 'RESPMSG'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'RESPMSG'})))))))),
        (fun(Target_N68923) -> (get({Target_N68923, '$class'})):append(Target_N68923, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68930) -> (get({Target_N68930, '$class'})):append(Target_N68930, (get({get({PaymentTransactionKeysFactory, 'STATUS'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'STATUS'}))) end)((fun(Target_N68937) -> (get({Target_N68937, '$class'})):append(Target_N68937, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68944) -> (get({Target_N68944, '$class'})):append(Target_N68944, (get({get({PaymentTransactionKeysFactory, 'ORIGRESULT'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'ORIGRESULT'}))) end)((fun(Target_N68951) -> (get({Target_N68951, '$class'})):append(Target_N68951, get({get({This, sqlTypeStrings}), 'ONE_CHAR_COLUMN_NOT_NULL'})) end)((get({StringBuffer, '$class'})):append(StringBuffer, (get({get({PaymentTransactionKeysFactory, 'AVSZIP'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'AVSZIP'})))))))),
        (fun(Target_N69134) -> (get({Target_N69134, '$class'})):append(Target_N69134, get({get({This, sqlTypeStrings}), 'TWO_INT_NOT_NULL'})) end)((get({StringBuffer, '$class'})):append(StringBuffer, (get({get({PaymentTransactionKeysFactory, 'FRAUDCODE'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'FRAUDCODE'})))),
        (fun(Target_N69215) -> (get({Target_N69215, '$class'})):append(Target_N69215, get({get({This, sqlTypeStrings}), 'MAX_INT_NOT_NULL'})) end)((get({StringBuffer, '$class'})):append(StringBuffer, (get({get({PaymentTransactionKeysFactory, 'FRAUDMSG'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'FRAUDMSG'})))),
        (fun(Target_N69296) -> (get({Target_N69296, '$class'})):append(Target_N69296, get({get({This, sqlTypeStrings}), 'MAX_INT_NOT_NULL'})) end)((get({StringBuffer, '$class'})):append(StringBuffer, (get({get({PaymentTransactionKeysFactory, 'ERRCODE'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'ERRCODE'})))),
        (fun(Target_N69377) -> (get({Target_N69377, '$class'})):append(Target_N69377, get({get({This, sqlTypeStrings}), 'THREE_INT_NOT_NULL'})) end)((get({StringBuffer, '$class'})):append(StringBuffer, (get({get({PaymentTransactionKeysFactory, 'SCORE'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'SCORE'})))),
        (fun(Target_N69458) -> (get({Target_N69458, '$class'})):append(Target_N69458, (get({get({PaymentTransactionKeysFactory, 'REASON3'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'REASON3'}))) end)((fun(Target_N69465) -> (get({Target_N69465, '$class'})):append(Target_N69465, get({get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'})) end)((fun(Target_N69472) -> (get({Target_N69472, '$class'})):append(Target_N69472, (get({get({PaymentTransactionKeysFactory, 'REASON2'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'REASON2'}))) end)((fun(Target_N69479) -> (get({Target_N69479, '$class'})):append(Target_N69479, get({get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'})) end)((get({StringBuffer, '$class'})):append(StringBuffer, (get({get({PaymentTransactionKeysFactory, 'REASON1'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'REASON1'}))))))),
        (fun(Target_N69639) -> (get({Target_N69639, '$class'})):append(Target_N69639, get({get({This, sqlStrings}), 'END'})) end)((fun(Target_N69646) -> (get({Target_N69646, '$class'})):append(Target_N69646, get(allbinary_java:static_key('OrderData', 'ID'))) end)((fun(Target_N69653) -> (get({Target_N69653, '$class'})):append(Target_N69653, get({get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N69660) -> (get({Target_N69660, '$class'})):append(Target_N69660, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N69667) -> (get({Target_N69667, '$class'})):append(Target_N69667, get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N69674) -> (get({Target_N69674, '$class'})):append(Target_N69674, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N69681) -> (get({Target_N69681, '$class'})):append(Target_N69681, get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)((fun(Target_N69688) -> (get({Target_N69688, '$class'})):append(Target_N69688, get({get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'})) end)((fun(Target_N69695) -> (get({Target_N69695, '$class'})):append(Target_N69695, (get({get({PaymentTransactionKeysFactory, 'EXCEPTION7'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'EXCEPTION7'}))) end)((fun(Target_N69702) -> (get({Target_N69702, '$class'})):append(Target_N69702, get({get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'})) end)((fun(Target_N69709) -> (get({Target_N69709, '$class'})):append(Target_N69709, (get({get({PaymentTransactionKeysFactory, 'EXCEPTION6'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'EXCEPTION6'}))) end)((fun(Target_N69716) -> (get({Target_N69716, '$class'})):append(Target_N69716, get({get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'})) end)((fun(Target_N69723) -> (get({Target_N69723, '$class'})):append(Target_N69723, (get({get({PaymentTransactionKeysFactory, 'EXCEPTION5'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'EXCEPTION5'}))) end)((fun(Target_N69730) -> (get({Target_N69730, '$class'})):append(Target_N69730, get({get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'})) end)((fun(Target_N69737) -> (get({Target_N69737, '$class'})):append(Target_N69737, (get({get({PaymentTransactionKeysFactory, 'EXCEPTION4'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'EXCEPTION4'}))) end)((fun(Target_N69744) -> (get({Target_N69744, '$class'})):append(Target_N69744, get({get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'})) end)((fun(Target_N69751) -> (get({Target_N69751, '$class'})):append(Target_N69751, (get({get({PaymentTransactionKeysFactory, 'EXCEPTION3'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'EXCEPTION3'}))) end)((fun(Target_N69758) -> (get({Target_N69758, '$class'})):append(Target_N69758, get({get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'})) end)((fun(Target_N69765) -> (get({Target_N69765, '$class'})):append(Target_N69765, (get({get({PaymentTransactionKeysFactory, 'EXCEPTION2'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'EXCEPTION2'}))) end)((fun(Target_N69772) -> (get({Target_N69772, '$class'})):append(Target_N69772, get({get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'})) end)((fun(Target_N69779) -> (get({Target_N69779, '$class'})):append(Target_N69779, (get({get({PaymentTransactionKeysFactory, 'EXCEPTION1'}), '$class'})):toString(get({PaymentTransactionKeysFactory, 'EXCEPTION1'}))) end)((get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'FOUR_INT_NOT_NULL'}))))))))))))))))))))))),
        (get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (get({This, '$class'})):createTableStatement(This)).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

