% 
% AllBinary Open License Version 1 
% Copyright (c) 2003 AllBinary 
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
% package org.allbinary.game.layer
% import org.allbinary.game.identification.GroupCommonFactory
% import org.allbinary.util.BasicArrayList
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.direction.DirectionFactory
% import org.allbinary.game.GameInfo
% import org.allbinary.game.combat.weapon.WeaponProperties
% import org.allbinary.game.identification.BasicGroupFactory
% import org.allbinary.game.part.PartInterface
% import org.allbinary.game.part.weapon.BasicWeaponPart
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap
% import org.allbinary.util.ABHashtable

-module('RTSLayerUtil').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'RTSLayerUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, groupCommonFactory}, 'GroupCommonFactory':getInstance()),
    erlang:put({This, 'MAX_RELOAD_TIME'}, (trunc('Integer':'MAX_VALUE'()) div 100000)),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('RTSLayerUtil', instance)).

createWeaponProperties(This, WeaponProperties, CurrentLevel, LastLevel) when is_integer(CurrentLevel), is_integer(LastLevel) ->
        erlang:put({local, ?MODULE, 'N66222', reloadTime}, (erlang:get({WeaponProperties, '$class'})):getReloadTime(WeaponProperties)),
        case (LastLevel > CurrentLevel) of
            true ->
            erlang:put({local, ?MODULE, 'N66222', reloadTime}, (erlang:get({local, ?MODULE, 'N66222', reloadTime}) + 50));
            false ->
            case (LastLevel < CurrentLevel) of
            true ->
            erlang:put({local, ?MODULE, 'N66222', reloadTime}, (erlang:get({local, ?MODULE, 'N66222', reloadTime}) - 50));
            false -> ok
        end
        end,
        NewWeaponProperties = 'WeaponProperties':new(erlang:get({local, ?MODULE, 'N66222', reloadTime}), (erlang:get({WeaponProperties, '$class'})):getTargetingTime(WeaponProperties), (fun(Target_N66456) -> (erlang:get({Target_N66456, '$class'})):getUnscaled(Target_N66456) end)((erlang:get({WeaponProperties, '$class'})):getSpeed(WeaponProperties)), (allbinary_java:divide((erlang:get({WeaponProperties, '$class'})):getDamage(WeaponProperties), LastLevel) * CurrentLevel), (erlang:get({WeaponProperties, '$class'})):getDissipation(WeaponProperties)),
        NewWeaponProperties.

downgrade(This, RtsLayer) ->
        (erlang:get({RtsLayer, '$class'})):setLevel(RtsLayer, ((erlang:get({RtsLayer, '$class'})):getLevel(RtsLayer) - 1)),
        PartInterfaceArray = (erlang:get({RtsLayer, '$class'})):getPartInterfaceArray(RtsLayer),
        Size = array:size(PartInterfaceArray),
        erlang:put({local, ?MODULE, 'N66665', partInterface}, undefined),
        erlang:put({local, ?MODULE, 'N66665', index}, Size),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66665', index}, erlang:get({local, ?MODULE, 'N66665', index}) - 1), erlang:get({local, ?MODULE, 'N66665', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N66665', partInterface}, array:get(erlang:get({local, ?MODULE, 'N66665', index}), PartInterfaceArray)),
            (fun(Target_N66909) -> (erlang:get({Target_N66909, '$class'})):setWeaponProperties(Target_N66909, (erlang:get({This, '$class'})):createWeaponProperties(This, (fun(Target_N66938) -> (erlang:get({Target_N66938, '$class'})):getWeaponProperties(Target_N66938) end)(erlang:get({local, ?MODULE, 'N66665', partInterface})), (erlang:get({RtsLayer, '$class'})):getLevel(RtsLayer), ((erlang:get({RtsLayer, '$class'})):getLevel(RtsLayer) + 1))) end)(erlang:get({local, ?MODULE, 'N66665', partInterface})),
            Loop();
        false -> ok end end)(),
        (erlang:get({RtsLayer, '$class'})):select(RtsLayer).

upgrade(This, RtsLayer) ->
        (erlang:get({RtsLayer, '$class'})):setLevel(RtsLayer, ((erlang:get({RtsLayer, '$class'})):getLevel(RtsLayer) + 1)),
        PartInterfaceArray = (erlang:get({RtsLayer, '$class'})):getPartInterfaceArray(RtsLayer),
        Size = array:size(PartInterfaceArray),
        erlang:put({local, ?MODULE, 'N67119', partInterface}, undefined),
        erlang:put({local, ?MODULE, 'N67119', index}, Size),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67119', index}, erlang:get({local, ?MODULE, 'N67119', index}) - 1), erlang:get({local, ?MODULE, 'N67119', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N67119', partInterface}, array:get(erlang:get({local, ?MODULE, 'N67119', index}), PartInterfaceArray)),
            (fun(Target_N67363) -> (erlang:get({Target_N67363, '$class'})):setWeaponProperties(Target_N67363, (erlang:get({This, '$class'})):createWeaponProperties(This, (fun(Target_N67392) -> (erlang:get({Target_N67392, '$class'})):getWeaponProperties(Target_N67392) end)(erlang:get({local, ?MODULE, 'N67119', partInterface})), (erlang:get({RtsLayer, '$class'})):getLevel(RtsLayer), ((erlang:get({RtsLayer, '$class'})):getLevel(RtsLayer) - 1))) end)(erlang:get({local, ?MODULE, 'N67119', partInterface})),
            Loop();
        false -> ok end end)(),
        (erlang:get({RtsLayer, '$class'})):select(RtsLayer).

