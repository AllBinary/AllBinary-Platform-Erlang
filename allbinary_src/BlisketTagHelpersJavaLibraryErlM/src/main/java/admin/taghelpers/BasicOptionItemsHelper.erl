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
% import org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntity
% import org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntityFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlTableUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasicOptionItemsHelper').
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

create(This) ->
        try
        try
            Success = (fun(Target_N66142) -> (erlang:get({Target_N66142, '$class'})):createTable(Target_N66142) end)((fun(Target_N66149) -> (erlang:get({Target_N66149, '$class'})):getBasicOptionItemsEntityInstance(Target_N66149) end)('BasicOptionItemsEntityFactory':getInstance())),
            case (fun(Target_N66193) -> (erlang:get({Target_N66193, '$class'})):contains(Target_N66193, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66252) -> (erlang:get({Target_N66252, '$class'})):putF(Target_N66252, Success, This, "create()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to create table",
            case (fun(Target_N66351) -> (erlang:get({Target_N66351, '$class'})):contains(Target_N66351, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66410) -> (erlang:get({Target_N66410, '$class'})):put(Target_N66410, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "create()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

drop(This) ->
        try
        try
            Success = (fun(Target_N66553) -> (erlang:get({Target_N66553, '$class'})):dropTable(Target_N66553) end)((fun(Target_N66560) -> (erlang:get({Target_N66560, '$class'})):getBasicOptionItemsEntityInstance(Target_N66560) end)('BasicOptionItemsEntityFactory':getInstance())),
            case (fun(Target_N66604) -> (erlang:get({Target_N66604, '$class'})):contains(Target_N66604, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66663) -> (erlang:get({Target_N66663, '$class'})):putF(Target_N66663, Success, This, erlang:get({erlang:get({This, commonStrings}), 'DROP'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to drop pricing tables",
            case (fun(Target_N66777) -> (erlang:get({Target_N66777, '$class'})):contains(Target_N66777, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66836) -> (erlang:get({Target_N66836, '$class'})):put(Target_N66836, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'DROP'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

restore(This) ->
        try
        try
            Success = "Restore Successful",
            BasicOptionItemsEntity = (fun(Target_N67039) -> (erlang:get({Target_N67039, '$class'})):getBasicOptionItemsEntityInstance(Target_N67039) end)('BasicOptionItemsEntityFactory':getInstance()),
            Result = (fun(Target_N67097) -> (erlang:get({Target_N67097, '$class'})):restoreTable(Target_N67097, BasicOptionItemsEntity, erlang:get({This, portion})) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N67162) -> (erlang:get({Target_N67162, '$class'})):contains(Target_N67162, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67221) -> (erlang:get({Target_N67221, '$class'})):putF(Target_N67221, Success, This, "restore()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to restore backup",
            case (fun(Target_N67320) -> (erlang:get({Target_N67320, '$class'})):contains(Target_N67320, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67379) -> (erlang:get({Target_N67379, '$class'})):put(Target_N67379, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "restore()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

backup(This) ->
        try
        try
            Success = "Restore Successful",
            Result = (fun(Target_N67567) -> (erlang:get({Target_N67567, '$class'})):backupTable(Target_N67567, (fun(Target_N67592) -> (erlang:get({Target_N67592, '$class'})):getBasicOptionItemsEntityInstance(Target_N67592) end)('BasicOptionItemsEntityFactory':getInstance())) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N67637) -> (erlang:get({Target_N67637, '$class'})):contains(Target_N67637, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67696) -> (erlang:get({Target_N67696, '$class'})):putF(Target_N67696, Success, This, "backup()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to make backup",
            case (fun(Target_N67795) -> (erlang:get({Target_N67795, '$class'})):contains(Target_N67795, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67854) -> (erlang:get({Target_N67854, '$class'})):put(Target_N67854, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "backup()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

