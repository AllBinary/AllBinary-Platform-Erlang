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
% package org.allbinary.logic.system.hardware.components.linux

-module('CpuInfo').
-allbinary_package('org.allbinary.logic.system.hardware.components.linux').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'PROCESSOR'}, 'CpuInfo':new("processor")),
    erlang:put({?MODULE, 'VENDORID'}, 'CpuInfo':new("vendor_id")),
    erlang:put({?MODULE, 'CPUFAMILY'}, 'CpuInfo':new("cpu family")),
    erlang:put({?MODULE, 'MODEL'}, 'CpuInfo':new("model")),
    erlang:put({?MODULE, 'MODELNAME'}, 'CpuInfo':new("model name")),
    erlang:put({?MODULE, 'STEPPING'}, 'CpuInfo':new("stepping")),
    erlang:put({?MODULE, 'CPUMHZ'}, 'CpuInfo':new("cpu MHz")),
    erlang:put({?MODULE, 'CACHESIZE'}, 'CpuInfo':new("cache size")),
    erlang:put({?MODULE, 'FDIVBUG'}, 'CpuInfo':new("fdiv_bug")),
    erlang:put({?MODULE, 'HLTBUG'}, 'CpuInfo':new("hlt_bug")),
    erlang:put({?MODULE, 'F00FBUG'}, 'CpuInfo':new("f00f_bug")),
    erlang:put({?MODULE, 'COMABUG'}, 'CpuInfo':new("coma_bug")),
    erlang:put({?MODULE, 'FPU'}, 'CpuInfo':new("fpu")),
    erlang:put({?MODULE, 'FPUEXCEPTION'}, 'CpuInfo':new("fpu_exception")),
    erlang:put({?MODULE, 'CPUIDLEVEL'}, 'CpuInfo':new("cache size")),
    erlang:put({?MODULE, 'WP'}, 'CpuInfo':new("yes")),
    erlang:put({?MODULE, 'FLAGS'}, 'CpuInfo':new("flags")),
    erlang:put({?MODULE, 'BOGOMIPS'}, 'CpuInfo':new("bogomips")),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    ok.


new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        erlang:put({This, name}, Name).

toString(This) ->
        erlang:get({This, name}).

