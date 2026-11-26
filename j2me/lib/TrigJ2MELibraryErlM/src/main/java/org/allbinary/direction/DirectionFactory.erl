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
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps

-module('DirectionFactory').
-allbinary_package('org.allbinary.direction').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'DirectionFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NAME'}, "DIRECTION"),
    erlang:put({This, 'LEFT'}, 'Direction':new(erlang:get({'CommonPhoneStrings':getInstance(), 'LEFT'}), "WEST", 0, 1)),
    erlang:put({This, 'RIGHT'}, 'Direction':new(erlang:get({'CommonPhoneStrings':getInstance(), 'RIGHT'}), "EAST", 1, 0)),
    erlang:put({This, 'DOWN'}, 'Direction':new(erlang:get({'CommonPhoneStrings':getInstance(), 'DOWN'}), "SOUTH", 2, 0)),
    erlang:put({This, 'UP'}, 'Direction':new(erlang:get({'CommonPhoneStrings':getInstance(), 'UP'}), "NORTH", 3, 0)),
    allbinary_java:init_field(This, 'UP_LEFT', undefined),
    allbinary_java:init_field(This, 'UP_RIGHT', undefined),
    allbinary_java:init_field(This, 'DOWN_LEFT', undefined),
    allbinary_java:init_field(This, 'DOWN_RIGHT', undefined),
    erlang:put({This, 'NOT_BORDERED_WITH'}, 'Direction':new("NOT_BORDERED_WITH", "NOT_BORDERED_WITH", 8, 0)),
    erlang:put({This, 'NO_DIRECTION'}, 'Direction':new("NO_DIRECTION", "NO_DIRECTION", 9, 0)),
    erlang:put({This, 'TOP'}, 'Direction':new("TOP", "TOP", 10, 0)),
    erlang:put({This, 'BOTTOM'}, 'Direction':new("BOTTOM", "BOTTOM", 11, 0)),
    erlang:put({This, 'ALL_DIRECTION'}, 'Direction':new("ALL_DIRECTION", "ALL_DIRECTION", 12, 0)),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('DirectionFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        StringBuffer = 'StringMaker':new(),
        CommonSeps = 'CommonSeps':getInstance(),
        erlang:put({This, 'UP_LEFT'}, 'Direction':new("UP LEFT", (fun(Target_N66726) -> (erlang:get({Target_N66726, '$class'})):toString(Target_N66726) end)((fun(Target_N66733) -> (erlang:get({Target_N66733, '$class'})):append(Target_N66733, (fun(Target_N66807) -> (erlang:get({Target_N66807, '$class'})):getOtherName(Target_N66807) end)(erlang:get({This, 'LEFT'}))) end)((fun(Target_N66740) -> (erlang:get({Target_N66740, '$class'})):append(Target_N66740, erlang:get({CommonSeps, 'SPACE'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66764) -> (erlang:get({Target_N66764, '$class'})):getOtherName(Target_N66764) end)(erlang:get({This, 'UP'})))))), 4, 0)),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        erlang:put({This, 'UP_RIGHT'}, 'Direction':new("UP RIGHT", (fun(Target_N66919) -> (erlang:get({Target_N66919, '$class'})):toString(Target_N66919) end)((fun(Target_N66926) -> (erlang:get({Target_N66926, '$class'})):append(Target_N66926, (fun(Target_N67000) -> (erlang:get({Target_N67000, '$class'})):getOtherName(Target_N67000) end)(erlang:get({This, 'RIGHT'}))) end)((fun(Target_N66933) -> (erlang:get({Target_N66933, '$class'})):append(Target_N66933, erlang:get({CommonSeps, 'SPACE'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66957) -> (erlang:get({Target_N66957, '$class'})):getOtherName(Target_N66957) end)(erlang:get({This, 'UP'})))))), 5, 0)),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        erlang:put({This, 'DOWN_LEFT'}, 'Direction':new("DOWN LEFT", (fun(Target_N67112) -> (erlang:get({Target_N67112, '$class'})):toString(Target_N67112) end)((fun(Target_N67119) -> (erlang:get({Target_N67119, '$class'})):append(Target_N67119, (fun(Target_N67193) -> (erlang:get({Target_N67193, '$class'})):getOtherName(Target_N67193) end)(erlang:get({This, 'LEFT'}))) end)((fun(Target_N67126) -> (erlang:get({Target_N67126, '$class'})):append(Target_N67126, erlang:get({CommonSeps, 'SPACE'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67150) -> (erlang:get({Target_N67150, '$class'})):getOtherName(Target_N67150) end)(erlang:get({This, 'DOWN'})))))), 6, 0)),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        erlang:put({This, 'DOWN_RIGHT'}, 'Direction':new("DOWN RIGHT", (fun(Target_N67305) -> (erlang:get({Target_N67305, '$class'})):toString(Target_N67305) end)((fun(Target_N67312) -> (erlang:get({Target_N67312, '$class'})):append(Target_N67312, (fun(Target_N67386) -> (erlang:get({Target_N67386, '$class'})):getOtherName(Target_N67386) end)(erlang:get({This, 'RIGHT'}))) end)((fun(Target_N67319) -> (erlang:get({Target_N67319, '$class'})):append(Target_N67319, erlang:get({CommonSeps, 'SPACE'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67343) -> (erlang:get({Target_N67343, '$class'})):getOtherName(Target_N67343) end)(erlang:get({This, 'DOWN'})))))), 7, 0)).

