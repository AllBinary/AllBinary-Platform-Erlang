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
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.data.generator.ProductIdGenerator
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.time.TimeUtil

-module('DownloadableItem').
-allbinary_package('org.allbinary.business.user.commerce.inventory.item.download').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, basicItemId, undefined),
    allbinary_java:init_field(This, enabled, undefined),
    allbinary_java:init_field(This, system, undefined),
    allbinary_java:init_field(This, platform, undefined),
    allbinary_java:init_field(This, specialName, undefined),
    allbinary_java:init_field(This, version, undefined),
    allbinary_java:init_field(This, changes, undefined),
    allbinary_java:init_field(This, licenseFile, undefined),
    allbinary_java:init_field(This, file, undefined),
    allbinary_java:init_field(This, size, undefined),
    allbinary_java:init_field(This, validTime, undefined),
    allbinary_java:init_field(This, retries, undefined),
    ok.


new(Id) when (is_list(Id) orelse Id =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Id),
    This;
new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
    init_fields(This),
        EMPTY_STRING = erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
        erlang:put({This, id}, (fun(Target_N66434) -> (erlang:get({Target_N66434, '$class'})):getNext(Target_N66434) end)('ProductIdGenerator':new())),
        erlang:put({This, basicItemId}, Id),
        erlang:put({This, enabled}, erlang:get({'EntryData':getInstance(), 'YES'})),
        erlang:put({This, system}, "Java"),
        erlang:put({This, platform}, "Android"),
        erlang:put({This, specialName}, EMPTY_STRING),
        erlang:put({This, version}, EMPTY_STRING),
        erlang:put({This, changes}, EMPTY_STRING),
        erlang:put({This, licenseFile}, EMPTY_STRING),
        erlang:put({This, file}, EMPTY_STRING),
        erlang:put({This, size}, allbinary_java:to_string(0)),
        erlang:put({This, validTime}, allbinary_java:to_string(0)),
        erlang:put({This, retries}, EMPTY_STRING);
'$init'(This, HashMap) ->
    init_fields(This),
        erlang:put({This, id}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'ID')))),
        erlang:put({This, basicItemId}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'BasicItemData':getInstance(), 'ID'}))),
        erlang:put({This, enabled}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'EntryData':getInstance(), 'ENABLE'}))),
        erlang:put({This, system}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'SYSTEM')))),
        erlang:put({This, platform}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'PLATFORM')))),
        erlang:put({This, specialName}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'SPECIAL_NAME')))),
        erlang:put({This, version}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'VERSION')))),
        erlang:put({This, changes}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'CHANGES')))),
        erlang:put({This, licenseFile}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE')))),
        erlang:put({This, file}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'FILE')))),
        Value = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'SIZE'))),
        case (not (fun(Target_N67654) -> (erlang:get({Target_N67654, '$class'})):isEmpty(Target_N67654, Value) end)('StringValidationUtil':getInstance())) of
            true ->
            erlang:put({This, size}, allbinary_java:to_string(Value));
            false ->
            erlang:put({This, size}, 0)
        end,
        ValidTime = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME'))),
        case (not (fun(Target_N67872) -> (erlang:get({Target_N67872, '$class'})):isEmpty(Target_N67872, ValidTime) end)('StringValidationUtil':getInstance())) of
            true ->
            erlang:put({This, validTime}, allbinary_java:to_string(ValidTime));
            false ->
            TotalYears = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME_YEARS'))),
            TotalMonths = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME_MONTHS'))),
            TotalDays = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME_DAYS'))),
            TotalHours = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME_HOURS'))),
            TotalMinutes = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME_MINUTES'))),
            TotalSeconds = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME_SECONDS'))),
            TotalTime = (fun(Target_N68368) -> (erlang:get({Target_N68368, '$class'})):getTotalTime(Target_N68368, TotalYears, TotalMonths, TotalDays, TotalHours, TotalMinutes, TotalSeconds) end)('TimeUtil':getInstance()),
            erlang:put({This, validTime}, TotalTime)
        end,
        erlang:put({This, retries}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'RETRIES')))).


