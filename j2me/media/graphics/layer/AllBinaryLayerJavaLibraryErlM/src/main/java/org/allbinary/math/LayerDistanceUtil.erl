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
% package org.allbinary.math
% import org.allbinary.graphics.GPoint
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.math.MathUtil

-module('LayerDistanceUtil').
-allbinary_package('org.allbinary.math').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'LayerDistanceUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, mathUtil}, 'MathUtil':getInstance()),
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
        erlang:get(allbinary_java:static_key('LayerDistanceUtil', instance)).

getDistance(This, LayerInterface, LayerInterface2) ->
        Dx = ((((erlang:get({LayerInterface, '$class'})):getXP(LayerInterface) + (erlang:get({LayerInterface, '$class'})):getHalfWidth(LayerInterface))) - (((erlang:get({LayerInterface2, '$class'})):getXP(LayerInterface2) + (erlang:get({LayerInterface2, '$class'})):getHalfWidth(LayerInterface2)))),
        Dy = ((((erlang:get({LayerInterface, '$class'})):getYP(LayerInterface) + (erlang:get({LayerInterface, '$class'})):getHalfHeight(LayerInterface))) - (((erlang:get({LayerInterface2, '$class'})):getYP(LayerInterface2) + (erlang:get({LayerInterface2, '$class'})):getHalfHeight(LayerInterface2)))),
        trunc((fun(Target_N66064) -> (erlang:get({Target_N66064, '$class'})):sqrt(Target_N66064, (((Dx * Dx)) + ((Dy * Dy)))) end)(erlang:get({This, mathUtil}))).

getDistance3D(This, LayerInterface, LayerInterface2) ->
        Dx = ((((erlang:get({LayerInterface, '$class'})):getXP(LayerInterface) + (erlang:get({LayerInterface, '$class'})):getHalfWidth(LayerInterface))) - (((erlang:get({LayerInterface2, '$class'})):getXP(LayerInterface2) + (erlang:get({LayerInterface2, '$class'})):getHalfWidth(LayerInterface2)))),
        Dy = ((((erlang:get({LayerInterface, '$class'})):getYP(LayerInterface) + (erlang:get({LayerInterface, '$class'})):getHalfHeight(LayerInterface))) - (((erlang:get({LayerInterface2, '$class'})):getYP(LayerInterface2) + (erlang:get({LayerInterface2, '$class'})):getHalfHeight(LayerInterface2)))),
        Dz = ((((erlang:get({LayerInterface, '$class'})):getZP(LayerInterface) + (erlang:get({LayerInterface, '$class'})):getHalfDepth(LayerInterface))) - (((erlang:get({LayerInterface2, '$class'})):getZP(LayerInterface2) + (erlang:get({LayerInterface2, '$class'})):getHalfDepth(LayerInterface2)))),
        trunc((fun(Target_N66581) -> (erlang:get({Target_N66581, '$class'})):sqrt(Target_N66581, ((((Dx * Dx)) + ((Dy * Dy))) + ((Dz * Dz)))) end)(erlang:get({This, mathUtil}))).

getDistanceAt(This, LayerInterface, Point) ->
        Dx = ((erlang:get({LayerInterface, '$class'})):getXP(LayerInterface) - (erlang:get({Point, '$class'})):getX(Point)),
        Dy = ((erlang:get({LayerInterface, '$class'})):getYP(LayerInterface) - (erlang:get({Point, '$class'})):getY(Point)),
        trunc((fun(Target_N66911) -> (erlang:get({Target_N66911, '$class'})):sqrt(Target_N66911, (((Dx * Dx)) + ((Dy * Dy)))) end)(erlang:get({This, mathUtil}))).

