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
% package org.allbinary.game.score.displayable
% import javax.microedition.lcdui.Command
% import javax.microedition.lcdui.CommandListener
% import org.allbinary.game.GameInfo
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScoreNamePersistanceSingleton
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.score.HighScoresFactoryInterface
% import org.allbinary.game.score.HighScoresHelperBaseInterface
% import org.allbinary.game.score.HighScoresResultsListener
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonStrings

-module('HighScoreUtil').
-allbinary_package('org.allbinary.game.score.displayable').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements HighScoresResultsListener
-allbinary_implements(['HighScoresResultsListener']).

static_init() ->
    erlang:put({?MODULE, 'SUBMIT_TEXTBOX_COMMAND'}, 'Command':new("Submit", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, highScoresFactoryInterface, undefined),
    allbinary_java:init_field(This, highScoresArray, undefined),
    allbinary_java:init_field(This, highScore, undefined),
    allbinary_java:init_field(This, abeClientInformation, undefined),
    allbinary_java:init_field(This, gameInfo, undefined),
    allbinary_java:init_field(This, highScoresHelper, undefined),
    erlang:put({This, firstTime}, true),
    ok.


new(HighScoresFactoryInterface, HighScoresHelper, AbeClientInformation, GameInfo, CmdListener, Name, HighScore) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HighScoresFactoryInterface, HighScoresHelper, AbeClientInformation, GameInfo, CmdListener, Name, HighScore),
    This.

'$init'(This, HighScoresFactoryInterface, HighScoresHelper, AbeClientInformation, GameInfo, CmdListener, Name, HighScore) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        erlang:put({This, highScoresFactoryInterface}, HighScoresFactoryInterface),
        erlang:put({This, highScoresHelper}, HighScoresHelper),
        erlang:put({This, highScoresArray}, (fun(Target_N66562) -> (erlang:get({Target_N66562, '$class'})):getHighScoresArray(Target_N66562) end)(erlang:get({This, highScoresHelper}))),
        erlang:put({This, highScore}, HighScore),
        erlang:put({This, abeClientInformation}, AbeClientInformation),
        erlang:put({This, gameInfo}, GameInfo).

setHighScoresArray(This, HighScoresArray) when (is_tuple(HighScoresArray) orelse HighScoresArray =:= undefined) ->
        erlang:put({This, highScoresArray}, HighScoresArray),
        erlang:put({This, firstTime}, false),
        (erlang:get({This, '$class'})):saveHighScore(This).

update(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N67009) -> (erlang:get({Target_N67009, '$class'})):save(Target_N67009, erlang:get({This, abeClientInformation}), erlang:get({This, gameInfo}), Name) end)('HighScoreNamePersistanceSingleton':getInstance()),
        (fun(Target_N67070) -> (erlang:get({Target_N67070, '$class'})):setName(Target_N67070, Name) end)(erlang:get({This, highScore})).

saveHighScore(This) ->
        try
        (fun(Target_N67156) -> (erlang:get({Target_N67156, '$class'})):putF(Target_N67156, (fun(Target_N67176) -> (erlang:get({Target_N67176, '$class'})):toString(Target_N67176) end)((fun(Target_N67183) -> (erlang:get({Target_N67183, '$class'})):append(Target_N67183, (fun(Target_N67234) -> (erlang:get({Target_N67234, '$class'})):toString(Target_N67234, erlang:get({This, highScore})) end)('StringUtil':getInstance())) end)((fun(Target_N67190) -> (erlang:get({Target_N67190, '$class'})):append(Target_N67190, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)('StringMaker':new()))), This, "saveHighScore") end)(erlang:get({This, logUtil})),
        Size = array:size(erlang:get({This, highScoresArray})),
        case (erlang:get({This, firstTime}) andalso (Size =:= 0)) of
            true ->
            (fun(Target_N67378) -> (erlang:get({Target_N67378, '$class'})):putF(Target_N67378, "Games canvas did not give us any HighScores", This, "saveHighScore") end)(erlang:get({This, logUtil})),
            (fun(Target_N67415) -> (erlang:get({Target_N67415, '$class'})):fetchHighScores(Target_N67415, erlang:get({This, gameInfo}), This) end)(erlang:get({This, highScoresFactoryInterface})),
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N67145', highScores}, undefined),
        erlang:put({local, ?MODULE, 'N67145', highScoresAsString}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67145', highScores}, array:get(Index, erlang:get({This, highScoresArray}))),
            (fun(Target_N67563) -> (erlang:get({Target_N67563, '$class'})):addHighScore(Target_N67563, erlang:get({This, highScore})) end)(erlang:get({local, ?MODULE, 'N67145', highScores})),
            erlang:put({local, ?MODULE, 'N67145', highScoresAsString}, (fun(Target_N67609) -> (erlang:get({Target_N67609, '$class'})):toString(Target_N67609) end)(erlang:get({local, ?MODULE, 'N67145', highScores}))),
            (fun(Target_N67630) -> (erlang:get({Target_N67630, '$class'})):putF(Target_N67630, (fun(Target_N67650) -> (erlang:get({Target_N67650, '$class'})):toString(Target_N67650) end)((fun(Target_N67657) -> (erlang:get({Target_N67657, '$class'})):append(Target_N67657, erlang:get({local, ?MODULE, 'N67145', highScoresAsString})) end)((fun(Target_N67664) -> (erlang:get({Target_N67664, '$class'})):append(Target_N67664, "Added/Adding Score: ") end)('StringMaker':new()))), This, "saveHighScore") end)(erlang:get({This, logUtil}))
        end, lists:seq(0, Size - 1)),
        (fun(Target_N67783) -> (erlang:get({Target_N67783, '$class'})):setHighScoresArray(Target_N67783, erlang:get({This, highScoresArray})) end)(erlang:get({This, highScoresHelper}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

submit(This, MyCanvas) ->
        CommandListener = (erlang:get({MyCanvas, '$class'})):getCustomCommandListener(MyCanvas),
        (erlang:get({CommandListener, '$class'})):commandAction(CommandListener, erlang:get(allbinary_java:static_key('HighScoreUtil', 'SUBMIT_TEXTBOX_COMMAND')), MyCanvas).

