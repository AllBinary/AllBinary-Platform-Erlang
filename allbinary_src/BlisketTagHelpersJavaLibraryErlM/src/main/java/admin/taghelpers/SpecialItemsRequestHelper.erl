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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, basicItemData}, 'BasicItemData':getInstance()),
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
        put({This, number}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({get({This, basicItemData}), 'NUMBER'}))),
        put({This, enabled}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({'EntryData':getInstance(), 'ENABLE'}))),
        put({This, startTime}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('SpecialItemData', 'START_TIME')))),
        put({This, endTime}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('SpecialItemData', 'END_TIME')))),
        put({This, price}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({get({This, basicItemData}), 'PRICE'}))),
        put({This, timeEntered}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({'EntryData':getInstance(), 'TIMECREATED'}))),
        put({This, lastModified}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({'EntryData':getInstance(), 'LASTMODIFIED'}))).

getHashMap(This) ->
        Values = (fun(Target_N67133) -> (get({Target_N67133, '$class'})):createHashMap(Target_N67133) end)('StdUtil':getInstance()),
        (get({Values, '$class'})):put(Values, get({get({This, basicItemData}), 'ID'}), get({This, id})),
        (get({Values, '$class'})):put(Values, get({get({This, basicItemData}), 'NUMBER'}), get({This, number})),
        (get({Values, '$class'})):put(Values, get({'EntryData':getInstance(), 'ENABLE'}), get({This, enabled})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('SpecialItemData', 'START_TIME')), get({This, startTime})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('SpecialItemData', 'END_TIME')), get({This, endTime})),
        (get({Values, '$class'})):put(Values, get({get({This, basicItemData}), 'PRICE'}), get({This, price})),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N67548) -> (get({Target_N67548, '$class'})):toString(Target_N67548) end)((get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (get({Values, '$class'})):put(Values, get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        Values.

insert(This) ->
        try
        try
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N67777) -> (get({Target_N67777, '$class'})):toString(Target_N67777) end)((get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            Values = 'BasicArrayListD':new(),
            (get({Values, '$class'})):add(Values, get({This, id})),
            (get({Values, '$class'})):add(Values, get({This, number})),
            (get({Values, '$class'})):add(Values, get({This, enabled})),
            (get({Values, '$class'})):add(Values, get({This, startTime})),
            (get({Values, '$class'})):add(Values, get({This, endTime})),
            (get({Values, '$class'})):add(Values, get({This, price})),
            (get({Values, '$class'})):add(Values, Time),
            (get({Values, '$class'})):add(Values, Time),
            (fun(Target_N68142) -> (get({Target_N68142, '$class'})):insert(Target_N68142, Values) end)((fun(Target_N68149) -> (get({Target_N68149, '$class'})):getSpecialItemsEntityInstance(Target_N68149) end)('SpecialItemsEntityFactory':getInstance())),
            Success = allbinary_java:string_concat([allbinary_java:string_concat(["Successfully inserted ", get({This, id})]), " into items table"]),
            case (fun(Target_N68245) -> (get({Target_N68245, '$class'})):contains(Target_N68245, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "insert()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat([allbinary_java:string_concat(["Failed to insert ", get({This, id})]), " into items table"]),
            case (fun(Target_N68428) -> (get({Target_N68428, '$class'})):contains(Target_N68428, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            (fun(Target_N68622) -> (get({Target_N68622, '$class'})):delete(Target_N68622, get({This, id})) end)((fun(Target_N68629) -> (get({Target_N68629, '$class'})):getSpecialItemsEntityInstance(Target_N68629) end)('SpecialItemsEntityFactory':getInstance())),
            Success = "Successfully deleted",
            case (fun(Target_N68703) -> (get({Target_N68703, '$class'})):contains(Target_N68703, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "delete()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete",
            case (fun(Target_N68861) -> (get({Target_N68861, '$class'})):contains(Target_N68861, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            Success = "Update Successful",
            Values = (get({This, '$class'})):getHashMap(This),
            (fun(Target_N69124) -> (get({Target_N69124, '$class'})):update(Target_N69124, Values) end)((fun(Target_N69131) -> (get({Target_N69131, '$class'})):getSpecialItemsEntityInstance(Target_N69131) end)('SpecialItemsEntityFactory':getInstance())),
            case (fun(Target_N69171) -> (get({Target_N69171, '$class'})):contains(Target_N69171, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (fun(Target_N69250) -> (get({Target_N69250, '$class'})):toString(Target_N69250) end)((fun(Target_N69257) -> (get({Target_N69257, '$class'})):append(Target_N69257, Success) end)((fun(Target_N69264) -> (get({Target_N69264, '$class'})):append(Target_N69264, get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N69271) -> (get({Target_N69271, '$class'})):append(Target_N69271, get({This, id})) end)('StringMaker':new())))), This, "update()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat(["Failed to update: ", get({This, id})]),
            case (fun(Target_N69433) -> (get({Target_N69433, '$class'})):contains(Target_N69433, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

