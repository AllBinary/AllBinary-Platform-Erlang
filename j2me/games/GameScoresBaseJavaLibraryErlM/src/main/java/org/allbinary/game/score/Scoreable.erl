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
% package org.allbinary.game.score
% import org.allbinary.logic.math.SmallIntegerSingletonFactory

-module('Scoreable').
-allbinary_package('org.allbinary.game.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ScoreableInterface
-allbinary_implements(['ScoreableInterface']).

static_init() ->
    erlang:put({?MODULE, 'ID'}, (fun(Target_N65643) -> (erlang:get({Target_N65643, '$class'})):getAt(Target_N65643, 3) end)('SmallIntegerSingletonFactory':getInstance())),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, points, 0),
    ok.


new(Points) when is_integer(Points) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Points),
    This.

'$init'(This, Points) when is_integer(Points) ->
    init_fields(This),
        erlang:put({This, points}, Points).

addPoints(This, Points) when is_integer(Points) ->
        erlang:put({This, points}, (erlang:get({This, points}) + Points)).

removePoints(This, Points) when is_integer(Points) ->
        erlang:put({This, points}, (erlang:get({This, points}) - Points)).

setPoints(This, Points) when is_integer(Points) ->
        erlang:put({This, points}, Points).

getPoints(This) ->
        erlang:get({This, points}).

