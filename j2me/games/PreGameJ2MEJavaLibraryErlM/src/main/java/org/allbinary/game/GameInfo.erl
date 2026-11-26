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
% package org.allbinary.game
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.StdUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.util.ABHashtable

-module('GameInfo').
-allbinary_package('org.allbinary.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NONE'}, 'GameInfo':new(erlang:get({'GameTypeFactory':getInstance(), 'NONE'}), erlang:get(allbinary_java:static_key('GameMode', 'NONE')), erlang:get({'PlayerTypesFactory':getInstance(), 'PLAYER_TYPE_ONE'}), (-1), (-1))),
    erlang:put({?MODULE, 'LEVEL_NAME'}, "LEVEL"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, gameInfoData}, 'GameInfoData':getInstance()),
    allbinary_java:init_field(This, gameType, undefined),
    allbinary_java:init_field(This, gameMode, undefined),
    allbinary_java:init_field(This, playerType, undefined),
    allbinary_java:init_field(This, highestLevel, 0),
    allbinary_java:init_field(This, currentLevel, 0),
    erlang:put({This, 'NEW_LEVEL'}, "New Level: "),
    erlang:put({This, 'SET_CURRENT_LEVEL'}, "setCurrentLevel"),
    erlang:put({This, 'NEXT_GAME_LEVEL'}, "nextGameLevel"),
    ok.


new(GameType, GameMode, PlayerType, HighestLevel, CurrentLevel) when is_integer(HighestLevel), is_integer(CurrentLevel) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameType, GameMode, PlayerType, HighestLevel, CurrentLevel),
    This.

'$init'(This, GameType, GameMode, PlayerType, HighestLevel, CurrentLevel) when is_integer(HighestLevel), is_integer(CurrentLevel) ->
    init_fields(This),
        erlang:put({This, gameType}, GameType),
        erlang:put({This, gameMode}, GameMode),
        (erlang:get({This, '$class'})):setHighestLevel(This, HighestLevel),
        erlang:put({This, currentLevel}, CurrentLevel),
        erlang:put({This, playerType}, PlayerType).

getGameType(This) ->
        erlang:get({This, gameType}).

getGameMode(This) ->
        erlang:get({This, gameMode}).

getPlayerType(This) ->
        erlang:get({This, playerType}).

getHighestLevel(This) ->
        erlang:get({This, highestLevel}).

setHighestLevel(This, HighestLevel) when is_integer(HighestLevel) ->
        erlang:put({This, highestLevel}, HighestLevel).

getCurrentLevel(This) ->
        erlang:get({This, currentLevel}).

setCurrentLevel(This, CurrentLevel) when is_integer(CurrentLevel) ->
        erlang:put({This, currentLevel}, CurrentLevel),
        (fun(Target_N66873) -> (erlang:get({Target_N66873, '$class'})):putF(Target_N66873, (fun(Target_N66893) -> (erlang:get({Target_N66893, '$class'})):toString(Target_N66893) end)((fun(Target_N66900) -> (erlang:get({Target_N66900, '$class'})):appendint(Target_N66900, (erlang:get({This, '$class'})):getCurrentLevel(This)) end)((fun(Target_N66907) -> (erlang:get({Target_N66907, '$class'})):append(Target_N66907, erlang:get({This, 'NEW_LEVEL'})) end)('StringMaker':new()))), This, erlang:get({This, 'SET_CURRENT_LEVEL'})) end)(erlang:get({This, logUtil})).

nextGameLevel(This) ->
        case ((erlang:get({This, '$class'})):getCurrentLevel(This) < (erlang:get({This, '$class'})):getHighestLevel(This)) of
            true ->
            erlang:put({This, currentLevel}, erlang:get({This, currentLevel}) + 1);
            false -> ok
        end,
        (fun(Target_N67121) -> (erlang:get({Target_N67121, '$class'})):putF(Target_N67121, (fun(Target_N67141) -> (erlang:get({Target_N67141, '$class'})):toString(Target_N67141) end)((fun(Target_N67148) -> (erlang:get({Target_N67148, '$class'})):appendint(Target_N67148, (erlang:get({This, '$class'})):getCurrentLevel(This)) end)((fun(Target_N67155) -> (erlang:get({Target_N67155, '$class'})):append(Target_N67155, erlang:get({This, 'NEW_LEVEL'})) end)((fun(Target_N67162) -> (erlang:get({Target_N67162, '$class'})):append(Target_N67162, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N67169) -> (erlang:get({Target_N67169, '$class'})):append(Target_N67169, erlang:get({'CommonLabels':getInstance(), 'NEXT'})) end)('StringMaker':new()))))), This, erlang:get({This, 'NEXT_GAME_LEVEL'})) end)(erlang:get({This, logUtil})).

previousGameLevel(This) ->
        case ((erlang:get({This, '$class'})):getCurrentLevel(This) > 1) of
            true ->
            erlang:put({This, currentLevel}, erlang:get({This, currentLevel}) - 1);
            false -> ok
        end.

isLastLevel(This) ->
        try
        case ((erlang:get({This, '$class'})):getCurrentLevel(This) >= (erlang:get({This, '$class'})):getHighestLevel(This)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toHashtable(This) ->
        Hashtable = (fun(Target_N67491) -> (erlang:get({Target_N67491, '$class'})):createHashtable(Target_N67491) end)('StdUtil':getInstance()),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({erlang:get({This, gameInfoData}), 'GAME_TYPE'}), (fun(Target_N67589) -> (erlang:get({Target_N67589, '$class'})):toString(Target_N67589) end)((erlang:get({This, '$class'})):getGameType(This))),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({erlang:get({This, gameInfoData}), 'GAME_MODE'}), (fun(Target_N67650) -> (erlang:get({Target_N67650, '$class'})):toString(Target_N67650) end)(erlang:get({This, gameMode}))),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({erlang:get({This, gameInfoData}), 'PLAYER_TYPE'}), (fun(Target_N67711) -> (erlang:get({Target_N67711, '$class'})):toString(Target_N67711) end)(erlang:get({This, playerType}))),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({erlang:get({This, gameInfoData}), 'HIGHEST_LEVEL'}), allbinary_java:to_string((erlang:get({This, '$class'})):getHighestLevel(This))),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({erlang:get({This, gameInfoData}), 'CURRENT_LEVEL'}), allbinary_java:to_string(erlang:get({This, currentLevel}))),
        Hashtable.

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        CommonSeps = 'CommonSeps':getInstance(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, gameInfoData}), 'GAME_TYPE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'EQUALS'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68135) -> (erlang:get({Target_N68135, '$class'})):toString(Target_N68135) end)((erlang:get({This, '$class'})):getGameType(This))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'COMMA_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, gameInfoData}), 'GAME_MODE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'EQUALS'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68297) -> (erlang:get({Target_N68297, '$class'})):toString(Target_N68297) end)(erlang:get({This, gameMode}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'COMMA_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, gameInfoData}), 'PLAYER_TYPE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'EQUALS'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68459) -> (erlang:get({Target_N68459, '$class'})):toString(Target_N68459, erlang:get({This, playerType})) end)('StringUtil':getInstance())),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'COMMA_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, gameInfoData}), 'HIGHEST_LEVEL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'EQUALS'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getHighestLevel(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'COMMA_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, gameInfoData}), 'CURRENT_LEVEL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'EQUALS'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, currentLevel})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

