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
% package org.allbinary.data.tables.user.commerce.money.payment
% import java.util.Calendar
% import java.util.HashMap
% import java.util.Random
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.UserDbInitInfo
% import org.allbinary.business.user.UserData
% import org.allbinary.business.user.commerce.money.payment.Payment
% import org.allbinary.business.user.commerce.money.payment.PaymentData
% import org.allbinary.business.user.commerce.money.payment.PaymentInterface
% import org.allbinary.data.generator.PaymentIdGenerator
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.control.crypt.SuperCrypt
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PaymentEntity').
-allbinary_package('org.allbinary.data.tables.user.commerce.money.payment').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PaymentEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['PaymentEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, tableName}, "payment"),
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

getLastId(This, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        'AbSqlBean':getLargestIntegerInColumnWhere(This, get(allbinary_java:static_key('PaymentData', 'ID')), get(allbinary_java:static_key('UserData', 'USERNAME')), UserName);
getLastId(This, Argument1) ->
    'AbSqlBean':getLastId(This, Argument1).

setDefault(This, UserName, Index) when (is_list(UserName) orelse UserName =:= undefined) ->
        try
            UpdateKeyAndValue = (fun(Target_N66569) -> (get({Target_N66569, '$class'})):createHashMap(Target_N66569) end)('StdUtil':getInstance()),
            WhereKeyAndValue = (fun(Target_N66620) -> (get({Target_N66620, '$class'})):createHashMap(Target_N66620) end)('StdUtil':getInstance()),
            (get({WhereKeyAndValue, '$class'})):put(WhereKeyAndValue, get(allbinary_java:static_key('UserData', 'USERNAME')), UserName),
            PaymentInterface = (get({This, '$class'})):getDefault(This, UserName),
            case (PaymentInterface =/= undefined) of
                true ->
                (get({UpdateKeyAndValue, '$class'})):put(UpdateKeyAndValue, get({'EntryData':getInstance(), 'DEFAULT'}), get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
                (get({WhereKeyAndValue, '$class'})):put(WhereKeyAndValue, get(allbinary_java:static_key('PaymentData', 'ID')), (get({PaymentInterface, '$class'})):getId(PaymentInterface)),
                'AbSqlBean':updateWhere(This, WhereKeyAndValue, UpdateKeyAndValue);
                false -> ok
            end,
            (get({UpdateKeyAndValue, '$class'})):put(UpdateKeyAndValue, get({'EntryData':getInstance(), 'DEFAULT'}), get({'EntryData':getInstance(), 'DEFAULT'})),
            (get({WhereKeyAndValue, '$class'})):put(WhereKeyAndValue, get(allbinary_java:static_key('PaymentData', 'ID')), (get({Index, '$class'})):toString(Index)),
            'AbSqlBean':updateWhere(This, WhereKeyAndValue, UpdateKeyAndValue),
            case (fun(Target_N67110) -> (get({Target_N67110, '$class'})):contains(Target_N67110, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, "setDefault");
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67236) -> (get({Target_N67236, '$class'})):contains(Target_N67236, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "setDefault", E);
                false -> ok
            end
        end;
setDefault(This, Argument1, Argument2) ->
    'AbSqlBean':setDefault(This, Argument1, Argument2).

get(This, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        try
        try
            PaymentVector = 'BasicArrayListD':new(),
            KeyAndValue = (fun(Target_N67497) -> (get({Target_N67497, '$class'})):createHashMap(Target_N67497) end)('StdUtil':getInstance()),
            (get({KeyAndValue, '$class'})):put(KeyAndValue, get(allbinary_java:static_key('UserData', 'USERNAME')), UserName),
            PaymentList = 'AbSqlBean':getRows(This, KeyAndValue),
            Size = (get({PaymentList, '$class'})):size(PaymentList),
            lists:foreach(fun(Index) ->
                PaymentHashMap = (get({PaymentList, '$class'})):get(PaymentList, Index),
                Payment = 'Payment':new(PaymentHashMap),
                case (Payment =/= undefined) of
                    true ->
                    (get({PaymentVector, '$class'})):add(PaymentVector, Payment);
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            throw({'$return', PaymentVector})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67954) -> (get({Target_N67954, '$class'})):contains(Target_N67954, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), 'GET'}), E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
get(This, Argument1) ->
    'AbSqlBean':get(This, Argument1).

getDefault(This, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        try
        try
            put({local, paymentHashMap}, (fun(Target_N68186) -> (get({Target_N68186, '$class'})):createHashMap(Target_N68186) end)('StdUtil':getInstance())),
            UpdateKeyAndValue = (fun(Target_N68237) -> (get({Target_N68237, '$class'})):createHashMap(Target_N68237) end)('StdUtil':getInstance()),
            (get({UpdateKeyAndValue, '$class'})):put(UpdateKeyAndValue, get({'EntryData':getInstance(), 'DEFAULT'}), get({'EntryData':getInstance(), 'DEFAULT'})),
            (get({UpdateKeyAndValue, '$class'})):put(UpdateKeyAndValue, get(allbinary_java:static_key('UserData', 'USERNAME')), UserName),
            put({local, paymentHashMap}, 'AbSqlBean':getRow(This, UpdateKeyAndValue)),
            case (get({local, paymentHashMap}) =/= undefined) of
                true ->
                Payment = 'Payment':new(get({local, paymentHashMap})),
                case (fun(Target_N68525) -> (get({Target_N68525, '$class'})):contains(Target_N68525, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, "getDefault");
                    false -> ok
                end,
                throw({'$return', Payment});
                false ->
                throw({'$return', undefined})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68678) -> (get({Target_N68678, '$class'})):contains(Target_N68678, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "getDefault", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getDefault(This, Argument1) ->
    'AbSqlBean':getDefault(This, Argument1).

remove(This, UserName, Index) when (is_list(UserName) orelse UserName =:= undefined) ->
        try
            WhereHashMap = (fun(Target_N68895) -> (get({Target_N68895, '$class'})):createHashMap(Target_N68895) end)('StdUtil':getInstance()),
            (get({WhereHashMap, '$class'})):put(WhereHashMap, get(allbinary_java:static_key('UserData', 'USERNAME')), UserName),
            (get({WhereHashMap, '$class'})):put(WhereHashMap, get(allbinary_java:static_key('PaymentData', 'ID')), (get({Index, '$class'})):toString(Index)),
            'AbSqlBean':deleteWhere(This, WhereHashMap),
            case (fun(Target_N69078) -> (get({Target_N69078, '$class'})):contains(Target_N69078, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, "remove");
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69204) -> (get({Target_N69204, '$class'})):contains(Target_N69204, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "remove", E);
                false -> ok
            end
        end;
remove(This, Argument1, Argument2) ->
    'AbSqlBean':remove(This, Argument1, Argument2).

add(This, UserName, PaymentInterface) when (is_list(UserName) orelse UserName =:= undefined) ->
        try
            Vector = 'BasicArrayListD':new(),
            (get({Vector, '$class'})):add(Vector, (fun(Target_N69474) -> (get({Target_N69474, '$class'})):getNext(Target_N69474) end)('PaymentIdGenerator':new())),
            (get({Vector, '$class'})):add(Vector, UserName),
            (get({Vector, '$class'})):add(Vector, get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            (get({Vector, '$class'})):add(Vector, (get({PaymentInterface, '$class'})):getName(PaymentInterface)),
            (get({Vector, '$class'})):add(Vector, (get({PaymentInterface, '$class'})):getType(PaymentInterface)),
            (get({Vector, '$class'})):add(Vector, (get({PaymentInterface, '$class'})):getExpiration(PaymentInterface)),
            Random = (fun(Target_N69707) -> (get({Target_N69707, '$class'})):nextInt(Target_N69707, get(allbinary_java:static_key('SuperCrypt', 'KEYMAX'))) end)('JavaRandom':new()),
            (get({Vector, '$class'})):add(Vector, (fun(Target_N69778) -> (get({Target_N69778, '$class'})):encrypt(Target_N69778, (get({PaymentInterface, '$class'})):getNumber(PaymentInterface)) end)('SuperCrypt':new(Random))),
            (get({Vector, '$class'})):add(Vector, (get({Random, '$class'})):toString(Random)),
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N69952) -> (get({Target_N69952, '$class'})):toString(Target_N69952) end)((get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            (get({Vector, '$class'})):add(Vector, Time),
            'AbSqlBean':insert(This, Vector),
            case (fun(Target_N70069) -> (get({Target_N70069, '$class'})):contains(Target_N70069, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, "add");
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70195) -> (get({Target_N70195, '$class'})):contains(Target_N70195, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "add", E);
                false -> ok
            end
        end;
add(This, Argument1, Argument2) ->
    'AbSqlBean':add(This, Argument1, Argument2).

createTableStatement(This) ->
        EntryData = 'EntryData':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N70483) -> (get({Target_N70483, '$class'})):append(Target_N70483, get({get({This, sqlStrings}), 'END'})) end)((fun(Target_N70490) -> (get({Target_N70490, '$class'})):append(Target_N70490, get(allbinary_java:static_key('PaymentData', 'ID'))) end)((fun(Target_N70497) -> (get({Target_N70497, '$class'})):append(Target_N70497, get({get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N70504) -> (get({Target_N70504, '$class'})):append(Target_N70504, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N70511) -> (get({Target_N70511, '$class'})):append(Target_N70511, get({EntryData, 'TIMECREATED'})) end)((fun(Target_N70518) -> (get({Target_N70518, '$class'})):append(Target_N70518, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N70525) -> (get({Target_N70525, '$class'})):append(Target_N70525, get({EntryData, 'ENCRYPTION'})) end)((fun(Target_N70532) -> (get({Target_N70532, '$class'})):append(Target_N70532, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N70539) -> (get({Target_N70539, '$class'})):append(Target_N70539, get(allbinary_java:static_key('PaymentData', 'NUMBER'))) end)((fun(Target_N70546) -> (get({Target_N70546, '$class'})):append(Target_N70546, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N70553) -> (get({Target_N70553, '$class'})):append(Target_N70553, get(allbinary_java:static_key('PaymentData', 'EXPIRATION'))) end)((fun(Target_N70560) -> (get({Target_N70560, '$class'})):append(Target_N70560, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N70567) -> (get({Target_N70567, '$class'})):append(Target_N70567, get(allbinary_java:static_key('PaymentData', 'TYPE'))) end)((fun(Target_N70574) -> (get({Target_N70574, '$class'})):append(Target_N70574, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N70581) -> (get({Target_N70581, '$class'})):append(Target_N70581, get(allbinary_java:static_key('PaymentData', 'NAME'))) end)((fun(Target_N70588) -> (get({Target_N70588, '$class'})):append(Target_N70588, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N70595) -> (get({Target_N70595, '$class'})):append(Target_N70595, get({EntryData, 'DEFAULT'})) end)((fun(Target_N70602) -> (get({Target_N70602, '$class'})):append(Target_N70602, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N70609) -> (get({Target_N70609, '$class'})):append(Target_N70609, get(allbinary_java:static_key('UserData', 'USERNAME'))) end)((fun(Target_N70616) -> (get({Target_N70616, '$class'})):append(Target_N70616, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL'})) end)((fun(Target_N70623) -> (get({Target_N70623, '$class'})):append(Target_N70623, get(allbinary_java:static_key('PaymentData', 'ID'))) end)((fun(Target_N70630) -> (get({Target_N70630, '$class'})):append(Target_N70630, get({get({This, sqlStrings}), 'START'})) end)((fun(Target_N70637) -> (get({Target_N70637, '$class'})):append(Target_N70637, get({This, tableName})) end)((get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'CREATE_TABLE'}))))))))))))))))))))))))),
        (get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (get({This, '$class'})):createTableStatement(This)).

drop(This) ->
        'AbSqlBean':dropTable(This).

insert(This, Values) ->
        'AbSqlBean':insert(This, Values).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

