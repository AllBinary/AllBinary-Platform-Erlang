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
% import org.allbinary.logic.communication.log.LogUtil

-module('NoHighScoresFactory').
-allbinary_package('org.allbinary.game.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HighScoresBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HighScoresBase', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'NoHighScoresFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'NO_HIGH_SCORES'}, array:new(0, {default, undefined})),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('NoHighScoresFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'HighScoresBase':'$init'(This),
    init_fields(This),
        ok.

fetchHighScores(This, GameInfo, HighScoresResultsListener) ->
        (fun(Target_N65899) -> (erlang:get({Target_N65899, '$class'})):putF(Target_N65899, "Getting No HighScores", This, "fetchHighScores") end)(erlang:get({This, logUtil})),
        (erlang:get({HighScoresResultsListener, '$class'})):setHighScoresArray(HighScoresResultsListener, erlang:get({This, 'NO_HIGH_SCORES'})).

createHighScoresHelper(This) ->
        'HighScoresHelperBase':new().

