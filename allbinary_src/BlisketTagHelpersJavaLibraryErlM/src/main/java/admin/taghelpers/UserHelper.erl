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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, hashMap, undefined),
    allbinary_java:init_field(This, pageContext, undefined),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, path, undefined),
    allbinary_java:init_field(This, portion, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'Table':'$init'(This),
    init_fields(This),
        erlang:put({This, hashMap}, HashMap),
        erlang:put({This, pageContext}, PageContext),
        erlang:put({This, request}, (erlang:get({PageContext, '$class'})):getRequest(PageContext)),
        erlang:put({This, path}, ('URLGLOBALS':getMainPath() + erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'}))),
        erlang:put({This, portion}, 'Portion':new(HashMap)).

delete(This) ->
        try
        try
            RequestHashMap = (fun(Target_N66763) -> (erlang:get({Target_N66763, '$class'})):toHashMap(Target_N66763) end)('RequestParams':new(erlang:get({This, request}))),
            UserName = 'UserName':new(RequestHashMap),
            (fun(Target_N66866) -> (erlang:get({Target_N66866, '$class'})):deleteWhere(Target_N66866, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), (erlang:get({UserName, '$class'})):get(UserName)) end)('UserEntityFactory':getInstance()),
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Successfully Removed the user with "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "="),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({UserName, '$class'})):get(UserName)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " from to the user table"),
            Success = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            case (fun(Target_N67170) -> (erlang:get({Target_N67170, '$class'})):contains(Target_N67170, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67229) -> (erlang:get({Target_N67229, '$class'})):putF(Target_N67229, Success, This, "delete()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat([allbinary_java:string_concat(["Failed to remove user with ", erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))]), " from User table"]),
            case (fun(Target_N67358) -> (erlang:get({Target_N67358, '$class'})):contains(Target_N67358, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67417) -> (erlang:get({Target_N67417, '$class'})):put(Target_N67417, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
insert(This) ->
        try
        try
            UserInterface = 'NewUserFactory':getInstance(erlang:get({This, request}), erlang:get({This, hashMap})),
            Enable = (fun(Target_N67628) -> (erlang:get({Target_N67628, '$class'})):get(Target_N67628, erlang:get({'EntryData':getInstance(), 'ENABLE'})) end)(erlang:get({This, hashMap})),
            case (not (fun(Target_N67710) -> (erlang:get({Target_N67710, '$class'})):isEmpty(Target_N67710, Enable) end)('StringValidationUtil':getInstance())) of
                true ->
                (erlang:get({UserInterface, '$class'})):setEnable(UserInterface, Enable);
                false -> ok
            end,
            Values = (erlang:get({UserInterface, '$class'})):toVector(UserInterface),
            (fun(Target_N67831) -> (erlang:get({Target_N67831, '$class'})):insert(Target_N67831, Values) end)('UserEntityFactory':getInstance()),
            Success = "New User Successfully added to the Users Table",
            case (fun(Target_N67901) -> (erlang:get({Target_N67901, '$class'})):contains(Target_N67901, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67960) -> (erlang:get({Target_N67960, '$class'})):putF(Target_N67960, Success, This, "add()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add User",
            case (fun(Target_N68059) -> (erlang:get({Target_N68059, '$class'})):contains(Target_N68059, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68118) -> (erlang:get({Target_N68118, '$class'})):put(Target_N68118, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "add()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            User = 'NewUserFactory':getInstance(erlang:get({This, request}), erlang:get({This, hashMap})),
            Values = (erlang:get({User, '$class'})):toHashMap(User),
            (fun(Target_N68372) -> (erlang:get({Target_N68372, '$class'})):update(Target_N68372, (erlang:get({User, '$class'})):getUserName(User), Values) end)('UserEntityFactory':getInstance()),
            Success = "New User Successfully added to the Users Table",
            case (fun(Target_N68458) -> (erlang:get({Target_N68458, '$class'})):contains(Target_N68458, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68517) -> (erlang:get({Target_N68517, '$class'})):putF(Target_N68517, Success, This, "update()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add User",
            case (fun(Target_N68616) -> (erlang:get({Target_N68616, '$class'})):contains(Target_N68616, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68675) -> (erlang:get({Target_N68675, '$class'})):put(Target_N68675, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

drop(This) ->
        try
        try
            Success = (fun(Target_N68818) -> (erlang:get({Target_N68818, '$class'})):dropTable(Target_N68818) end)('UserEntityFactory':getInstance()),
            case (fun(Target_N68861) -> (erlang:get({Target_N68861, '$class'})):contains(Target_N68861, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68920) -> (erlang:get({Target_N68920, '$class'})):putF(Target_N68920, Success, This, erlang:get({erlang:get({This, commonStrings}), 'DROP'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to drop user table",
            case (fun(Target_N69034) -> (erlang:get({Target_N69034, '$class'})):contains(Target_N69034, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69093) -> (erlang:get({Target_N69093, '$class'})):put(Target_N69093, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'DROP'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

create(This) ->
        try
        try
            Success = (fun(Target_N69251) -> (erlang:get({Target_N69251, '$class'})):createTable(Target_N69251) end)('UserEntityFactory':getInstance()),
            case (fun(Target_N69294) -> (erlang:get({Target_N69294, '$class'})):contains(Target_N69294, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69353) -> (erlang:get({Target_N69353, '$class'})):putF(Target_N69353, Success, This, "create()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to create user table",
            case (fun(Target_N69452) -> (erlang:get({Target_N69452, '$class'})):contains(Target_N69452, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69511) -> (erlang:get({Target_N69511, '$class'})):put(Target_N69511, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "create()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

restore(This) ->
        try
        try
            Success = "Restore Successful",
            Result = (fun(Target_N69699) -> (erlang:get({Target_N69699, '$class'})):restoreTable(Target_N69699, 'UserEntityFactory':getInstance(), erlang:get({This, portion})) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N69772) -> (erlang:get({Target_N69772, '$class'})):contains(Target_N69772, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69831) -> (erlang:get({Target_N69831, '$class'})):putF(Target_N69831, Success, This, "restore()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to restore backup",
            case (fun(Target_N69930) -> (erlang:get({Target_N69930, '$class'})):contains(Target_N69930, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69989) -> (erlang:get({Target_N69989, '$class'})):put(Target_N69989, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "restore()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

backup(This) ->
        try
        try
            Success = "Restore Successful",
            Result = (fun(Target_N70177) -> (erlang:get({Target_N70177, '$class'})):backupTable(Target_N70177, 'UserEntityFactory':getInstance()) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N70239) -> (erlang:get({Target_N70239, '$class'})):contains(Target_N70239, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70298) -> (erlang:get({Target_N70298, '$class'})):putF(Target_N70298, Success, This, "backup()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to make backup",
            case (fun(Target_N70397) -> (erlang:get({Target_N70397, '$class'})):contains(Target_N70397, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70456) -> (erlang:get({Target_N70456, '$class'})):put(Target_N70456, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "backup()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

