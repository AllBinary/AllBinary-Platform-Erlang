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
% import org.allbinary.business.user.commerce.inventory.item.special.SpecialItemData
% import org.allbinary.data.tables.user.commerce.inventory.item.special.SpecialItemsEntityFactory
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('SpecialItemsRequestHelper').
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
    allbinary_java:init_field(This, enabled, undefined),
    allbinary_java:init_field(This, number, undefined),
    allbinary_java:init_field(This, startTime, undefined),
    allbinary_java:init_field(This, endTime, undefined),
    allbinary_java:init_field(This, price, undefined),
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
        erlang:put({This, id}, (fun(Target_N66627) -> (erlang:get({Target_N66627, '$class'})):getParameter(Target_N66627, erlang:get({erlang:get({This, basicItemData}), 'ID'})) end)(erlang:get({This, request}))),
        erlang:put({This, number}, (fun(Target_N66685) -> (erlang:get({Target_N66685, '$class'})):getParameter(Target_N66685, erlang:get({erlang:get({This, basicItemData}), 'NUMBER'})) end)(erlang:get({This, request}))),
        erlang:put({This, enabled}, (fun(Target_N66743) -> (erlang:get({Target_N66743, '$class'})):getParameter(Target_N66743, erlang:get({'EntryData':getInstance(), 'ENABLE'})) end)(erlang:get({This, request}))),
        erlang:put({This, startTime}, (fun(Target_N66809) -> (erlang:get({Target_N66809, '$class'})):getParameter(Target_N66809, erlang:get(allbinary_java:static_key('SpecialItemData', 'START_TIME'))) end)(erlang:get({This, request}))),
        erlang:put({This, endTime}, (fun(Target_N66867) -> (erlang:get({Target_N66867, '$class'})):getParameter(Target_N66867, erlang:get(allbinary_java:static_key('SpecialItemData', 'END_TIME'))) end)(erlang:get({This, request}))),
        erlang:put({This, price}, (fun(Target_N66925) -> (erlang:get({Target_N66925, '$class'})):getParameter(Target_N66925, erlang:get({erlang:get({This, basicItemData}), 'PRICE'})) end)(erlang:get({This, request}))),
        erlang:put({This, timeEntered}, (fun(Target_N66983) -> (erlang:get({Target_N66983, '$class'})):getParameter(Target_N66983, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})) end)(erlang:get({This, request}))),
        erlang:put({This, lastModified}, (fun(Target_N67049) -> (erlang:get({Target_N67049, '$class'})):getParameter(Target_N67049, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)(erlang:get({This, request}))).

getHashMap(This) ->
        Values = (fun(Target_N67133) -> (erlang:get({Target_N67133, '$class'})):createHashMap(Target_N67133) end)('StdUtil':getInstance()),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({erlang:get({This, basicItemData}), 'ID'}), erlang:get({This, id})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({erlang:get({This, basicItemData}), 'NUMBER'}), erlang:get({This, number})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({'EntryData':getInstance(), 'ENABLE'}), erlang:get({This, enabled})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('SpecialItemData', 'START_TIME')), erlang:get({This, startTime})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('SpecialItemData', 'END_TIME')), erlang:get({This, endTime})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({erlang:get({This, basicItemData}), 'PRICE'}), erlang:get({This, price})),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N67548) -> (erlang:get({Target_N67548, '$class'})):toString(Target_N67548) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        Values.

insert(This) ->
        try
        try
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N67777) -> (erlang:get({Target_N67777, '$class'})):toString(Target_N67777) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            Values = 'BasicArrayListD':new(),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, id})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, number})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, enabled})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, startTime})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, endTime})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, price})),
            (erlang:get({Values, '$class'})):add(Values, Time),
            (erlang:get({Values, '$class'})):add(Values, Time),
            (fun(Target_N68142) -> (erlang:get({Target_N68142, '$class'})):insert(Target_N68142, Values) end)((fun(Target_N68149) -> (erlang:get({Target_N68149, '$class'})):getSpecialItemsEntityInstance(Target_N68149) end)('SpecialItemsEntityFactory':getInstance())),
            Success = allbinary_java:string_concat([allbinary_java:string_concat(["Successfully inserted ", erlang:get({This, id})]), " into items table"]),
            case (fun(Target_N68245) -> (erlang:get({Target_N68245, '$class'})):contains(Target_N68245, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68304) -> (erlang:get({Target_N68304, '$class'})):putF(Target_N68304, Success, This, "insert()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat([allbinary_java:string_concat(["Failed to insert ", erlang:get({This, id})]), " into items table"]),
            case (fun(Target_N68428) -> (erlang:get({Target_N68428, '$class'})):contains(Target_N68428, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68487) -> (erlang:get({Target_N68487, '$class'})):put(Target_N68487, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "inserts()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            (fun(Target_N68622) -> (erlang:get({Target_N68622, '$class'})):delete(Target_N68622, erlang:get({This, id})) end)((fun(Target_N68629) -> (erlang:get({Target_N68629, '$class'})):getSpecialItemsEntityInstance(Target_N68629) end)('SpecialItemsEntityFactory':getInstance())),
            Success = "Successfully deleted",
            case (fun(Target_N68703) -> (erlang:get({Target_N68703, '$class'})):contains(Target_N68703, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68762) -> (erlang:get({Target_N68762, '$class'})):putF(Target_N68762, Success, This, "delete()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete",
            case (fun(Target_N68861) -> (erlang:get({Target_N68861, '$class'})):contains(Target_N68861, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68920) -> (erlang:get({Target_N68920, '$class'})):put(Target_N68920, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            Success = "Update Successful",
            Values = (erlang:get({This, '$class'})):getHashMap(This),
            (fun(Target_N69124) -> (erlang:get({Target_N69124, '$class'})):update(Target_N69124, Values) end)((fun(Target_N69131) -> (erlang:get({Target_N69131, '$class'})):getSpecialItemsEntityInstance(Target_N69131) end)('SpecialItemsEntityFactory':getInstance())),
            case (fun(Target_N69171) -> (erlang:get({Target_N69171, '$class'})):contains(Target_N69171, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69230) -> (erlang:get({Target_N69230, '$class'})):putF(Target_N69230, (fun(Target_N69250) -> (erlang:get({Target_N69250, '$class'})):toString(Target_N69250) end)((fun(Target_N69257) -> (erlang:get({Target_N69257, '$class'})):append(Target_N69257, Success) end)((fun(Target_N69264) -> (erlang:get({Target_N69264, '$class'})):append(Target_N69264, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N69271) -> (erlang:get({Target_N69271, '$class'})):append(Target_N69271, erlang:get({This, id})) end)('StringMaker':new())))), This, "update()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat(["Failed to update: ", erlang:get({This, id})]),
            case (fun(Target_N69433) -> (erlang:get({Target_N69433, '$class'})):contains(Target_N69433, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69492) -> (erlang:get({Target_N69492, '$class'})):put(Target_N69492, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