getCostExponential(This, Cost) when is_integer(Cost) ->
        (((((Cost * Cost) * Cost)) div ((Cost * 1000)))).

getWeaponPropertiesCost(This, WeaponProperties) ->
        erlang:put({local, ?MODULE, 'N67761', cost}, ((((erlang:get({WeaponProperties, '$class'})):getDamage(WeaponProperties) + (erlang:get({WeaponProperties, '$class'})):getRange(WeaponProperties)) + (((allbinary_java:divide(erlang:get({This, 'MAX_RELOAD_TIME'}), (erlang:get({WeaponProperties, '$class'})):getReloadTime(WeaponProperties))) bsr 1))))),
        erlang:put({local, ?MODULE, 'N67761', cost}, (erlang:get({This, '$class'})):getCostExponential(This, erlang:get({local, ?MODULE, 'N67761', cost}))),
        erlang:get({local, ?MODULE, 'N67761', cost}).

getCost(This, RtsLayer) ->
        erlang:put({local, ?MODULE, 'N68003', total}, 0),
        PartInterfaceArray = (erlang:get({RtsLayer, '$class'})):getPartInterfaceArray(RtsLayer),
        Size = array:size(PartInterfaceArray),
        erlang:put({local, ?MODULE, 'N68003', partInterface}, undefined),
        erlang:put({local, ?MODULE, 'N68003', weaponProperties}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68003', partInterface}, array:get(Index, PartInterfaceArray)),
            erlang:put({local, ?MODULE, 'N68003', weaponProperties}, (fun(Target_N68265) -> (erlang:get({Target_N68265, '$class'})):getWeaponProperties(Target_N68265) end)(erlang:get({local, ?MODULE, 'N68003', partInterface}))),
            erlang:put({local, ?MODULE, 'N68003', total}, (erlang:get({local, ?MODULE, 'N68003', total}) + (erlang:get({This, '$class'})):getWeaponPropertiesCost(This, erlang:get({local, ?MODULE, 'N68003', weaponProperties}))))
        end, lists:seq((Size - 1), 0, -1)),
        erlang:get({local, ?MODULE, 'N68003', total}).

getDowngradeCost(This, RtsLayer) ->
        PartInterfaceArray = (erlang:get({RtsLayer, '$class'})):getPartInterfaceArray(RtsLayer),
        Size = array:size(PartInterfaceArray),
        erlang:put({local, ?MODULE, 'N68447', downgradeCost}, 0),
        erlang:put({local, ?MODULE, 'N68447', partInterface}, undefined),
        erlang:put({local, ?MODULE, 'N68447', weaponProperties}, undefined),
        erlang:put({local, ?MODULE, 'N68447', downgradeWeaponCost}, 0),
        erlang:put({local, ?MODULE, 'N68447', currentWeaponCost}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68447', partInterface}, array:get(Index, PartInterfaceArray)),
            erlang:put({local, ?MODULE, 'N68447', weaponProperties}, (fun(Target_N68755) -> (erlang:get({Target_N68755, '$class'})):getWeaponProperties(Target_N68755) end)(erlang:get({local, ?MODULE, 'N68447', partInterface}))),
            erlang:put({local, ?MODULE, 'N68447', downgradeWeaponCost}, (erlang:get({This, '$class'})):getWeaponPropertiesCost(This, (erlang:get({This, '$class'})):createWeaponProperties(This, erlang:get({local, ?MODULE, 'N68447', weaponProperties}), ((erlang:get({RtsLayer, '$class'})):getLevel(RtsLayer) - 1), (erlang:get({RtsLayer, '$class'})):getLevel(RtsLayer)))),
            erlang:put({local, ?MODULE, 'N68447', currentWeaponCost}, (erlang:get({This, '$class'})):getWeaponPropertiesCost(This, erlang:get({local, ?MODULE, 'N68447', weaponProperties}))),
            erlang:put({local, ?MODULE, 'N68447', downgradeCost}, (erlang:get({local, ?MODULE, 'N68447', downgradeCost}) + ((erlang:get({local, ?MODULE, 'N68447', currentWeaponCost}) - erlang:get({local, ?MODULE, 'N68447', downgradeWeaponCost})))))
        end, lists:seq((Size - 1), 0, -1)),
        erlang:put({local, ?MODULE, 'N68447', downgradeCost}, ((erlang:get({local, ?MODULE, 'N68447', downgradeCost}) * 9) div 10)),
        (fun(Target_N69069) -> (erlang:get({Target_N69069, '$class'})):putF(Target_N69069, (fun(Target_N69089) -> (erlang:get({Target_N69089, '$class'})):toString(Target_N69089) end)((fun(Target_N69096) -> (erlang:get({Target_N69096, '$class'})):appendint(Target_N69096, erlang:get({local, ?MODULE, 'N68447', downgradeCost})) end)((fun(Target_N69103) -> (erlang:get({Target_N69103, '$class'})):append(Target_N69103, "Total Cost: ") end)('StringMaker':new()))), This, "getDowngradeCost") end)(erlang:get({This, logUtil})),
        erlang:get({local, ?MODULE, 'N68447', downgradeCost}).

