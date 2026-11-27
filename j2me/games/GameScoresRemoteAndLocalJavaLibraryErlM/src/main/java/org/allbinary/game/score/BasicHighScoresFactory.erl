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
% import org.allbinary.thread.ARunnable
% import org.allbinary.game.BasicHighScoresGameInfoFactory
% import org.allbinary.game.GameInfo
% import org.allbinary.game.GameType
% import org.allbinary.game.GameTypeFactory
% import org.allbinary.game.score.remote.RemoteHighScores
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.logic.system.SoftwareInformation
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.thread.SecondaryThreadPool
% import org.allbinary.game.score.BasicHighScoresFactory.BasicHighScoresFactory_Anon_fetchHighScoresPreload_1

-module('BasicHighScoresFactory').
-allbinary_package('org.allbinary.game.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HighScoresBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HighScoresBase', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, abeClientInformation, undefined),
    allbinary_java:init_field(This, softwareInformation, undefined),
    erlang:put({This, highScoresArray}, array:new(2, {default, undefined})),
    erlang:put({This, 'TOP'}, "Top"),
    erlang:put({This, 'SCORES'}, "Scores"),
    erlang:put({This, 'PERSONAL_HIGH_SCORES'}, "Personal Top Scores"),
    erlang:put({This, 'WORLD_TOP_SCORES'}, "World Top Scores"),
    erlang:put({This, 'FETCH'}, "fetchHighScores"),
    ok.


new(AbeClientInformation, SoftwareInformation) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, SoftwareInformation),
    This.

'$init'(This, AbeClientInformation, SoftwareInformation) ->
    'HighScoresBase':'$init'(This),
    init_fields(This),
        erlang:put({This, abeClientInformation}, AbeClientInformation),
        erlang:put({This, softwareInformation}, SoftwareInformation).

fetchHighScores(This, GameInfo, HighScoresResultsListener) ->
        (fun(Target_N66451) -> (erlang:get({Target_N66451, '$class'})):putF(Target_N66451, "Getting Remote/Local HighScores", This, erlang:get({This, 'FETCH'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):fetchHighScoresPreload(This, GameInfo, HighScoresResultsListener, true).

fetchHighScoresPreload(This, GameInfo, HighScoresResultsListener, Preload) when is_boolean(Preload) ->
        (fun(Target_N66609) -> (erlang:get({Target_N66609, '$class'})):runTask(Target_N66609, 'BasicHighScoresFactory_Anon_fetchHighScoresPreload_1':new(GameInfo, Preload, HighScoresResultsListener, This)) end)('SecondaryThreadPool':getInstance());
fetchHighScoresPreload(This, Argument1, Argument2, Argument3) ->
    'HighScoresBase':fetchHighScoresPreload(This, Argument1, Argument2, Argument3).

createHighScoresHelper(This) ->
        'HighScoresHelper2':new().

loaded(Index2) when is_integer(Index2) ->
        try
        case (Index2 >= 0) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
loaded(Argument1) ->
    'HighScoresBase':loaded(Argument1).

