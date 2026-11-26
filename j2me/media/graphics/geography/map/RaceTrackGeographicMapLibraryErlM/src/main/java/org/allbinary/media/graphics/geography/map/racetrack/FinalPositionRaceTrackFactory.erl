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
% package org.allbinary.media.graphics.geography.map.racetrack

-module('FinalPositionRaceTrackFactory').
-allbinary_package('org.allbinary.media.graphics.geography.map.racetrack').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'FIRST_POSITION'}, 1),
    erlang:put({?MODULE, index}, erlang:get(allbinary_java:static_key('FinalPositionRaceTrackFactory', 'FIRST_POSITION'))),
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
    init_fields(This),
        ok.

getInstance() ->
        allbinary_java:first(erlang:get(allbinary_java:static_key('FinalPositionRaceTrackFactory', index)), erlang:put(allbinary_java:static_key('FinalPositionRaceTrackFactory', index), erlang:get(allbinary_java:static_key('FinalPositionRaceTrackFactory', index)) + 1)).

reset() ->
        erlang:put(allbinary_java:static_key('FinalPositionRaceTrackFactory', index), erlang:get(allbinary_java:static_key('FinalPositionRaceTrackFactory', 'FIRST_POSITION'))).

