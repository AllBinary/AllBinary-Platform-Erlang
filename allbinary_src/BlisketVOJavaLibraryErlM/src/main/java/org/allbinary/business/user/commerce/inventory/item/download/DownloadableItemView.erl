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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, downloadableItem, undefined),
    ok.


new(DownloadableItem) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, DownloadableItem),
    This.

'$init'(This, DownloadableItem) ->
    init_fields(This),
        put({This, downloadableItem}, DownloadableItem).

% throws Exception
toXmlNode(This, Document) ->
        case (fun(Target_N66185) -> (get({Target_N66185, '$class'})):contains(Target_N66185, get({'LogConfigTypeFactory':getInstance(), 'PRODUCTSEARCHLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "toXmlNode");
            false -> ok
        end,
        HashMap = (get({get({This, downloadableItem}), '$class'})):toHashMap(get({This, downloadableItem})),
        TotalTime = (fun(Target_N66357) -> (get({Target_N66357, '$class'})):longValue(Target_N66357) end)((get({get({This, downloadableItem}), '$class'})):getValidTime(get({This, downloadableItem}))),
        Calendar = 'JavaCalendar':getInstance(),
        Year = (get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'YEAR'()),
        Month = (get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'MONTH'()),
        Day = (get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'DAY_OF_MONTH'()),
        Hour = (get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'HOUR'()),
        Minute = (get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'MINUTE'()),
        Second = (get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'SECOND'()),
        (get({Calendar, '$class'})):setTimeInMillis(Calendar, ((get({Calendar, '$class'})):getTimeInMillis(Calendar) + TotalTime)),
        YearDelta = (get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'YEAR'()),
        MonthDelta = (get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'MONTH'()),
        DayDelta = (get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'DAY_OF_MONTH'()),
        HourDelta = (get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'HOUR'()),
        MinuteDelta = (get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'MINUTE'()),
        SecondDelta = (get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'SECOND'()),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME_YEARS')), allbinary_java:to_string((YearDelta - Year))),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME_MONTHS')), allbinary_java:to_string((MonthDelta - Month))),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME_DAYS')), allbinary_java:to_string((DayDelta - Day))),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME_HOURS')), allbinary_java:to_string((HourDelta - Hour))),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME_MINUTES')), allbinary_java:to_string((MinuteDelta - Minute))),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME_SECONDS')), allbinary_java:to_string((SecondDelta - Second))),
        KeySet = (get({HashMap, '$class'})):keySet(HashMap),
        Node = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('DownloadItemData', 'NAME'))),
        StringUtil = 'StringUtil':getInstance(),
        NameArray = (get({KeySet, '$class'})):toArray(KeySet),
        Size = array:size(NameArray),
        lists:foreach(fun(Index) ->
            Name = array:get(Index, NameArray),
            put({local, value}, (get({HashMap, '$class'})):get(HashMap, Name)),
            put({local, value}, (get({StringUtil, '$class'})):getNonNull(StringUtil, get({local, value}))),
            (get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, Name, get({local, value})))
        end, lists:seq(0, Size - 1)),
        Node.

toXmlDoc(This) ->
        undefined.

view(This) ->
        undefined.

