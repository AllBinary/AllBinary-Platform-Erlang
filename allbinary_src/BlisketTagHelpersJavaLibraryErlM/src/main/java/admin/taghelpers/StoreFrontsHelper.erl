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
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.installer.Portion
% import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlTableUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.visual.dhtml.html.select.HtmlSelect
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StoreFrontsHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicTable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicTable', Function, Arguments).

static_init() ->
    put({?MODULE, 'CLASS'}, "class"),
    put({?MODULE, 'TEXT'}, "text"),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, portion, undefined),
    put({This, commonPhoneStrings}, 'CommonPhoneStrings':getInstance()),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'BasicTable':'$init'(This),
    init_fields(This),
        put({This, portion}, 'Portion':new(HashMap)).

drop(This) ->
        try
        try
            Success = (fun(Target_N66296) -> (get({Target_N66296, '$class'})):dropTable(Target_N66296) end)((fun(Target_N66303) -> (get({Target_N66303, '$class'})):getStoreFrontsEntityInstance(Target_N66303) end)('StoreFrontsEntityFactory':getInstance())),
            case (fun(Target_N66347) -> (get({Target_N66347, '$class'})):contains(Target_N66347, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, get({get({This, commonStrings}), 'DROP'}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to drop storefronts table",
            case (fun(Target_N66520) -> (get({Target_N66520, '$class'})):contains(Target_N66520, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            Success = (fun(Target_N66737) -> (get({Target_N66737, '$class'})):createTable(Target_N66737) end)((fun(Target_N66744) -> (get({Target_N66744, '$class'})):getStoreFrontsEntityInstance(Target_N66744) end)('StoreFrontsEntityFactory':getInstance())),
            case (fun(Target_N66788) -> (get({Target_N66788, '$class'})):contains(Target_N66788, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "create()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to create new storefronts table",
            case (fun(Target_N66946) -> (get({Target_N66946, '$class'})):contains(Target_N66946, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            Result = (fun(Target_N67190) -> (get({Target_N67190, '$class'})):restoreTable(Target_N67190, (fun(Target_N67215) -> (get({Target_N67215, '$class'})):getStoreFrontsEntityInstance(Target_N67215) end)('StoreFrontsEntityFactory':getInstance()), get({This, portion})) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N67271) -> (get({Target_N67271, '$class'})):contains(Target_N67271, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "restore()");
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to restore backup",
            case (fun(Target_N67429) -> (get({Target_N67429, '$class'})):contains(Target_N67429, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            Result = (fun(Target_N67673) -> (get({Target_N67673, '$class'})):backupTable(Target_N67673, (fun(Target_N67698) -> (get({Target_N67698, '$class'})):getStoreFrontsEntityInstance(Target_N67698) end)('StoreFrontsEntityFactory':getInstance())) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N67743) -> (get({Target_N67743, '$class'})):contains(Target_N67743, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "backup()");
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to make backup",
            case (fun(Target_N67901) -> (get({Target_N67901, '$class'})):contains(Target_N67901, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "backup()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

generateSelect(This) ->
        try
        try
            put({local, success}, get({'CommonSeps':getInstance(), 'SPACE'})),
            StoreNamesVector = (fun(Target_N68285) -> (get({Target_N68285, '$class'})):getStoreFrontNames(Target_N68285) end)((fun(Target_N68292) -> (get({Target_N68292, '$class'})):getStoreFrontsEntityInstance(Target_N68292) end)('StoreFrontsEntityFactory':getInstance())),
            StoreSelect = 'HtmlSelect':new(get({'StringUtil':getInstance(), 'EMPTY_STRING'}), get({get({This, commonPhoneStrings}), 'ONE'}), get({'StoreFrontData':getInstance(), 'SELECTSTORENAME'}), get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            (get({StoreSelect, '$class'})):addAttribute(StoreSelect, get(allbinary_java:static_key('StoreFrontsHelper', 'CLASS')), get(allbinary_java:static_key('StoreFrontsHelper', 'TEXT'))),
            Size = (get({StoreNamesVector, '$class'})):size(StoreNamesVector),
            lists:foreach(fun(Index) ->
                StoreName = (get({StoreNamesVector, '$class'})):get(StoreNamesVector, Index),
                (get({StoreSelect, '$class'})):addOption(StoreSelect, StoreName)
            end, lists:seq(0, Size - 1)),
            put({local, success}, allbinary_java:string_concat([get({local, success}), StoreSelect])),
            case (fun(Target_N68766) -> (get({Target_N68766, '$class'})):contains(Target_N68766, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({local, success}), This, "generateSelect()");
                false -> ok
            end,
            throw({'$return', get({local, success})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to generate storefronts select",
            case (fun(Target_N68924) -> (get({Target_N68924, '$class'})):contains(Target_N68924, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "generateSelect()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

