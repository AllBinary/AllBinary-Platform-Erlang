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
% package org.allbinary.data.tables.user.address
% import java.util.Calendar
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.UserDbInitInfo
% import org.allbinary.business.user.UserData
% import org.allbinary.business.user.address.StreetAddress
% import org.allbinary.business.user.address.StreetAddressData
% import org.allbinary.data.tables.TableDataFactory
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StreetAddressesEntity').
-allbinary_package('org.allbinary.data.tables.user.address').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements StreetAddressesEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['StreetAddressesEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, userName, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'UserDbInitInfo':new()),
        init_fields(This).

new(UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, UserName),
    This.

'$init'(This, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        'AbSqlBean':'$init'(This, 'UserDbInitInfo':new()),
        init_fields(This),
        put({This, userName}, UserName).

remove(This, Index) ->
        try
            WhereHashMap = (fun(Target_N66384) -> (get({Target_N66384, '$class'})):createHashMap(Target_N66384) end)('StdUtil':getInstance()),
            (get({WhereHashMap, '$class'})):put(WhereHashMap, get(allbinary_java:static_key('UserData', 'USERNAME')), get({This, userName})),
            (get({WhereHashMap, '$class'})):put(WhereHashMap, get(allbinary_java:static_key('StreetAddressData', 'ID')), (get({Index, '$class'})):toString(Index)),
            'AbSqlBean':deleteWhere(This, WhereHashMap),
            case (fun(Target_N66570) -> (get({Target_N66570, '$class'})):contains(Target_N66570, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, "remove");
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66696) -> (get({Target_N66696, '$class'})):contains(Target_N66696, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "remove", E);
                false -> ok
            end
        end.

add(This, Address) ->
        (get({This, '$class'})):add(This, Address, get({'TableDataFactory':getInstance(), 'INTEGER_MAX_VALUE_STRING'})).

add(This, Address, Index) when (is_list(Index) orelse Index =:= undefined) ->
        try
            Values = 'BasicArrayListD':new(),
            (get({Values, '$class'})):add(Values, Index),
            (get({Values, '$class'})):add(Values, get({This, userName})),
            (get({Values, '$class'})):add(Values, get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            (get({Values, '$class'})):add(Values, (get({Address, '$class'})):getName(Address)),
            (get({Values, '$class'})):add(Values, (get({Address, '$class'})):getStreet(Address)),
            (get({Values, '$class'})):add(Values, (get({Address, '$class'})):getCity(Address)),
            (get({Values, '$class'})):add(Values, (get({Address, '$class'})):getState(Address)),
            (get({Values, '$class'})):add(Values, (get({Address, '$class'})):getCode(Address)),
            (get({Values, '$class'})):add(Values, (get({Address, '$class'})):getCountry(Address)),
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N67437) -> (get({Target_N67437, '$class'})):toString(Target_N67437) end)((get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            (get({Values, '$class'})):add(Values, Time),
            'AbSqlBean':insert(This, Values),
            (get({This, '$class'})):setDefault(This, (get({This, '$class'})):getLastId(This)),
            case (fun(Target_N67580) -> (get({Target_N67580, '$class'})):contains(Target_N67580, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, "add");
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67706) -> (get({Target_N67706, '$class'})):contains(Target_N67706, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "add", E);
                false -> ok
            end
        end;
add(This, Argument1, Argument2) ->
    'AbSqlBean':add(This, Argument1, Argument2).

update(This, Address) ->
        try
            AddressHashMap = (get({Address, '$class'})):toHashMap(Address),
            WhereKeyValuePairs = (fun(Target_N67971) -> (get({Target_N67971, '$class'})):createHashMap(Target_N67971) end)('StdUtil':getInstance()),
            (get({WhereKeyValuePairs, '$class'})):put(WhereKeyValuePairs, get(allbinary_java:static_key('StreetAddressData', 'ID')), (get({Address, '$class'})):getId(Address)),
            (get({WhereKeyValuePairs, '$class'})):put(WhereKeyValuePairs, get(allbinary_java:static_key('UserData', 'USERNAME')), get({This, userName})),
            'AbSqlBean':updateWhere(This, WhereKeyValuePairs, AddressHashMap),
            (get({This, '$class'})):setDefault(This, (get({Address, '$class'})):getId(Address)),
            case (fun(Target_N68191) -> (get({Target_N68191, '$class'})):contains(Target_N68191, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, "update");
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68317) -> (get({Target_N68317, '$class'})):contains(Target_N68317, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "add", E);
                false -> ok
            end
        end.

getLastId(This) ->
        'AbSqlBean':getLargestIntegerInColumnWhere(This, get(allbinary_java:static_key('StreetAddressData', 'ID')), get(allbinary_java:static_key('UserData', 'USERNAME')), get({This, userName})).

get(This) ->
        try
        try
            StreetAddressVector = 'BasicArrayListD':new(),
            KeyAndValue = (fun(Target_N68649) -> (get({Target_N68649, '$class'})):createHashMap(Target_N68649) end)('StdUtil':getInstance()),
            (get({KeyAndValue, '$class'})):put(KeyAndValue, get(allbinary_java:static_key('UserData', 'USERNAME')), get({This, userName})),
            AddressList = 'AbSqlBean':getRows(This, KeyAndValue),
            Size = (get({AddressList, '$class'})):size(AddressList),
            lists:foreach(fun(Index) ->
                AddressHashMap = (get({AddressList, '$class'})):get(AddressList, Index),
                StreetAddress = 'StreetAddress':new(AddressHashMap),
                case (StreetAddress =/= undefined) of
                    true ->
                    (get({StreetAddressVector, '$class'})):add(StreetAddressVector, StreetAddress);
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            throw({'$return', StreetAddressVector})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69109) -> (get({Target_N69109, '$class'})):contains(Target_N69109, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), 'GET'}), E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

get(This, Index) ->
        try
        try
            KeyAndValue = (fun(Target_N69325) -> (get({Target_N69325, '$class'})):createHashMap(Target_N69325) end)('StdUtil':getInstance()),
            (get({KeyAndValue, '$class'})):put(KeyAndValue, get(allbinary_java:static_key('UserData', 'USERNAME')), get({This, userName})),
            (get({KeyAndValue, '$class'})):put(KeyAndValue, get(allbinary_java:static_key('StreetAddressData', 'ID')), (get({Index, '$class'})):toString(Index)),
            AddressHashMap = 'AbSqlBean':getRow(This, KeyAndValue),
            case (AddressHashMap =/= undefined) of
                true ->
                throw({'$return', 'StreetAddress':new(AddressHashMap)});
                false ->
                throw({'$return', undefined})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69606) -> (get({Target_N69606, '$class'})):contains(Target_N69606, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), 'GET'}), E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getDefault(This) ->
        try
        try
            put({local, addressHashMap}, (fun(Target_N69838) -> (get({Target_N69838, '$class'})):createHashMap(Target_N69838) end)('StdUtil':getInstance())),
            UpdateKeyAndValue = (fun(Target_N69889) -> (get({Target_N69889, '$class'})):createHashMap(Target_N69889) end)('StdUtil':getInstance()),
            (get({UpdateKeyAndValue, '$class'})):put(UpdateKeyAndValue, get(allbinary_java:static_key('StreetAddressData', 'DEFAULT')), get(allbinary_java:static_key('StreetAddressData', 'DEFAULT'))),
            (get({UpdateKeyAndValue, '$class'})):put(UpdateKeyAndValue, get(allbinary_java:static_key('UserData', 'USERNAME')), get({This, userName})),
            put({local, addressHashMap}, 'AbSqlBean':getRow(This, UpdateKeyAndValue)),
            case (get({local, addressHashMap}) =/= undefined) of
                true ->
                StreetAddress = 'StreetAddress':new(get({local, addressHashMap})),
                case (fun(Target_N70263) -> (get({Target_N70263, '$class'})):contains(Target_N70263, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, "getDefault");
                    false -> ok
                end,
                throw({'$return', StreetAddress});
                false ->
                case (fun(Target_N70100) -> (get({Target_N70100, '$class'})):contains(Target_N70100, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "No Default Address Found", This, "getDefault");
                    false -> ok
                end,
                throw({'$return', undefined})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70404) -> (get({Target_N70404, '$class'})):contains(Target_N70404, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "getDefault", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setDefault(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
            UpdateKeyAndValue = (fun(Target_N70601) -> (get({Target_N70601, '$class'})):createHashMap(Target_N70601) end)('StdUtil':getInstance()),
            WhereKeyAndValue = (fun(Target_N70652) -> (get({Target_N70652, '$class'})):createHashMap(Target_N70652) end)('StdUtil':getInstance()),
            (get({WhereKeyAndValue, '$class'})):put(WhereKeyAndValue, get(allbinary_java:static_key('UserData', 'USERNAME')), get({This, userName})),
            StreetAddress = (get({This, '$class'})):getDefault(This),
            case (StreetAddress =/= undefined) of
                true ->
                (get({UpdateKeyAndValue, '$class'})):put(UpdateKeyAndValue, get(allbinary_java:static_key('StreetAddressData', 'DEFAULT')), get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
                (get({WhereKeyAndValue, '$class'})):put(WhereKeyAndValue, get(allbinary_java:static_key('StreetAddressData', 'ID')), (get({StreetAddress, '$class'})):getId(StreetAddress)),
                'AbSqlBean':updateWhere(This, WhereKeyAndValue, UpdateKeyAndValue);
                false -> ok
            end,
            (get({WhereKeyAndValue, '$class'})):put(WhereKeyAndValue, get(allbinary_java:static_key('StreetAddressData', 'ID')), Value),
            (get({UpdateKeyAndValue, '$class'})):put(UpdateKeyAndValue, get(allbinary_java:static_key('StreetAddressData', 'DEFAULT')), get(allbinary_java:static_key('StreetAddressData', 'DEFAULT'))),
            'AbSqlBean':updateWhere(This, WhereKeyAndValue, UpdateKeyAndValue),
            case (fun(Target_N71106) -> (get({Target_N71106, '$class'})):contains(Target_N71106, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, "setDefault");
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71232) -> (get({Target_N71232, '$class'})):contains(Target_N71232, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "setShippingAddress", E);
                false -> ok
            end
        end;
setDefault(This, Argument1) ->
    'AbSqlBean':setDefault(This, Argument1).

getUserName(This) ->
        get({This, userName}).

createTableStatement(This) ->
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N71505) -> (get({Target_N71505, '$class'})):append(Target_N71505, get({get({This, sqlStrings}), 'END'})) end)((fun(Target_N71512) -> (get({Target_N71512, '$class'})):append(Target_N71512, get(allbinary_java:static_key('StreetAddressData', 'ID'))) end)((fun(Target_N71519) -> (get({Target_N71519, '$class'})):append(Target_N71519, get({get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N71526) -> (get({Target_N71526, '$class'})):append(Target_N71526, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N71533) -> (get({Target_N71533, '$class'})):append(Target_N71533, get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N71540) -> (get({Target_N71540, '$class'})):append(Target_N71540, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71547) -> (get({Target_N71547, '$class'})):append(Target_N71547, get(allbinary_java:static_key('StreetAddressData', 'COUNTRY'))) end)((fun(Target_N71554) -> (get({Target_N71554, '$class'})):append(Target_N71554, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71561) -> (get({Target_N71561, '$class'})):append(Target_N71561, get(allbinary_java:static_key('StreetAddressData', 'CODE'))) end)((fun(Target_N71568) -> (get({Target_N71568, '$class'})):append(Target_N71568, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71575) -> (get({Target_N71575, '$class'})):append(Target_N71575, get(allbinary_java:static_key('StreetAddressData', 'STATE'))) end)((fun(Target_N71582) -> (get({Target_N71582, '$class'})):append(Target_N71582, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71589) -> (get({Target_N71589, '$class'})):append(Target_N71589, get(allbinary_java:static_key('StreetAddressData', 'CITY'))) end)((fun(Target_N71596) -> (get({Target_N71596, '$class'})):append(Target_N71596, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71603) -> (get({Target_N71603, '$class'})):append(Target_N71603, get(allbinary_java:static_key('StreetAddressData', 'STREET'))) end)((fun(Target_N71610) -> (get({Target_N71610, '$class'})):append(Target_N71610, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N71617) -> (get({Target_N71617, '$class'})):append(Target_N71617, get(allbinary_java:static_key('StreetAddressData', 'NAME'))) end)((fun(Target_N71624) -> (get({Target_N71624, '$class'})):append(Target_N71624, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N71631) -> (get({Target_N71631, '$class'})):append(Target_N71631, get(allbinary_java:static_key('StreetAddressData', 'DEFAULT'))) end)((fun(Target_N71638) -> (get({Target_N71638, '$class'})):append(Target_N71638, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N71645) -> (get({Target_N71645, '$class'})):append(Target_N71645, get(allbinary_java:static_key('UserData', 'USERNAME'))) end)((fun(Target_N71652) -> (get({Target_N71652, '$class'})):append(Target_N71652, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL'})) end)((fun(Target_N71659) -> (get({Target_N71659, '$class'})):append(Target_N71659, get(allbinary_java:static_key('StreetAddressData', 'ID'))) end)((fun(Target_N71666) -> (get({Target_N71666, '$class'})):append(Target_N71666, get({get({This, sqlStrings}), 'START'})) end)((fun(Target_N71673) -> (get({Target_N71673, '$class'})):append(Target_N71673, (get({This, '$class'})):getTableName(This)) end)((get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'CREATE_TABLE'}))))))))))))))))))))))))))),
        (get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (get({This, '$class'})):createTableStatement(This)).

drop(This) ->
        'AbSqlBean':dropTable(This).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

