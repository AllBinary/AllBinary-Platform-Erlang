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
% package org.allbinary.animation.image
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.math.PositionStrings
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps

-module('AnimationFactoryInitializationVisitor').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, width, 0),
    allbinary_java:init_field(This, height, 0),
    allbinary_java:init_field(This, dx, 0),
    allbinary_java:init_field(This, dy, 0),
    allbinary_java:init_field(This, originalDx, 0),
    allbinary_java:init_field(This, originalDy, 0),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


visit(This) ->
        ok.

toString(This) ->
        CommonSeps = 'CommonSeps':getInstance(),
        CommonLabels = 'CommonLabels':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N66026) -> (erlang:get({Target_N66026, '$class'})):appendfloat(Target_N66026, float(erlang:get({This, dx}))) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'PositionStrings':getInstance(), 'DX_LABEL'}))),
        (fun(Target_N66103) -> (erlang:get({Target_N66103, '$class'})):appendfloat(Target_N66103, float(erlang:get({This, dy}))) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'PositionStrings':getInstance(), 'DY_LABEL'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonLabels, 'WIDTH_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, width})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonLabels, 'HEIGHT_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, height})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

