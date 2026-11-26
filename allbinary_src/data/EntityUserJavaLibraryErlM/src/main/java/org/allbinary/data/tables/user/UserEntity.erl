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
% package org.allbinary.data.tables.user
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.UserDbInitInfo
% import org.allbinary.business.user.CreateUserFactory
% import org.allbinary.business.user.UserData
% import org.allbinary.business.user.UserInterface
% import org.allbinary.business.user.modules.User
% import org.allbinary.business.user.role.UserRole
% import org.allbinary.business.user.role.UserRoleData
% import org.allbinary.business.user.role.UserRoleFactory
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.control.crypt.SuperCrypt
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('UserEntity').
-allbinary_package('org.allbinary.data.tables.user').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UserEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['UserEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, tableName}, "user"),
    erlang:put({This, 'COMMAND_SUCCESS_FOR_USER'}, "Command Success for user: "),
    erlang:put({This, 'PASSWORD_LABEL'}, " Password: "),
    erlang:put({This, 'EQUALS'}, "=="),
    erlang:put({This, 'COMMAND_SUCCESS_BUT_LOGIN_FAILED'}, "Command Success but login failed for user: "),
    erlang:put({This, 'INVALID_PASSWORD_LABEL'}, " Password: \n\""),
    erlang:put({This, 'NOT_EQUAL'}, "\"!=\""),
    erlang:put({This, 'END_QUOTES'}, erlang:get({'CommonSeps':getInstance(), 'QUOTE'})),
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

insert(This, Values) ->
        try
            'AbSqlBean':insert(This, Values),
            case (fun(Target_N66845) -> (erlang:get({Target_N66845, '$class'})):contains(Target_N66845, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66904) -> (erlang:get({Target_N66904, '$class'})):putF(Target_N66904, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT'))) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66975) -> (erlang:get({Target_N66975, '$class'})):contains(Target_N66975, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67034) -> (erlang:get({Target_N67034, '$class'})):put(Target_N67034, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

% throws Exception
getAdministrators(This) ->
        (erlang:get({This, '$class'})):getUsersWithRole(This, erlang:get({'UserRoleFactory':getInstance(), 'ADMINISTRATOR'})).

% throws Exception
getStoreManagers(This, StoreFrontInterface) ->
        KeysAndValues = (fun(Target_N67259) -> (erlang:get({Target_N67259, '$class'})):createHashMap(Target_N67259) end)('StdUtil':getInstance()),
        UsersVector = 'BasicArrayListD':new(),
        (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, (fun(Target_N67358) -> (erlang:get({Target_N67358, '$class'})):toString(Target_N67358) end)(erlang:get(allbinary_java:static_key('UserRoleData', 'NAME'))), (fun(Target_N67382) -> (erlang:get({Target_N67382, '$class'})):toString(Target_N67382) end)(erlang:get({'UserRoleFactory':getInstance(), 'STOREMANAGER'}))),
        (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get(allbinary_java:static_key('UserData', 'PERMISSIONS')), (erlang:get({StoreFrontInterface, '$class'})):getName(StoreFrontInterface)),
        UsersHashMapVector = 'AbSqlBean':getRows(This, KeysAndValues),
        Size = (erlang:get({UsersHashMapVector, '$class'})):size(UsersHashMapVector),
        lists:foreach(fun(I) ->
            UserHashMap = (erlang:get({UsersHashMapVector, '$class'})):get(UsersHashMapVector, I),
            case (UserHashMap =/= undefined) of
                true ->
                (erlang:get({UsersVector, '$class'})):add(UsersVector, 'User':new(UserHashMap));
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        UsersVector.

% throws Exception
getCustomers(This) ->
        (erlang:get({This, '$class'})):getUsersWithRole(This, erlang:get({'UserRoleFactory':getInstance(), 'CUSTOMER'})).

% throws Exception
getUsersWithRole(This, UserRole) ->
        KeysAndValues = (fun(Target_N67933) -> (erlang:get({Target_N67933, '$class'})):createHashMap(Target_N67933) end)('StdUtil':getInstance()),
        UsersVector = 'BasicArrayListD':new(),
        (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, (fun(Target_N68032) -> (erlang:get({Target_N68032, '$class'})):toString(Target_N68032) end)(erlang:get(allbinary_java:static_key('UserRoleData', 'NAME'))), (erlang:get({UserRole, '$class'})):toString(UserRole)),
        UsersHashMapVector = 'AbSqlBean':getRows(This, KeysAndValues),
        Size = (erlang:get({UsersHashMapVector, '$class'})):size(UsersHashMapVector),
        lists:foreach(fun(Index) ->
            UserHashMap = (erlang:get({UsersHashMapVector, '$class'})):get(UsersHashMapVector, Index),
            case (UserHashMap =/= undefined) of
                true ->
                (erlang:get({UsersVector, '$class'})):add(UsersVector, 'User':new(UserHashMap));
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        UsersVector.

% throws Exception
getUsers(This, StoreFrontInterface) ->
        KeysAndValues = (fun(Target_N68460) -> (erlang:get({Target_N68460, '$class'})):createHashMap(Target_N68460) end)('StdUtil':getInstance()),
        UsersVector = 'BasicArrayListD':new(),
        (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), (erlang:get({StoreFrontInterface, '$class'})):getName(StoreFrontInterface)),
        UsersHashMapVector = 'AbSqlBean':getRows(This, KeysAndValues),
        Size = (erlang:get({UsersHashMapVector, '$class'})):size(UsersHashMapVector),
        lists:foreach(fun(Index) ->
            UserHashMap = (erlang:get({UsersHashMapVector, '$class'})):get(UsersHashMapVector, Index),
            case (UserHashMap =/= undefined) of
                true ->
                (erlang:get({UsersVector, '$class'})):add(UsersVector, 'User':new(UserHashMap));
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        UsersVector.

% throws Exception
getUser(This, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        try
        Row = (fun(Target_N68987) -> (erlang:get({Target_N68987, '$class'})):createHashMap(Target_N68987) end)('StdUtil':getInstance()),
        (erlang:get({Row, '$class'})):put(Row, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), UserName),
        UserHashMap = 'AbSqlBean':getRow(This, Row),
        case (UserHashMap =/= undefined) of
            true ->
            throw({'$return', 'CreateUserFactory':getInstance(UserHashMap)});
            false ->
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getUser(This, Argument1) ->
    'AbSqlBean':getUser(This, Argument1).

deleteWhere(This, Key, Value) when (is_list(Key) orelse Key =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
        try
            'AbSqlBean':deleteWhere(This, Key, Value),
            case (fun(Target_N69301) -> (erlang:get({Target_N69301, '$class'})):contains(Target_N69301, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69360) -> (erlang:get({Target_N69360, '$class'})):putF(Target_N69360, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, "deleteWhere") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69427) -> (erlang:get({Target_N69427, '$class'})):contains(Target_N69427, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69486) -> (erlang:get({Target_N69486, '$class'})):put(Target_N69486, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "deleteWhere", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
deleteWhere(This, Argument1, Argument2) ->
    'AbSqlBean':deleteWhere(This, Argument1, Argument2).

login(This, UserName, Password) when (is_list(UserName) orelse UserName =:= undefined), (is_list(Password) orelse Password =:= undefined) ->
        try
        try
            erlang:put({local, ?MODULE, 'N69622', isUserNameAndPasswordCorrect}, 0),
            Result = 'AbSqlBean':getField(This, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), UserName, erlang:get(allbinary_java:static_key('UserData', 'PASSWORD'))),
            Encryption = 'AbSqlBean':getField(This, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), UserName, erlang:get({'EntryData':getInstance(), 'ENCRYPTION'})),
            case ((Encryption =/= undefined) andalso ((erlang:get({Encryption, '$class'})):compareTo(Encryption, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})) =/= 0)) of
                true ->
                erlang:put({local, ?MODULE, 'N69622', isUserNameAndPasswordCorrect}, (erlang:get({Result, '$class'})):compareTo(Result, (fun(Target_N70086) -> (erlang:get({Target_N70086, '$class'})):encrypt(Target_N70086, Password) end)('SuperCrypt':new((erlang:get({Encryption, '$class'})):intValue(Encryption)))));
                false ->
                case (fun(Target_N69914) -> (erlang:get({Target_N69914, '$class'})):contains(Target_N69914, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N69973) -> (erlang:get({Target_N69973, '$class'})):putF(Target_N69973, allbinary_java:string_concat([allbinary_java:string_concat(["Command Success but login failed for user: ", UserName]), " because user did not exist"]), This, "login") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', erlang:get(allbinary_java:static_key('GLOBALS2', 'LOGINFAILED'))})
            end,
            case (erlang:get({local, ?MODULE, 'N69622', isUserNameAndPasswordCorrect}) =:= 0) of
                true ->
                case (fun(Target_N70647) -> (erlang:get({Target_N70647, '$class'})):contains(Target_N70647, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N69622', stringBuffer}, 'StringMaker':new()),
                    (fun(Target_N70745) -> (erlang:get({Target_N70745, '$class'})):append(Target_N70745, erlang:get({This, 'COMMAND_SUCCESS_FOR_USER'})) end)(erlang:get({local, ?MODULE, 'N69622', stringBuffer})),
                    (fun(Target_N70779) -> (erlang:get({Target_N70779, '$class'})):append(Target_N70779, UserName) end)(erlang:get({local, ?MODULE, 'N69622', stringBuffer})),
                    (fun(Target_N70810) -> (erlang:get({Target_N70810, '$class'})):append(Target_N70810, erlang:get({This, 'PASSWORD_LABEL'})) end)(erlang:get({local, ?MODULE, 'N69622', stringBuffer})),
                    (fun(Target_N70844) -> (erlang:get({Target_N70844, '$class'})):append(Target_N70844, Password) end)(erlang:get({local, ?MODULE, 'N69622', stringBuffer})),
                    (fun(Target_N70875) -> (erlang:get({Target_N70875, '$class'})):append(Target_N70875, erlang:get({This, 'EQUALS'})) end)(erlang:get({local, ?MODULE, 'N69622', stringBuffer})),
                    (fun(Target_N70909) -> (erlang:get({Target_N70909, '$class'})):append(Target_N70909, Result) end)(erlang:get({local, ?MODULE, 'N69622', stringBuffer})),
                    (fun(Target_N70940) -> (erlang:get({Target_N70940, '$class'})):putF(Target_N70940, (fun(Target_N70960) -> (erlang:get({Target_N70960, '$class'})):toString(Target_N70960) end)(erlang:get({local, ?MODULE, 'N69622', stringBuffer})), This, "login") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', erlang:get(allbinary_java:static_key('GLOBALS2', 'LOGINSUCCESS'))});
                false ->
                case (fun(Target_N70184) -> (erlang:get({Target_N70184, '$class'})):contains(Target_N70184, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N69622', stringBuffer}, 'StringMaker':new()),
                    (fun(Target_N70282) -> (erlang:get({Target_N70282, '$class'})):append(Target_N70282, erlang:get({This, 'COMMAND_SUCCESS_BUT_LOGIN_FAILED'})) end)(erlang:get({local, ?MODULE, 'N69622', stringBuffer})),
                    (fun(Target_N70316) -> (erlang:get({Target_N70316, '$class'})):append(Target_N70316, UserName) end)(erlang:get({local, ?MODULE, 'N69622', stringBuffer})),
                    (fun(Target_N70347) -> (erlang:get({Target_N70347, '$class'})):append(Target_N70347, erlang:get({This, 'INVALID_PASSWORD_LABEL'})) end)(erlang:get({local, ?MODULE, 'N69622', stringBuffer})),
                    (fun(Target_N70381) -> (erlang:get({Target_N70381, '$class'})):append(Target_N70381, (fun(Target_N70398) -> (erlang:get({Target_N70398, '$class'})):encrypt(Target_N70398, Password) end)('SuperCrypt':new((erlang:get({Encryption, '$class'})):intValue(Encryption)))) end)(erlang:get({local, ?MODULE, 'N69622', stringBuffer})),
                    (fun(Target_N70469) -> (erlang:get({Target_N70469, '$class'})):append(Target_N70469, erlang:get({This, 'NOT_EQUAL'})) end)(erlang:get({local, ?MODULE, 'N69622', stringBuffer})),
                    (fun(Target_N70503) -> (erlang:get({Target_N70503, '$class'})):append(Target_N70503, Result) end)(erlang:get({local, ?MODULE, 'N69622', stringBuffer})),
                    (fun(Target_N70534) -> (erlang:get({Target_N70534, '$class'})):append(Target_N70534, erlang:get({This, 'END_QUOTES'})) end)(erlang:get({local, ?MODULE, 'N69622', stringBuffer})),
                    (fun(Target_N70568) -> (erlang:get({Target_N70568, '$class'})):putF(Target_N70568, (fun(Target_N70588) -> (erlang:get({Target_N70588, '$class'})):toString(Target_N70588) end)(erlang:get({local, ?MODULE, 'N69622', stringBuffer})), This, "login") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', erlang:get(allbinary_java:static_key('GLOBALS2', 'LOGINFAILED'))})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71027) -> (erlang:get({Target_N71027, '$class'})):contains(Target_N71027, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71086) -> (erlang:get({Target_N71086, '$class'})):put(Target_N71086, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "login", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
login(This, Argument1, Argument2) ->
    'AbSqlBean':login(This, Argument1, Argument2).

update(This, UserName, UpdatedValues) when (is_list(UserName) orelse UserName =:= undefined) ->
        'AbSqlBean':updateWhere(This, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), UserName, UpdatedValues);
update(This, Argument1, Argument2) ->
    'AbSqlBean':update(This, Argument1, Argument2).

dropTables(This) ->
        'AbSqlBean':dropTable(This).

createTableStatement(This) ->
        EntryData = 'EntryData':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N71507) -> (erlang:get({Target_N71507, '$class'})):append(Target_N71507, erlang:get({erlang:get({This, sqlStrings}), 'END'})) end)((fun(Target_N71514) -> (erlang:get({Target_N71514, '$class'})):append(Target_N71514, erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))) end)((fun(Target_N71521) -> (erlang:get({Target_N71521, '$class'})):append(Target_N71521, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N71528) -> (erlang:get({Target_N71528, '$class'})):append(Target_N71528, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N71535) -> (erlang:get({Target_N71535, '$class'})):append(Target_N71535, erlang:get({EntryData, 'LASTMODIFIED'})) end)((fun(Target_N71542) -> (erlang:get({Target_N71542, '$class'})):append(Target_N71542, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N71549) -> (erlang:get({Target_N71549, '$class'})):append(Target_N71549, erlang:get({EntryData, 'TIMECREATED'})) end)((fun(Target_N71556) -> (erlang:get({Target_N71556, '$class'})):append(Target_N71556, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71563) -> (erlang:get({Target_N71563, '$class'})):append(Target_N71563, erlang:get({EntryData, 'ENABLE'})) end)((fun(Target_N71570) -> (erlang:get({Target_N71570, '$class'})):append(Target_N71570, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N71577) -> (erlang:get({Target_N71577, '$class'})):append(Target_N71577, erlang:get(allbinary_java:static_key('UserData', 'PASSWORD'))) end)((fun(Target_N71584) -> (erlang:get({Target_N71584, '$class'})):append(Target_N71584, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71591) -> (erlang:get({Target_N71591, '$class'})):append(Target_N71591, erlang:get(allbinary_java:static_key('UserData', 'SECRET'))) end)((fun(Target_N71598) -> (erlang:get({Target_N71598, '$class'})):append(Target_N71598, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N71605) -> (erlang:get({Target_N71605, '$class'})):append(Target_N71605, erlang:get({EntryData, 'ENCRYPTION'})) end)((fun(Target_N71612) -> (erlang:get({Target_N71612, '$class'})):append(Target_N71612, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71619) -> (erlang:get({Target_N71619, '$class'})):append(Target_N71619, erlang:get(allbinary_java:static_key('UserData', 'PERMISSIONS'))) end)((fun(Target_N71626) -> (erlang:get({Target_N71626, '$class'})):append(Target_N71626, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})) end)((fun(Target_N71633) -> (erlang:get({Target_N71633, '$class'})):append(Target_N71633, erlang:get(allbinary_java:static_key('UserData', 'CONFIGURATION'))) end)((fun(Target_N71640) -> (erlang:get({Target_N71640, '$class'})):append(Target_N71640, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N71647) -> (erlang:get({Target_N71647, '$class'})):append(Target_N71647, (fun(Target_N72655) -> (erlang:get({Target_N72655, '$class'})):toString(Target_N72655) end)(erlang:get(allbinary_java:static_key('UserRoleData', 'NAME')))) end)((fun(Target_N71654) -> (erlang:get({Target_N71654, '$class'})):append(Target_N71654, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71661) -> (erlang:get({Target_N71661, '$class'})):append(Target_N71661, erlang:get(allbinary_java:static_key('UserData', 'FAX'))) end)((fun(Target_N71668) -> (erlang:get({Target_N71668, '$class'})):append(Target_N71668, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71675) -> (erlang:get({Target_N71675, '$class'})):append(Target_N71675, erlang:get(allbinary_java:static_key('UserData', 'ELECTRONICDEVICE'))) end)((fun(Target_N71682) -> (erlang:get({Target_N71682, '$class'})):append(Target_N71682, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71689) -> (erlang:get({Target_N71689, '$class'})):append(Target_N71689, erlang:get(allbinary_java:static_key('UserData', 'OTHERCONTACT'))) end)((fun(Target_N71696) -> (erlang:get({Target_N71696, '$class'})):append(Target_N71696, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71703) -> (erlang:get({Target_N71703, '$class'})):append(Target_N71703, erlang:get(allbinary_java:static_key('UserData', 'WORKPHONE'))) end)((fun(Target_N71710) -> (erlang:get({Target_N71710, '$class'})):append(Target_N71710, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71717) -> (erlang:get({Target_N71717, '$class'})):append(Target_N71717, erlang:get(allbinary_java:static_key('UserData', 'CELLPHONE'))) end)((fun(Target_N71724) -> (erlang:get({Target_N71724, '$class'})):append(Target_N71724, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71731) -> (erlang:get({Target_N71731, '$class'})):append(Target_N71731, erlang:get(allbinary_java:static_key('UserData', 'HOMEPHONE'))) end)((fun(Target_N71738) -> (erlang:get({Target_N71738, '$class'})):append(Target_N71738, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71745) -> (erlang:get({Target_N71745, '$class'})):append(Target_N71745, erlang:get(allbinary_java:static_key('UserData', 'SECONDARYEMAIL'))) end)((fun(Target_N71752) -> (erlang:get({Target_N71752, '$class'})):append(Target_N71752, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N71759) -> (erlang:get({Target_N71759, '$class'})):append(Target_N71759, erlang:get(allbinary_java:static_key('UserData', 'MAINEMAIL'))) end)((fun(Target_N71766) -> (erlang:get({Target_N71766, '$class'})):append(Target_N71766, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71773) -> (erlang:get({Target_N71773, '$class'})):append(Target_N71773, erlang:get(allbinary_java:static_key('UserData', 'POSITIONATCOMPANY'))) end)((fun(Target_N71780) -> (erlang:get({Target_N71780, '$class'})):append(Target_N71780, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71787) -> (erlang:get({Target_N71787, '$class'})):append(Target_N71787, erlang:get(allbinary_java:static_key('UserData', 'COMPANY'))) end)((fun(Target_N71794) -> (erlang:get({Target_N71794, '$class'})):append(Target_N71794, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71801) -> (erlang:get({Target_N71801, '$class'})):append(Target_N71801, erlang:get(allbinary_java:static_key('UserData', 'SUFFIXNAME'))) end)((fun(Target_N71808) -> (erlang:get({Target_N71808, '$class'})):append(Target_N71808, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71815) -> (erlang:get({Target_N71815, '$class'})):append(Target_N71815, erlang:get(allbinary_java:static_key('UserData', 'MIDDLENAME'))) end)((fun(Target_N71822) -> (erlang:get({Target_N71822, '$class'})):append(Target_N71822, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71829) -> (erlang:get({Target_N71829, '$class'})):append(Target_N71829, erlang:get(allbinary_java:static_key('UserData', 'LASTNAME'))) end)((fun(Target_N71836) -> (erlang:get({Target_N71836, '$class'})):append(Target_N71836, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71843) -> (erlang:get({Target_N71843, '$class'})):append(Target_N71843, erlang:get(allbinary_java:static_key('UserData', 'FIRSTNAME'))) end)((fun(Target_N71850) -> (erlang:get({Target_N71850, '$class'})):append(Target_N71850, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71857) -> (erlang:get({Target_N71857, '$class'})):append(Target_N71857, erlang:get(allbinary_java:static_key('UserData', 'PREFIXNAME'))) end)((fun(Target_N71864) -> (erlang:get({Target_N71864, '$class'})):append(Target_N71864, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N71871) -> (erlang:get({Target_N71871, '$class'})):append(Target_N71871, erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))) end)((fun(Target_N71878) -> (erlang:get({Target_N71878, '$class'})):append(Target_N71878, erlang:get({erlang:get({This, sqlStrings}), 'START'})) end)((fun(Target_N71885) -> (erlang:get({Target_N71885, '$class'})):append(Target_N71885, erlang:get({This, tableName})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'}))))))))))))))))))))))))))))))))))))))))))))))))))))))))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

