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

-module('JvmStatistics').
-allbinary_package('org.allbinary.logic.communication.java.vm.stats').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, runtime, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, runtime}, 'Runtime':getRuntime()).

getFreeMemoryBytes(This) ->
        (fun(Target_N65694) -> (erlang:get({Target_N65694, '$class'})):freeMemory(Target_N65694) end)(erlang:get({This, runtime})).

getFreeMemoryKilobytes(This) ->
        ((erlang:get({This, '$class'})):getFreeMemoryBytes(This) div 1024).

getFreeMemoryMegabytes(This) ->
        ((erlang:get({This, '$class'})):getFreeMemoryKilobytes(This) div 1024).

getMaxMemoryBytes(This) ->
        (fun(Target_N65843) -> (erlang:get({Target_N65843, '$class'})):maxMemory(Target_N65843) end)(erlang:get({This, runtime})).

getMaxMemoryKilobytes(This) ->
        ((erlang:get({This, '$class'})):getMaxMemoryBytes(This) div 1024).

getMaxMemoryMegabytes(This) ->
        ((erlang:get({This, '$class'})):getMaxMemoryKilobytes(This) div 1024).

getTotalMemoryBytes(This) ->
        (fun(Target_N65992) -> (erlang:get({Target_N65992, '$class'})):totalMemory(Target_N65992) end)(erlang:get({This, runtime})).

getTotalMemoryKilobytes(This) ->
        ((erlang:get({This, '$class'})):getTotalMemoryBytes(This) div 1024).

getTotalMemoryMegabytes(This) ->
        ((erlang:get({This, '$class'})):getTotalMemoryKilobytes(This) div 1024).

getFreeMemoryBytesLong(This) ->
        (erlang:get({This, '$class'})):getFreeMemoryBytes(This).

getFreeMemoryKilobytesLong(This) ->
        (erlang:get({This, '$class'})):getFreeMemoryKilobytes(This).

getFreeMemoryMegabytesLong(This) ->
        (erlang:get({This, '$class'})):getFreeMemoryMegabytes(This).

getMaxMemoryBytesLong(This) ->
        (erlang:get({This, '$class'})):getMaxMemoryBytes(This).

getMaxMemoryKilobytesLong(This) ->
        (erlang:get({This, '$class'})):getMaxMemoryKilobytes(This).

getMaxMemoryMegabytesLong(This) ->
        (erlang:get({This, '$class'})):getMaxMemoryMegabytes(This).

getTotalMemoryBytesLong(This) ->
        (erlang:get({This, '$class'})):getTotalMemoryBytes(This).

getTotalMemoryKilobytesLong(This) ->
        (erlang:get({This, '$class'})):getTotalMemoryKilobytes(This).

getTotalMemoryMegabytesLong(This) ->
        (erlang:get({This, '$class'})):getTotalMemoryMegabytes(This).

getFreeMemoryBytesString(This) ->
        (fun(Target_N66681) -> (erlang:get({Target_N66681, '$class'})):toString(Target_N66681) end)((erlang:get({This, '$class'})):getFreeMemoryBytesLong(This)).

getFreeMemoryKilobytesString(This) ->
        (fun(Target_N66734) -> (erlang:get({Target_N66734, '$class'})):toString(Target_N66734) end)((erlang:get({This, '$class'})):getFreeMemoryKilobytesLong(This)).

getFreeMemoryMegabytesString(This) ->
        (fun(Target_N66787) -> (erlang:get({Target_N66787, '$class'})):toString(Target_N66787) end)((erlang:get({This, '$class'})):getFreeMemoryMegabytesLong(This)).

getMaxMemoryBytesString(This) ->
        (fun(Target_N66840) -> (erlang:get({Target_N66840, '$class'})):toString(Target_N66840) end)((erlang:get({This, '$class'})):getMaxMemoryBytesLong(This)).

getMaxMemoryKilobytesString(This) ->
        (fun(Target_N66893) -> (erlang:get({Target_N66893, '$class'})):toString(Target_N66893) end)((erlang:get({This, '$class'})):getMaxMemoryKilobytesLong(This)).

getMaxMemoryMegabytesString(This) ->
        (fun(Target_N66946) -> (erlang:get({Target_N66946, '$class'})):toString(Target_N66946) end)((erlang:get({This, '$class'})):getMaxMemoryMegabytesLong(This)).

getTotalMemoryBytesString(This) ->
        (fun(Target_N66999) -> (erlang:get({Target_N66999, '$class'})):toString(Target_N66999) end)((erlang:get({This, '$class'})):getTotalMemoryBytesLong(This)).

getTotalMemoryKilobytesString(This) ->
        (fun(Target_N67052) -> (erlang:get({Target_N67052, '$class'})):toString(Target_N67052) end)((erlang:get({This, '$class'})):getTotalMemoryKilobytesLong(This)).

getTotalMemoryMegabytesString(This) ->
        (fun(Target_N67105) -> (erlang:get({Target_N67105, '$class'})):toString(Target_N67105) end)((erlang:get({This, '$class'})):getTotalMemoryMegabytesLong(This)).

getNumberOfThreads(This) ->
        'Thread':activeCount().

getNumberOfThreadsLong(This) ->
        (erlang:get({This, '$class'})):getNumberOfThreads(This).

getNumberOfThreadsString(This) ->
        (fun(Target_N67264) -> (erlang:get({Target_N67264, '$class'})):toString(Target_N67264) end)((erlang:get({This, '$class'})):getNumberOfThreadsLong(This)).

collectGarbage(This) ->
        (fun(Target_N67317) -> (erlang:get({Target_N67317, '$class'})):gc(Target_N67317) end)(erlang:get({This, runtime})).

