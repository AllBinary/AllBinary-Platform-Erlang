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
% import org.allbinary.logic.math.SmallIntegerSingletonFactory

-module('Driver').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_DRIVER'}, 'Driver':new((fun(Target_N65653) -> (erlang:get({Target_N65653, '$class'})):getAt(Target_N65653, 0) end)('SmallIntegerSingletonFactory':getInstance()), (fun(Target_N65684) -> (erlang:get({Target_N65684, '$class'})):getAt(Target_N65684, 0) end)('SmallIntegerSingletonFactory':getInstance()), 'Aggression':new((fun(Target_N65728) -> (erlang:get({Target_N65728, '$class'})):getAt(Target_N65728, 0) end)('SmallIntegerSingletonFactory':getInstance()), (fun(Target_N65759) -> (erlang:get({Target_N65759, '$class'})):getAt(Target_N65759, 0) end)('SmallIntegerSingletonFactory':getInstance()), (fun(Target_N65790) -> (erlang:get({Target_N65790, '$class'})):getAt(Target_N65790, 0) end)('SmallIntegerSingletonFactory':getInstance())))),
    ok.

init_fields(This) ->
    erlang:put({This, turnSpeed}, (fun(Target_N65859) -> (erlang:get({Target_N65859, '$class'})):getAt(Target_N65859, 0) end)('SmallIntegerSingletonFactory':getInstance())),
    erlang:put({This, trackPathSelectionSkill}, (fun(Target_N65920) -> (erlang:get({Target_N65920, '$class'})):getAt(Target_N65920, 0) end)('SmallIntegerSingletonFactory':getInstance())),
    allbinary_java:init_field(This, aggression, undefined),
    ok.


new(TurnSpeed, TrackPathSelectionSkill, Aggression) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TurnSpeed, TrackPathSelectionSkill, Aggression),
    This.

'$init'(This, TurnSpeed, TrackPathSelectionSkill, Aggression) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setTurnSpeed(This, TurnSpeed),
        (erlang:get({This, '$class'})):setTrackPathSelectionSkill(This, TrackPathSelectionSkill),
        erlang:put({This, aggression}, Aggression).

getTurnSpeed(This) ->
        erlang:get({This, turnSpeed}).

setTurnSpeed(This, TurnSpeed) ->
        erlang:put({This, turnSpeed}, TurnSpeed).

getTrackPathSelectionSkill(This) ->
        erlang:get({This, trackPathSelectionSkill}).

setTrackPathSelectionSkill(This, TrackPathSelectionSkill) ->
        erlang:put({This, trackPathSelectionSkill}, TrackPathSelectionSkill).

getAggression(This) ->
        erlang:get({This, aggression}).

setAggression(This, Aggression) ->
        erlang:put({This, aggression}, Aggression).

