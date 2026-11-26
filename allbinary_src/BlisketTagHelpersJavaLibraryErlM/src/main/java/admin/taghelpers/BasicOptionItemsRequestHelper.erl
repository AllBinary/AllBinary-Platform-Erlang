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
% import java.util.Calendar
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.business.user.commerce.inventory.item.option.BasicOptionItemData
% import org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntityFactory
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasicOptionItemsRequestHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ModifyTable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ModifyTable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, optionOneTitle, undefined),
    allbinary_java:init_field(This, defaultOptionItem, undefined),
    allbinary_java:init_field(This, defaultOptionValue, undefined),
    allbinary_java:init_field(This, optionItem, undefined),
    allbinary_java:init_field(This, optionValue, undefined),
    allbinary_java:init_field(This, timeEntered, undefined),
    allbinary_java:init_field(This, lastModified, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'ModifyTable':'$init'(This),
    init_fields(This),
        erlang:put({This, request}, (erlang:get({PageContext, '$class'})):getRequest(PageContext)),
        (erlang:get({This, '$class'})):getFormData(This).

getFormData(This) ->
        erlang:put({This, optionItem}, 'BasicArrayListD':new()),
        erlang:put({This, optionValue}, 'BasicArrayListD':new()),
        erlang:put({This, id}, (fun(Target_N66691) -> (erlang:get({Target_N66691, '$class'})):getParameter(Target_N66691, erlang:get({erlang:get({This, basicItemData}), 'ID'})) end)(erlang:get({This, request}))),
        erlang:put({This, optionOneTitle}, (fun(Target_N66749) -> (erlang:get({Target_N66749, '$class'})):getParameter(Target_N66749, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_TITLE'))) end)(erlang:get({This, request}))),
        erlang:put({This, defaultOptionItem}, (fun(Target_N66807) -> (erlang:get({Target_N66807, '$class'})):getParameter(Target_N66807, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'DEFAULT_OPTION_ITEM'))) end)(erlang:get({This, request}))),
        erlang:put({This, defaultOptionValue}, (fun(Target_N66865) -> (erlang:get({Target_N66865, '$class'})):getParameter(Target_N66865, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'DEFAULT_OPTION_VALUE'))) end)(erlang:get({This, request}))),
        (fun(Target_N66908) -> (erlang:get({Target_N66908, '$class'})):add(Target_N66908, (fun(Target_N66928) -> (erlang:get({Target_N66928, '$class'})):getParameter(Target_N66928, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_ONE_ITEM'))) end)(erlang:get({This, request}))) end)(erlang:get({This, optionItem})),
        (fun(Target_N66972) -> (erlang:get({Target_N66972, '$class'})):add(Target_N66972, (fun(Target_N66992) -> (erlang:get({Target_N66992, '$class'})):getParameter(Target_N66992, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_ONE_VALUE'))) end)(erlang:get({This, request}))) end)(erlang:get({This, optionValue})),
        (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):add(Target_N67036, (fun(Target_N67056) -> (erlang:get({Target_N67056, '$class'})):getParameter(Target_N67056, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_TWO_ITEM'))) end)(erlang:get({This, request}))) end)(erlang:get({This, optionItem})),
        (fun(Target_N67100) -> (erlang:get({Target_N67100, '$class'})):add(Target_N67100, (fun(Target_N67120) -> (erlang:get({Target_N67120, '$class'})):getParameter(Target_N67120, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_TWO_VALUE'))) end)(erlang:get({This, request}))) end)(erlang:get({This, optionValue})),
        (fun(Target_N67164) -> (erlang:get({Target_N67164, '$class'})):add(Target_N67164, (fun(Target_N67184) -> (erlang:get({Target_N67184, '$class'})):getParameter(Target_N67184, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_THREE_ITEM'))) end)(erlang:get({This, request}))) end)(erlang:get({This, optionItem})),
        (fun(Target_N67228) -> (erlang:get({Target_N67228, '$class'})):add(Target_N67228, (fun(Target_N67248) -> (erlang:get({Target_N67248, '$class'})):getParameter(Target_N67248, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_THREE_VALUE'))) end)(erlang:get({This, request}))) end)(erlang:get({This, optionValue})),
        (fun(Target_N67292) -> (erlang:get({Target_N67292, '$class'})):add(Target_N67292, (fun(Target_N67312) -> (erlang:get({Target_N67312, '$class'})):getParameter(Target_N67312, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FOUR_ITEM'))) end)(erlang:get({This, request}))) end)(erlang:get({This, optionItem})),
        (fun(Target_N67356) -> (erlang:get({Target_N67356, '$class'})):add(Target_N67356, (fun(Target_N67376) -> (erlang:get({Target_N67376, '$class'})):getParameter(Target_N67376, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FOUR_VALUE'))) end)(erlang:get({This, request}))) end)(erlang:get({This, optionValue})),
        (fun(Target_N67420) -> (erlang:get({Target_N67420, '$class'})):add(Target_N67420, (fun(Target_N67440) -> (erlang:get({Target_N67440, '$class'})):getParameter(Target_N67440, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FIVE_ITEM'))) end)(erlang:get({This, request}))) end)(erlang:get({This, optionItem})),
        (fun(Target_N67484) -> (erlang:get({Target_N67484, '$class'})):add(Target_N67484, (fun(Target_N67504) -> (erlang:get({Target_N67504, '$class'})):getParameter(Target_N67504, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FIVE_VALUE'))) end)(erlang:get({This, request}))) end)(erlang:get({This, optionValue})),
        (fun(Target_N67548) -> (erlang:get({Target_N67548, '$class'})):add(Target_N67548, (fun(Target_N67568) -> (erlang:get({Target_N67568, '$class'})):getParameter(Target_N67568, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SIX_ITEM'))) end)(erlang:get({This, request}))) end)(erlang:get({This, optionItem})),
        (fun(Target_N67612) -> (erlang:get({Target_N67612, '$class'})):add(Target_N67612, (fun(Target_N67632) -> (erlang:get({Target_N67632, '$class'})):getParameter(Target_N67632, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SIX_VALUE'))) end)(erlang:get({This, request}))) end)(erlang:get({This, optionValue})),
        (fun(Target_N67676) -> (erlang:get({Target_N67676, '$class'})):add(Target_N67676, (fun(Target_N67696) -> (erlang:get({Target_N67696, '$class'})):getParameter(Target_N67696, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SEVEN_ITEM'))) end)(erlang:get({This, request}))) end)(erlang:get({This, optionItem})),
        (fun(Target_N67740) -> (erlang:get({Target_N67740, '$class'})):add(Target_N67740, (fun(Target_N67760) -> (erlang:get({Target_N67760, '$class'})):getParameter(Target_N67760, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SEVEN_VALUE'))) end)(erlang:get({This, request}))) end)(erlang:get({This, optionValue})),
        (fun(Target_N67804) -> (erlang:get({Target_N67804, '$class'})):add(Target_N67804, (fun(Target_N67824) -> (erlang:get({Target_N67824, '$class'})):getParameter(Target_N67824, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_EIGHT_ITEM'))) end)(erlang:get({This, request}))) end)(erlang:get({This, optionItem})),
        (fun(Target_N67868) -> (erlang:get({Target_N67868, '$class'})):add(Target_N67868, (fun(Target_N67888) -> (erlang:get({Target_N67888, '$class'})):getParameter(Target_N67888, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_EIGHT_VALUE'))) end)(erlang:get({This, request}))) end)(erlang:get({This, optionValue})),
        (fun(Target_N67932) -> (erlang:get({Target_N67932, '$class'})):add(Target_N67932, (fun(Target_N67952) -> (erlang:get({Target_N67952, '$class'})):getParameter(Target_N67952, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_NINE_ITEM'))) end)(erlang:get({This, request}))) end)(erlang:get({This, optionItem})),
        (fun(Target_N67996) -> (erlang:get({Target_N67996, '$class'})):add(Target_N67996, (fun(Target_N68016) -> (erlang:get({Target_N68016, '$class'})):getParameter(Target_N68016, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_NINE_VALUE'))) end)(erlang:get({This, request}))) end)(erlang:get({This, optionValue})),
        erlang:put({This, timeEntered}, (fun(Target_N68075) -> (erlang:get({Target_N68075, '$class'})):getParameter(Target_N68075, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})) end)(erlang:get({This, request}))),
        erlang:put({This, lastModified}, (fun(Target_N68141) -> (erlang:get({Target_N68141, '$class'})):getParameter(Target_N68141, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)(erlang:get({This, request}))).

getHashMap(This) ->
        Values = (fun(Target_N68232) -> (erlang:get({Target_N68232, '$class'})):createHashMap(Target_N68232) end)('StdUtil':getInstance()),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({erlang:get({This, basicItemData}), 'ID'}), erlang:get({This, id})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_ONE_ITEM')), (fun(Target_N68355) -> (erlang:get({Target_N68355, '$class'})):get(Target_N68355, 0) end)(erlang:get({This, optionItem}))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_ONE_VALUE')), (fun(Target_N68420) -> (erlang:get({Target_N68420, '$class'})):get(Target_N68420, 0) end)(erlang:get({This, optionValue}))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_TWO_ITEM')), (fun(Target_N68485) -> (erlang:get({Target_N68485, '$class'})):get(Target_N68485, 1) end)(erlang:get({This, optionItem}))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_TWO_VALUE')), (fun(Target_N68550) -> (erlang:get({Target_N68550, '$class'})):get(Target_N68550, 1) end)(erlang:get({This, optionValue}))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_THREE_ITEM')), (fun(Target_N68615) -> (erlang:get({Target_N68615, '$class'})):get(Target_N68615, 2) end)(erlang:get({This, optionItem}))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_THREE_VALUE')), (fun(Target_N68680) -> (erlang:get({Target_N68680, '$class'})):get(Target_N68680, 2) end)(erlang:get({This, optionValue}))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FOUR_ITEM')), (fun(Target_N68745) -> (erlang:get({Target_N68745, '$class'})):get(Target_N68745, 3) end)(erlang:get({This, optionItem}))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FOUR_VALUE')), (fun(Target_N68810) -> (erlang:get({Target_N68810, '$class'})):get(Target_N68810, 3) end)(erlang:get({This, optionValue}))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FIVE_ITEM')), (fun(Target_N68875) -> (erlang:get({Target_N68875, '$class'})):get(Target_N68875, 4) end)(erlang:get({This, optionItem}))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FIVE_VALUE')), (fun(Target_N68940) -> (erlang:get({Target_N68940, '$class'})):get(Target_N68940, 4) end)(erlang:get({This, optionValue}))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SIX_ITEM')), (fun(Target_N69005) -> (erlang:get({Target_N69005, '$class'})):get(Target_N69005, 5) end)(erlang:get({This, optionItem}))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SIX_VALUE')), (fun(Target_N69070) -> (erlang:get({Target_N69070, '$class'})):get(Target_N69070, 5) end)(erlang:get({This, optionValue}))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SEVEN_ITEM')), (fun(Target_N69135) -> (erlang:get({Target_N69135, '$class'})):get(Target_N69135, 6) end)(erlang:get({This, optionItem}))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SEVEN_VALUE')), (fun(Target_N69200) -> (erlang:get({Target_N69200, '$class'})):get(Target_N69200, 6) end)(erlang:get({This, optionValue}))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_EIGHT_ITEM')), (fun(Target_N69265) -> (erlang:get({Target_N69265, '$class'})):get(Target_N69265, 7) end)(erlang:get({This, optionItem}))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_EIGHT_VALUE')), (fun(Target_N69330) -> (erlang:get({Target_N69330, '$class'})):get(Target_N69330, 7) end)(erlang:get({This, optionValue}))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_NINE_ITEM')), (fun(Target_N69395) -> (erlang:get({Target_N69395, '$class'})):get(Target_N69395, 8) end)(erlang:get({This, optionItem}))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_NINE_VALUE')), (fun(Target_N69460) -> (erlang:get({Target_N69460, '$class'})):get(Target_N69460, 8) end)(erlang:get({This, optionValue}))),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N69570) -> (erlang:get({Target_N69570, '$class'})):toString(Target_N69570) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        Values.

insert(This) ->
        try
        try
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N69813) -> (erlang:get({Target_N69813, '$class'})):toString(Target_N69813) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            Values = 'BasicArrayListD':new(),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, id})),
            Size = (fun(Target_N69968) -> (erlang:get({Target_N69968, '$class'})):size(Target_N69968) end)(erlang:get({This, optionValue})),
            lists:foreach(fun(Index) ->
                (erlang:get({Values, '$class'})):add(Values, (fun(Target_N70027) -> (erlang:get({Target_N70027, '$class'})):get(Target_N70027, Index) end)(erlang:get({This, optionValue}))),
                (erlang:get({Values, '$class'})):add(Values, (fun(Target_N70080) -> (erlang:get({Target_N70080, '$class'})):get(Target_N70080, Index) end)(erlang:get({This, optionItem})))
            end, lists:seq(0, Size - 1)),
            (erlang:get({Values, '$class'})):add(Values, Time),
            (erlang:get({Values, '$class'})):add(Values, Time),
            (fun(Target_N70244) -> (erlang:get({Target_N70244, '$class'})):insert(Target_N70244, Values) end)((fun(Target_N70251) -> (erlang:get({Target_N70251, '$class'})):getBasicOptionItemsEntityInstance(Target_N70251) end)('BasicOptionItemsEntityFactory':getInstance())),
            Success = allbinary_java:string_concat([allbinary_java:string_concat(["Successfully inserted ", erlang:get({This, id})]), " into items table"]),
            case (fun(Target_N70354) -> (erlang:get({Target_N70354, '$class'})):contains(Target_N70354, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70413) -> (erlang:get({Target_N70413, '$class'})):putF(Target_N70413, Success, This, "insert()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat([allbinary_java:string_concat(["Failed to insert ", erlang:get({This, id})]), " into items table"]),
            case (fun(Target_N70537) -> (erlang:get({Target_N70537, '$class'})):contains(Target_N70537, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70596) -> (erlang:get({Target_N70596, '$class'})):put(Target_N70596, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "inserts()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            (fun(Target_N70731) -> (erlang:get({Target_N70731, '$class'})):delete(Target_N70731, erlang:get({This, id})) end)((fun(Target_N70738) -> (erlang:get({Target_N70738, '$class'})):getBasicOptionItemsEntityInstance(Target_N70738) end)('BasicOptionItemsEntityFactory':getInstance())),
            Success = "Successfully deleted",
            case (fun(Target_N70812) -> (erlang:get({Target_N70812, '$class'})):contains(Target_N70812, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70871) -> (erlang:get({Target_N70871, '$class'})):putF(Target_N70871, Success, This, "delete()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete",
            case (fun(Target_N70970) -> (erlang:get({Target_N70970, '$class'})):contains(Target_N70970, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71029) -> (erlang:get({Target_N71029, '$class'})):put(Target_N71029, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            Success = "Update Pricing Successful",
            Values = (erlang:get({This, '$class'})):getHashMap(This),
            (fun(Target_N71233) -> (erlang:get({Target_N71233, '$class'})):update(Target_N71233, Values) end)((fun(Target_N71240) -> (erlang:get({Target_N71240, '$class'})):getBasicOptionItemsEntityInstance(Target_N71240) end)('BasicOptionItemsEntityFactory':getInstance())),
            case (fun(Target_N71280) -> (erlang:get({Target_N71280, '$class'})):contains(Target_N71280, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71339) -> (erlang:get({Target_N71339, '$class'})):putF(Target_N71339, (fun(Target_N71359) -> (erlang:get({Target_N71359, '$class'})):toString(Target_N71359) end)((fun(Target_N71366) -> (erlang:get({Target_N71366, '$class'})):append(Target_N71366, Success) end)((fun(Target_N71373) -> (erlang:get({Target_N71373, '$class'})):append(Target_N71373, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N71380) -> (erlang:get({Target_N71380, '$class'})):append(Target_N71380, erlang:get({This, id})) end)('StringMaker':new())))), This, "update()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat(["Failed to update: ", erlang:get({This, id})]),
            case (fun(Target_N71542) -> (erlang:get({Target_N71542, '$class'})):contains(Target_N71542, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71601) -> (erlang:get({Target_N71601, '$class'})):put(Target_N71601, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

