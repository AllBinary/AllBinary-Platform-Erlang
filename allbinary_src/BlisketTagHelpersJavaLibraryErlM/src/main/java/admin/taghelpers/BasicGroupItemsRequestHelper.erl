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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'ModifyTable':'$init'(This),
    init_fields(This),
        erlang:put({This, request}, (erlang:get({PageContext, '$class'})):getRequest(PageContext)),
        (erlang:get({This, '$class'})):getFormData(This).

getFormData(This) ->
        erlang:put({This, id}, (fun(Target_N66777) -> (erlang:get({Target_N66777, '$class'})):getParameter(Target_N66777, erlang:get({erlang:get({This, basicItemData}), 'ID'})) end)(erlang:get({This, request}))),
        erlang:put({This, itemOne}, (fun(Target_N66835) -> (erlang:get({Target_N66835, '$class'})):getParameter(Target_N66835, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_ONE'))) end)(erlang:get({This, request}))),
        erlang:put({This, itemTwo}, (fun(Target_N66893) -> (erlang:get({Target_N66893, '$class'})):getParameter(Target_N66893, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_TWO'))) end)(erlang:get({This, request}))),
        erlang:put({This, itemThree}, (fun(Target_N66951) -> (erlang:get({Target_N66951, '$class'})):getParameter(Target_N66951, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_THREE'))) end)(erlang:get({This, request}))),
        erlang:put({This, itemFour}, (fun(Target_N67009) -> (erlang:get({Target_N67009, '$class'})):getParameter(Target_N67009, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_FOUR'))) end)(erlang:get({This, request}))),
        erlang:put({This, itemFive}, (fun(Target_N67067) -> (erlang:get({Target_N67067, '$class'})):getParameter(Target_N67067, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_FIVE'))) end)(erlang:get({This, request}))),
        erlang:put({This, itemSix}, (fun(Target_N67125) -> (erlang:get({Target_N67125, '$class'})):getParameter(Target_N67125, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_SIX'))) end)(erlang:get({This, request}))),
        erlang:put({This, itemSeven}, (fun(Target_N67183) -> (erlang:get({Target_N67183, '$class'})):getParameter(Target_N67183, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_SEVEN'))) end)(erlang:get({This, request}))),
        erlang:put({This, itemEight}, (fun(Target_N67241) -> (erlang:get({Target_N67241, '$class'})):getParameter(Target_N67241, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_EIGHT'))) end)(erlang:get({This, request}))),
        erlang:put({This, itemNine}, (fun(Target_N67299) -> (erlang:get({Target_N67299, '$class'})):getParameter(Target_N67299, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_NINE'))) end)(erlang:get({This, request}))),
        erlang:put({This, itemTen}, (fun(Target_N67357) -> (erlang:get({Target_N67357, '$class'})):getParameter(Target_N67357, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_TEN'))) end)(erlang:get({This, request}))),
        erlang:put({This, timeEntered}, (fun(Target_N67415) -> (erlang:get({Target_N67415, '$class'})):getParameter(Target_N67415, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})) end)(erlang:get({This, request}))),
        erlang:put({This, lastModified}, (fun(Target_N67481) -> (erlang:get({Target_N67481, '$class'})):getParameter(Target_N67481, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)(erlang:get({This, request}))).

getHashMap(This) ->
        Values = (fun(Target_N67565) -> (erlang:get({Target_N67565, '$class'})):createHashMap(Target_N67565) end)('StdUtil':getInstance()),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({erlang:get({This, basicItemData}), 'ID'}), erlang:get({This, id})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_ONE')), erlang:get({This, itemOne})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_TWO')), erlang:get({This, itemTwo})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_THREE')), erlang:get({This, itemThree})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_FOUR')), erlang:get({This, itemFour})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_FIVE')), erlang:get({This, itemFive})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_SIX')), erlang:get({This, itemSix})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_SEVEN')), erlang:get({This, itemSeven})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_EIGHT')), erlang:get({This, itemEight})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_NINE')), erlang:get({This, itemNine})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('BasicGroupItemData', 'ITEM_TEN')), erlang:get({This, itemTen})),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N68219) -> (erlang:get({Target_N68219, '$class'})):toString(Target_N68219) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        Values.

insert(This) ->
        try
        try
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N68448) -> (erlang:get({Target_N68448, '$class'})):toString(Target_N68448) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            Values = 'BasicArrayListD':new(),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, id})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, itemOne})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, itemTwo})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, itemThree})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, itemFour})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, itemFive})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, itemSix})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, itemSeven})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, itemEight})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, itemNine})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, itemTen})),
            (erlang:get({Values, '$class'})):add(Values, Time),
            (erlang:get({Values, '$class'})):add(Values, Time),
            (fun(Target_N68983) -> (erlang:get({Target_N68983, '$class'})):insert(Target_N68983, Values) end)((fun(Target_N68990) -> (erlang:get({Target_N68990, '$class'})):getBasicGroupItemsEntityInstance(Target_N68990) end)('BasicGroupItemsEntityFactory':getInstance())),
            Success = allbinary_java:string_concat([allbinary_java:string_concat(["Successfully inserted ", erlang:get({This, id})]), " into items table"]),
            case (fun(Target_N69086) -> (erlang:get({Target_N69086, '$class'})):contains(Target_N69086, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69145) -> (erlang:get({Target_N69145, '$class'})):putF(Target_N69145, Success, This, "insert()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat([allbinary_java:string_concat(["Failed to insert ", erlang:get({This, id})]), " into items table"]),
            case (fun(Target_N69269) -> (erlang:get({Target_N69269, '$class'})):contains(Target_N69269, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69328) -> (erlang:get({Target_N69328, '$class'})):put(Target_N69328, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "inserts()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            (fun(Target_N69463) -> (erlang:get({Target_N69463, '$class'})):delete(Target_N69463, erlang:get({This, id})) end)((fun(Target_N69470) -> (erlang:get({Target_N69470, '$class'})):getBasicGroupItemsEntityInstance(Target_N69470) end)('BasicGroupItemsEntityFactory':getInstance())),
            Success = "Successfully deleted",
            case (fun(Target_N69544) -> (erlang:get({Target_N69544, '$class'})):contains(Target_N69544, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69603) -> (erlang:get({Target_N69603, '$class'})):putF(Target_N69603, Success, This, "delete()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete",
            case (fun(Target_N69702) -> (erlang:get({Target_N69702, '$class'})):contains(Target_N69702, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69761) -> (erlang:get({Target_N69761, '$class'})):put(Target_N69761, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E) end)(erlang:get({This, logUtil}));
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
            (fun(Target_N69965) -> (erlang:get({Target_N69965, '$class'})):update(Target_N69965, Values) end)((fun(Target_N69972) -> (erlang:get({Target_N69972, '$class'})):getBasicGroupItemsEntityInstance(Target_N69972) end)('BasicGroupItemsEntityFactory':getInstance())),
            case (fun(Target_N70012) -> (erlang:get({Target_N70012, '$class'})):contains(Target_N70012, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70071) -> (erlang:get({Target_N70071, '$class'})):putF(Target_N70071, (fun(Target_N70091) -> (erlang:get({Target_N70091, '$class'})):toString(Target_N70091) end)((fun(Target_N70098) -> (erlang:get({Target_N70098, '$class'})):append(Target_N70098, Success) end)((fun(Target_N70105) -> (erlang:get({Target_N70105, '$class'})):append(Target_N70105, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N70112) -> (erlang:get({Target_N70112, '$class'})):append(Target_N70112, erlang:get({This, id})) end)('StringMaker':new())))), This, "update()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat(["Failed to update: ", erlang:get({This, id})]),
            case (fun(Target_N70274) -> (erlang:get({Target_N70274, '$class'})):contains(Target_N70274, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70333) -> (erlang:get({Target_N70333, '$class'})):put(Target_N70333, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

