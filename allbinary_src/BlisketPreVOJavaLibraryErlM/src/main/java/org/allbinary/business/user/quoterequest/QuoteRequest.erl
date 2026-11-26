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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, UserName, Request),
    This.

'$init'(This, UserName, Request) when (is_list(UserName) orelse UserName =:= undefined) ->
    init_fields(This),
        QuoteRequestData = 'QuoteRequestData':getInstance(),
        erlang:put({This, id}, (fun(Target_N66472) -> (erlang:get({Target_N66472, '$class'})):getNext(Target_N66472) end)('QuoteRequestIdGenerator':new())),
        (erlang:get({This, '$class'})):setUserName(This, UserName),
        (erlang:get({This, '$class'})):setProjectInfo(This, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get({QuoteRequestData, 'PROJECT_INFO'}))),
        (erlang:get({This, '$class'})):setUserComments(This, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get({QuoteRequestData, 'CUSTOMER_COMMENTS'}))),
        (erlang:get({This, '$class'})):setBudget(This, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get({QuoteRequestData, 'BUDGET'}))),
        (erlang:get({This, '$class'})):setTimeFrame(This, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get({QuoteRequestData, 'TIMEFRAME'}))),
        (erlang:get({This, '$class'})):setComments(This, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get({QuoteRequestData, 'COMMENTS'}))),
        case (fun(Target_N66852) -> (erlang:get({Target_N66852, '$class'})):contains(Target_N66852, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66911) -> (erlang:get({Target_N66911, '$class'})):putF(Target_N66911, allbinary_java:string_concat(["Created with: ", (erlang:get({This, '$class'})):toHashMap(This)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, HashMap) ->
    init_fields(This),
        QuoteRequestData = 'QuoteRequestData':getInstance(),
        erlang:put({This, id}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({QuoteRequestData, 'ID'}))),
        (erlang:get({This, '$class'})):setUserName(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')))),
        (erlang:get({This, '$class'})):setProjectInfo(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({QuoteRequestData, 'PROJECT_INFO'}))),
        (erlang:get({This, '$class'})):setUserComments(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({QuoteRequestData, 'CUSTOMER_COMMENTS'}))),
        (erlang:get({This, '$class'})):setBudget(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({QuoteRequestData, 'BUDGET'}))),
        (erlang:get({This, '$class'})):setTimeFrame(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({QuoteRequestData, 'TIMEFRAME'}))),
        (erlang:get({This, '$class'})):setComments(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({QuoteRequestData, 'COMMENTS'}))),
        case (fun(Target_N67552) -> (erlang:get({Target_N67552, '$class'})):contains(Target_N67552, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67611) -> (erlang:get({Target_N67611, '$class'})):putF(Target_N67611, allbinary_java:string_concat(["Created with: ", (erlang:get({This, '$class'})):toHashMap(This)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

isValid(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N67724', valid}, true),
            case (((erlang:get({This, userName}) =:= undefined) orelse (string:length(erlang:get({This, userName})) < 4)) orelse (string:length(erlang:get({This, userName})) > 250)) of
                true ->
                erlang:put({local, ?MODULE, 'N67724', valid}, false);
                false -> ok
            end,
            case (((erlang:get({This, projectInfo}) =:= undefined) orelse (string:length(erlang:get({This, projectInfo})) < 0)) orelse (string:length(erlang:get({This, projectInfo})) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                erlang:put({local, ?MODULE, 'N67724', valid}, false);
                false -> ok
            end,
            case (((erlang:get({This, userComments}) =:= undefined) orelse (string:length(erlang:get({This, userComments})) < 0)) orelse (string:length(erlang:get({This, userComments})) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                erlang:put({local, ?MODULE, 'N67724', valid}, false);
                false -> ok
            end,
            case (((erlang:get({This, budget}) =:= undefined) orelse (string:length(erlang:get({This, budget})) < 0)) orelse (string:length(erlang:get({This, budget})) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                erlang:put({local, ?MODULE, 'N67724', valid}, false);
                false -> ok
            end,
            case (((erlang:get({This, timeFrame}) =:= undefined) orelse (string:length(erlang:get({This, timeFrame})) < 0)) orelse (string:length(erlang:get({This, timeFrame})) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                erlang:put({local, ?MODULE, 'N67724', valid}, false);
                false -> ok
            end,
            case (((erlang:get({This, comments}) =:= undefined) orelse (string:length(erlang:get({This, comments})) < 0)) orelse (string:length(erlang:get({This, comments})) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                erlang:put({local, ?MODULE, 'N67724', valid}, false);
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N67724', valid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68644) -> (erlang:get({Target_N68644, '$class'})):contains(Target_N68644, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68703) -> (erlang:get({Target_N68703, '$class'})):put(Target_N68703, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case (((erlang:get({This, userName}) =:= undefined) orelse (string:length(erlang:get({This, userName})) < 4)) orelse (string:length(erlang:get({This, userName})) > 250)) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Please enter a User Name with more than 4 characters.<br>");
                false -> ok
            end,
            case (((erlang:get({This, projectInfo}) =:= undefined) orelse (string:length(erlang:get({This, projectInfo})) < 0)) orelse (string:length(erlang:get({This, projectInfo})) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Please enter Project Info with less than ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB'))]), " characters.<br>"]));
                false -> ok
            end,
            case (((erlang:get({This, userComments}) =:= undefined) orelse (string:length(erlang:get({This, userComments})) < 0)) orelse (string:length(erlang:get({This, userComments})) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Please enter User Comments with less than ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB'))]), " characters.<br>"]));
                false -> ok
            end,
            case (((erlang:get({This, budget}) =:= undefined) orelse (string:length(erlang:get({This, budget})) < 0)) orelse (string:length(erlang:get({This, budget})) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Please enter Budget with less than ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB'))]), " characters.<br>"]));
                false -> ok
            end,
            case (((erlang:get({This, timeFrame}) =:= undefined) orelse (string:length(erlang:get({This, timeFrame})) < 0)) orelse (string:length(erlang:get({This, timeFrame})) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Please enter time frame with less than ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB'))]), " characters.<br>"]));
                false -> ok
            end,
            case (((erlang:get({This, comments}) =:= undefined) orelse (string:length(erlang:get({This, comments})) < 0)) orelse (string:length(erlang:get({This, comments})) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Please enter comments with less than ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB'))]), " characters.<br>"]));
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69865) -> (erlang:get({Target_N69865, '$class'})):contains(Target_N69865, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69924) -> (erlang:get({Target_N69924, '$class'})):put(Target_N69924, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Validating Form"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toVector(This) ->
        Values = 'BasicArrayListD':new(),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, id})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, userName})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, projectInfo})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, userComments})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, budget})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, timeFrame})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, comments})),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N70377) -> (erlang:get({Target_N70377, '$class'})):toString(Target_N70377) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (erlang:get({Values, '$class'})):add(Values, Time),
        (erlang:get({Values, '$class'})):add(Values, Time),
        Values.

toHashMap(This) ->
        QuoteRequestData = 'QuoteRequestData':getInstance(),
        Values = (fun(Target_N70592) -> (erlang:get({Target_N70592, '$class'})):createHashMap(Target_N70592) end)('StdUtil':getInstance()),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), erlang:get({This, userName})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({QuoteRequestData, 'PROJECT_INFO'}), erlang:get({This, projectInfo})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({QuoteRequestData, 'CUSTOMER_COMMENTS'}), erlang:get({This, userComments})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({QuoteRequestData, 'BUDGET'}), erlang:get({This, budget})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({QuoteRequestData, 'TIMEFRAME'}), erlang:get({This, timeFrame})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({QuoteRequestData, 'COMMENTS'}), erlang:get({This, comments})),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N70996) -> (erlang:get({Target_N70996, '$class'})):toString(Target_N70996) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        Values.

setUserName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, userName}, Value).

setProjectInfo(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, projectInfo}, Value).

setUserComments(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, userComments}, Value).

setBudget(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, budget}, Value).

setTimeFrame(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, timeFrame}, Value).

setComments(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, comments}, Value),
        StringUtil = 'StringUtil':getInstance(),
        case (erlang:get({This, comments}) =:= undefined) of
            true ->
            erlang:put({This, comments}, erlang:get({StringUtil, 'EMPTY_STRING'}));
            false -> ok
        end.

getUserName(This) ->
        erlang:get({This, userName}).

getProjectInfo(This) ->
        erlang:get({This, projectInfo}).

getUserComments(This) ->
        erlang:get({This, userComments}).

getBudget(This) ->
        erlang:get({This, budget}).

getTimeFrame(This) ->
        erlang:get({This, timeFrame}).

getComments(This) ->
        erlang:get({This, comments}).

