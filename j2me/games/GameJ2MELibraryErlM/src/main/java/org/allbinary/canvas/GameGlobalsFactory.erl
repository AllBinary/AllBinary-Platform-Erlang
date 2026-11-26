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
% package org.allbinary.canvas
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory

-module('GameGlobalsFactory').
-allbinary_package('org.allbinary.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GameGlobalsFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, newCanvas}, true),
    erlang:put({This, newDisplaybleTime}, trunc('Integer':'MIN_VALUE'())),
    erlang:put({This, point}, erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'})),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GameGlobalsFactory', instance)).

