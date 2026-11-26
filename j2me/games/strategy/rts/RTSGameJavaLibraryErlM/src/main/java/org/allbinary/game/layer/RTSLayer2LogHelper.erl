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
% package org.allbinary.game.layer

-module('RTSLayer2LogHelper').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'RTSLayer2LogHelper':new()),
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


getInstance() ->
        erlang:get(allbinary_java:static_key('RTSLayer2LogHelper', instance)).

steeringUp(This, PathFindingLayerInterface) ->
        ok.

steeringFireOrStop(This, PathFindingLayerInterface) ->
        ok.

buildingAbove(This, PathFindingLayerInterface) ->
        ok.

buildingChaseLeft(This, PathFindingLayerInterface, Angle) when is_integer(Angle) ->
        ok.

buildingChaseRight(This, PathFindingLayerInterface, Angle) when is_integer(Angle) ->
        ok.

buildingDown(This, PathFindingLayerInterface) ->
        ok.

buildingChaseDown(This, PathFindingLayerInterface, Angle) when is_integer(Angle) ->
        ok.

buildingChaseUp(This, PathFindingLayerInterface, Angle) when is_integer(Angle) ->
        ok.

buildingLeft(This) ->
        ok.

buildingRight(This) ->
        ok.

