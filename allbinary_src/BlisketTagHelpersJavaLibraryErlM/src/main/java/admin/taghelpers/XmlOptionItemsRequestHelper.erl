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
% import org.allbinary.business.user.commerce.inventory.item.option.XmlOptionItemData
% import org.allbinary.data.tables.user.commerce.inventory.item.options.XmlOptionItemsEntityFactory
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('XmlOptionItemsRequestHelper').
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
    allbinary_java:init_field(This, xmlFileStatus, undefined),
    allbinary_java:init_field(This, optionXmlFile, undefined),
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
        erlang:put({This, id}, (fun(Target_N66537) -> (erlang:get({Target_N66537, '$class'})):getParameter(Target_N66537, erlang:get({erlang:get({This, basicItemData}), 'ID'})) end)(erlang:get({This, request}))),
        erlang:put({This, xmlFileStatus}, (fun(Target_N66595) -> (erlang:get({Target_N66595, '$class'})):getParameter(Target_N66595, erlang:get(allbinary_java:static_key('XmlOptionItemData', 'XML_FILE_STATUS'))) end)(erlang:get({This, request}))),
        erlang:put({This, optionXmlFile}, (fun(Target_N66653) -> (erlang:get({Target_N66653, '$class'})):getParameter(Target_N66653, erlang:get(allbinary_java:static_key('XmlOptionItemData', 'OPTION_XML_FILE'))) end)(erlang:get({This, request}))),
        erlang:put({This, timeEntered}, (fun(Target_N66711) -> (erlang:get({Target_N66711, '$class'})):getParameter(Target_N66711, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})) end)(erlang:get({This, request}))),
        erlang:put({This, lastModified}, (fun(Target_N66777) -> (erlang:get({Target_N66777, '$class'})):getParameter(Target_N66777, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)(erlang:get({This, request}))).

getHashMap(This) ->
        Values = (fun(Target_N66861) -> (erlang:get({Target_N66861, '$class'})):createHashMap(Target_N66861) end)('StdUtil':getInstance()),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({erlang:get({This, basicItemData}), 'ID'}), erlang:get({This, id})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('XmlOptionItemData', 'XML_FILE_STATUS')), erlang:get({This, xmlFileStatus})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('XmlOptionItemData', 'OPTION_XML_FILE')), erlang:get({This, optionXmlFile})),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N67118) -> (erlang:get({Target_N67118, '$class'})):toString(Target_N67118) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        Values.

insert(This) ->
        try
        try
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N67347) -> (erlang:get({Target_N67347, '$class'})):toString(Target_N67347) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            Values = 'BasicArrayListD':new(),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, id})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, xmlFileStatus})),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, optionXmlFile})),
            (erlang:get({Values, '$class'})):add(Values, Time),
            (erlang:get({Values, '$class'})):add(Values, Time),
            (fun(Target_N67610) -> (erlang:get({Target_N67610, '$class'})):insert(Target_N67610, Values) end)((fun(Target_N67617) -> (erlang:get({Target_N67617, '$class'})):getXmlOptionItemsEntityInstance(Target_N67617) end)('XmlOptionItemsEntityFactory':getInstance())),
            Success = allbinary_java:string_concat([allbinary_java:string_concat(["Successfully inserted ", erlang:get({This, id})]), " into items table"]),
            case (fun(Target_N67713) -> (erlang:get({Target_N67713, '$class'})):contains(Target_N67713, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67772) -> (erlang:get({Target_N67772, '$class'})):putF(Target_N67772, Success, This, "insert()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat([allbinary_java:string_concat(["Failed to insert ", erlang:get({This, id})]), " into items table"]),
            case (fun(Target_N67896) -> (erlang:get({Target_N67896, '$class'})):contains(Target_N67896, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67955) -> (erlang:get({Target_N67955, '$class'})):put(Target_N67955, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "inserts()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            (fun(Target_N68090) -> (erlang:get({Target_N68090, '$class'})):delete(Target_N68090, erlang:get({This, id})) end)((fun(Target_N68097) -> (erlang:get({Target_N68097, '$class'})):getXmlOptionItemsEntityInstance(Target_N68097) end)('XmlOptionItemsEntityFactory':getInstance())),
            Success = "Successfully deleted",
            case (fun(Target_N68171) -> (erlang:get({Target_N68171, '$class'})):contains(Target_N68171, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68230) -> (erlang:get({Target_N68230, '$class'})):putF(Target_N68230, Success, This, "delete()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete",
            case (fun(Target_N68329) -> (erlang:get({Target_N68329, '$class'})):contains(Target_N68329, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68388) -> (erlang:get({Target_N68388, '$class'})):put(Target_N68388, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E) end)(erlang:get({This, logUtil}));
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
            (fun(Target_N68592) -> (erlang:get({Target_N68592, '$class'})):update(Target_N68592, Values) end)((fun(Target_N68599) -> (erlang:get({Target_N68599, '$class'})):getXmlOptionItemsEntityInstance(Target_N68599) end)('XmlOptionItemsEntityFactory':getInstance())),
            case (fun(Target_N68639) -> (erlang:get({Target_N68639, '$class'})):contains(Target_N68639, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68698) -> (erlang:get({Target_N68698, '$class'})):putF(Target_N68698, (fun(Target_N68718) -> (erlang:get({Target_N68718, '$class'})):toString(Target_N68718) end)((fun(Target_N68725) -> (erlang:get({Target_N68725, '$class'})):append(Target_N68725, Success) end)((fun(Target_N68732) -> (erlang:get({Target_N68732, '$class'})):append(Target_N68732, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N68739) -> (erlang:get({Target_N68739, '$class'})):append(Target_N68739, erlang:get({This, id})) end)('StringMaker':new())))), This, "update()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat(["Failed to update: ", erlang:get({This, id})]),
            case (fun(Target_N68901) -> (erlang:get({Target_N68901, '$class'})):contains(Target_N68901, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68960) -> (erlang:get({Target_N68960, '$class'})):put(Target_N68960, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

