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
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, raceTrackFrictionProperties, undefined),
    allbinary_java:init_field(This, foregroundBasicColor, undefined),
    allbinary_java:init_field(This, backgroundBasicColor, undefined),
    allbinary_java:init_field(This, qualifyTime, 0),
    allbinary_java:init_field(This, worstContinuePosition, 0),
    allbinary_java:init_field(This, totalLaps, 0),
    ok.


new(Id, Name, RaceTrackFrictionProperties, ForegroundBasicColor, BackgroundBasicColor, QualifyTime, WorstContinuePosition, TotalLaps) when (is_list(Name) orelse Name =:= undefined), is_integer(QualifyTime), is_integer(WorstContinuePosition), is_integer(TotalLaps) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Id, Name, RaceTrackFrictionProperties, ForegroundBasicColor, BackgroundBasicColor, QualifyTime, WorstContinuePosition, TotalLaps),
    This.

'$init'(This, Id, Name, RaceTrackFrictionProperties, ForegroundBasicColor, BackgroundBasicColor, QualifyTime, WorstContinuePosition, TotalLaps) when (is_list(Name) orelse Name =:= undefined), is_integer(QualifyTime), is_integer(WorstContinuePosition), is_integer(TotalLaps) ->
    init_fields(This),
        erlang:put({This, id}, Id),
        erlang:put({This, name}, Name),
        erlang:put({This, raceTrackFrictionProperties}, RaceTrackFrictionProperties),
        erlang:put({This, backgroundBasicColor}, BackgroundBasicColor),
        erlang:put({This, foregroundBasicColor}, ForegroundBasicColor),
        erlang:put({This, qualifyTime}, QualifyTime),
        erlang:put({This, worstContinuePosition}, WorstContinuePosition),
        erlang:put({This, totalLaps}, TotalLaps).

getId(This) ->
        erlang:get({This, id}).

setId(This, Id) ->
        erlang:put({This, id}, Id).

getName(This) ->
        erlang:get({This, name}).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, name}, Name).

getQualifyTime(This) ->
        erlang:get({This, qualifyTime}).

setQualifyTime(This, QualifyTime) when is_integer(QualifyTime) ->
        erlang:put({This, qualifyTime}, QualifyTime).

getWorstContinuePosition(This) ->
        erlang:get({This, worstContinuePosition}).

setWorstContinuePosition(This, WorstContinuePosition) when is_integer(WorstContinuePosition) ->
        erlang:put({This, worstContinuePosition}, WorstContinuePosition).

getTotalLaps(This) ->
        erlang:get({This, totalLaps}).

setTotalLaps(This, TotalLaps) when is_integer(TotalLaps) ->
        erlang:put({This, totalLaps}, TotalLaps).

getForegroundBasicColor(This) ->
        erlang:get({This, foregroundBasicColor}).

setForegroundBasicColor(This, ForegroundBasicColor) ->
        erlang:put({This, foregroundBasicColor}, ForegroundBasicColor).

getBackgroundBasicColor(This) ->
        erlang:get({This, backgroundBasicColor}).

setBackgroundBasicColor(This, BackgroundBasicColor) ->
        erlang:put({This, backgroundBasicColor}, BackgroundBasicColor).

getRaceTrackFrictionProperties(This) ->
        erlang:get({This, raceTrackFrictionProperties}).

setRaceTrackFrictionProperties(This, RaceTrackFrictionProperties) ->
        erlang:put({This, raceTrackFrictionProperties}, RaceTrackFrictionProperties).

