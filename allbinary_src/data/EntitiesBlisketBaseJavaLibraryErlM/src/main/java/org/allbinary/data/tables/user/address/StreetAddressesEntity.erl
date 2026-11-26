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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, userName, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'UserDbInitInfo':new()),
        init_fields(This).

new(UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, UserName),
    This.

'$init'(This, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        'AbSqlBean':'$init'(This, 'UserDbInitInfo':new()),
        init_fields(This),
        erlang:put({This, userName}, UserName).

remove(This, Index) ->
        try
            WhereHashMap = (fun(Target_N66384) -> (erlang:get({Target_N66384, '$class'})):createHashMap(Target_N66384) end)('StdUtil':getInstance()),
            (erlang:get({WhereHashMap, '$class'})):put(WhereHashMap, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), erlang:get({This, userName})),
            (erlang:get({WhereHashMap, '$class'})):put(WhereHashMap, erlang:get(allbinary_java:static_key('StreetAddressData', 'ID')), (erlang:get({Index, '$class'})):toString(Index)),
            'AbSqlBean':deleteWhere(This, WhereHashMap),
            case (fun(Target_N66570) -> (erlang:get({Target_N66570, '$class'})):contains(Target_N66570, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66629) -> (erlang:get({Target_N66629, '$class'})):putF(Target_N66629, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, "remove") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66696) -> (erlang:get({Target_N66696, '$class'})):contains(Target_N66696, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66755) -> (erlang:get({Target_N66755, '$class'})):put(Target_N66755, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "remove", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

add(This, Address) ->
        (erlang:get({This, '$class'})):add(This, Address, erlang:get({'TableDataFactory':getInstance(), 'INTEGER_MAX_VALUE_STRING'})).

add(This, Address, Index) when (is_list(Index) orelse Index =:= undefined) ->
        try
            Values = 'BasicArrayListD':new(),
            (erlang:get({Values, '$class'})):add(Values, Index),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, userName})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            (erlang:get({Values, '$class'})):add(Values, (erlang:get({Address, '$class'})):getName(Address)),
            (erlang:get({Values, '$class'})):add(Values, (erlang:get({Address, '$class'})):getStreet(Address)),
            (erlang:get({Values, '$class'})):add(Values, (erlang:get({Address, '$class'})):getCity(Address)),
            (erlang:get({Values, '$class'})):add(Values, (erlang:get({Address, '$class'})):getState(Address)),
            (erlang:get({Values, '$class'})):add(Values, (erlang:get({Address, '$class'})):getCode(Address)),
            (erlang:get({Values, '$class'})):add(Values, (erlang:get({Address, '$class'})):getCountry(Address)),
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N67437) -> (erlang:get({Target_N67437, '$class'})):toString(Target_N67437) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            (erlang:get({Values, '$class'})):add(Values, Time),
            'AbSqlBean':insert(This, Values),
            (erlang:get({This, '$class'})):setDefault(This, (erlang:get({This, '$class'})):getLastId(This)),
            case (fun(Target_N67580) -> (erlang:get({Target_N67580, '$class'})):contains(Target_N67580, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67639) -> (erlang:get({Target_N67639, '$class'})):putF(Target_N67639, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, "add") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67706) -> (erlang:get({Target_N67706, '$class'})):contains(Target_N67706, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67765) -> (erlang:get({Target_N67765, '$class'})):put(Target_N67765, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "add", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
add(This, Argument1, Argument2) ->
    'AbSqlBean':add(This, Argument1, Argument2).

update(This, Address) ->
        try
            AddressHashMap = (erlang:get({Address, '$class'})):toHashMap(Address),
            WhereKeyValuePairs = (fun(Target_N67971) -> (erlang:get({Target_N67971, '$class'})):createHashMap(Target_N67971) end)('StdUtil':getInstance()),
            (erlang:get({WhereKeyValuePairs, '$class'})):put(WhereKeyValuePairs, erlang:get(allbinary_java:static_key('StreetAddressData', 'ID')), (erlang:get({Address, '$class'})):getId(Address)),
            (erlang:get({WhereKeyValuePairs, '$class'})):put(WhereKeyValuePairs, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), erlang:get({This, userName})),
            'AbSqlBean':updateWhere(This, WhereKeyValuePairs, AddressHashMap),
            (erlang:get({This, '$class'})):setDefault(This, (erlang:get({Address, '$class'})):getId(Address)),
            case (fun(Target_N68191) -> (erlang:get({Target_N68191, '$class'})):contains(Target_N68191, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68250) -> (erlang:get({Target_N68250, '$class'})):putF(Target_N68250, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, "update") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68317) -> (erlang:get({Target_N68317, '$class'})):contains(Target_N68317, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68376) -> (erlang:get({Target_N68376, '$class'})):put(Target_N68376, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "add", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

getLastId(This) ->
        'AbSqlBean':getLargestIntegerInColumnWhere(This, erlang:get(allbinary_java:static_key('StreetAddressData', 'ID')), erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), erlang:get({This, userName})).

