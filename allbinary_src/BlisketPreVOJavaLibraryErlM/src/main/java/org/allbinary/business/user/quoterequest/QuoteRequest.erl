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
% package org.allbinary.business.user.quoterequest
% import java.util.Calendar
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.quoterequest.QuoteRequestData
% import org.allbinary.business.user.UserData
% import org.allbinary.data.generator.QuoteRequestIdGenerator
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('QuoteRequest').
-allbinary_package('org.allbinary.business.user.quoterequest').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, userName, undefined),
    allbinary_java:init_field(This, projectInfo, undefined),
    allbinary_java:init_field(This, userComments, undefined),
    allbinary_java:init_field(This, budget, undefined),
    allbinary_java:init_field(This, timeFrame, undefined),
    allbinary_java:init_field(This, comments, undefined),
    ok.


new(UserName, Request) when (is_list(UserName) orelse UserName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, UserName, Request),
    This.

'$init'(This, UserName, Request) when (is_list(UserName) orelse UserName =:= undefined) ->
    init_fields(This),
        QuoteRequestData = 'QuoteRequestData':getInstance(),
        put({This, id}, (fun(Target_N66472) -> (get({Target_N66472, '$class'})):getNext(Target_N66472) end)('QuoteRequestIdGenerator':new())),
        (get({This, '$class'})):setUserName(This, UserName),
        (get({This, '$class'})):setProjectInfo(This, (get({Request, '$class'})):getParameter(Request, get({QuoteRequestData, 'PROJECT_INFO'}))),
        (get({This, '$class'})):setUserComments(This, (get({Request, '$class'})):getParameter(Request, get({QuoteRequestData, 'CUSTOMER_COMMENTS'}))),
        (get({This, '$class'})):setBudget(This, (get({Request, '$class'})):getParameter(Request, get({QuoteRequestData, 'BUDGET'}))),
        (get({This, '$class'})):setTimeFrame(This, (get({Request, '$class'})):getParameter(Request, get({QuoteRequestData, 'TIMEFRAME'}))),
        (get({This, '$class'})):setComments(This, (get({Request, '$class'})):getParameter(Request, get({QuoteRequestData, 'COMMENTS'}))),
        case (fun(Target_N66852) -> (get({Target_N66852, '$class'})):contains(Target_N66852, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Created with: ", (get({This, '$class'})):toHashMap(This)]), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
            false -> ok
        end.

new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, HashMap) ->
    init_fields(This),
        QuoteRequestData = 'QuoteRequestData':getInstance(),
        put({This, id}, (get({HashMap, '$class'})):get(HashMap, get({QuoteRequestData, 'ID'}))),
        (get({This, '$class'})):setUserName(This, (get({HashMap, '$class'})):get(HashMap, get(allbinary_java:static_key('UserData', 'USERNAME')))),
        (get({This, '$class'})):setProjectInfo(This, (get({HashMap, '$class'})):get(HashMap, get({QuoteRequestData, 'PROJECT_INFO'}))),
        (get({This, '$class'})):setUserComments(This, (get({HashMap, '$class'})):get(HashMap, get({QuoteRequestData, 'CUSTOMER_COMMENTS'}))),
        (get({This, '$class'})):setBudget(This, (get({HashMap, '$class'})):get(HashMap, get({QuoteRequestData, 'BUDGET'}))),
        (get({This, '$class'})):setTimeFrame(This, (get({HashMap, '$class'})):get(HashMap, get({QuoteRequestData, 'TIMEFRAME'}))),
        (get({This, '$class'})):setComments(This, (get({HashMap, '$class'})):get(HashMap, get({QuoteRequestData, 'COMMENTS'}))),
        case (fun(Target_N67552) -> (get({Target_N67552, '$class'})):contains(Target_N67552, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Created with: ", (get({This, '$class'})):toHashMap(This)]), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
            false -> ok
        end.

isValid(This) ->
        try
        try
            put({local, valid}, true),
            case (((get({This, userName}) =:= undefined) orelse (string:length(get({This, userName})) < 4)) orelse (string:length(get({This, userName})) > 250)) of
                true ->
                put({local, valid}, false);
                false -> ok
            end,
            case (((get({This, projectInfo}) =:= undefined) orelse (string:length(get({This, projectInfo})) < 0)) orelse (string:length(get({This, projectInfo})) > get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                put({local, valid}, false);
                false -> ok
            end,
            case (((get({This, userComments}) =:= undefined) orelse (string:length(get({This, userComments})) < 0)) orelse (string:length(get({This, userComments})) > get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                put({local, valid}, false);
                false -> ok
            end,
            case (((get({This, budget}) =:= undefined) orelse (string:length(get({This, budget})) < 0)) orelse (string:length(get({This, budget})) > get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                put({local, valid}, false);
                false -> ok
            end,
            case (((get({This, timeFrame}) =:= undefined) orelse (string:length(get({This, timeFrame})) < 0)) orelse (string:length(get({This, timeFrame})) > get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                put({local, valid}, false);
                false -> ok
            end,
            case (((get({This, comments}) =:= undefined) orelse (string:length(get({This, comments})) < 0)) orelse (string:length(get({This, comments})) > get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                put({local, valid}, false);
                false -> ok
            end,
            throw({'$return', get({local, valid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68644) -> (get({Target_N68644, '$class'})):contains(Target_N68644, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to validate form", This, get({get({This, commonStrings}), 'IS_VALID'}), E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case (((get({This, userName}) =:= undefined) orelse (string:length(get({This, userName})) < 4)) orelse (string:length(get({This, userName})) > 250)) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "Please enter a User Name with more than 4 characters.<br>");
                false -> ok
            end,
            case (((get({This, projectInfo}) =:= undefined) orelse (string:length(get({This, projectInfo})) < 0)) orelse (string:length(get({This, projectInfo})) > get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Please enter Project Info with less than ", get(allbinary_java:static_key('AbSqlData', 'MAXBLOB'))]), " characters.<br>"]));
                false -> ok
            end,
            case (((get({This, userComments}) =:= undefined) orelse (string:length(get({This, userComments})) < 0)) orelse (string:length(get({This, userComments})) > get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Please enter User Comments with less than ", get(allbinary_java:static_key('AbSqlData', 'MAXBLOB'))]), " characters.<br>"]));
                false -> ok
            end,
            case (((get({This, budget}) =:= undefined) orelse (string:length(get({This, budget})) < 0)) orelse (string:length(get({This, budget})) > get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Please enter Budget with less than ", get(allbinary_java:static_key('AbSqlData', 'MAXBLOB'))]), " characters.<br>"]));
                false -> ok
            end,
            case (((get({This, timeFrame}) =:= undefined) orelse (string:length(get({This, timeFrame})) < 0)) orelse (string:length(get({This, timeFrame})) > get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Please enter time frame with less than ", get(allbinary_java:static_key('AbSqlData', 'MAXBLOB'))]), " characters.<br>"]));
                false -> ok
            end,
            case (((get({This, comments}) =:= undefined) orelse (string:length(get({This, comments})) < 0)) orelse (string:length(get({This, comments})) > get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Please enter comments with less than ", get(allbinary_java:static_key('AbSqlData', 'MAXBLOB'))]), " characters.<br>"]));
                false -> ok
            end,
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69865) -> (get({Target_N69865, '$class'})):contains(Target_N69865, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to generate validation error info", This, "validationInfo()", E);
                false -> ok
            end,
            throw({'$return', "Error Validating Form"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toVector(This) ->
        Values = 'BasicArrayListD':new(),
        (get({Values, '$class'})):add(Values, get({This, id})),
        (get({Values, '$class'})):add(Values, get({This, userName})),
        (get({Values, '$class'})):add(Values, get({This, projectInfo})),
        (get({Values, '$class'})):add(Values, get({This, userComments})),
        (get({Values, '$class'})):add(Values, get({This, budget})),
        (get({Values, '$class'})):add(Values, get({This, timeFrame})),
        (get({Values, '$class'})):add(Values, get({This, comments})),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N70377) -> (get({Target_N70377, '$class'})):toString(Target_N70377) end)((get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (get({Values, '$class'})):add(Values, Time),
        (get({Values, '$class'})):add(Values, Time),
        Values.

toHashMap(This) ->
        QuoteRequestData = 'QuoteRequestData':getInstance(),
        Values = (fun(Target_N70592) -> (get({Target_N70592, '$class'})):createHashMap(Target_N70592) end)('StdUtil':getInstance()),
        (get({Values, '$class'})):put(Values, get(allbinary_java:static_key('UserData', 'USERNAME')), get({This, userName})),
        (get({Values, '$class'})):put(Values, get({QuoteRequestData, 'PROJECT_INFO'}), get({This, projectInfo})),
        (get({Values, '$class'})):put(Values, get({QuoteRequestData, 'CUSTOMER_COMMENTS'}), get({This, userComments})),
        (get({Values, '$class'})):put(Values, get({QuoteRequestData, 'BUDGET'}), get({This, budget})),
        (get({Values, '$class'})):put(Values, get({QuoteRequestData, 'TIMEFRAME'}), get({This, timeFrame})),
        (get({Values, '$class'})):put(Values, get({QuoteRequestData, 'COMMENTS'}), get({This, comments})),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N70996) -> (get({Target_N70996, '$class'})):toString(Target_N70996) end)((get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (get({Values, '$class'})):put(Values, get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        Values.

setUserName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, userName}, Value).

setProjectInfo(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, projectInfo}, Value).

setUserComments(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, userComments}, Value).

setBudget(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, budget}, Value).

setTimeFrame(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, timeFrame}, Value).

setComments(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, comments}, Value),
        StringUtil = 'StringUtil':getInstance(),
        case (get({This, comments}) =:= undefined) of
            true ->
            put({This, comments}, get({StringUtil, 'EMPTY_STRING'}));
            false -> ok
        end.

getUserName(This) ->
        get({This, userName}).

getProjectInfo(This) ->
        get({This, projectInfo}).

getUserComments(This) ->
        get({This, userComments}).

getBudget(This) ->
        get({This, budget}).

getTimeFrame(This) ->
        get({This, timeFrame}).

getComments(This) ->
        get({This, comments}).

