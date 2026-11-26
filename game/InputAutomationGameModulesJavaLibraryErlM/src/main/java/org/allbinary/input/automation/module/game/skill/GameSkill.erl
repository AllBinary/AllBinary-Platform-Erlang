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
% package org.allbinary.input.automation.module.game.skill
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps

-module('GameSkill').
-allbinary_package('org.allbinary.input.automation.module.game.skill').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, hashMap}, (fun(Target_N65767) -> (erlang:get({Target_N65767, '$class'})):createHashMap(Target_N65767) end)('StdUtil':getInstance())),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, gameSkillType, undefined),
    allbinary_java:init_field(This, extra, undefined),
    allbinary_java:init_field(This, time, 0),
    allbinary_java:init_field(This, vector, undefined),
    erlang:put({This, 'GAME_SKILL_LABEL'}, "GameSkill: "),
    erlang:put({This, 'EXTRA_LABEL'}, "Extra: "),
    erlang:put({This, 'TIME_LABEL'}, "Time: "),
    ok.


new(GameSkillType, Extra, Time) when (is_list(Extra) orelse Extra =:= undefined), is_integer(Time) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameSkillType, Extra, Time),
    This.

'$init'(This, GameSkillType, Extra, Time) when (is_list(Extra) orelse Extra =:= undefined), is_integer(Time) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setGameSkillType(This, GameSkillType),
        (erlang:get({This, '$class'})):setExtra(This, Extra),
        (erlang:get({This, '$class'})):setTime(This, Time),
        erlang:put({This, vector}, 'BasicArrayListD':new()),
        (fun(Target_N66157) -> (erlang:get({Target_N66157, '$class'})):put(Target_N66157, (fun(Target_N66182) -> (erlang:get({Target_N66182, '$class'})):toString(Target_N66182) end)((fun(Target_N66189) -> (erlang:get({Target_N66189, '$class'})):append(Target_N66189, Extra) end)((fun(Target_N66196) -> (erlang:get({Target_N66196, '$class'})):append(Target_N66196, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N66203) -> (erlang:get({Target_N66203, '$class'})):append(Target_N66203, (fun(Target_N66224) -> (erlang:get({Target_N66224, '$class'})):getName(Target_N66224) end)((erlang:get({This, '$class'})):getGameSkillType(This))) end)('StringMaker':new())))), This) end)(erlang:get(allbinary_java:static_key('GameSkill', hashMap))).

getGameSkillType(This) ->
        erlang:get({This, gameSkillType}).

setGameSkillType(This, GameSkillType) ->
        erlang:put({This, gameSkillType}, GameSkillType).

getExtra(This) ->
        erlang:get({This, extra}).

setExtra(This, Extra) when (is_list(Extra) orelse Extra =:= undefined) ->
        erlang:put({This, extra}, Extra).

getTime(This) ->
        erlang:get({This, time}).

setTime(This, Time) when is_integer(Time) ->
        erlang:put({This, time}, Time).

addProperty(This, GameSkillPropertyInterface) ->
        (fun(Target_N66713) -> (erlang:get({Target_N66713, '$class'})):add(Target_N66713, GameSkillPropertyInterface) end)(erlang:get({This, vector})).

getProperties(This) ->
        erlang:get({This, vector}).

getInstance(GameSkillType, Extra) when (is_list(Extra) orelse Extra =:= undefined) ->
        (fun(Target_N66840) -> (erlang:get({Target_N66840, '$class'})):get(Target_N66840, (fun(Target_N66865) -> (erlang:get({Target_N66865, '$class'})):toString(Target_N66865) end)((fun(Target_N66872) -> (erlang:get({Target_N66872, '$class'})):append(Target_N66872, Extra) end)((fun(Target_N66879) -> (erlang:get({Target_N66879, '$class'})):append(Target_N66879, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N66886) -> (erlang:get({Target_N66886, '$class'})):append(Target_N66886, (erlang:get({GameSkillType, '$class'})):getName(GameSkillType)) end)('StringMaker':new()))))) end)(erlang:get(allbinary_java:static_key('GameSkill', hashMap))).

toString(This) ->
        CommonSeps = 'CommonSeps':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'GAME_SKILL_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67199) -> (erlang:get({Target_N67199, '$class'})):toString(Target_N67199) end)((erlang:get({This, '$class'})):getGameSkillType(This))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'EXTRA_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getExtra(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'TIME_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, (erlang:get({This, '$class'})):getTime(This)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

