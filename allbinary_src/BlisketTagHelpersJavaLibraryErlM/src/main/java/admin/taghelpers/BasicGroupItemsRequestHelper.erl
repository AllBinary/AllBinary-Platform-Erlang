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
% import org.allbinary.business.user.commerce.inventory.item.group.BasicGroupItemData
% import org.allbinary.data.tables.user.commerce.inventory.item.groups.BasicGroupItemsEntityFactory
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasicGroupItemsRequestHelper').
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
    allbinary_java:init_field(This, itemOne, undefined),
    allbinary_java:init_field(This, itemTwo, undefined),
    allbinary_java:init_field(This, itemThree, undefined),
    allbinary_java:init_field(This, itemFour, undefined),
    allbinary_java:init_field(This, itemFive, undefined),
    allbinary_java:init_field(This, itemSix, undefined),
    allbinary_java:init_field(This, itemSeven, undefined),
    allbinary_java:init_field(This, itemEight, undefined),
    allbinary_java:init_field(This, itemNine, undefined),
    allbinary_java:init_field(This, itemTen, undefined),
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
        put({This, id}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({get({This, basicItemData}), 'ID'}))),
        put({This, itemOne}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_ONE')))),
        put({This, itemTwo}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_TWO')))),
        put({This, itemThree}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_THREE')))),
        put({This, itemFour}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_FOUR')))),
        put({This, itemFive}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_FIVE')))),
        put({This, itemSix}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_SIX')))),
        put({This, itemSeven}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_SEVEN')))),
        put({This, itemEight}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_EIGHT')))),
        put({This, itemNine}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_NINE')))),
        put({This, itemTen}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_TEN')))),
        put({This, timeEntered}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({'EntryData':getInstance(), 'TIMECREATED'}))),
        put({This, lastModified}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({'EntryData':getInstance(), 'LASTMODIFIED'}))).

getHashMap(This) ->
        Values = (fun(Target_N67565) -> (get({Target_N67565, '$class'})):createHashMap(Target_N67565) end)('StdUtil':getInstance()),
        (get({Values, '$class'})):put(Values, get({get({This, basicItemData}), 'ID'}), get({This, id})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_ONE')), get({This, itemOne})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_TWO')), get({This, itemTwo})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_THREE')), get({This, itemThree})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_FOUR')), get({This, itemFour})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_FIVE')), get({This, itemFive})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_SIX')), get({This, itemSix})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_SEVEN')), get({This, itemSeven})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_EIGHT')), get({This, itemEight})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_NINE')), get({This, itemNine})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_TEN')), get({This, itemTen})),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N68219) -> (get({Target_N68219, '$class'})):toString(Target_N68219) end)((get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (get({Values, '$class'})):put(Values, get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        Values.

insert(This) ->
        try
        try
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N68448) -> (get({Target_N68448, '$class'})):toString(Target_N68448) end)((get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            Values = 'BasicArrayListD':new(),
            (get({Values, '$class'})):add(Values, get({This, id})),
            (get({Values, '$class'})):add(Values, get({This, itemOne})),
            (get({Values, '$class'})):add(Values, get({This, itemTwo})),
            (get({Values, '$class'})):add(Values, get({This, itemThree})),
            (get({Values, '$class'})):add(Values, get({This, itemFour})),
            (get({Values, '$class'})):add(Values, get({This, itemFive})),
            (get({Values, '$class'})):add(Values, get({This, itemSix})),
            (get({Values, '$class'})):add(Values, get({This, itemSeven})),
            (get({Values, '$class'})):add(Values, get({This, itemEight})),
            (get({Values, '$class'})):add(Values, get({This, itemNine})),
            (get({Values, '$class'})):add(Values, get({This, itemTen})),
            (get({Values, '$class'})):add(Values, Time),
            (get({Values, '$class'})):add(Values, Time),
            (fun(Target_N68983) -> (get({Target_N68983, '$class'})):insert(Target_N68983, Values) end)((fun(Target_N68990) -> (get({Target_N68990, '$class'})):getBasicGroupItemsEntityInstance(Target_N68990) end)('BasicGroupItemsEntityFactory':getInstance())),
            Success = allbinary_java:string_concat([allbinary_java:string_concat(["Successfully inserted ", get({This, id})]), " into items table"]),
            case (fun(Target_N69086) -> (get({Target_N69086, '$class'})):contains(Target_N69086, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "insert()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat([allbinary_java:string_concat(["Failed to insert ", get({This, id})]), " into items table"]),
            case (fun(Target_N69269) -> (get({Target_N69269, '$class'})):contains(Target_N69269, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            (fun(Target_N69463) -> (get({Target_N69463, '$class'})):delete(Target_N69463, get({This, id})) end)((fun(Target_N69470) -> (get({Target_N69470, '$class'})):getBasicGroupItemsEntityInstance(Target_N69470) end)('BasicGroupItemsEntityFactory':getInstance())),
            Success = "Successfully deleted",
            case (fun(Target_N69544) -> (get({Target_N69544, '$class'})):contains(Target_N69544, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "delete()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete",
            case (fun(Target_N69702) -> (get({Target_N69702, '$class'})):contains(Target_N69702, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            (fun(Target_N69965) -> (get({Target_N69965, '$class'})):update(Target_N69965, Values) end)((fun(Target_N69972) -> (get({Target_N69972, '$class'})):getBasicGroupItemsEntityInstance(Target_N69972) end)('BasicGroupItemsEntityFactory':getInstance())),
            case (fun(Target_N70012) -> (get({Target_N70012, '$class'})):contains(Target_N70012, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (fun(Target_N70091) -> (get({Target_N70091, '$class'})):toString(Target_N70091) end)((fun(Target_N70098) -> (get({Target_N70098, '$class'})):append(Target_N70098, Success) end)((fun(Target_N70105) -> (get({Target_N70105, '$class'})):append(Target_N70105, get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N70112) -> (get({Target_N70112, '$class'})):append(Target_N70112, get({This, id})) end)('StringMaker':new())))), This, "update()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat(["Failed to update: ", get({This, id})]),
            case (fun(Target_N70274) -> (get({Target_N70274, '$class'})):contains(Target_N70274, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

