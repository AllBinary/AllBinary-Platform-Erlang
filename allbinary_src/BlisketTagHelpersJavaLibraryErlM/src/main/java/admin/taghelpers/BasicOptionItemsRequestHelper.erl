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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, basicItemData}, 'BasicItemData':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'ModifyTable':'$init'(This),
    init_fields(This),
        put({This, request}, (get({PageContext, '$class'})):getRequest(PageContext)),
        (get({This, '$class'})):getFormData(This).

getFormData(This) ->
        put({This, optionItem}, 'BasicArrayListD':new()),
        put({This, optionValue}, 'BasicArrayListD':new()),
        put({This, id}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({get({This, basicItemData}), 'ID'}))),
        put({This, optionOneTitle}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_TITLE')))),
        put({This, defaultOptionItem}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'DEFAULT_OPTION_ITEM')))),
        put({This, defaultOptionValue}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'DEFAULT_OPTION_VALUE')))),
        (get({get({This, optionItem}), '$class'})):add(get({This, optionItem}), (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_ONE_ITEM')))),
        (get({get({This, optionValue}), '$class'})):add(get({This, optionValue}), (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_ONE_VALUE')))),
        (get({get({This, optionItem}), '$class'})):add(get({This, optionItem}), (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_TWO_ITEM')))),
        (get({get({This, optionValue}), '$class'})):add(get({This, optionValue}), (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_TWO_VALUE')))),
        (get({get({This, optionItem}), '$class'})):add(get({This, optionItem}), (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_THREE_ITEM')))),
        (get({get({This, optionValue}), '$class'})):add(get({This, optionValue}), (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_THREE_VALUE')))),
        (get({get({This, optionItem}), '$class'})):add(get({This, optionItem}), (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FOUR_ITEM')))),
        (get({get({This, optionValue}), '$class'})):add(get({This, optionValue}), (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FOUR_VALUE')))),
        (get({get({This, optionItem}), '$class'})):add(get({This, optionItem}), (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FIVE_ITEM')))),
        (get({get({This, optionValue}), '$class'})):add(get({This, optionValue}), (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FIVE_VALUE')))),
        (get({get({This, optionItem}), '$class'})):add(get({This, optionItem}), (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SIX_ITEM')))),
        (get({get({This, optionValue}), '$class'})):add(get({This, optionValue}), (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SIX_VALUE')))),
        (get({get({This, optionItem}), '$class'})):add(get({This, optionItem}), (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SEVEN_ITEM')))),
        (get({get({This, optionValue}), '$class'})):add(get({This, optionValue}), (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SEVEN_VALUE')))),
        (get({get({This, optionItem}), '$class'})):add(get({This, optionItem}), (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_EIGHT_ITEM')))),
        (get({get({This, optionValue}), '$class'})):add(get({This, optionValue}), (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_EIGHT_VALUE')))),
        (get({get({This, optionItem}), '$class'})):add(get({This, optionItem}), (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_NINE_ITEM')))),
        (get({get({This, optionValue}), '$class'})):add(get({This, optionValue}), (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_NINE_VALUE')))),
        put({This, timeEntered}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({'EntryData':getInstance(), 'TIMECREATED'}))),
        put({This, lastModified}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({'EntryData':getInstance(), 'LASTMODIFIED'}))).

getHashMap(This) ->
        Values = (fun(Target_N68232) -> (get({Target_N68232, '$class'})):createHashMap(Target_N68232) end)('StdUtil':getInstance()),
        (get({Values, '$class'})):put(Values, get({get({This, basicItemData}), 'ID'}), get({This, id})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_ONE_ITEM')), (get({get({This, optionItem}), '$class'})):get(get({This, optionItem}), 0)),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_ONE_VALUE')), (get({get({This, optionValue}), '$class'})):get(get({This, optionValue}), 0)),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_TWO_ITEM')), (get({get({This, optionItem}), '$class'})):get(get({This, optionItem}), 1)),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_TWO_VALUE')), (get({get({This, optionValue}), '$class'})):get(get({This, optionValue}), 1)),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_THREE_ITEM')), (get({get({This, optionItem}), '$class'})):get(get({This, optionItem}), 2)),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_THREE_VALUE')), (get({get({This, optionValue}), '$class'})):get(get({This, optionValue}), 2)),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FOUR_ITEM')), (get({get({This, optionItem}), '$class'})):get(get({This, optionItem}), 3)),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FOUR_VALUE')), (get({get({This, optionValue}), '$class'})):get(get({This, optionValue}), 3)),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FIVE_ITEM')), (get({get({This, optionItem}), '$class'})):get(get({This, optionItem}), 4)),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FIVE_VALUE')), (get({get({This, optionValue}), '$class'})):get(get({This, optionValue}), 4)),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SIX_ITEM')), (get({get({This, optionItem}), '$class'})):get(get({This, optionItem}), 5)),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SIX_VALUE')), (get({get({This, optionValue}), '$class'})):get(get({This, optionValue}), 5)),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SEVEN_ITEM')), (get({get({This, optionItem}), '$class'})):get(get({This, optionItem}), 6)),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SEVEN_VALUE')), (get({get({This, optionValue}), '$class'})):get(get({This, optionValue}), 6)),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_EIGHT_ITEM')), (get({get({This, optionItem}), '$class'})):get(get({This, optionItem}), 7)),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_EIGHT_VALUE')), (get({get({This, optionValue}), '$class'})):get(get({This, optionValue}), 7)),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_NINE_ITEM')), (get({get({This, optionItem}), '$class'})):get(get({This, optionItem}), 8)),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_NINE_VALUE')), (get({get({This, optionValue}), '$class'})):get(get({This, optionValue}), 8)),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N69570) -> (get({Target_N69570, '$class'})):toString(Target_N69570) end)((get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (get({Values, '$class'})):put(Values, get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        Values.

insert(This) ->
        try
        try
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N69813) -> (get({Target_N69813, '$class'})):toString(Target_N69813) end)((get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            Values = 'BasicArrayListD':new(),
            (get({Values, '$class'})):add(Values, get({This, id})),
            Size = (get({get({This, optionValue}), '$class'})):size(get({This, optionValue})),
            lists:foreach(fun(Index) ->
                (get({Values, '$class'})):add(Values, (get({get({This, optionValue}), '$class'})):get(get({This, optionValue}), Index)),
                (get({Values, '$class'})):add(Values, (get({get({This, optionItem}), '$class'})):get(get({This, optionItem}), Index))
            end, lists:seq(0, Size - 1)),
            (get({Values, '$class'})):add(Values, Time),
            (get({Values, '$class'})):add(Values, Time),
            (fun(Target_N70244) -> (get({Target_N70244, '$class'})):insert(Target_N70244, Values) end)((fun(Target_N70251) -> (get({Target_N70251, '$class'})):getBasicOptionItemsEntityInstance(Target_N70251) end)('BasicOptionItemsEntityFactory':getInstance())),
            Success = allbinary_java:string_concat([allbinary_java:string_concat(["Successfully inserted ", get({This, id})]), " into items table"]),
            case (fun(Target_N70354) -> (get({Target_N70354, '$class'})):contains(Target_N70354, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "insert()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat([allbinary_java:string_concat(["Failed to insert ", get({This, id})]), " into items table"]),
            case (fun(Target_N70537) -> (get({Target_N70537, '$class'})):contains(Target_N70537, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "inserts()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            (fun(Target_N70731) -> (get({Target_N70731, '$class'})):delete(Target_N70731, get({This, id})) end)((fun(Target_N70738) -> (get({Target_N70738, '$class'})):getBasicOptionItemsEntityInstance(Target_N70738) end)('BasicOptionItemsEntityFactory':getInstance())),
            Success = "Successfully deleted",
            case (fun(Target_N70812) -> (get({Target_N70812, '$class'})):contains(Target_N70812, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "delete()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete",
            case (fun(Target_N70970) -> (get({Target_N70970, '$class'})):contains(Target_N70970, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            Success = "Update Pricing Successful",
            Values = (get({This, '$class'})):getHashMap(This),
            (fun(Target_N71233) -> (get({Target_N71233, '$class'})):update(Target_N71233, Values) end)((fun(Target_N71240) -> (get({Target_N71240, '$class'})):getBasicOptionItemsEntityInstance(Target_N71240) end)('BasicOptionItemsEntityFactory':getInstance())),
            case (fun(Target_N71280) -> (get({Target_N71280, '$class'})):contains(Target_N71280, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (fun(Target_N71359) -> (get({Target_N71359, '$class'})):toString(Target_N71359) end)((fun(Target_N71366) -> (get({Target_N71366, '$class'})):append(Target_N71366, Success) end)((fun(Target_N71373) -> (get({Target_N71373, '$class'})):append(Target_N71373, get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N71380) -> (get({Target_N71380, '$class'})):append(Target_N71380, get({This, id})) end)('StringMaker':new())))), This, "update()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat(["Failed to update: ", get({This, id})]),
            case (fun(Target_N71542) -> (get({Target_N71542, '$class'})):contains(Target_N71542, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

