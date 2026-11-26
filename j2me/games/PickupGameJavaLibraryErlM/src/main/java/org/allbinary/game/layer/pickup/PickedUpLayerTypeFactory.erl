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
% package org.allbinary.game.layer.pickup
% import org.allbinary.logic.string.StringUtil

-module('PickedUpLayerTypeFactory').
-allbinary_package('org.allbinary.game.layer.pickup').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PickedUpLayerTypeFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NONE'}, 'PickedUpLayerType':new(erlang:get({'StringUtil':getInstance(), 'NULL_STRING'}))),
    erlang:put({This, 'BEAM'}, 'PickedUpLayerType':new("BEAM")),
    erlang:put({This, 'MINE'}, 'PickedUpLayerType':new("MINE")),
    erlang:put({This, 'PROJECTILE'}, 'PickedUpLayerType':new("PROJECTILE")),
    erlang:put({This, 'ENHANCEMENT'}, 'PickedUpLayerType':new("Enhancement")),
    erlang:put({This, 'MORPH'}, 'PickedUpLayerType':new("Morph")),
    erlang:put({This, 'PART'}, 'PickedUpLayerType':new("Part")),
    erlang:put({This, 'HEAL'}, 'PickedUpLayerType':new("Heal")),
    erlang:put({This, 'LIFE'}, 'PickedUpLayerType':new("Life")),
    erlang:put({This, 'POINTS'}, 'PickedUpLayerType':new("Points")),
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
        erlang:get(allbinary_java:static_key('PickedUpLayerTypeFactory', instance)).

