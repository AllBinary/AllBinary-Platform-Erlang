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
% package org.allbinary.game.configuration
% import org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton
% import org.allbinary.game.configuration.persistance.KeyValuePersistance
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList

-module('GameConfigurationCentral').
-allbinary_package('org.allbinary.game.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, 'SCALE', undefined),
    allbinary_java:init_field(This, 'ORIENTATION', undefined),
    allbinary_java:init_field(This, 'SENSOR_UPDATE_RATE', undefined),
    allbinary_java:init_field(This, 'VIBRATION', undefined),
    allbinary_java:init_field(This, 'CHALLENGE_LEVEL', undefined),
    allbinary_java:init_field(This, 'COLLIDE_DAMAGE', undefined),
    allbinary_java:init_field(This, 'DURABILITY_CHALLENGE_LEVEL', undefined),
    allbinary_java:init_field(This, 'SPEED_CHALLENGE_LEVEL', undefined),
    allbinary_java:init_field(This, 'ATTACK_CHALLENGE_LEVEL', undefined),
    allbinary_java:init_field(This, 'CONTROL_LEVEL', undefined),
    allbinary_java:init_field(This, 'PLAYER_INPUT_WAIT', undefined),
    allbinary_java:init_field(This, 'SPEED', undefined),
    allbinary_java:init_field(This, 'SOUND_VOLUME', undefined),
    allbinary_java:init_field(This, 'MAX_GAME_OBJECTS', undefined),
    allbinary_java:init_field(This, 'MAX_LAYERS', undefined),
    erlang:put({This, gameControlFidelity}, 36),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('GameConfigurationCentral', 'SINGLETON')) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('GameConfigurationCentral', 'SINGLETON'), 'GameConfigurationCentral':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('GameConfigurationCentral', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
        erlang:put({This, 'SCALE'}, 'GameConfiguration':new("Scale", (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 3))),
        erlang:put({This, 'ORIENTATION'}, 'GameConfiguration':new("Orientation", (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 0), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 0), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 8))),
        erlang:put({This, 'SENSOR_UPDATE_RATE'}, 'GameConfiguration':new("Sensor Update Rate", (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 0), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 0), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 3))),
        erlang:put({This, 'VIBRATION'}, 'GameConfiguration':new("Vibration", (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 0), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 0), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 3))),
        erlang:put({This, 'CHALLENGE_LEVEL'}, 'GameConfiguration':new("Global Challenge Level", (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 3), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 1), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 10))),
        erlang:put({This, 'COLLIDE_DAMAGE'}, 'GameConfiguration':new("Collide Damage Challenge Level", (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 3), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 1), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 10))),
        erlang:put({This, 'DURABILITY_CHALLENGE_LEVEL'}, 'GameConfiguration':new("Enemy Durability Challenge Level", (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 3), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 1), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 10))),
        erlang:put({This, 'SPEED_CHALLENGE_LEVEL'}, 'GameConfiguration':new("Enemy Speed Challenge Level", (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 3), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 1), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 10))),
        erlang:put({This, 'ATTACK_CHALLENGE_LEVEL'}, 'GameConfiguration':new("Enemy Attack Challenge Level", (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 3), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 1), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 10))),
        erlang:put({This, 'CONTROL_LEVEL'}, 'GameConfiguration':new("Control Fidelity", (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 5), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 1), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 10))),
        erlang:put({This, 'PLAYER_INPUT_WAIT'}, 'GameConfiguration':new("Input Wait", (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 5), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 1), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 10))),
        erlang:put({This, 'SPEED'}, 'GameConfiguration':new("Game Speed (Device Specific)", (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 5), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 1), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 10))),
        erlang:put({This, 'SOUND_VOLUME'}, 'GameConfiguration':new("Sound Volume", (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 6), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 0), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 10))),
        erlang:put({This, 'MAX_GAME_OBJECTS'}, 'GameConfiguration':new("Max Game Objects", (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 20), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 1), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 50))),
        erlang:put({This, 'MAX_LAYERS'}, 'GameConfiguration':new("Max Layers", (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 20), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 1), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 50))).