getUpgradeCost(This, RtsLayer) ->
        erlang:put({local, ?MODULE, 'N69210', upgradeCost}, 0),
        PartInterfaceArray = (erlang:get({RtsLayer, '$class'})):getPartInterfaceArray(RtsLayer),
        Size = array:size(PartInterfaceArray),
        erlang:put({local, ?MODULE, 'N69210', partInterface}, undefined),
        erlang:put({local, ?MODULE, 'N69210', weaponProperties}, undefined),
        erlang:put({local, ?MODULE, 'N69210', upgradedWeaponCost}, 0),
        erlang:put({local, ?MODULE, 'N69210', currentWeaponCost}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N69210', partInterface}, array:get(Index, PartInterfaceArray)),
            erlang:put({local, ?MODULE, 'N69210', weaponProperties}, (fun(Target_N69518) -> (erlang:get({Target_N69518, '$class'})):getWeaponProperties(Target_N69518) end)(erlang:get({local, ?MODULE, 'N69210', partInterface}))),
            erlang:put({local, ?MODULE, 'N69210', upgradedWeaponCost}, (erlang:get({This, '$class'})):getWeaponPropertiesCost(This, (erlang:get({This, '$class'})):createWeaponProperties(This, erlang:get({local, ?MODULE, 'N69210', weaponProperties}), ((erlang:get({RtsLayer, '$class'})):getLevel(RtsLayer) + 1), (erlang:get({RtsLayer, '$class'})):getLevel(RtsLayer)))),
            erlang:put({local, ?MODULE, 'N69210', currentWeaponCost}, (erlang:get({This, '$class'})):getWeaponPropertiesCost(This, erlang:get({local, ?MODULE, 'N69210', weaponProperties}))),
            erlang:put({local, ?MODULE, 'N69210', upgradeCost}, (erlang:get({local, ?MODULE, 'N69210', upgradeCost}) + ((erlang:get({local, ?MODULE, 'N69210', upgradedWeaponCost}) - erlang:get({local, ?MODULE, 'N69210', currentWeaponCost})))))
        end, lists:seq((Size - 1), 0, -1)),
        (fun(Target_N69789) -> (erlang:get({Target_N69789, '$class'})):putF(Target_N69789, (fun(Target_N69809) -> (erlang:get({Target_N69809, '$class'})):toString(Target_N69809) end)((fun(Target_N69816) -> (erlang:get({Target_N69816, '$class'})):appendint(Target_N69816, erlang:get({local, ?MODULE, 'N69210', upgradeCost})) end)((fun(Target_N69823) -> (erlang:get({Target_N69823, '$class'})):append(Target_N69823, "Total Cost: ") end)('StringMaker':new()))), This, "getUpgradeCost") end)(erlang:get({This, logUtil})),
        erlang:get({local, ?MODULE, 'N69210', upgradeCost}).

% throws Exception
destroyAndClear(This, List) ->
        erlang:put({local, ?MODULE, 'N69930', rtsLayer}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N69930', rtsLayer}, (erlang:get({List, '$class'})):get(List, Index)),
            (fun(Target_N70032) -> (erlang:get({Target_N70032, '$class'})):setDestroyed(Target_N70032, true) end)(erlang:get({local, ?MODULE, 'N69930', rtsLayer}))
        end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)),
        (erlang:get({List, '$class'})):clear(List).

createFakeRTSLayerHashtable(This, BaseRaceTrackGeographicMap) ->
        Hashtable = (fun(Target_N70237) -> (erlang:get({Target_N70237, '$class'})):createHashtable(Target_N70237) end)('StdUtil':getInstance()),
        LayerManager = 'FakeLayerManager':new(erlang:get(allbinary_java:static_key('GameInfo', 'NONE'))),
        (erlang:get({LayerManager, '$class'})):setGeographicMapInterface(LayerManager, array:from_list([BaseRaceTrackGeographicMap])),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get(allbinary_java:static_key('AllBinaryGameLayerManager', 'ID')), LayerManager),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({'DirectionFactory':getInstance(), 'NAME'}), erlang:get({'DirectionFactory':getInstance(), 'LEFT'})),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({erlang:get({This, groupCommonFactory}), 'ID'}), erlang:get({'BasicGroupFactory':getInstance(), 'NONE_ARRAY'})),
        Hashtable.