get(This) ->
        try
        try
            StreetAddressVector = 'BasicArrayListD':new(),
            KeyAndValue = (fun(Target_N68649) -> (erlang:get({Target_N68649, '$class'})):createHashMap(Target_N68649) end)('StdUtil':getInstance()),
            (erlang:get({KeyAndValue, '$class'})):put(KeyAndValue, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), erlang:get({This, userName})),
            AddressList = 'AbSqlBean':getRows(This, KeyAndValue),
            Size = (erlang:get({AddressList, '$class'})):size(AddressList),
            lists:foreach(fun(Index) ->
                AddressHashMap = (erlang:get({AddressList, '$class'})):get(AddressList, Index),
                StreetAddress = 'StreetAddress':new(AddressHashMap),
                case (StreetAddress =/= undefined) of
                    true ->
                    (erlang:get({StreetAddressVector, '$class'})):add(StreetAddressVector, StreetAddress);
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            throw({'$return', StreetAddressVector})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69109) -> (erlang:get({Target_N69109, '$class'})):contains(Target_N69109, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69168) -> (erlang:get({Target_N69168, '$class'})):put(Target_N69168, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

get(This, Index) ->
        try
        try
            KeyAndValue = (fun(Target_N69325) -> (erlang:get({Target_N69325, '$class'})):createHashMap(Target_N69325) end)('StdUtil':getInstance()),
            (erlang:get({KeyAndValue, '$class'})):put(KeyAndValue, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), erlang:get({This, userName})),
            (erlang:get({KeyAndValue, '$class'})):put(KeyAndValue, erlang:get(allbinary_java:static_key('StreetAddressData', 'ID')), (erlang:get({Index, '$class'})):toString(Index)),
            AddressHashMap = 'AbSqlBean':getRow(This, KeyAndValue),
            case (AddressHashMap =/= undefined) of
                true ->
                throw({'$return', 'StreetAddress':new(AddressHashMap)});
                false ->
                throw({'$return', undefined})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69606) -> (erlang:get({Target_N69606, '$class'})):contains(Target_N69606, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69665) -> (erlang:get({Target_N69665, '$class'})):put(Target_N69665, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getDefault(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N69811', addressHashMap}, (fun(Target_N69838) -> (erlang:get({Target_N69838, '$class'})):createHashMap(Target_N69838) end)('StdUtil':getInstance())),
            UpdateKeyAndValue = (fun(Target_N69889) -> (erlang:get({Target_N69889, '$class'})):createHashMap(Target_N69889) end)('StdUtil':getInstance()),
            (erlang:get({UpdateKeyAndValue, '$class'})):put(UpdateKeyAndValue, erlang:get(allbinary_java:static_key('StreetAddressData', 'DEFAULT')), erlang:get(allbinary_java:static_key('StreetAddressData', 'DEFAULT'))),
            (erlang:get({UpdateKeyAndValue, '$class'})):put(UpdateKeyAndValue, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), erlang:get({This, userName})),
            erlang:put({local, ?MODULE, 'N69811', addressHashMap}, 'AbSqlBean':getRow(This, UpdateKeyAndValue)),
            case (erlang:get({local, ?MODULE, 'N69811', addressHashMap}) =/= undefined) of
                true ->
                StreetAddress = 'StreetAddress':new(erlang:get({local, ?MODULE, 'N69811', addressHashMap})),
                case (fun(Target_N70263) -> (erlang:get({Target_N70263, '$class'})):contains(Target_N70263, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N70322) -> (erlang:get({Target_N70322, '$class'})):putF(Target_N70322, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, "getDefault") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', StreetAddress});
                false ->
                case (fun(Target_N70100) -> (erlang:get({Target_N70100, '$class'})):contains(Target_N70100, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N70159) -> (erlang:get({Target_N70159, '$class'})):putF(Target_N70159, "No Default Address Found", This, "getDefault") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', undefined})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70404) -> (erlang:get({Target_N70404, '$class'})):contains(Target_N70404, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70463) -> (erlang:get({Target_N70463, '$class'})):put(Target_N70463, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "getDefault", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setDefault(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
            UpdateKeyAndValue = (fun(Target_N70601) -> (erlang:get({Target_N70601, '$class'})):createHashMap(Target_N70601) end)('StdUtil':getInstance()),
            WhereKeyAndValue = (fun(Target_N70652) -> (erlang:get({Target_N70652, '$class'})):createHashMap(Target_N70652) end)('StdUtil':getInstance()),
            (erlang:get({WhereKeyAndValue, '$class'})):put(WhereKeyAndValue, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), erlang:get({This, userName})),
            StreetAddress = (erlang:get({This, '$class'})):getDefault(This),
            case (StreetAddress =/= undefined) of
                true ->
                (erlang:get({UpdateKeyAndValue, '$class'})):put(UpdateKeyAndValue, erlang:get(allbinary_java:static_key('StreetAddressData', 'DEFAULT')), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
                (erlang:get({WhereKeyAndValue, '$class'})):put(WhereKeyAndValue, erlang:get(allbinary_java:static_key('StreetAddressData', 'ID')), (erlang:get({StreetAddress, '$class'})):getId(StreetAddress)),
                'AbSqlBean':updateWhere(This, WhereKeyAndValue, UpdateKeyAndValue);
                false -> ok
            end,
            (erlang:get({WhereKeyAndValue, '$class'})):put(WhereKeyAndValue, erlang:get(allbinary_java:static_key('StreetAddressData', 'ID')), Value),
            (erlang:get({UpdateKeyAndValue, '$class'})):put(UpdateKeyAndValue, erlang:get(allbinary_java:static_key('StreetAddressData', 'DEFAULT')), erlang:get(allbinary_java:static_key('StreetAddressData', 'DEFAULT'))),
            'AbSqlBean':updateWhere(This, WhereKeyAndValue, UpdateKeyAndValue),
            case (fun(Target_N71106) -> (erlang:get({Target_N71106, '$class'})):contains(Target_N71106, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71165) -> (erlang:get({Target_N71165, '$class'})):putF(Target_N71165, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, "setDefault") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71232) -> (erlang:get({Target_N71232, '$class'})):contains(Target_N71232, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71291) -> (erlang:get({Target_N71291, '$class'})):put(Target_N71291, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "setShippingAddress", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
setDefault(This, Argument1) ->
    'AbSqlBean':setDefault(This, Argument1).

getUserName(This) ->
        erlang:get({This, userName}).

createTableStatement(This) ->
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N71505) -> (erlang:get({Target_N71505, '$class'})):append(Target_N71505, erlang:get({erlang:get({This, sqlStrings}), 'END'})) end)((fun(Target_N71512) -> (erlang:get({Target_N71512, '$class'})):append(Target_N71512, erlang:get(allbinary_java:static_key('StreetAddressData', 'ID'))) end)((fun(Target_N71519) -> (erlang:get({Target_N71519, '$class'})):append(Target_N71519, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N71526) -> (erlang:get({Target_N71526, '$class'})):append(Target_N71526, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N71533) -> (erlang:get({Target_N71533, '$class'})):append(Target_N71533, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N71540) -> (erlang:get({Target_N71540, '$class'})):append(Target_N71540, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71547) -> (erlang:get({Target_N71547, '$class'})):append(Target_N71547, erlang:get(allbinary_java:static_key('StreetAddressData', 'COUNTRY'))) end)((fun(Target_N71554) -> (erlang:get({Target_N71554, '$class'})):append(Target_N71554, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71561) -> (erlang:get({Target_N71561, '$class'})):append(Target_N71561, erlang:get(allbinary_java:static_key('StreetAddressData', 'CODE'))) end)((fun(Target_N71568) -> (erlang:get({Target_N71568, '$class'})):append(Target_N71568, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71575) -> (erlang:get({Target_N71575, '$class'})):append(Target_N71575, erlang:get(allbinary_java:static_key('StreetAddressData', 'STATE'))) end)((fun(Target_N71582) -> (erlang:get({Target_N71582, '$class'})):append(Target_N71582, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71589) -> (erlang:get({Target_N71589, '$class'})):append(Target_N71589, erlang:get(allbinary_java:static_key('StreetAddressData', 'CITY'))) end)((fun(Target_N71596) -> (erlang:get({Target_N71596, '$class'})):append(Target_N71596, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71603) -> (erlang:get({Target_N71603, '$class'})):append(Target_N71603, erlang:get(allbinary_java:static_key('StreetAddressData', 'STREET'))) end)((fun(Target_N71610) -> (erlang:get({Target_N71610, '$class'})):append(Target_N71610, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N71617) -> (erlang:get({Target_N71617, '$class'})):append(Target_N71617, erlang:get(allbinary_java:static_key('StreetAddressData', 'NAME'))) end)((fun(Target_N71624) -> (erlang:get({Target_N71624, '$class'})):append(Target_N71624, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N71631) -> (erlang:get({Target_N71631, '$class'})):append(Target_N71631, erlang:get(allbinary_java:static_key('StreetAddressData', 'DEFAULT'))) end)((fun(Target_N71638) -> (erlang:get({Target_N71638, '$class'})):append(Target_N71638, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N71645) -> (erlang:get({Target_N71645, '$class'})):append(Target_N71645, erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))) end)((fun(Target_N71652) -> (erlang:get({Target_N71652, '$class'})):append(Target_N71652, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL'})) end)((fun(Target_N71659) -> (erlang:get({Target_N71659, '$class'})):append(Target_N71659, erlang:get(allbinary_java:static_key('StreetAddressData', 'ID'))) end)((fun(Target_N71666) -> (erlang:get({Target_N71666, '$class'})):append(Target_N71666, erlang:get({erlang:get({This, sqlStrings}), 'START'})) end)((fun(Target_N71673) -> (erlang:get({Target_N71673, '$class'})):append(Target_N71673, (erlang:get({This, '$class'})):getTableName(This)) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'}))))))))))))))))))))))))))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)).

drop(This) ->
        'AbSqlBean':dropTable(This).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

