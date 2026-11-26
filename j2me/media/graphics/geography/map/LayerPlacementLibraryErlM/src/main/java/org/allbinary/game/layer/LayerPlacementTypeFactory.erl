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
% package org.allbinary.game.layer
% import org.allbinary.direction.DirectionFactory

-module('LayerPlacementTypeFactory').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'LayerPlacementTypeFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'MAP'}, 'LayerPlacementType':new('Integer':'MAX_VALUE'())),
    erlang:put({This, 'LEFT'}, 'LayerPlacementType':new((fun(Target_N65809) -> (erlang:get({Target_N65809, '$class'})):getValue(Target_N65809) end)(erlang:get({'DirectionFactory':getInstance(), 'LEFT'})))),
    erlang:put({This, 'DOWN'}, 'LayerPlacementType':new((fun(Target_N65890) -> (erlang:get({Target_N65890, '$class'})):getValue(Target_N65890) end)(erlang:get({'DirectionFactory':getInstance(), 'DOWN'})))),
    erlang:put({This, 'UP'}, 'LayerPlacementType':new((fun(Target_N65971) -> (erlang:get({Target_N65971, '$class'})):getValue(Target_N65971) end)(erlang:get({'DirectionFactory':getInstance(), 'UP'})))),
    erlang:put({This, 'RIGHT'}, 'LayerPlacementType':new((fun(Target_N66052) -> (erlang:get({Target_N66052, '$class'})):getValue(Target_N66052) end)(erlang:get({'DirectionFactory':getInstance(), 'RIGHT'})))),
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
        erlang:get(allbinary_java:static_key('LayerPlacementTypeFactory', instance)).

