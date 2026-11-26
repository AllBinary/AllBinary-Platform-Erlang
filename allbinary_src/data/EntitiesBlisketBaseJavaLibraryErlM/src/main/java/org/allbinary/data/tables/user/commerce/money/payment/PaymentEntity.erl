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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, tableName}, "payment"),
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

getLastId(This, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        'AbSqlBean':getLargestIntegerInColumnWhere(This, erlang:get(allbinary_java:static_key('PaymentData', 'ID')), erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), UserName);
getLastId(This, Argument1) ->
    'AbSqlBean':getLastId(This, Argument1).

setDefault(This, UserName, Index) when (is_list(UserName) orelse UserName =:= undefined) ->
        try
            UpdateKeyAndValue = (fun(Target_N66569) -> (erlang:get({Target_N66569, '$class'})):createHashMap(Target_N66569) end)('StdUtil':getInstance()),
            WhereKeyAndValue = (fun(Target_N66620) -> (erlang:get({Target_N66620, '$class'})):createHashMap(Target_N66620) end)('StdUtil':getInstance()),
            (erlang:get({WhereKeyAndValue, '$class'})):put(WhereKeyAndValue, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), UserName),
            PaymentInterface = (erlang:get({This, '$class'})):getDefault(This, UserName),
            case (PaymentInterface =/= undefined) of
                true ->
                (erlang:get({UpdateKeyAndValue, '$class'})):put(UpdateKeyAndValue, erlang:get({'EntryData':getInstance(), 'DEFAULT'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
                (erlang:get({WhereKeyAndValue, '$class'})):put(WhereKeyAndValue, erlang:get(allbinary_java:static_key('PaymentData', 'ID')), (erlang:get({PaymentInterface, '$class'})):getId(PaymentInterface)),
                'AbSqlBean':updateWhere(This, WhereKeyAndValue, UpdateKeyAndValue);
                false -> ok
            end,
            (erlang:get({UpdateKeyAndValue, '$class'})):put(UpdateKeyAndValue, erlang:get({'EntryData':getInstance(), 'DEFAULT'}), erlang:get({'EntryData':getInstance(), 'DEFAULT'})),
            (erlang:get({WhereKeyAndValue, '$class'})):put(WhereKeyAndValue, erlang:get(allbinary_java:static_key('PaymentData', 'ID')), (erlang:get({Index, '$class'})):toString(Index)),
            'AbSqlBean':updateWhere(This, WhereKeyAndValue, UpdateKeyAndValue),
            case (fun(Target_N67110) -> (erlang:get({Target_N67110, '$class'})):contains(Target_N67110, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67169) -> (erlang:get({Target_N67169, '$class'})):putF(Target_N67169, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, "setDefault") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67236) -> (erlang:get({Target_N67236, '$class'})):contains(Target_N67236, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67295) -> (erlang:get({Target_N67295, '$class'})):put(Target_N67295, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "setDefault", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
setDefault(This, Argument1, Argument2) ->
    'AbSqlBean':setDefault(This, Argument1, Argument2).

get(This, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        try
        try
            PaymentVector = 'BasicArrayListD':new(),
            KeyAndValue = (fun(Target_N67497) -> (erlang:get({Target_N67497, '$class'})):createHashMap(Target_N67497) end)('StdUtil':getInstance()),
            (erlang:get({KeyAndValue, '$class'})):put(KeyAndValue, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), UserName),
            PaymentList = 'AbSqlBean':getRows(This, KeyAndValue),
            Size = (erlang:get({PaymentList, '$class'})):size(PaymentList),
            lists:foreach(fun(Index) ->
                PaymentHashMap = (erlang:get({PaymentList, '$class'})):get(PaymentList, Index),
                Payment = 'Payment':new(PaymentHashMap),
                case (Payment =/= undefined) of
                    true ->
                    (erlang:get({PaymentVector, '$class'})):add(PaymentVector, Payment);
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            throw({'$return', PaymentVector})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67954) -> (erlang:get({Target_N67954, '$class'})):contains(Target_N67954, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68013) -> (erlang:get({Target_N68013, '$class'})):put(Target_N68013, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil}));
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
            erlang:put({local, ?MODULE, 'N68159', paymentHashMap}, (fun(Target_N68186) -> (erlang:get({Target_N68186, '$class'})):createHashMap(Target_N68186) end)('StdUtil':getInstance())),
            UpdateKeyAndValue = (fun(Target_N68237) -> (erlang:get({Target_N68237, '$class'})):createHashMap(Target_N68237) end)('StdUtil':getInstance()),
            (erlang:get({UpdateKeyAndValue, '$class'})):put(UpdateKeyAndValue, erlang:get({'EntryData':getInstance(), 'DEFAULT'}), erlang:get({'EntryData':getInstance(), 'DEFAULT'})),
            (erlang:get({UpdateKeyAndValue, '$class'})):put(UpdateKeyAndValue, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), UserName),
            erlang:put({local, ?MODULE, 'N68159', paymentHashMap}, 'AbSqlBean':getRow(This, UpdateKeyAndValue)),
            case (erlang:get({local, ?MODULE, 'N68159', paymentHashMap}) =/= undefined) of
                true ->
                Payment = 'Payment':new(erlang:get({local, ?MODULE, 'N68159', paymentHashMap})),
                case (fun(Target_N68525) -> (erlang:get({Target_N68525, '$class'})):contains(Target_N68525, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N68584) -> (erlang:get({Target_N68584, '$class'})):putF(Target_N68584, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, "getDefault") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', Payment});
                false ->
                throw({'$return', undefined})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68678) -> (erlang:get({Target_N68678, '$class'})):contains(Target_N68678, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68737) -> (erlang:get({Target_N68737, '$class'})):put(Target_N68737, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "getDefault", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getDefault(This, Argument1) ->
    'AbSqlBean':getDefault(This, Argument1).

remove(This, UserName, Index) when (is_list(UserName) orelse UserName =:= undefined) ->
        try
            WhereHashMap = (fun(Target_N68895) -> (erlang:get({Target_N68895, '$class'})):createHashMap(Target_N68895) end)('StdUtil':getInstance()),
            (erlang:get({WhereHashMap, '$class'})):put(WhereHashMap, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), UserName),
            (erlang:get({WhereHashMap, '$class'})):put(WhereHashMap, erlang:get(allbinary_java:static_key('PaymentData', 'ID')), (erlang:get({Index, '$class'})):toString(Index)),
            'AbSqlBean':deleteWhere(This, WhereHashMap),
            case (fun(Target_N69078) -> (erlang:get({Target_N69078, '$class'})):contains(Target_N69078, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69137) -> (erlang:get({Target_N69137, '$class'})):putF(Target_N69137, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, "remove") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69204) -> (erlang:get({Target_N69204, '$class'})):contains(Target_N69204, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69263) -> (erlang:get({Target_N69263, '$class'})):put(Target_N69263, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "remove", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
remove(This, Argument1, Argument2) ->
    'AbSqlBean':remove(This, Argument1, Argument2).

add(This, UserName, PaymentInterface) when (is_list(UserName) orelse UserName =:= undefined) ->
        try
            Vector = 'BasicArrayListD':new(),
            (erlang:get({Vector, '$class'})):add(Vector, (fun(Target_N69474) -> (erlang:get({Target_N69474, '$class'})):getNext(Target_N69474) end)('PaymentIdGenerator':new())),
            (erlang:get({Vector, '$class'})):add(Vector, UserName),
            (erlang:get({Vector, '$class'})):add(Vector, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({PaymentInterface, '$class'})):getName(PaymentInterface)),
            (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({PaymentInterface, '$class'})):getType(PaymentInterface)),
            (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({PaymentInterface, '$class'})):getExpiration(PaymentInterface)),
            Random = (fun(Target_N69707) -> (erlang:get({Target_N69707, '$class'})):nextInt(Target_N69707, erlang:get(allbinary_java:static_key('SuperCrypt', 'KEYMAX'))) end)('JavaRandom':new()),
            (erlang:get({Vector, '$class'})):add(Vector, (fun(Target_N69778) -> (erlang:get({Target_N69778, '$class'})):encrypt(Target_N69778, (erlang:get({PaymentInterface, '$class'})):getNumber(PaymentInterface)) end)('SuperCrypt':new(Random))),
            (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({Random, '$class'})):toString(Random)),
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N69952) -> (erlang:get({Target_N69952, '$class'})):toString(Target_N69952) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            (erlang:get({Vector, '$class'})):add(Vector, Time),
            'AbSqlBean':insert(This, Vector),
            case (fun(Target_N70069) -> (erlang:get({Target_N70069, '$class'})):contains(Target_N70069, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70128) -> (erlang:get({Target_N70128, '$class'})):putF(Target_N70128, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, "add") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70195) -> (erlang:get({Target_N70195, '$class'})):contains(Target_N70195, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70254) -> (erlang:get({Target_N70254, '$class'})):put(Target_N70254, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "add", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
add(This, Argument1, Argument2) ->
    'AbSqlBean':add(This, Argument1, Argument2).

createTableStatement(This) ->
        EntryData = 'EntryData':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N70483) -> (erlang:get({Target_N70483, '$class'})):append(Target_N70483, erlang:get({erlang:get({This, sqlStrings}), 'END'})) end)((fun(Target_N70490) -> (erlang:get({Target_N70490, '$class'})):append(Target_N70490, erlang:get(allbinary_java:static_key('PaymentData', 'ID'))) end)((fun(Target_N70497) -> (erlang:get({Target_N70497, '$class'})):append(Target_N70497, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N70504) -> (erlang:get({Target_N70504, '$class'})):append(Target_N70504, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N70511) -> (erlang:get({Target_N70511, '$class'})):append(Target_N70511, erlang:get({EntryData, 'TIMECREATED'})) end)((fun(Target_N70518) -> (erlang:get({Target_N70518, '$class'})):append(Target_N70518, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N70525) -> (erlang:get({Target_N70525, '$class'})):append(Target_N70525, erlang:get({EntryData, 'ENCRYPTION'})) end)((fun(Target_N70532) -> (erlang:get({Target_N70532, '$class'})):append(Target_N70532, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N70539) -> (erlang:get({Target_N70539, '$class'})):append(Target_N70539, erlang:get(allbinary_java:static_key('PaymentData', 'NUMBER'))) end)((fun(Target_N70546) -> (erlang:get({Target_N70546, '$class'})):append(Target_N70546, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N70553) -> (erlang:get({Target_N70553, '$class'})):append(Target_N70553, erlang:get(allbinary_java:static_key('PaymentData', 'EXPIRATION'))) end)((fun(Target_N70560) -> (erlang:get({Target_N70560, '$class'})):append(Target_N70560, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N70567) -> (erlang:get({Target_N70567, '$class'})):append(Target_N70567, erlang:get(allbinary_java:static_key('PaymentData', 'TYPE'))) end)((fun(Target_N70574) -> (erlang:get({Target_N70574, '$class'})):append(Target_N70574, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N70581) -> (erlang:get({Target_N70581, '$class'})):append(Target_N70581, erlang:get(allbinary_java:static_key('PaymentData', 'NAME'))) end)((fun(Target_N70588) -> (erlang:get({Target_N70588, '$class'})):append(Target_N70588, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N70595) -> (erlang:get({Target_N70595, '$class'})):append(Target_N70595, erlang:get({EntryData, 'DEFAULT'})) end)((fun(Target_N70602) -> (erlang:get({Target_N70602, '$class'})):append(Target_N70602, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N70609) -> (erlang:get({Target_N70609, '$class'})):append(Target_N70609, erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))) end)((fun(Target_N70616) -> (erlang:get({Target_N70616, '$class'})):append(Target_N70616, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL'})) end)((fun(Target_N70623) -> (erlang:get({Target_N70623, '$class'})):append(Target_N70623, erlang:get(allbinary_java:static_key('PaymentData', 'ID'))) end)((fun(Target_N70630) -> (erlang:get({Target_N70630, '$class'})):append(Target_N70630, erlang:get({erlang:get({This, sqlStrings}), 'START'})) end)((fun(Target_N70637) -> (erlang:get({Target_N70637, '$class'})):append(Target_N70637, erlang:get({This, tableName})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'}))))))))))))))))))))))))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)).

drop(This) ->
        'AbSqlBean':dropTable(This).

insert(This, Values) ->
        'AbSqlBean':insert(This, Values).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

