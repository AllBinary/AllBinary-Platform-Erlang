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
% import org.allbinary.game.GameInfo
% import org.allbinary.game.GameInfoData
% import org.allbinary.game.configuration.GameConfigurationCentral
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.logic.system.security.crypt.jcehelper.NoCrypt
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.HashtableUtil

-module('RemoteHighScoresProcessor').
-allbinary_package('org.allbinary.game.score.remote').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements RemoteHighScoresProcessorInterface
-allbinary_implements(['RemoteHighScoresProcessorInterface']).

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

% throws Exception
process(This, RemoteHighScores, AbeClientInformation, GameInfo) ->
        (fun(Target_N66149) -> (erlang:get({Target_N66149, '$class'})):putF(Target_N66149, "Begin Remote HighScores Retrieval", This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
        GameInfoData = 'GameInfoData':getInstance(),
        Hashtable = (erlang:get({AbeClientInformation, '$class'})):toHashtable(AbeClientInformation),
        (fun(Target_N66324) -> (erlang:get({Target_N66324, '$class'})):putAll(Target_N66324, (erlang:get({GameInfo, '$class'})):toHashtable(GameInfo), Hashtable) end)('HashtableUtil':getInstance()),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({GameInfoData, 'SOFTWARE_INFORMATION'}), (fun(Target_N66412) -> (erlang:get({Target_N66412, '$class'})):toString(Target_N66412) end)((erlang:get({RemoteHighScores, '$class'})):getSoftwareInformation(RemoteHighScores))),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({RemoteHighScores, 'ASCENDING'}), (fun(Target_N66479) -> (erlang:get({Target_N66479, '$class'})):toString(Target_N66479) end)((erlang:get({RemoteHighScores, '$class'})):getAscending(RemoteHighScores))),
        DisplayInfoSingleton = 'DisplayInfoSingleton':getInstance(),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({DisplayInfoSingleton, 'ORIENTATION'}), (fun(Target_N66592) -> (erlang:get({Target_N66592, '$class'})):toStringb(Target_N66592, (erlang:get({DisplayInfoSingleton, '$class'})):isPortrait(DisplayInfoSingleton)) end)('BooleanFactory':getInstance())),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({'RemoteHighScoresData':getInstance(), 'GAME_CONFIGURATION'}), (fun(Target_N66682) -> (erlang:get({Target_N66682, '$class'})):toString(Target_N66682) end)('GameConfigurationCentral':getInstance())),
        case erlang:get(allbinary_java:static_key('XmlRpcAbeClient', isOnline)) of
            true ->
            ResultHashtable = (fun(Target_N66747) -> (erlang:get({Target_N66747, '$class'})):get(Target_N66747, Hashtable, erlang:get({This, noCrypt})) end)('XmlRpcRemoteHighScoresClient':new(AbeClientInformation, "highscoresservicessl.php", "HighScoresService.process")),
            (erlang:get({RemoteHighScores, '$class'})):update(RemoteHighScores, ResultHashtable);
            false -> ok
        end.

