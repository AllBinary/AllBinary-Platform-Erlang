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
% package org.allbinary.game.ag.layer.hud.basic.score
% import org.allbinary.game.score.Scoreable

-module('ScoreableAddOnlyForHud').
-allbinary_package('org.allbinary.game.ag.layer.hud.basic.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Scoreable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Scoreable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, scoreHudWidget, undefined),
    ok.


new(ScoreVectorGraphic) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ScoreVectorGraphic),
    This.

'$init'(This, ScoreVectorGraphic) ->
        'Scoreable':'$init'(This, 0),
        init_fields(This),
        erlang:put({This, scoreHudWidget}, ScoreVectorGraphic),
        (fun(Target_N65729) -> (erlang:get({Target_N65729, '$class'})):set(Target_N65729, 0) end)((erlang:get({This, '$class'})):getScoreHudWidget(This)).

removePoints(This, Points) when is_integer(Points) ->
        ok;
removePoints(This, Argument1) ->
    'Scoreable':removePoints(This, Argument1).

addPoints(This, Points) when is_integer(Points) ->
        'Scoreable':addPoints(This, Points),
        (fun(Target_N65875) -> (erlang:get({Target_N65875, '$class'})):add(Target_N65875, Points) end)((erlang:get({This, '$class'})):getScoreHudWidget(This));
addPoints(This, Argument1) ->
    'Scoreable':addPoints(This, Argument1).

getScoreHudWidget(This) ->
        erlang:get({This, scoreHudWidget}).

