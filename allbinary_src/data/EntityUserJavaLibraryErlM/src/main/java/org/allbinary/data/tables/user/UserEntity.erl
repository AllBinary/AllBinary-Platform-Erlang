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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, tableName}, "user"),
    put({This, 'COMMAND_SUCCESS_FOR_USER'}, "Command Success for user: "),
    put({This, 'PASSWORD_LABEL'}, " Password: "),
    put({This, 'EQUALS'}, "=="),
    put({This, 'COMMAND_SUCCESS_BUT_LOGIN_FAILED'}, "Command Success but login failed for user: "),
    put({This, 'INVALID_PASSWORD_LABEL'}, " Password: \n\""),
    put({This, 'NOT_EQUAL'}, "\"!=\""),
    put({This, 'END_QUOTES'}, get({'CommonSeps':getInstance(), 'QUOTE'})),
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

insert(This, Values) ->
        try
            'AbSqlBean':insert(This, Values),
            case (fun(Target_N66845) -> (get({Target_N66845, '$class'})):contains(Target_N66845, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66975) -> (get({Target_N66975, '$class'})):contains(Target_N66975, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E);
                false -> ok
            end
        end.

% throws Exception
getAdministrators(This) ->
        (get({This, '$class'})):getUsersWithRole(This, get({'UserRoleFactory':getInstance(), 'ADMINISTRATOR'})).

% throws Exception
getStoreManagers(This, StoreFrontInterface) ->
        KeysAndValues = (fun(Target_N67259) -> (get({Target_N67259, '$class'})):createHashMap(Target_N67259) end)('StdUtil':getInstance()),
        UsersVector = 'BasicArrayListD':new(),
        (get({KeysAndValues, '$class'})):put(KeysAndValues, (fun(Target_N67358) -> (get({Target_N67358, '$class'})):toString(Target_N67358) end)(get(allbinary_java:static_key('UserRoleData', 'NAME'))), (fun(Target_N67382) -> (get({Target_N67382, '$class'})):toString(Target_N67382) end)(get({'UserRoleFactory':getInstance(), 'STOREMANAGER'}))),
        (get({KeysAndValues, '$class'})):put(KeysAndValues, get(allbinary_java:static_key('UserData', 'PERMISSIONS')), (get({StoreFrontInterface, '$class'})):getName(StoreFrontInterface)),
        UsersHashMapVector = 'AbSqlBean':getRows(This, KeysAndValues),
        Size = (get({UsersHashMapVector, '$class'})):size(UsersHashMapVector),
        lists:foreach(fun(I) ->
            UserHashMap = (get({UsersHashMapVector, '$class'})):get(UsersHashMapVector, I),
            case (UserHashMap =/= undefined) of
                true ->
                (get({UsersVector, '$class'})):add(UsersVector, 'User':new(UserHashMap));
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        UsersVector.

% throws Exception
getCustomers(This) ->
        (get({This, '$class'})):getUsersWithRole(This, get({'UserRoleFactory':getInstance(), 'CUSTOMER'})).

% throws Exception
getUsersWithRole(This, UserRole) ->
        KeysAndValues = (fun(Target_N67933) -> (get({Target_N67933, '$class'})):createHashMap(Target_N67933) end)('StdUtil':getInstance()),
        UsersVector = 'BasicArrayListD':new(),
        (get({KeysAndValues, '$class'})):put(KeysAndValues, (fun(Target_N68032) -> (get({Target_N68032, '$class'})):toString(Target_N68032) end)(get(allbinary_java:static_key('UserRoleData', 'NAME'))), (get({UserRole, '$class'})):toString(UserRole)),
        UsersHashMapVector = 'AbSqlBean':getRows(This, KeysAndValues),
        Size = (get({UsersHashMapVector, '$class'})):size(UsersHashMapVector),
        lists:foreach(fun(Index) ->
            UserHashMap = (get({UsersHashMapVector, '$class'})):get(UsersHashMapVector, Index),
            case (UserHashMap =/= undefined) of
                true ->
                (get({UsersVector, '$class'})):add(UsersVector, 'User':new(UserHashMap));
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        UsersVector.

% throws Exception
getUsers(This, StoreFrontInterface) ->
        KeysAndValues = (fun(Target_N68460) -> (get({Target_N68460, '$class'})):createHashMap(Target_N68460) end)('StdUtil':getInstance()),
        UsersVector = 'BasicArrayListD':new(),
        (get({KeysAndValues, '$class'})):put(KeysAndValues, get({'StoreFrontData':getInstance(), 'NAME'}), (get({StoreFrontInterface, '$class'})):getName(StoreFrontInterface)),
        UsersHashMapVector = 'AbSqlBean':getRows(This, KeysAndValues),
        Size = (get({UsersHashMapVector, '$class'})):size(UsersHashMapVector),
        lists:foreach(fun(Index) ->
            UserHashMap = (get({UsersHashMapVector, '$class'})):get(UsersHashMapVector, Index),
            case (UserHashMap =/= undefined) of
                true ->
                (get({UsersVector, '$class'})):add(UsersVector, 'User':new(UserHashMap));
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        UsersVector.

% throws Exception
getUser(This, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        try
        Row = (fun(Target_N68987) -> (get({Target_N68987, '$class'})):createHashMap(Target_N68987) end)('StdUtil':getInstance()),
        (get({Row, '$class'})):put(Row, get(allbinary_java:static_key('UserData', 'USERNAME')), UserName),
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
            case (fun(Target_N69301) -> (get({Target_N69301, '$class'})):contains(Target_N69301, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, "deleteWhere");
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69427) -> (get({Target_N69427, '$class'})):contains(Target_N69427, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "deleteWhere", E);
                false -> ok
            end
        end;
deleteWhere(This, Argument1, Argument2) ->
    'AbSqlBean':deleteWhere(This, Argument1, Argument2).

login(This, UserName, Password) when (is_list(UserName) orelse UserName =:= undefined), (is_list(Password) orelse Password =:= undefined) ->
        try
        try
            put({local, isUserNameAndPasswordCorrect}, 0),
            Result = 'AbSqlBean':getField(This, get(allbinary_java:static_key('UserData', 'USERNAME')), UserName, get(allbinary_java:static_key('UserData', 'PASSWORD'))),
            Encryption = 'AbSqlBean':getField(This, get(allbinary_java:static_key('UserData', 'USERNAME')), UserName, get({'EntryData':getInstance(), 'ENCRYPTION'})),
            case ((Encryption =/= undefined) andalso ((get({Encryption, '$class'})):compareTo(Encryption, get({get({This, stringUtil}), 'EMPTY_STRING'})) =/= 0)) of
                true ->
                put({local, isUserNameAndPasswordCorrect}, (get({Result, '$class'})):compareTo(Result, (fun(Target_N70086) -> (get({Target_N70086, '$class'})):encrypt(Target_N70086, Password) end)('SuperCrypt':new((get({Encryption, '$class'})):intValue(Encryption)))));
                false ->
                case (fun(Target_N69914) -> (get({Target_N69914, '$class'})):contains(Target_N69914, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([allbinary_java:string_concat(["Command Success but login failed for user: ", UserName]), " because user did not exist"]), This, "login");
                    false -> ok
                end,
                throw({'$return', get(allbinary_java:static_key('GLOBALS2', 'LOGINFAILED'))})
            end,
            case (get({local, isUserNameAndPasswordCorrect}) =:= 0) of
                true ->
                case (fun(Target_N70647) -> (get({Target_N70647, '$class'})):contains(Target_N70647, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    put({local, stringBuffer}, 'StringMaker':new()),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({This, 'COMMAND_SUCCESS_FOR_USER'})),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), UserName),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({This, 'PASSWORD_LABEL'})),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), Password),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({This, 'EQUALS'})),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), Result),
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer})), This, "login");
                    false -> ok
                end,
                throw({'$return', get(allbinary_java:static_key('GLOBALS2', 'LOGINSUCCESS'))});
                false ->
                case (fun(Target_N70184) -> (get({Target_N70184, '$class'})):contains(Target_N70184, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    put({local, stringBuffer}, 'StringMaker':new()),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({This, 'COMMAND_SUCCESS_BUT_LOGIN_FAILED'})),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), UserName),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({This, 'INVALID_PASSWORD_LABEL'})),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), (fun(Target_N70398) -> (get({Target_N70398, '$class'})):encrypt(Target_N70398, Password) end)('SuperCrypt':new((get({Encryption, '$class'})):intValue(Encryption)))),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({This, 'NOT_EQUAL'})),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), Result),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({This, 'END_QUOTES'})),
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer})), This, "login");
                    false -> ok
                end,
                throw({'$return', get(allbinary_java:static_key('GLOBALS2', 'LOGINFAILED'))})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71027) -> (get({Target_N71027, '$class'})):contains(Target_N71027, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "login", E);
                false -> ok
            end,
            throw({'$return', "Error"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
login(This, Argument1, Argument2) ->
    'AbSqlBean':login(This, Argument1, Argument2).

update(This, UserName, UpdatedValues) when (is_list(UserName) orelse UserName =:= undefined) ->
        'AbSqlBean':updateWhere(This, get(allbinary_java:static_key('UserData', 'USERNAME')), UserName, UpdatedValues);
update(This, Argument1, Argument2) ->
    'AbSqlBean':update(This, Argument1, Argument2).

dropTables(This) ->
        'AbSqlBean':dropTable(This).

createTableStatement(This) ->
        EntryData = 'EntryData':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N71507) -> (get({Target_N71507, '$class'})):append(Target_N71507, get({get({This, sqlStrings}), 'END'})) end)((fun(Target_N71514) -> (get({Target_N71514, '$class'})):append(Target_N71514, get(allbinary_java:static_key('UserData', 'USERNAME'))) end)((fun(Target_N71521) -> (get({Target_N71521, '$class'})):append(Target_N71521, get({get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N71528) -> (get({Target_N71528, '$class'})):append(Target_N71528, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N71535) -> (get({Target_N71535, '$class'})):append(Target_N71535, get({EntryData, 'LASTMODIFIED'})) end)((fun(Target_N71542) -> (get({Target_N71542, '$class'})):append(Target_N71542, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N71549) -> (get({Target_N71549, '$class'})):append(Target_N71549, get({EntryData, 'TIMECREATED'})) end)((fun(Target_N71556) -> (get({Target_N71556, '$class'})):append(Target_N71556, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71563) -> (get({Target_N71563, '$class'})):append(Target_N71563, get({EntryData, 'ENABLE'})) end)((fun(Target_N71570) -> (get({Target_N71570, '$class'})):append(Target_N71570, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N71577) -> (get({Target_N71577, '$class'})):append(Target_N71577, get(allbinary_java:static_key('UserData', 'PASSWORD'))) end)((fun(Target_N71584) -> (get({Target_N71584, '$class'})):append(Target_N71584, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71591) -> (get({Target_N71591, '$class'})):append(Target_N71591, get(allbinary_java:static_key('UserData', 'SECRET'))) end)((fun(Target_N71598) -> (get({Target_N71598, '$class'})):append(Target_N71598, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N71605) -> (get({Target_N71605, '$class'})):append(Target_N71605, get({EntryData, 'ENCRYPTION'})) end)((fun(Target_N71612) -> (get({Target_N71612, '$class'})):append(Target_N71612, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71619) -> (get({Target_N71619, '$class'})):append(Target_N71619, get(allbinary_java:static_key('UserData', 'PERMISSIONS'))) end)((fun(Target_N71626) -> (get({Target_N71626, '$class'})):append(Target_N71626, get({get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})) end)((fun(Target_N71633) -> (get({Target_N71633, '$class'})):append(Target_N71633, get(allbinary_java:static_key('UserData', 'CONFIGURATION'))) end)((fun(Target_N71640) -> (get({Target_N71640, '$class'})):append(Target_N71640, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N71647) -> (get({Target_N71647, '$class'})):append(Target_N71647, (fun(Target_N72655) -> (get({Target_N72655, '$class'})):toString(Target_N72655) end)(get(allbinary_java:static_key('UserRoleData', 'NAME')))) end)((fun(Target_N71654) -> (get({Target_N71654, '$class'})):append(Target_N71654, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71661) -> (get({Target_N71661, '$class'})):append(Target_N71661, get(allbinary_java:static_key('UserData', 'FAX'))) end)((fun(Target_N71668) -> (get({Target_N71668, '$class'})):append(Target_N71668, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71675) -> (get({Target_N71675, '$class'})):append(Target_N71675, get(allbinary_java:static_key('UserData', 'ELECTRONICDEVICE'))) end)((fun(Target_N71682) -> (get({Target_N71682, '$class'})):append(Target_N71682, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71689) -> (get({Target_N71689, '$class'})):append(Target_N71689, get(allbinary_java:static_key('UserData', 'OTHERCONTACT'))) end)((fun(Target_N71696) -> (get({Target_N71696, '$class'})):append(Target_N71696, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71703) -> (get({Target_N71703, '$class'})):append(Target_N71703, get(allbinary_java:static_key('UserData', 'WORKPHONE'))) end)((fun(Target_N71710) -> (get({Target_N71710, '$class'})):append(Target_N71710, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71717) -> (get({Target_N71717, '$class'})):append(Target_N71717, get(allbinary_java:static_key('UserData', 'CELLPHONE'))) end)((fun(Target_N71724) -> (get({Target_N71724, '$class'})):append(Target_N71724, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71731) -> (get({Target_N71731, '$class'})):append(Target_N71731, get(allbinary_java:static_key('UserData', 'HOMEPHONE'))) end)((fun(Target_N71738) -> (get({Target_N71738, '$class'})):append(Target_N71738, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71745) -> (get({Target_N71745, '$class'})):append(Target_N71745, get(allbinary_java:static_key('UserData', 'SECONDARYEMAIL'))) end)((fun(Target_N71752) -> (get({Target_N71752, '$class'})):append(Target_N71752, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N71759) -> (get({Target_N71759, '$class'})):append(Target_N71759, get(allbinary_java:static_key('UserData', 'MAINEMAIL'))) end)((fun(Target_N71766) -> (get({Target_N71766, '$class'})):append(Target_N71766, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71773) -> (get({Target_N71773, '$class'})):append(Target_N71773, get(allbinary_java:static_key('UserData', 'POSITIONATCOMPANY'))) end)((fun(Target_N71780) -> (get({Target_N71780, '$class'})):append(Target_N71780, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71787) -> (get({Target_N71787, '$class'})):append(Target_N71787, get(allbinary_java:static_key('UserData', 'COMPANY'))) end)((fun(Target_N71794) -> (get({Target_N71794, '$class'})):append(Target_N71794, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71801) -> (get({Target_N71801, '$class'})):append(Target_N71801, get(allbinary_java:static_key('UserData', 'SUFFIXNAME'))) end)((fun(Target_N71808) -> (get({Target_N71808, '$class'})):append(Target_N71808, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71815) -> (get({Target_N71815, '$class'})):append(Target_N71815, get(allbinary_java:static_key('UserData', 'MIDDLENAME'))) end)((fun(Target_N71822) -> (get({Target_N71822, '$class'})):append(Target_N71822, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71829) -> (get({Target_N71829, '$class'})):append(Target_N71829, get(allbinary_java:static_key('UserData', 'LASTNAME'))) end)((fun(Target_N71836) -> (get({Target_N71836, '$class'})):append(Target_N71836, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71843) -> (get({Target_N71843, '$class'})):append(Target_N71843, get(allbinary_java:static_key('UserData', 'FIRSTNAME'))) end)((fun(Target_N71850) -> (get({Target_N71850, '$class'})):append(Target_N71850, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N71857) -> (get({Target_N71857, '$class'})):append(Target_N71857, get(allbinary_java:static_key('UserData', 'PREFIXNAME'))) end)((fun(Target_N71864) -> (get({Target_N71864, '$class'})):append(Target_N71864, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N71871) -> (get({Target_N71871, '$class'})):append(Target_N71871, get(allbinary_java:static_key('UserData', 'USERNAME'))) end)((fun(Target_N71878) -> (get({Target_N71878, '$class'})):append(Target_N71878, get({get({This, sqlStrings}), 'START'})) end)((fun(Target_N71885) -> (get({Target_N71885, '$class'})):append(Target_N71885, get({This, tableName})) end)((get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'CREATE_TABLE'}))))))))))))))))))))))))))))))))))))))))))))))))))))))))),
        (get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (get({This, '$class'})):createTableStatement(This)).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

