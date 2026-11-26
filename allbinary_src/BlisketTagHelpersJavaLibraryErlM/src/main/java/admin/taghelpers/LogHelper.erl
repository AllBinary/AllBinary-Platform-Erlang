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
% import org.allbinary.data.tables.log.LogTableEntity
% import org.allbinary.data.tables.log.LogTableEntityFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlTableUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('LogHelper').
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
            throw({'$return', (fun(Target_N66098) -> (erlang:get({Target_N66098, '$class'})):dropTable(Target_N66098) end)((fun(Target_N66105) -> (erlang:get({Target_N66105, '$class'})):getLogTableEntityInstance(Target_N66105) end)('LogTableEntityFactory':getInstance()))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to drop log table",
            case (fun(Target_N66177) -> (erlang:get({Target_N66177, '$class'})):contains(Target_N66177, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66236) -> (erlang:get({Target_N66236, '$class'})):put(Target_N66236, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'DROP'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

create(This) ->
        try
        try
            throw({'$return', (fun(Target_N66386) -> (erlang:get({Target_N66386, '$class'})):createTable(Target_N66386) end)((fun(Target_N66393) -> (erlang:get({Target_N66393, '$class'})):getLogTableEntityInstance(Target_N66393) end)('LogTableEntityFactory':getInstance()))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to create new log table",
            case (fun(Target_N66465) -> (erlang:get({Target_N66465, '$class'})):contains(Target_N66465, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66524) -> (erlang:get({Target_N66524, '$class'})):put(Target_N66524, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "create()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

restore(This) ->
        try
        try
            Success = "Restore Successful",
            LogTableEntity = (fun(Target_N66712) -> (erlang:get({Target_N66712, '$class'})):getLogTableEntityInstance(Target_N66712) end)('LogTableEntityFactory':getInstance()),
            Result = (fun(Target_N66770) -> (erlang:get({Target_N66770, '$class'})):restoreTable(Target_N66770, LogTableEntity, erlang:get({This, portion})) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N66835) -> (erlang:get({Target_N66835, '$class'})):contains(Target_N66835, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66894) -> (erlang:get({Target_N66894, '$class'})):putF(Target_N66894, Success, This, "restore()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to restore backup",
            case (fun(Target_N66993) -> (erlang:get({Target_N66993, '$class'})):contains(Target_N66993, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67052) -> (erlang:get({Target_N67052, '$class'})):put(Target_N67052, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "restore()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

backup(This) ->
        try
        try
            Success = "Backup Successful",
            Result = (fun(Target_N67240) -> (erlang:get({Target_N67240, '$class'})):backupTable(Target_N67240, (fun(Target_N67265) -> (erlang:get({Target_N67265, '$class'})):getLogTableEntityInstance(Target_N67265) end)('LogTableEntityFactory':getInstance())) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N67310) -> (erlang:get({Target_N67310, '$class'})):contains(Target_N67310, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67369) -> (erlang:get({Target_N67369, '$class'})):putF(Target_N67369, Success, This, "backup()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to make backup",
            case (fun(Target_N67468) -> (erlang:get({Target_N67468, '$class'})):contains(Target_N67468, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67527) -> (erlang:get({Target_N67527, '$class'})):put(Target_N67527, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "backup()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

