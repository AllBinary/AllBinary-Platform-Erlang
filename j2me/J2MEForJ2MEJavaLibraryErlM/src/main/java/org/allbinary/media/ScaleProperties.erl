% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.media
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels

-module('ScaleProperties').
-allbinary_package('org.allbinary.media').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ScaleProperties':new()),
    ok.

init_fields(This) ->
    erlang:put({This, scaleX}, 1.0),
    erlang:put({This, scaleY}, 1.0),
    allbinary_java:init_field(This, scaleWidth, 0),
    allbinary_java:init_field(This, scaleHeight, 0),
    allbinary_java:init_field(This, shouldScale, false),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


toString(This) ->
        (fun(Target_N65844) -> (erlang:get({Target_N65844, '$class'})):toString(Target_N65844) end)((fun(Target_N65851) -> (erlang:get({Target_N65851, '$class'})):appendint(Target_N65851, erlang:get({This, scaleHeight})) end)((fun(Target_N65858) -> (erlang:get({Target_N65858, '$class'})):append(Target_N65858, "scaleHeight: ") end)((fun(Target_N65865) -> (erlang:get({Target_N65865, '$class'})):appendint(Target_N65865, erlang:get({This, scaleWidth})) end)((fun(Target_N65872) -> (erlang:get({Target_N65872, '$class'})):append(Target_N65872, "scaleWidth: ") end)((fun(Target_N65879) -> (erlang:get({Target_N65879, '$class'})):appendfloat(Target_N65879, erlang:get({This, scaleY})) end)((fun(Target_N65886) -> (erlang:get({Target_N65886, '$class'})):append(Target_N65886, "scaleY: ") end)((fun(Target_N65893) -> (erlang:get({Target_N65893, '$class'})):appendfloat(Target_N65893, erlang:get({This, scaleX})) end)((fun(Target_N65900) -> (erlang:get({Target_N65900, '$class'})):append(Target_N65900, "scaleX: ") end)((fun(Target_N65907) -> (erlang:get({Target_N65907, '$class'})):appendboolean(Target_N65907, erlang:get({This, shouldScale})) end)((fun(Target_N65914) -> (erlang:get({Target_N65914, '$class'})):append(Target_N65914, erlang:get({'CommonLabels':getInstance(), 'COLON_SEP'})) end)('StringMaker':new()))))))))))).

