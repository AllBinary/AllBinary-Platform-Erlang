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
% import org.allbinary.business.user.commerce.inventory.item.permission.PermissionItemData
% import org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntityFactory
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PermissionItemsRequestHelper').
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
    allbinary_java:init_field(This, who, undefined),
    allbinary_java:init_field(This, what, undefined),
    allbinary_java:init_field(This, type, undefined),
    allbinary_java:init_field(This, remoteAddr, undefined),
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
        put({This, who}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('PermissionItemData', 'WHO')))),
        put({This, what}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('PermissionItemData', 'WHAT')))),
        put({This, type}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('PermissionItemData', 'TYPE')))),
        put({This, remoteAddr}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('PermissionItemData', 'REMOTE_ADDR')))),
        put({This, startTime}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('PermissionItemData', 'START_TIME')))),
        put({This, endTime}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('PermissionItemData', 'END_TIME')))),
        put({This, price}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({get({This, basicItemData}), 'PRICE'}))),
        put({This, timeEntered}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({'EntryData':getInstance(), 'TIMECREATED'}))),
        put({This, lastModified}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({'EntryData':getInstance(), 'LASTMODIFIED'}))).

getHashMap(This) ->
        Values = (fun(Target_N67485) -> (get({Target_N67485, '$class'})):createHashMap(Target_N67485) end)('StdUtil':getInstance()),
        (get({Values, '$class'})):put(Values, get({get({This, basicItemData}), 'ID'}), get({This, id})),
        (get({Values, '$class'})):put(Values, get({get({This, basicItemData}), 'NUMBER'}), get({This, number})),
        (get({Values, '$class'})):put(Values, get({'EntryData':getInstance(), 'ENABLE'}), get({This, enabled})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('PermissionItemData', 'WHO')), get({This, who})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('PermissionItemData', 'WHAT')), get({This, what})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('PermissionItemData', 'TYPE')), get({This, type})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('PermissionItemData', 'REMOTE_ADDR')), get({This, remoteAddr})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('PermissionItemData', 'START_TIME')), get({This, startTime})),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('PermissionItemData', 'END_TIME')), get({This, endTime})),
        (get({Values, '$class'})):put(Values, get({get({This, basicItemData}), 'PRICE'}), get({This, price})),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N68100) -> (get({Target_N68100, '$class'})):toString(Target_N68100) end)((get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (get({Values, '$class'})):put(Values, get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        Values.

insert(This) ->
        try
        try
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N68329) -> (get({Target_N68329, '$class'})):toString(Target_N68329) end)((get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            Values = 'BasicArrayListD':new(),
            (get({Values, '$class'})):add(Values, get({This, id})),
            (get({Values, '$class'})):add(Values, get({This, number})),
            (get({Values, '$class'})):add(Values, get({This, enabled})),
            (get({Values, '$class'})):add(Values, get({This, who})),
            (get({Values, '$class'})):add(Values, get({This, what})),
            (get({Values, '$class'})):add(Values, get({This, type})),
            (get({Values, '$class'})):add(Values, get({This, remoteAddr})),
            (get({Values, '$class'})):add(Values, get({This, startTime})),
            (get({Values, '$class'})):add(Values, get({This, endTime})),
            (get({Values, '$class'})):add(Values, get({This, price})),
            (get({Values, '$class'})):add(Values, Time),
            (get({Values, '$class'})):add(Values, Time),
            (fun(Target_N68830) -> (get({Target_N68830, '$class'})):insert(Target_N68830, Values) end)((fun(Target_N68837) -> (get({Target_N68837, '$class'})):getPermissionItemsEntityInstance(Target_N68837) end)('PermissionItemsEntityFactory':getInstance())),
            Success = allbinary_java:string_concat([allbinary_java:string_concat(["Successfully inserted ", get({This, id})]), " into items table"]),
            case (fun(Target_N68933) -> (get({Target_N68933, '$class'})):contains(Target_N68933, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "insert()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat([allbinary_java:string_concat(["Failed to insert ", get({This, id})]), " into items table"]),
            case (fun(Target_N69116) -> (get({Target_N69116, '$class'})):contains(Target_N69116, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            (fun(Target_N69310) -> (get({Target_N69310, '$class'})):delete(Target_N69310, get({This, id})) end)((fun(Target_N69317) -> (get({Target_N69317, '$class'})):getPermissionItemsEntityInstance(Target_N69317) end)('PermissionItemsEntityFactory':getInstance())),
            Success = "Successfully deleted",
            case (fun(Target_N69391) -> (get({Target_N69391, '$class'})):contains(Target_N69391, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "delete()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete",
            case (fun(Target_N69549) -> (get({Target_N69549, '$class'})):contains(Target_N69549, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            (fun(Target_N69812) -> (get({Target_N69812, '$class'})):update(Target_N69812, Values) end)((fun(Target_N69819) -> (get({Target_N69819, '$class'})):getPermissionItemsEntityInstance(Target_N69819) end)('PermissionItemsEntityFactory':getInstance())),
            case (fun(Target_N69859) -> (get({Target_N69859, '$class'})):contains(Target_N69859, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (fun(Target_N69938) -> (get({Target_N69938, '$class'})):toString(Target_N69938) end)((fun(Target_N69945) -> (get({Target_N69945, '$class'})):append(Target_N69945, Success) end)((fun(Target_N69952) -> (get({Target_N69952, '$class'})):append(Target_N69952, get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N69959) -> (get({Target_N69959, '$class'})):append(Target_N69959, get({This, id})) end)('StringMaker':new())))), This, "update()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat(["Failed to update: ", get({This, id})]),
            case (fun(Target_N70121) -> (get({Target_N70121, '$class'})):contains(Target_N70121, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

