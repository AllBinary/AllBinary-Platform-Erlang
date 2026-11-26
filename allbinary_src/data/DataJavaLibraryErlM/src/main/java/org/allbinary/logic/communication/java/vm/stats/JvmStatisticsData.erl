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

-module('JvmStatisticsData').
-allbinary_package('org.allbinary.logic.communication.java.vm.stats').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'JVM_STATISTICS'}, "JVM_STATISTICS_"),
    erlang:put({?MODULE, 'NAME'}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('JvmStatisticsData', 'JVM_STATISTICS')), "NAME"])),
    erlang:put({?MODULE, 'TOTAL_MEMORY_BYTES'}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('JvmStatisticsData', 'JVM_STATISTICS')), "TOTAL_MEMORY_BYTES"])),
    erlang:put({?MODULE, 'TOTAL_MEMORY_KILOBYTES'}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('JvmStatisticsData', 'JVM_STATISTICS')), "TOTAL_MEMORY_KILOBYTES"])),
    erlang:put({?MODULE, 'TOTAL_MEMORY_MEGABYTES'}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('JvmStatisticsData', 'JVM_STATISTICS')), "TOTAL_MEMORY_MEGABYTES"])),
    erlang:put({?MODULE, 'FREE_MEMORY_BYTES'}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('JvmStatisticsData', 'JVM_STATISTICS')), "FREE_MEMORY_BYTES"])),
    erlang:put({?MODULE, 'FREE_MEMORY_KILOBYTES'}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('JvmStatisticsData', 'JVM_STATISTICS')), "FREE_MEMORY_KILOBYTES"])),
    erlang:put({?MODULE, 'FREE_MEMORY_MEGABYTES'}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('JvmStatisticsData', 'JVM_STATISTICS')), "FREE_MEMORY_MEGABYTES"])),
    erlang:put({?MODULE, 'MAX_MEMORY_BYTES'}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('JvmStatisticsData', 'JVM_STATISTICS')), "MAX_MEMORY_BYTES"])),
    erlang:put({?MODULE, 'MAX_MEMORY_KILOBYTES'}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('JvmStatisticsData', 'JVM_STATISTICS')), "MAX_MEMORY_KILOBYTES"])),
    erlang:put({?MODULE, 'MAX_MEMORY_MEGABYTES'}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('JvmStatisticsData', 'JVM_STATISTICS')), "MAX_MEMORY_MEGABYTES"])),
    erlang:put({?MODULE, 'NUMBER_OF_THREADS'}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('JvmStatisticsData', 'JVM_STATISTICS')), "NUMBER_OF_THREADS"])),
    ok.

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        ok,
        init_fields(This).

