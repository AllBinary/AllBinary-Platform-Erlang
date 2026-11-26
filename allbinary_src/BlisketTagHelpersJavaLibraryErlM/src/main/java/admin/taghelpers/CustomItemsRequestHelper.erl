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
% import org.allbinary.business.DynamicObjectData
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.business.user.commerce.inventory.item.custom.CustomItemData
% import org.allbinary.data.tables.user.commerce.inventory.item.customs.CustomItemsEntityFactory
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CustomItemsRequestHelper').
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
    allbinary_java:init_field(This, className, undefined),
    allbinary_java:init_field(This, packageName, undefined),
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
        erlang:put({This, id}, (fun(Target_N66562) -> (erlang:get({Target_N66562, '$class'})):getParameter(Target_N66562, erlang:get({erlang:get({This, basicItemData}), 'ID'})) end)(erlang:get({This, request}))),
        erlang:put({This, className}, (fun(Target_N66620) -> (erlang:get({Target_N66620, '$class'})):getParameter(Target_N66620, erlang:get(allbinary_java:static_key('DynamicObjectData', 'NAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, packageName}, (fun(Target_N66678) -> (erlang:get({Target_N66678, '$class'})):getParameter(Target_N66678, erlang:get(allbinary_java:static_key('CustomItemData', 'PACKAGE'))) end)(erlang:get({This, request}))),
        erlang:put({This, timeEntered}, (fun(Target_N66736) -> (erlang:get({Target_N66736, '$class'})):getParameter(Target_N66736, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})) end)(erlang:get({This, request}))),
        erlang:put({This, lastModified}, (fun(Target_N66802) -> (erlang:get({Target_N66802, '$class'})):getParameter(Target_N66802, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)(erlang:get({This, request}))).

getHashMap(This) ->
        Values = (fun(Target_N66886) -> (erlang:get({Target_N66886, '$class'})):createHashMap(Target_N66886) end)('StdUtil':getInstance()),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({erlang:get({This, basicItemData}), 'ID'}), erlang:get({This, id})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('DynamicObjectData', 'NAME')), erlang:get({This, className})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('CustomItemData', 'PACKAGE')), erlang:get({This, packageName})),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N67143) -> (erlang:get({Target_N67143, '$class'})):toString(Target_N67143) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        Values.

insert(This) ->
        try
        try
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N67372) -> (erlang:get({Target_N67372, '$class'})):toString(Target_N67372) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            Values = 'BasicArrayListD':new(),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, id})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, className})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, packageName})),
            (erlang:get({Values, '$class'})):add(Values, Time),
            (erlang:get({Values, '$class'})):add(Values, Time),
            (fun(Target_N67635) -> (erlang:get({Target_N67635, '$class'})):insert(Target_N67635, Values) end)((fun(Target_N67642) -> (erlang:get({Target_N67642, '$class'})):getCustomItemsEntityInstance(Target_N67642) end)('CustomItemsEntityFactory':getInstance())),
            Success = allbinary_java:string_concat([allbinary_java:string_concat(["Successfully inserted ", erlang:get({This, id})]), " into items table"]),
            case (fun(Target_N67738) -> (erlang:get({Target_N67738, '$class'})):contains(Target_N67738, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67797) -> (erlang:get({Target_N67797, '$class'})):putF(Target_N67797, Success, This, "insert()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat([allbinary_java:string_concat(["Failed to insert ", erlang:get({This, id})]), " into items table"]),
            case (fun(Target_N67921) -> (erlang:get({Target_N67921, '$class'})):contains(Target_N67921, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67980) -> (erlang:get({Target_N67980, '$class'})):put(Target_N67980, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "inserts()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            (fun(Target_N68115) -> (erlang:get({Target_N68115, '$class'})):delete(Target_N68115, erlang:get({This, id})) end)((fun(Target_N68122) -> (erlang:get({Target_N68122, '$class'})):getCustomItemsEntityInstance(Target_N68122) end)('CustomItemsEntityFactory':getInstance())),
            Success = "Successfully deleted",
            case (fun(Target_N68196) -> (erlang:get({Target_N68196, '$class'})):contains(Target_N68196, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68255) -> (erlang:get({Target_N68255, '$class'})):putF(Target_N68255, Success, This, "delete()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete",
            case (fun(Target_N68354) -> (erlang:get({Target_N68354, '$class'})):contains(Target_N68354, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68413) -> (erlang:get({Target_N68413, '$class'})):put(Target_N68413, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E) end)(erlang:get({This, logUtil}));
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
            (fun(Target_N68617) -> (erlang:get({Target_N68617, '$class'})):update(Target_N68617, Values) end)((fun(Target_N68624) -> (erlang:get({Target_N68624, '$class'})):getCustomItemsEntityInstance(Target_N68624) end)('CustomItemsEntityFactory':getInstance())),
            case (fun(Target_N68664) -> (erlang:get({Target_N68664, '$class'})):contains(Target_N68664, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68723) -> (erlang:get({Target_N68723, '$class'})):putF(Target_N68723, (fun(Target_N68743) -> (erlang:get({Target_N68743, '$class'})):toString(Target_N68743) end)((fun(Target_N68750) -> (erlang:get({Target_N68750, '$class'})):append(Target_N68750, Success) end)((fun(Target_N68757) -> (erlang:get({Target_N68757, '$class'})):append(Target_N68757, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N68764) -> (erlang:get({Target_N68764, '$class'})):append(Target_N68764, erlang:get({This, id})) end)('StringMaker':new())))), This, "update()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat(["Failed to update: ", erlang:get({This, id})]),
            case (fun(Target_N68926) -> (erlang:get({Target_N68926, '$class'})):contains(Target_N68926, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68985) -> (erlang:get({Target_N68985, '$class'})):put(Target_N68985, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

