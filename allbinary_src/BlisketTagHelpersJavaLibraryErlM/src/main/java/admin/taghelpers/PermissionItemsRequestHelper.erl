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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'ModifyTable':'$init'(This),
    init_fields(This),
        erlang:put({This, request}, (erlang:get({PageContext, '$class'})):getRequest(PageContext)),
        (erlang:get({This, '$class'})):getFormData(This).

getFormData(This) ->
        erlang:put({This, id}, (fun(Target_N66747) -> (erlang:get({Target_N66747, '$class'})):getParameter(Target_N66747, erlang:get({erlang:get({This, basicItemData}), 'ID'})) end)(erlang:get({This, request}))),
        erlang:put({This, number}, (fun(Target_N66805) -> (erlang:get({Target_N66805, '$class'})):getParameter(Target_N66805, erlang:get({erlang:get({This, basicItemData}), 'NUMBER'})) end)(erlang:get({This, request}))),
        erlang:put({This, enabled}, (fun(Target_N66863) -> (erlang:get({Target_N66863, '$class'})):getParameter(Target_N66863, erlang:get({'EntryData':getInstance(), 'ENABLE'})) end)(erlang:get({This, request}))),
        erlang:put({This, who}, (fun(Target_N66929) -> (erlang:get({Target_N66929, '$class'})):getParameter(Target_N66929, erlang:get(allbinary_java:static_key('PermissionItemData', 'WHO'))) end)(erlang:get({This, request}))),
        erlang:put({This, what}, (fun(Target_N66987) -> (erlang:get({Target_N66987, '$class'})):getParameter(Target_N66987, erlang:get(allbinary_java:static_key('PermissionItemData', 'WHAT'))) end)(erlang:get({This, request}))),
        erlang:put({This, type}, (fun(Target_N67045) -> (erlang:get({Target_N67045, '$class'})):getParameter(Target_N67045, erlang:get(allbinary_java:static_key('PermissionItemData', 'TYPE'))) end)(erlang:get({This, request}))),
        erlang:put({This, remoteAddr}, (fun(Target_N67103) -> (erlang:get({Target_N67103, '$class'})):getParameter(Target_N67103, erlang:get(allbinary_java:static_key('PermissionItemData', 'REMOTE_ADDR'))) end)(erlang:get({This, request}))),
        erlang:put({This, startTime}, (fun(Target_N67161) -> (erlang:get({Target_N67161, '$class'})):getParameter(Target_N67161, erlang:get(allbinary_java:static_key('PermissionItemData', 'START_TIME'))) end)(erlang:get({This, request}))),
        erlang:put({This, endTime}, (fun(Target_N67219) -> (erlang:get({Target_N67219, '$class'})):getParameter(Target_N67219, erlang:get(allbinary_java:static_key('PermissionItemData', 'END_TIME'))) end)(erlang:get({This, request}))),
        erlang:put({This, price}, (fun(Target_N67277) -> (erlang:get({Target_N67277, '$class'})):getParameter(Target_N67277, erlang:get({erlang:get({This, basicItemData}), 'PRICE'})) end)(erlang:get({This, request}))),
        erlang:put({This, timeEntered}, (fun(Target_N67335) -> (erlang:get({Target_N67335, '$class'})):getParameter(Target_N67335, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})) end)(erlang:get({This, request}))),
        erlang:put({This, lastModified}, (fun(Target_N67401) -> (erlang:get({Target_N67401, '$class'})):getParameter(Target_N67401, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)(erlang:get({This, request}))).

getHashMap(This) ->
        Values = (fun(Target_N67485) -> (erlang:get({Target_N67485, '$class'})):createHashMap(Target_N67485) end)('StdUtil':getInstance()),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({erlang:get({This, basicItemData}), 'ID'}), erlang:get({This, id})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({erlang:get({This, basicItemData}), 'NUMBER'}), erlang:get({This, number})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({'EntryData':getInstance(), 'ENABLE'}), erlang:get({This, enabled})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('PermissionItemData', 'WHO')), erlang:get({This, who})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('PermissionItemData', 'WHAT')), erlang:get({This, what})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('PermissionItemData', 'TYPE')), erlang:get({This, type})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('PermissionItemData', 'REMOTE_ADDR')), erlang:get({This, remoteAddr})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('PermissionItemData', 'START_TIME')), erlang:get({This, startTime})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('PermissionItemData', 'END_TIME')), erlang:get({This, endTime})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({erlang:get({This, basicItemData}), 'PRICE'}), erlang:get({This, price})),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N68100) -> (erlang:get({Target_N68100, '$class'})):toString(Target_N68100) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        Values.