toVector(This) ->
        Calendar = 'JavaCalendar':getInstance(),
        Time = (fun(Target_N68718) -> (erlang:get({Target_N68718, '$class'})):toString(Target_N68718) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar)),
        Values = 'BasicArrayListD':new(),
        (erlang:get({Values, '$class'})):add(Values, (erlang:get({This, '$class'})):getId(This)),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, basicItemId})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, enabled})),
        (erlang:get({Values, '$class'})):add(Values, (erlang:get({This, '$class'})):getSpecialName(This)),
        (erlang:get({Values, '$class'})):add(Values, (erlang:get({This, '$class'})):getVersion(This)),
        (erlang:get({Values, '$class'})):add(Values, (erlang:get({This, '$class'})):getChanges(This)),
        (erlang:get({Values, '$class'})):add(Values, (erlang:get({This, '$class'})):getSystem(This)),
        (erlang:get({Values, '$class'})):add(Values, (erlang:get({This, '$class'})):getPlatform(This)),
        (erlang:get({Values, '$class'})):add(Values, (erlang:get({This, '$class'})):getLicenseFile(This)),
        (erlang:get({Values, '$class'})):add(Values, (erlang:get({This, '$class'})):getFile(This)),
        (erlang:get({Values, '$class'})):add(Values, (fun(Target_N69169) -> (erlang:get({Target_N69169, '$class'})):toString(Target_N69169) end)((erlang:get({This, '$class'})):getSize(This))),
        (erlang:get({Values, '$class'})):add(Values, (fun(Target_N69211) -> (erlang:get({Target_N69211, '$class'})):toString(Target_N69211) end)((erlang:get({This, '$class'})):getValidTime(This))),
        (erlang:get({Values, '$class'})):add(Values, (erlang:get({This, '$class'})):getRetries(This)),
        (erlang:get({Values, '$class'})):add(Values, Time),
        (erlang:get({Values, '$class'})):add(Values, Time),
        Values.

toHashMap(This) ->
        Values = (fun(Target_N69382) -> (erlang:get({Target_N69382, '$class'})):createHashMap(Target_N69382) end)('StdUtil':getInstance()),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('DownloadItemData', 'ID')), (erlang:get({This, '$class'})):getId(This)),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({'BasicItemData':getInstance(), 'ID'}), erlang:get({This, basicItemId})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({'EntryData':getInstance(), 'ENABLE'}), erlang:get({This, enabled})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('DownloadItemData', 'SYSTEM')), (erlang:get({This, '$class'})):getSystem(This)),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('DownloadItemData', 'PLATFORM')), (erlang:get({This, '$class'})):getPlatform(This)),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('DownloadItemData', 'SPECIAL_NAME')), (erlang:get({This, '$class'})):getSpecialName(This)),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('DownloadItemData', 'VERSION')), (erlang:get({This, '$class'})):getVersion(This)),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('DownloadItemData', 'CHANGES')), (erlang:get({This, '$class'})):getChanges(This)),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE')), (erlang:get({This, '$class'})):getLicenseFile(This)),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('DownloadItemData', 'FILE')), (erlang:get({This, '$class'})):getFile(This)),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('DownloadItemData', 'SIZE')), (fun(Target_N69974) -> (erlang:get({Target_N69974, '$class'})):toString(Target_N69974) end)((erlang:get({This, '$class'})):getSize(This))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME')), (fun(Target_N70032) -> (erlang:get({Target_N70032, '$class'})):toString(Target_N70032) end)((erlang:get({This, '$class'})):getValidTime(This))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('DownloadItemData', 'RETRIES')), (erlang:get({This, '$class'})):getRetries(This)),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N70171) -> (erlang:get({Target_N70171, '$class'})):toString(Target_N70171) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        Values.

getId(This) ->
        erlang:get({This, id}).

getSystem(This) ->
        erlang:get({This, system}).

getPlatform(This) ->
        erlang:get({This, platform}).

getSpecialName(This) ->
        erlang:get({This, specialName}).

getVersion(This) ->
        erlang:get({This, version}).

getChanges(This) ->
        erlang:get({This, changes}).

getLicenseFile(This) ->
        erlang:get({This, licenseFile}).

getFile(This) ->
        erlang:get({This, file}).

getSize(This) ->
        erlang:get({This, size}).

getValidTime(This) ->
        erlang:get({This, validTime}).

getRetries(This) ->
        erlang:get({This, retries}).

