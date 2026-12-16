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
% package org.allbinary.game.layer.hud
% import org.allbinary.logic.string.StringMaker

-module('LapInfo').
-allbinary_package('org.allbinary.game.layer.hud').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_LAP_INFO'}, 'LapInfo':new((-1))),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'numberOfLaps_pLapInfo', 0),
    allbinary_java:init_field(This, 'totalLaps_pLapInfo', 0),
    ok.


new(TotalLaps) when is_integer(TotalLaps) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TotalLaps),
    This.

'$init'(This, TotalLaps) when is_integer(TotalLaps) ->
    init_fields(This),
        erlang:put({This, 'totalLaps_pLapInfo'}, TotalLaps),
        erlang:put({This, 'numberOfLaps_pLapInfo'}, 1).

add(This) ->
        erlang:put({This, 'numberOfLaps_pLapInfo'}, erlang:get({This, 'numberOfLaps_pLapInfo'}) + 1).

getCurrentLap(This) ->
        erlang:get({This, 'numberOfLaps_pLapInfo'}).

getTotalLaps(This) ->
        erlang:get({This, 'totalLaps_pLapInfo'}).

isDone(This) ->
        try
        case (erlang:get({This, 'numberOfLaps_pLapInfo'}) >= erlang:get({This, 'totalLaps_pLapInfo'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "isDone: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isDone(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " CurrentLap: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getCurrentLap(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Total Laps: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getTotalLaps(This)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

