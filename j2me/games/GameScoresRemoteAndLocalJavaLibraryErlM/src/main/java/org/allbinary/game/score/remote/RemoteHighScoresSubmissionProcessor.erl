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
% package org.allbinary.game.score.remote
% import org.allbinary.game.GameInfoData
% import org.allbinary.game.configuration.GameConfigurationCentral
% import org.allbinary.game.score.HighScore
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.logic.system.security.crypt.jcehelper.NoCrypt
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.HashtableUtil

-module('RemoteHighScoresSubmissionProcessor').
-allbinary_package('org.allbinary.game.score.remote').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements RemoteHighScoresSubmissionProcessorInterface
-allbinary_implements(['RemoteHighScoresSubmissionProcessorInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, noCrypt}, 'NoCrypt':new()),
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

process(This, RemoteHighScores, AbeClientInformation, HighScore) ->
        try
            (fun(Target_N66162) -> (erlang:get({Target_N66162, '$class'})):putF(Target_N66162, "Begin Remote HighScores Submission", This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
            GameInfoData = 'GameInfoData':getInstance(),
            Hashtable = (erlang:get({AbeClientInformation, '$class'})):toHashtable(AbeClientInformation),
            (fun(Target_N66333) -> (erlang:get({Target_N66333, '$class'})):putAll(Target_N66333, (fun(Target_N66358) -> (erlang:get({Target_N66358, '$class'})):toHashtable(Target_N66358) end)((erlang:get({HighScore, '$class'})):getGameInfo(HighScore)), Hashtable) end)('HashtableUtil':getInstance()),
            (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({'RemoteHighScoresData':getInstance(), 'CUSTOMER_USER_NAME'}), "None"),
            (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({'RemoteHighScoresData':getInstance(), 'DISPLAY_NAME'}), (erlang:get({HighScore, '$class'})):getName(HighScore)),
            (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({GameInfoData, 'SOFTWARE_INFORMATION'}), (fun(Target_N66551) -> (erlang:get({Target_N66551, '$class'})):toString(Target_N66551) end)((erlang:get({RemoteHighScores, '$class'})):getSoftwareInformation(RemoteHighScores))),
            (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({RemoteHighScores, 'ASCENDING'}), (fun(Target_N66614) -> (erlang:get({Target_N66614, '$class'})):toString(Target_N66614) end)((erlang:get({RemoteHighScores, '$class'})):getAscending(RemoteHighScores))),
            DisplayInfoSingleton = 'DisplayInfoSingleton':getInstance(),
            (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({DisplayInfoSingleton, 'ORIENTATION'}), (fun(Target_N66727) -> (erlang:get({Target_N66727, '$class'})):toStringb(Target_N66727, (erlang:get({DisplayInfoSingleton, '$class'})):isPortrait(DisplayInfoSingleton)) end)('BooleanFactory':getInstance())),
            (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({'RemoteHighScoresData':getInstance(), 'GAME_CONFIGURATION'}), (fun(Target_N66817) -> (erlang:get({Target_N66817, '$class'})):toString(Target_N66817) end)('GameConfigurationCentral':getInstance())),
            (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({'RemoteHighScoresData':getInstance(), 'SCORE'}), allbinary_java:to_string((erlang:get({HighScore, '$class'})):getScore(HighScore))),
            case erlang:get(allbinary_java:static_key('XmlRpcAbeClient', isOnline)) of
                true ->
                ResultHashtable = (fun(Target_N66975) -> (erlang:get({Target_N66975, '$class'})):get(Target_N66975, Hashtable, erlang:get({This, noCrypt})) end)('XmlRpcRemoteHighScoresClient':new(AbeClientInformation, "highscoresubmissionservicessl.php", "HighScoreSubmissionService.process")),
                (erlang:get({RemoteHighScores, '$class'})):update(RemoteHighScores, ResultHashtable);
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67148) -> (erlang:get({Target_N67148, '$class'})):put(Target_N67148, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end.

