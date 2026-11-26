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
    erlang:put({?MODULE, 'CLASS'}, "class"),
    erlang:put({?MODULE, 'TEXT'}, "text"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, portion, undefined),
    erlang:put({This, commonPhoneStrings}, 'CommonPhoneStrings':getInstance()),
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
            Success = (fun(Target_N66296) -> (erlang:get({Target_N66296, '$class'})):dropTable(Target_N66296) end)((fun(Target_N66303) -> (erlang:get({Target_N66303, '$class'})):getStoreFrontsEntityInstance(Target_N66303) end)('StoreFrontsEntityFactory':getInstance())),
            case (fun(Target_N66347) -> (erlang:get({Target_N66347, '$class'})):contains(Target_N66347, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66406) -> (erlang:get({Target_N66406, '$class'})):putF(Target_N66406, Success, This, erlang:get({erlang:get({This, commonStrings}), 'DROP'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to drop storefronts table",
            case (fun(Target_N66520) -> (erlang:get({Target_N66520, '$class'})):contains(Target_N66520, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66579) -> (erlang:get({Target_N66579, '$class'})):put(Target_N66579, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'DROP'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

create(This) ->
        try
        try
            Success = (fun(Target_N66737) -> (erlang:get({Target_N66737, '$class'})):createTable(Target_N66737) end)((fun(Target_N66744) -> (erlang:get({Target_N66744, '$class'})):getStoreFrontsEntityInstance(Target_N66744) end)('StoreFrontsEntityFactory':getInstance())),
            case (fun(Target_N66788) -> (erlang:get({Target_N66788, '$class'})):contains(Target_N66788, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66847) -> (erlang:get({Target_N66847, '$class'})):putF(Target_N66847, Success, This, "create()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to create new storefronts table",
            case (fun(Target_N66946) -> (erlang:get({Target_N66946, '$class'})):contains(Target_N66946, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67005) -> (erlang:get({Target_N67005, '$class'})):put(Target_N67005, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "create()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

restore(This) ->
        try
        try
            Success = "Restore Successful",
            Result = (fun(Target_N67190) -> (erlang:get({Target_N67190, '$class'})):restoreTable(Target_N67190, (fun(Target_N67215) -> (erlang:get({Target_N67215, '$class'})):getStoreFrontsEntityInstance(Target_N67215) end)('StoreFrontsEntityFactory':getInstance()), erlang:get({This, portion})) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N67271) -> (erlang:get({Target_N67271, '$class'})):contains(Target_N67271, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67330) -> (erlang:get({Target_N67330, '$class'})):putF(Target_N67330, Success, This, "restore()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to restore backup",
            case (fun(Target_N67429) -> (erlang:get({Target_N67429, '$class'})):contains(Target_N67429, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67488) -> (erlang:get({Target_N67488, '$class'})):put(Target_N67488, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "restore()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

backup(This) ->
        try
        try
            Success = "Restore Successful",
            Result = (fun(Target_N67673) -> (erlang:get({Target_N67673, '$class'})):backupTable(Target_N67673, (fun(Target_N67698) -> (erlang:get({Target_N67698, '$class'})):getStoreFrontsEntityInstance(Target_N67698) end)('StoreFrontsEntityFactory':getInstance())) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N67743) -> (erlang:get({Target_N67743, '$class'})):contains(Target_N67743, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67802) -> (erlang:get({Target_N67802, '$class'})):putF(Target_N67802, Success, This, "backup()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to make backup",
            case (fun(Target_N67901) -> (erlang:get({Target_N67901, '$class'})):contains(Target_N67901, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67960) -> (erlang:get({Target_N67960, '$class'})):put(Target_N67960, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "backup()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

generateSelect(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N68207', success}, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
            StoreNamesVector = (fun(Target_N68285) -> (erlang:get({Target_N68285, '$class'})):getStoreFrontNames(Target_N68285) end)((fun(Target_N68292) -> (erlang:get({Target_N68292, '$class'})):getStoreFrontsEntityInstance(Target_N68292) end)('StoreFrontsEntityFactory':getInstance())),
            StoreSelect = 'HtmlSelect':new(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({erlang:get({This, commonPhoneStrings}), 'ONE'}), erlang:get({'StoreFrontData':getInstance(), 'SELECTSTORENAME'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            (erlang:get({StoreSelect, '$class'})):addAttribute(StoreSelect, erlang:get(allbinary_java:static_key('StoreFrontsHelper', 'CLASS')), erlang:get(allbinary_java:static_key('StoreFrontsHelper', 'TEXT'))),
            Size = (erlang:get({StoreNamesVector, '$class'})):size(StoreNamesVector),
            lists:foreach(fun(Index) ->
                StoreName = (erlang:get({StoreNamesVector, '$class'})):get(StoreNamesVector, Index),
                (erlang:get({StoreSelect, '$class'})):addOption(StoreSelect, StoreName)
            end, lists:seq(0, Size - 1)),
            erlang:put({local, ?MODULE, 'N68207', success}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N68207', success}), StoreSelect])),
            case (fun(Target_N68766) -> (erlang:get({Target_N68766, '$class'})):contains(Target_N68766, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68825) -> (erlang:get({Target_N68825, '$class'})):putF(Target_N68825, erlang:get({local, ?MODULE, 'N68207', success}), This, "generateSelect()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N68207', success})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to generate storefronts select",
            case (fun(Target_N68924) -> (erlang:get({Target_N68924, '$class'})):contains(Target_N68924, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68983) -> (erlang:get({Target_N68983, '$class'})):put(Target_N68983, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "generateSelect()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

