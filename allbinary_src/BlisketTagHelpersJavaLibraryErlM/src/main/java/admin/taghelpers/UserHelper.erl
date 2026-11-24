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
% package admin.taghelpers
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.installer.Portion
% import org.allbinary.business.user.NewUserFactory
% import org.allbinary.business.user.UserData
% import org.allbinary.business.user.UserInterface
% import org.allbinary.business.user.username.UserName
% import org.allbinary.data.tables.user.UserEntityFactory
% import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.http.request.RequestParams
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlTableUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('UserHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Table']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Table', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, hashMap, undefined),
    allbinary_java:init_field(This, pageContext, undefined),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, path, undefined),
    allbinary_java:init_field(This, portion, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'Table':'$init'(This),
    init_fields(This),
        put({This, hashMap}, HashMap),
        put({This, pageContext}, PageContext),
        put({This, request}, (get({PageContext, '$class'})):getRequest(PageContext)),
        put({This, path}, ('URLGLOBALS':getMainPath() + get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'}))),
        put({This, portion}, 'Portion':new(HashMap)).

delete(This) ->
        try
        try
            RequestHashMap = (fun(Target_N66763) -> (get({Target_N66763, '$class'})):toHashMap(Target_N66763) end)('RequestParams':new(get({This, request}))),
            UserName = 'UserName':new(RequestHashMap),
            (fun(Target_N66866) -> (get({Target_N66866, '$class'})):deleteWhere(Target_N66866, get(allbinary_java:static_key('UserData', 'USERNAME')), (get({UserName, '$class'})):get(UserName)) end)('UserEntityFactory':getInstance()),
            StringBuffer = 'StringMaker':new(),
            (get({StringBuffer, '$class'})):append(StringBuffer, "Successfully Removed the user with "),
            (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('UserData', 'USERNAME'))),
            (get({StringBuffer, '$class'})):append(StringBuffer, "="),
            (get({StringBuffer, '$class'})):append(StringBuffer, (get({UserName, '$class'})):get(UserName)),
            (get({StringBuffer, '$class'})):append(StringBuffer, " from to the user table"),
            Success = (get({StringBuffer, '$class'})):toString(StringBuffer),
            case (fun(Target_N67170) -> (get({Target_N67170, '$class'})):contains(Target_N67170, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "delete()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat([allbinary_java:string_concat(["Failed to remove user with ", get(allbinary_java:static_key('UserData', 'USERNAME'))]), " from User table"]),
            case (fun(Target_N67358) -> (get({Target_N67358, '$class'})):contains(Target_N67358, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
insert(This) ->
        try
        try
            UserInterface = 'NewUserFactory':getInstance(get({This, request}), get({This, hashMap})),
            Enable = (get({get({This, hashMap}), '$class'})):get(get({This, hashMap}), get({'EntryData':getInstance(), 'ENABLE'})),
            case (not (fun(Target_N67710) -> (get({Target_N67710, '$class'})):isEmpty(Target_N67710, Enable) end)('StringValidationUtil':getInstance())) of
                true ->
                (get({UserInterface, '$class'})):setEnable(UserInterface, Enable);
                false -> ok
            end,
            Values = (get({UserInterface, '$class'})):toVector(UserInterface),
            (fun(Target_N67831) -> (get({Target_N67831, '$class'})):insert(Target_N67831, Values) end)('UserEntityFactory':getInstance()),
            Success = "New User Successfully added to the Users Table",
            case (fun(Target_N67901) -> (get({Target_N67901, '$class'})):contains(Target_N67901, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "add()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add User",
            case (fun(Target_N68059) -> (get({Target_N68059, '$class'})):contains(Target_N68059, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "add()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            User = 'NewUserFactory':getInstance(get({This, request}), get({This, hashMap})),
            Values = (get({User, '$class'})):toHashMap(User),
            (fun(Target_N68372) -> (get({Target_N68372, '$class'})):update(Target_N68372, (get({User, '$class'})):getUserName(User), Values) end)('UserEntityFactory':getInstance()),
            Success = "New User Successfully added to the Users Table",
            case (fun(Target_N68458) -> (get({Target_N68458, '$class'})):contains(Target_N68458, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "update()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add User",
            case (fun(Target_N68616) -> (get({Target_N68616, '$class'})):contains(Target_N68616, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

drop(This) ->
        try
        try
            Success = (fun(Target_N68818) -> (get({Target_N68818, '$class'})):dropTable(Target_N68818) end)('UserEntityFactory':getInstance()),
            case (fun(Target_N68861) -> (get({Target_N68861, '$class'})):contains(Target_N68861, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, get({get({This, commonStrings}), 'DROP'}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to drop user table",
            case (fun(Target_N69034) -> (get({Target_N69034, '$class'})):contains(Target_N69034, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, get({get({This, commonStrings}), 'DROP'}), E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

create(This) ->
        try
        try
            Success = (fun(Target_N69251) -> (get({Target_N69251, '$class'})):createTable(Target_N69251) end)('UserEntityFactory':getInstance()),
            case (fun(Target_N69294) -> (get({Target_N69294, '$class'})):contains(Target_N69294, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "create()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to create user table",
            case (fun(Target_N69452) -> (get({Target_N69452, '$class'})):contains(Target_N69452, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "create()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

restore(This) ->
        try
        try
            Success = "Restore Successful",
            Result = (fun(Target_N69699) -> (get({Target_N69699, '$class'})):restoreTable(Target_N69699, 'UserEntityFactory':getInstance(), get({This, portion})) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N69772) -> (get({Target_N69772, '$class'})):contains(Target_N69772, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "restore()");
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to restore backup",
            case (fun(Target_N69930) -> (get({Target_N69930, '$class'})):contains(Target_N69930, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "restore()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

backup(This) ->
        try
        try
            Success = "Restore Successful",
            Result = (fun(Target_N70177) -> (get({Target_N70177, '$class'})):backupTable(Target_N70177, 'UserEntityFactory':getInstance()) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N70239) -> (get({Target_N70239, '$class'})):contains(Target_N70239, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "backup()");
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to make backup",
            case (fun(Target_N70397) -> (get({Target_N70397, '$class'})):contains(Target_N70397, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "backup()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