insert(This) ->
        try
        try
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N68329) -> (erlang:get({Target_N68329, '$class'})):toString(Target_N68329) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            Values = 'BasicArrayListD':new(),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, id})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, number})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, enabled})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, who})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, what})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, type})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, remoteAddr})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, startTime})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, endTime})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, price})),
            (erlang:get({Values, '$class'})):add(Values, Time),
            (erlang:get({Values, '$class'})):add(Values, Time),
            (fun(Target_N68830) -> (erlang:get({Target_N68830, '$class'})):insert(Target_N68830, Values) end)((fun(Target_N68837) -> (erlang:get({Target_N68837, '$class'})):getPermissionItemsEntityInstance(Target_N68837) end)('PermissionItemsEntityFactory':getInstance())),
            Success = allbinary_java:string_concat([allbinary_java:string_concat(["Successfully inserted ", erlang:get({This, id})]), " into items table"]),
            case (fun(Target_N68933) -> (erlang:get({Target_N68933, '$class'})):contains(Target_N68933, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68992) -> (erlang:get({Target_N68992, '$class'})):putF(Target_N68992, Success, This, "insert()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat([allbinary_java:string_concat(["Failed to insert ", erlang:get({This, id})]), " into items table"]),
            case (fun(Target_N69116) -> (erlang:get({Target_N69116, '$class'})):contains(Target_N69116, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69175) -> (erlang:get({Target_N69175, '$class'})):put(Target_N69175, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "inserts()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            (fun(Target_N69310) -> (erlang:get({Target_N69310, '$class'})):delete(Target_N69310, erlang:get({This, id})) end)((fun(Target_N69317) -> (erlang:get({Target_N69317, '$class'})):getPermissionItemsEntityInstance(Target_N69317) end)('PermissionItemsEntityFactory':getInstance())),
            Success = "Successfully deleted",
            case (fun(Target_N69391) -> (erlang:get({Target_N69391, '$class'})):contains(Target_N69391, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69450) -> (erlang:get({Target_N69450, '$class'})):putF(Target_N69450, Success, This, "delete()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete",
            case (fun(Target_N69549) -> (erlang:get({Target_N69549, '$class'})):contains(Target_N69549, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69608) -> (erlang:get({Target_N69608, '$class'})):put(Target_N69608, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E) end)(erlang:get({This, logUtil}));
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
            (fun(Target_N69812) -> (erlang:get({Target_N69812, '$class'})):update(Target_N69812, Values) end)((fun(Target_N69819) -> (erlang:get({Target_N69819, '$class'})):getPermissionItemsEntityInstance(Target_N69819) end)('PermissionItemsEntityFactory':getInstance())),
            case (fun(Target_N69859) -> (erlang:get({Target_N69859, '$class'})):contains(Target_N69859, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69918) -> (erlang:get({Target_N69918, '$class'})):putF(Target_N69918, (fun(Target_N69938) -> (erlang:get({Target_N69938, '$class'})):toString(Target_N69938) end)((fun(Target_N69945) -> (erlang:get({Target_N69945, '$class'})):append(Target_N69945, Success) end)((fun(Target_N69952) -> (erlang:get({Target_N69952, '$class'})):append(Target_N69952, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N69959) -> (erlang:get({Target_N69959, '$class'})):append(Target_N69959, erlang:get({This, id})) end)('StringMaker':new())))), This, "update()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat(["Failed to update: ", erlang:get({This, id})]),
            case (fun(Target_N70121) -> (erlang:get({Target_N70121, '$class'})):contains(Target_N70121, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70180) -> (erlang:get({Target_N70180, '$class'})):put(Target_N70180, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

