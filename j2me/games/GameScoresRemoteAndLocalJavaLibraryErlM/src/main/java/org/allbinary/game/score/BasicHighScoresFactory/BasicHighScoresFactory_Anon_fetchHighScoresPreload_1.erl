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
% package org.allbinary.game.score.BasicHighScoresFactory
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
% import org.allbinary.game.score.BasicHighScoresFactory

-module('BasicHighScoresFactory_Anon_fetchHighScoresPreload_1').
-allbinary_package('org.allbinary.game.score.BasicHighScoresFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ARunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ARunnable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, gameInfo, undefined),
    allbinary_java:init_field(This, preload, false),
    allbinary_java:init_field(This, highScoresResultsListener, undefined),
    allbinary_java:init_field(This, jouter, undefined),
    ok.


new(GameInfo, Preload, HighScoresResultsListener, Jouter) when is_boolean(Preload) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameInfo, Preload, HighScoresResultsListener, Jouter),
    This.

'$init'(This, GameInfo, Preload, HighScoresResultsListener, Jouter) when is_boolean(Preload) ->
        'ARunnable':'$init'(This),
        init_fields(This),
        erlang:put({This, gameInfo}, GameInfo),
        erlang:put({This, preload}, Preload),
        erlang:put({This, highScoresResultsListener}, HighScoresResultsListener),
        erlang:put({This, jouter}, Jouter).

run(This) ->
        LogUtil = 'LogUtil':getInstance(),
        try
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'START'}), This, erlang:get({erlang:get({This, jouter}), 'FETCH'})),
            erlang:put({erlang:get({This, jouter}), highScoresArray}, array:set(0, 'RecordStoreHighScores':getInstance(erlang:get({erlang:get({This, jouter}), abeClientInformation}), erlang:get({This, gameInfo}), erlang:get({erlang:get({This, jouter}), 'TOP'}), erlang:get({erlang:get({This, jouter}), 'PERSONAL_HIGH_SCORES'}), erlang:get({erlang:get({This, jouter}), 'SCORES'}), 'ScoreComparator':new(true)), erlang:get({erlang:get({This, jouter}), highScoresArray}))),
            GameType = (fun(Target_N66466) -> (erlang:get({Target_N66466, '$class'})):getGameType(Target_N66466) end)(erlang:get({This, gameInfo})),
            GameTypeFactory = 'GameTypeFactory':getInstance(),
            erlang:put({local, ?MODULE, 'N66205', gameInfo2}, erlang:get({This, gameInfo})),
            case ((GameType =:= erlang:get({GameTypeFactory, 'SINGLE_PLAYER'})) orelse (GameType =:= erlang:get({GameTypeFactory, 'BOT'}))) of
                true ->
                erlang:put({local, ?MODULE, 'N66205', gameInfo2}, erlang:get({'BasicHighScoresGameInfoFactory':getInstance(), 'SINGLE_PLAYER_SERVER'}));
                false ->
                case (GameType =:= erlang:get({GameTypeFactory, 'MULTI_PLAYER'})) of
                true ->
                erlang:put({local, ?MODULE, 'N66205', gameInfo2}, erlang:get({'BasicHighScoresGameInfoFactory':getInstance(), 'MULTI_PLAYER_SERVER'}));
                false -> ok
            end
            end,
            erlang:put({erlang:get({This, jouter}), highScoresArray}, array:set(1, 'RemoteHighScores':getInstancePreload(erlang:get({erlang:get({This, jouter}), abeClientInformation}), erlang:get({erlang:get({This, jouter}), softwareInformation}), erlang:get({local, ?MODULE, 'N66205', gameInfo2}), erlang:get({erlang:get({This, jouter}), 'WORLD_TOP_SCORES'}), erlang:get({erlang:get({This, jouter}), 'SCORES'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}), erlang:get({This, preload})), erlang:get({erlang:get({This, jouter}), highScoresArray}))),
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'END'}), This, erlang:get({erlang:get({This, jouter}), 'FETCH'})),
            erlang:put({'LastFetchHighScoresFactory':getInstance(), highScoresArray}, erlang:get({erlang:get({This, jouter}), highScoresArray})),
            (fun(Target_N67020) -> (erlang:get({Target_N67020, '$class'})):setHighScoresArray(Target_N67020, erlang:get({erlang:get({This, jouter}), highScoresArray})) end)(erlang:get({This, highScoresResultsListener}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, jouter}), 'FETCH'}), E)
        end.

