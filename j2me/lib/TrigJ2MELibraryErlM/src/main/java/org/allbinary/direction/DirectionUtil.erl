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
% package org.allbinary.direction
% import org.allbinary.math.Angle
% import org.allbinary.math.AngleFactory

-module('DirectionUtil').
-allbinary_package('org.allbinary.direction').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'DirectionUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, directionArray}, array:new(10, {default, undefined})),
    erlang:put({This, directionArray2}, array:new(10, {default, undefined})),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('DirectionUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        AngleFactory = 'AngleFactory':getInstance(),
        DirectionFactory = 'DirectionFactory':getInstance(),
        erlang:put({This, directionArray}, array:set((fun(Target_N65952) -> (erlang:get({Target_N65952, '$class'})):getValue(Target_N65952) end)(erlang:get({DirectionFactory, 'LEFT'})), erlang:get({AngleFactory, 'LEFT'}), erlang:get({This, directionArray}))),
        erlang:put({This, directionArray}, array:set((fun(Target_N66016) -> (erlang:get({Target_N66016, '$class'})):getValue(Target_N66016) end)(erlang:get({DirectionFactory, 'RIGHT'})), erlang:get({AngleFactory, 'RIGHT'}), erlang:get({This, directionArray}))),
        erlang:put({This, directionArray}, array:set((fun(Target_N66080) -> (erlang:get({Target_N66080, '$class'})):getValue(Target_N66080) end)(erlang:get({DirectionFactory, 'UP'})), erlang:get({AngleFactory, 'UP'}), erlang:get({This, directionArray}))),
        erlang:put({This, directionArray}, array:set((fun(Target_N66144) -> (erlang:get({Target_N66144, '$class'})):getValue(Target_N66144) end)(erlang:get({DirectionFactory, 'DOWN'})), erlang:get({AngleFactory, 'DOWN'}), erlang:get({This, directionArray}))),
        erlang:put({This, directionArray2}, array:set((fun(Target_N66208) -> (erlang:get({Target_N66208, '$class'})):getValue(Target_N66208) end)(erlang:get({DirectionFactory, 'LEFT'})), erlang:get({AngleFactory, 'LEFT'}), erlang:get({This, directionArray2}))),
        erlang:put({This, directionArray2}, array:set((fun(Target_N66272) -> (erlang:get({Target_N66272, '$class'})):getValue(Target_N66272) end)(erlang:get({DirectionFactory, 'RIGHT'})), erlang:get({AngleFactory, 'RIGHT'}), erlang:get({This, directionArray2}))),
        erlang:put({This, directionArray2}, array:set((fun(Target_N66336) -> (erlang:get({Target_N66336, '$class'})):getValue(Target_N66336) end)(erlang:get({DirectionFactory, 'UP'})), erlang:get({AngleFactory, 'UP'}), erlang:get({This, directionArray2}))),
        erlang:put({This, directionArray2}, array:set((fun(Target_N66400) -> (erlang:get({Target_N66400, '$class'})):getValue(Target_N66400) end)(erlang:get({DirectionFactory, 'DOWN'})), erlang:get({AngleFactory, 'DOWN'}), erlang:get({This, directionArray2}))).

getAngle(This, Direction) ->
        array:get((erlang:get({Direction, '$class'})):getValue(Direction), erlang:get({This, directionArray2})).

getFrameAngle(This, Direction) ->
        array:get((erlang:get({Direction, '$class'})):getValue(Direction), erlang:get({This, directionArray})).

