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
% import org.allbinary.game.GameInfo
% import org.allbinary.string.CommonStrings

-module('HighScoresBase').
-allbinary_package('org.allbinary.game.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements HighScoresFactoryInterface
-allbinary_implements(['HighScoresFactoryInterface']).

init_fields(This) ->
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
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

fetchHighScores(This, GameInfo, HighScoresResultsListener) ->
        erlang:error({'RuntimeException'}).

fetchHighScoresPreload(This, GameInfo, HighScoresResultsListener, Preload) when is_boolean(Preload) ->
        erlang:error({'RuntimeException'}).

createHighScoresHelper(This) ->
        erlang:error({'RuntimeException'}).

