% 
% AllBinary Open License Version 1 
% Copyright (c) 2026 AllBinary 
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
% package org.allbinary.logic
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings

-module('PropertyInitUtil').
-allbinary_package('org.allbinary.logic').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PropertyInitUtil':new()),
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
    init_fields(This).


getInstance(Value) when is_integer(Value) ->
        CommonStrings = 'CommonStrings':getInstance(),
        LogUtil = 'LogUtil':getInstance(),
        (erlang:get({LogUtil, '$class'})):putF(LogUtil, (fun(Target_N65850) -> (erlang:get({Target_N65850, '$class'})):toString(Target_N65850) end)((fun(Target_N65857) -> (erlang:get({Target_N65857, '$class'})):appendint(Target_N65857, Value) end)((fun(Target_N65864) -> (erlang:get({Target_N65864, '$class'})):append(Target_N65864, "PropertyInitUtil: ") end)('StringMaker':new()))), LogUtil, erlang:get({CommonStrings, 'CONSTRUCTOR'})),
        erlang:get(allbinary_java:static_key('PropertyInitUtil', instance)).

