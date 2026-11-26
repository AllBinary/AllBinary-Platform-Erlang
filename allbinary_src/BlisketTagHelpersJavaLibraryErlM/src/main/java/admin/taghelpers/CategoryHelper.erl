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
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.installer.Portion
% import org.allbinary.data.tables.category.CategoryEntityFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlTableUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CategoryHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicTable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicTable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, portion, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'BasicTable':'$init'(This),
    init_fields(This),
        erlang:put({This, portion}, 'Portion':new(HashMap)).

drop(This) ->
        try
        try
            Success = (fun(Target_N66067) -> (erlang:get({Target_N66067, '$class'})):dropTable(Target_N66067) end)((fun(Target_N66074) -> (erlang:get({Target_N66074, '$class'})):getCategoryEntityInstance(Target_N66074) end)('CategoryEntityFactory':getInstance())),
            case (fun(Target_N66118) -> (erlang:get({Target_N66118, '$class'})):contains(Target_N66118, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66177) -> (erlang:get({Target_N66177, '$class'})):putF(Target_N66177, Success, This, erlang:get({erlang:get({This, commonStrings}), 'DROP'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to drop Category table",
            case (fun(Target_N66291) -> (erlang:get({Target_N66291, '$class'})):contains(Target_N66291, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66350) -> (erlang:get({Target_N66350, '$class'})):put(Target_N66350, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'DROP'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

create(This) ->
        try
        try
            Success = (fun(Target_N66508) -> (erlang:get({Target_N66508, '$class'})):createTable(Target_N66508) end)((fun(Target_N66515) -> (erlang:get({Target_N66515, '$class'})):getCategoryEntityInstance(Target_N66515) end)('CategoryEntityFactory':getInstance())),
            case (fun(Target_N66559) -> (erlang:get({Target_N66559, '$class'})):contains(Target_N66559, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66618) -> (erlang:get({Target_N66618, '$class'})):putF(Target_N66618, Success, This, "create()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to create new Category table",
            case (fun(Target_N66717) -> (erlang:get({Target_N66717, '$class'})):contains(Target_N66717, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66776) -> (erlang:get({Target_N66776, '$class'})):put(Target_N66776, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "create()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

restore(This) ->
        try
        try
            Success = "Restore Successful",
            Result = (fun(Target_N66964) -> (erlang:get({Target_N66964, '$class'})):restoreTable(Target_N66964, (fun(Target_N66989) -> (erlang:get({Target_N66989, '$class'})):getCategoryEntityInstance(Target_N66989) end)('CategoryEntityFactory':getInstance()), erlang:get({This, portion})) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N67045) -> (erlang:get({Target_N67045, '$class'})):contains(Target_N67045, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67104) -> (erlang:get({Target_N67104, '$class'})):putF(Target_N67104, Success, This, "restore()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to restore backup",
            case (fun(Target_N67203) -> (erlang:get({Target_N67203, '$class'})):contains(Target_N67203, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67262) -> (erlang:get({Target_N67262, '$class'})):put(Target_N67262, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "restore()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

backup(This) ->
        try
        try
            Success = "Restore Successful",
            Result = (fun(Target_N67450) -> (erlang:get({Target_N67450, '$class'})):backupTable(Target_N67450, (fun(Target_N67475) -> (erlang:get({Target_N67475, '$class'})):getCategoryEntityInstance(Target_N67475) end)('CategoryEntityFactory':getInstance())) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N67520) -> (erlang:get({Target_N67520, '$class'})):contains(Target_N67520, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67579) -> (erlang:get({Target_N67579, '$class'})):putF(Target_N67579, Success, This, "backup()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to make backup",
            case (fun(Target_N67678) -> (erlang:get({Target_N67678, '$class'})):contains(Target_N67678, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67737) -> (erlang:get({Target_N67737, '$class'})):put(Target_N67737, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "backup()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