load(This, AbeClientInformation) ->
        CommonStrings = 'CommonStrings':getInstance(),
        try
            SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
            KeyValuePersistance = 'GameConfigurationPersistanceSingleton':getInstance(),
            (erlang:get({KeyValuePersistance, '$class'})):clear(KeyValuePersistance),
            (erlang:get({KeyValuePersistance, '$class'})):loadAll(KeyValuePersistance, AbeClientInformation),
            List = (erlang:get({KeyValuePersistance, '$class'})):getIds(KeyValuePersistance),
            case ((erlang:get({List, '$class'})):size(List) > 0) of
                true ->
                Hashtable = (erlang:get({KeyValuePersistance, '$class'})):get(KeyValuePersistance, 0),
                AnyType = (fun(Target_N68889) -> (erlang:get({Target_N68889, '$class'})):getName(Target_N68889) end)(erlang:get({This, 'SCALE'})),
                Value = (erlang:get({Hashtable, '$class'})):get(Hashtable, AnyType),
                (fun(Target_N69009) -> (erlang:get({Target_N69009, '$class'})):setValue(Target_N69009, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, (fun(Target_N69046) -> (erlang:get({Target_N69046, '$class'})):intValue(Target_N69046) end)(allbinary_java:to_string(Value)))) end)(erlang:get({This, 'SCALE'}));
                false ->
                (fun(Target_N68739) -> (erlang:get({Target_N68739, '$class'})):putF(Target_N68739, "No Game Configuration To Load", This, erlang:get({CommonStrings, 'LOAD'})) end)(erlang:get({This, logUtil}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69104) -> (erlang:get({Target_N69104, '$class'})):put(Target_N69104, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'LOAD'}), E) end)(erlang:get({This, logUtil}))
        end.

setGameControlFidelity(This, GameControlFidelity) when is_integer(GameControlFidelity) ->
        erlang:put({This, gameControlFidelity}, GameControlFidelity).

