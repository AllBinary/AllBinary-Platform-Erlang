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
% package org.allbinary.logic.communication.java.vm.stats
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tables.TableMappingInterface
% import org.allbinary.logic.StdUtil

-module('JvmStatisticsMapping').
-allbinary_package('org.allbinary.logic.communication.java.vm.stats').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TableMappingInterface
-allbinary_super(['JvmStatistics']).
-allbinary_implements(['TableMappingInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JvmStatistics', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'JvmStatistics':'$init'(This),
        init_fields(This).

toHashMap(This) ->
        HashMap = (fun(Target_N65790) -> (erlang:get({Target_N65790, '$class'})):createHashMap(Target_N65790) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('JvmStatisticsData', 'FREE_MEMORY_BYTES')), (erlang:get({This, '$class'})):getFreeMemoryBytesString(This)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('JvmStatisticsData', 'FREE_MEMORY_KILOBYTES')), (erlang:get({This, '$class'})):getFreeMemoryKilobytesString(This)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('JvmStatisticsData', 'FREE_MEMORY_MEGABYTES')), (erlang:get({This, '$class'})):getFreeMemoryMegabytesString(This)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('JvmStatisticsData', 'MAX_MEMORY_BYTES')), (erlang:get({This, '$class'})):getMaxMemoryBytesString(This)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('JvmStatisticsData', 'MAX_MEMORY_KILOBYTES')), (erlang:get({This, '$class'})):getMaxMemoryKilobytesString(This)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('JvmStatisticsData', 'MAX_MEMORY_MEGABYTES')), (erlang:get({This, '$class'})):getMaxMemoryMegabytesString(This)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('JvmStatisticsData', 'NUMBER_OF_THREADS')), (erlang:get({This, '$class'})):getNumberOfThreadsString(This)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('JvmStatisticsData', 'TOTAL_MEMORY_BYTES')), (erlang:get({This, '$class'})):getTotalMemoryBytesString(This)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('JvmStatisticsData', 'TOTAL_MEMORY_KILOBYTES')), (erlang:get({This, '$class'})):getTotalMemoryKilobytesString(This)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('JvmStatisticsData', 'TOTAL_MEMORY_MEGABYTES')), (erlang:get({This, '$class'})):getTotalMemoryMegabytesString(This)),
        HashMap.

% throws Exception
getKey(This) ->
        erlang:get(allbinary_java:static_key('JvmStatisticsData', 'NAME')).

% throws Exception
toVector(This) ->
        Vector = 'BasicArrayListD':new(),
        (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({This, '$class'})):getFreeMemoryBytesString(This)),
        (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({This, '$class'})):getFreeMemoryKilobytesString(This)),
        (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({This, '$class'})):getFreeMemoryMegabytesString(This)),
        (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({This, '$class'})):getMaxMemoryBytesString(This)),
        (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({This, '$class'})):getMaxMemoryKilobytesString(This)),
        (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({This, '$class'})):getMaxMemoryMegabytesString(This)),
        (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({This, '$class'})):getNumberOfThreadsString(This)),
        (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({This, '$class'})):getTotalMemoryBytesString(This)),
        (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({This, '$class'})):getTotalMemoryKilobytesString(This)),
        (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({This, '$class'})):getTotalMemoryMegabytesString(This)),
        Vector.

