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
% package org.allbinary.business.user.commerce.inventory.item.download
% import java.util.Calendar
% import java.util.HashMap
% import java.util.Set
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('DownloadableItemView').
-allbinary_package('org.allbinary.business.user.commerce.inventory.item.download').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, downloadableItem, undefined),
    ok.


new(DownloadableItem) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DownloadableItem),
    This.

'$init'(This, DownloadableItem) ->
    init_fields(This),
        erlang:put({This, downloadableItem}, DownloadableItem).

% throws Exception
toXmlNode(This, Document) ->
        case (fun(Target_N66185) -> (erlang:get({Target_N66185, '$class'})):contains(Target_N66185, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRODUCTSEARCHLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66244) -> (erlang:get({Target_N66244, '$class'})):putF(Target_N66244, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "toXmlNode") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        HashMap = (fun(Target_N66307) -> (erlang:get({Target_N66307, '$class'})):toHashMap(Target_N66307) end)(erlang:get({This, downloadableItem})),
        TotalTime = (fun(Target_N66357) -> (erlang:get({Target_N66357, '$class'})):longValue(Target_N66357) end)((fun(Target_N66364) -> (erlang:get({Target_N66364, '$class'})):getValidTime(Target_N66364) end)(erlang:get({This, downloadableItem}))),
        Calendar = 'JavaCalendar':getInstance(),
        Year = (erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'YEAR'()),
        Month = (erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'MONTH'()),
        Day = (erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'DAY_OF_MONTH'()),
        Hour = (erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'HOUR'()),
        Minute = (erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'MINUTE'()),
        Second = (erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'SECOND'()),
        (erlang:get({Calendar, '$class'})):setTimeInMillis(Calendar, ((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar) + TotalTime)),
        YearDelta = (erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'YEAR'()),
        MonthDelta = (erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'MONTH'()),
        DayDelta = (erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'DAY_OF_MONTH'()),
        HourDelta = (erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'HOUR'()),
        MinuteDelta = (erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'MINUTE'()),
        SecondDelta = (erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'SECOND'()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME_YEARS')), allbinary_java:to_string((YearDelta - Year))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME_MONTHS')), allbinary_java:to_string((MonthDelta - Month))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME_DAYS')), allbinary_java:to_string((DayDelta - Day))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME_HOURS')), allbinary_java:to_string((HourDelta - Hour))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME_MINUTES')), allbinary_java:to_string((MinuteDelta - Minute))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME_SECONDS')), allbinary_java:to_string((SecondDelta - Second))),
        KeySet = (erlang:get({HashMap, '$class'})):keySet(HashMap),
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('DownloadItemData', 'NAME'))),
        StringUtil = 'StringUtil':getInstance(),
        NameArray = (erlang:get({KeySet, '$class'})):toArray(KeySet),
        Size = array:size(NameArray),
        lists:foreach(fun(Index) ->
            Name = array:get(Index, NameArray),
            erlang:put({local, ?MODULE, 'N66174', value}, (erlang:get({HashMap, '$class'})):get(HashMap, Name)),
            erlang:put({local, ?MODULE, 'N66174', value}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, erlang:get({local, ?MODULE, 'N66174', value}))),
            (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, Name, erlang:get({local, ?MODULE, 'N66174', value})))
        end, lists:seq(0, Size - 1)),
        Node.

toXmlDoc(This) ->
        undefined.

view(This) ->
        undefined.