getGameControlFidelity(This) ->
        erlang:get({This, gameControlFidelity}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        CommonStrings = 'CommonSeps':getInstance(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'COMMA_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69524) -> (erlang:get({Target_N69524, '$class'})):getName(Target_N69524) end)(erlang:get({This, 'SCALE'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'EQUALS'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N69605) -> (erlang:get({Target_N69605, '$class'})):intValue(Target_N69605) end)((fun(Target_N69612) -> (erlang:get({Target_N69612, '$class'})):getValue(Target_N69612) end)(erlang:get({This, 'SCALE'}))))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'COMMA_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69694) -> (erlang:get({Target_N69694, '$class'})):getName(Target_N69694) end)(erlang:get({This, 'ORIENTATION'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'EQUALS'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N69775) -> (erlang:get({Target_N69775, '$class'})):intValue(Target_N69775) end)((fun(Target_N69782) -> (erlang:get({Target_N69782, '$class'})):getValue(Target_N69782) end)(erlang:get({This, 'ORIENTATION'}))))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'COMMA_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69864) -> (erlang:get({Target_N69864, '$class'})):getName(Target_N69864) end)(erlang:get({This, 'SENSOR_UPDATE_RATE'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'EQUALS'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N69945) -> (erlang:get({Target_N69945, '$class'})):intValue(Target_N69945) end)((fun(Target_N69952) -> (erlang:get({Target_N69952, '$class'})):getValue(Target_N69952) end)(erlang:get({This, 'SENSOR_UPDATE_RATE'}))))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'COMMA_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70034) -> (erlang:get({Target_N70034, '$class'})):getName(Target_N70034) end)(erlang:get({This, 'VIBRATION'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'EQUALS'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N70115) -> (erlang:get({Target_N70115, '$class'})):intValue(Target_N70115) end)((fun(Target_N70122) -> (erlang:get({Target_N70122, '$class'})):getValue(Target_N70122) end)(erlang:get({This, 'VIBRATION'}))))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'COMMA_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70204) -> (erlang:get({Target_N70204, '$class'})):getName(Target_N70204) end)(erlang:get({This, 'CHALLENGE_LEVEL'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'EQUALS'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N70285) -> (erlang:get({Target_N70285, '$class'})):intValue(Target_N70285) end)((fun(Target_N70292) -> (erlang:get({Target_N70292, '$class'})):getValue(Target_N70292) end)(erlang:get({This, 'CHALLENGE_LEVEL'}))))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'COMMA_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70374) -> (erlang:get({Target_N70374, '$class'})):getName(Target_N70374) end)(erlang:get({This, 'COLLIDE_DAMAGE'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'EQUALS'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N70455) -> (erlang:get({Target_N70455, '$class'})):intValue(Target_N70455) end)((fun(Target_N70462) -> (erlang:get({Target_N70462, '$class'})):getValue(Target_N70462) end)(erlang:get({This, 'COLLIDE_DAMAGE'}))))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'COMMA_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70544) -> (erlang:get({Target_N70544, '$class'})):getName(Target_N70544) end)(erlang:get({This, 'DURABILITY_CHALLENGE_LEVEL'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'EQUALS'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N70625) -> (erlang:get({Target_N70625, '$class'})):intValue(Target_N70625) end)((fun(Target_N70632) -> (erlang:get({Target_N70632, '$class'})):getValue(Target_N70632) end)(erlang:get({This, 'DURABILITY_CHALLENGE_LEVEL'}))))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'COMMA_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70714) -> (erlang:get({Target_N70714, '$class'})):getName(Target_N70714) end)(erlang:get({This, 'SPEED_CHALLENGE_LEVEL'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'EQUALS'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N70795) -> (erlang:get({Target_N70795, '$class'})):intValue(Target_N70795) end)((fun(Target_N70802) -> (erlang:get({Target_N70802, '$class'})):getValue(Target_N70802) end)(erlang:get({This, 'SPEED_CHALLENGE_LEVEL'}))))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'COMMA_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70884) -> (erlang:get({Target_N70884, '$class'})):getName(Target_N70884) end)(erlang:get({This, 'ATTACK_CHALLENGE_LEVEL'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'EQUALS'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N70965) -> (erlang:get({Target_N70965, '$class'})):intValue(Target_N70965) end)((fun(Target_N70972) -> (erlang:get({Target_N70972, '$class'})):getValue(Target_N70972) end)(erlang:get({This, 'ATTACK_CHALLENGE_LEVEL'}))))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'COMMA_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71054) -> (erlang:get({Target_N71054, '$class'})):getName(Target_N71054) end)(erlang:get({This, 'CONTROL_LEVEL'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'EQUALS'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N71135) -> (erlang:get({Target_N71135, '$class'})):intValue(Target_N71135) end)((fun(Target_N71142) -> (erlang:get({Target_N71142, '$class'})):getValue(Target_N71142) end)(erlang:get({This, 'CONTROL_LEVEL'}))))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'COMMA_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71224) -> (erlang:get({Target_N71224, '$class'})):getName(Target_N71224) end)(erlang:get({This, 'SPEED'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'EQUALS'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N71305) -> (erlang:get({Target_N71305, '$class'})):intValue(Target_N71305) end)((fun(Target_N71312) -> (erlang:get({Target_N71312, '$class'})):getValue(Target_N71312) end)(erlang:get({This, 'SPEED'}))))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'COMMA_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71394) -> (erlang:get({Target_N71394, '$class'})):getName(Target_N71394) end)(erlang:get({This, 'MAX_GAME_OBJECTS'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'EQUALS'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N71475) -> (erlang:get({Target_N71475, '$class'})):intValue(Target_N71475) end)((fun(Target_N71482) -> (erlang:get({Target_N71482, '$class'})):getValue(Target_N71482) end)(erlang:get({This, 'MAX_GAME_OBJECTS'}))))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'COMMA_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71564) -> (erlang:get({Target_N71564, '$class'})):getName(Target_N71564) end)(erlang:get({This, 'MAX_LAYERS'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonStrings, 'EQUALS'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N71645) -> (erlang:get({Target_N71645, '$class'})):intValue(Target_N71645) end)((fun(Target_N71652) -> (erlang:get({Target_N71652, '$class'})):getValue(Target_N71652) end)(erlang:get({This, 'MAX_LAYERS'}))))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

