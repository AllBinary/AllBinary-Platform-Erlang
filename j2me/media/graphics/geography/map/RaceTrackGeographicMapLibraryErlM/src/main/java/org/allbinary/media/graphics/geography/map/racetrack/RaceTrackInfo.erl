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
% import org.allbinary.graphics.color.BasicColor

-module('RaceTrackInfo').
-allbinary_package('org.allbinary.media.graphics.geography.map.racetrack').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, 'id_pRaceTrackInfo', undefined),
    allbinary_java:init_field(This, 'name_pRaceTrackInfo', undefined),
    allbinary_java:init_field(This, 'raceTrackFrictionProperties_pRaceTrackInfo', undefined),
    allbinary_java:init_field(This, 'foregroundBasicColor_pRaceTrackInfo', undefined),
    allbinary_java:init_field(This, 'backgroundBasicColor_pRaceTrackInfo', undefined),
    allbinary_java:init_field(This, 'qualifyTime_pRaceTrackInfo', 0),
    allbinary_java:init_field(This, 'worstContinuePosition_pRaceTrackInfo', 0),
    allbinary_java:init_field(This, 'totalLaps_pRaceTrackInfo', 0),
    ok.


new(Id, Name, RaceTrackFrictionProperties, ForegroundBasicColor, BackgroundBasicColor, QualifyTime, WorstContinuePosition, TotalLaps) when (is_list(Name) orelse Name =:= undefined), is_integer(QualifyTime), is_integer(WorstContinuePosition), is_integer(TotalLaps) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Id, Name, RaceTrackFrictionProperties, ForegroundBasicColor, BackgroundBasicColor, QualifyTime, WorstContinuePosition, TotalLaps),
    This.

'$init'(This, Id, Name, RaceTrackFrictionProperties, ForegroundBasicColor, BackgroundBasicColor, QualifyTime, WorstContinuePosition, TotalLaps) when (is_list(Name) orelse Name =:= undefined), is_integer(QualifyTime), is_integer(WorstContinuePosition), is_integer(TotalLaps) ->
    init_fields(This),
        erlang:put({This, 'id_pRaceTrackInfo'}, Id),
        erlang:put({This, 'name_pRaceTrackInfo'}, Name),
        erlang:put({This, 'raceTrackFrictionProperties_pRaceTrackInfo'}, RaceTrackFrictionProperties),
        erlang:put({This, 'backgroundBasicColor_pRaceTrackInfo'}, BackgroundBasicColor),
        erlang:put({This, 'foregroundBasicColor_pRaceTrackInfo'}, ForegroundBasicColor),
        erlang:put({This, 'qualifyTime_pRaceTrackInfo'}, QualifyTime),
        erlang:put({This, 'worstContinuePosition_pRaceTrackInfo'}, WorstContinuePosition),
        erlang:put({This, 'totalLaps_pRaceTrackInfo'}, TotalLaps).

getId(This) ->
        erlang:get({This, 'id_pRaceTrackInfo'}).

setId(This, Id) ->
        erlang:put({This, 'id_pRaceTrackInfo'}, Id).

getName(This) ->
        erlang:get({This, 'name_pRaceTrackInfo'}).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, 'name_pRaceTrackInfo'}, Name).

getQualifyTime(This) ->
        erlang:get({This, 'qualifyTime_pRaceTrackInfo'}).

setQualifyTime(This, QualifyTime) when is_integer(QualifyTime) ->
        erlang:put({This, 'qualifyTime_pRaceTrackInfo'}, QualifyTime).

getWorstContinuePosition(This) ->
        erlang:get({This, 'worstContinuePosition_pRaceTrackInfo'}).

setWorstContinuePosition(This, WorstContinuePosition) when is_integer(WorstContinuePosition) ->
        erlang:put({This, 'worstContinuePosition_pRaceTrackInfo'}, WorstContinuePosition).

getTotalLaps(This) ->
        erlang:get({This, 'totalLaps_pRaceTrackInfo'}).

setTotalLaps(This, TotalLaps) when is_integer(TotalLaps) ->
        erlang:put({This, 'totalLaps_pRaceTrackInfo'}, TotalLaps).

getForegroundBasicColor(This) ->
        erlang:get({This, 'foregroundBasicColor_pRaceTrackInfo'}).

setForegroundBasicColor(This, ForegroundBasicColor) ->
        erlang:put({This, 'foregroundBasicColor_pRaceTrackInfo'}, ForegroundBasicColor).

getBackgroundBasicColor(This) ->
        erlang:get({This, 'backgroundBasicColor_pRaceTrackInfo'}).

setBackgroundBasicColor(This, BackgroundBasicColor) ->
        erlang:put({This, 'backgroundBasicColor_pRaceTrackInfo'}, BackgroundBasicColor).

getRaceTrackFrictionProperties(This) ->
        erlang:get({This, 'raceTrackFrictionProperties_pRaceTrackInfo'}).

setRaceTrackFrictionProperties(This, RaceTrackFrictionProperties) ->
        erlang:put({This, 'raceTrackFrictionProperties_pRaceTrackInfo'}, RaceTrackFrictionProperties).

