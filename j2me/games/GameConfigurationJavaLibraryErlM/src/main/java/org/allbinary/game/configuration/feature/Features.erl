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
% package org.allbinary.game.configuration.feature
% import org.allbinary.game.configuration.event.GameFeatureEvent
% import org.allbinary.game.configuration.event.GameFeatureEventHandler
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('Features').
-allbinary_package('org.allbinary.game.configuration.feature').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, list, undefined),
    allbinary_java:init_field(This, defaultList, undefined),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('Features', 'SINGLETON')) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('Features', 'SINGLETON'), 'Features':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('Features', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, list}, 'BasicArrayListD':new()),
        erlang:put({This, defaultList}, 'BasicArrayListD':new()),
        (erlang:get({This, '$class'})):init(This).

% throws Exception
addDefault(This, GameFeature) ->
        (erlang:get({This, '$class'})):add(This, GameFeature),
        case (not (fun(Target_N66484) -> (erlang:get({Target_N66484, '$class'})):contains(Target_N66484, GameFeature) end)(erlang:get({This, defaultList}))) of
            true ->
            (fun(Target_N66523) -> (erlang:get({Target_N66523, '$class'})):add(Target_N66523, GameFeature) end)(erlang:get({This, defaultList}));
            false -> ok
        end.

% throws Exception
add(This, GameFeature) ->
        case (not (fun(Target_N66631) -> (erlang:get({Target_N66631, '$class'})):contains(Target_N66631, GameFeature) end)(erlang:get({This, list}))) of
            true ->
            (fun(Target_N66670) -> (erlang:get({Target_N66670, '$class'})):putF(Target_N66670, (fun(Target_N66690) -> (erlang:get({Target_N66690, '$class'})):toString(Target_N66690) end)((fun(Target_N66697) -> (erlang:get({Target_N66697, '$class'})):append(Target_N66697, (erlang:get({GameFeature, '$class'})):toString(GameFeature)) end)((fun(Target_N66704) -> (erlang:get({Target_N66704, '$class'})):append(Target_N66704, erlang:get({'CommonLabels':getInstance(), 'START_LABEL'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'ADD'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N66804) -> (erlang:get({Target_N66804, '$class'})):add(Target_N66804, GameFeature) end)(erlang:get({This, list})),
            (fun(Target_N66838) -> (erlang:get({Target_N66838, '$class'})):fireEvent(Target_N66838, 'GameFeatureEvent':new(GameFeature, (erlang:get({GameFeature, '$class'})):toString(GameFeature))) end)('GameFeatureEventHandler':getInstance());
            false -> ok
        end.

% throws Exception
removeDefault(This, GameFeature) ->
        (fun(Target_N66974) -> (erlang:get({Target_N66974, '$class'})):putF(Target_N66974, (fun(Target_N66994) -> (erlang:get({Target_N66994, '$class'})):toString(Target_N66994) end)((fun(Target_N67001) -> (erlang:get({Target_N67001, '$class'})):append(Target_N67001, (erlang:get({GameFeature, '$class'})):toString(GameFeature)) end)((fun(Target_N67008) -> (erlang:get({Target_N67008, '$class'})):append(Target_N67008, erlang:get({'CommonLabels':getInstance(), 'START_LABEL'})) end)('StringMaker':new()))), This, "removeDefault") end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):remove(This, GameFeature),
        (fun(Target_N67115) -> (erlang:get({Target_N67115, '$class'})):remove(Target_N67115, GameFeature) end)(erlang:get({This, defaultList})).

% throws Exception
remove(This, GameFeature) ->
        case (fun(Target_N67216) -> (erlang:get({Target_N67216, '$class'})):contains(Target_N67216, GameFeature) end)(erlang:get({This, list})) of
            true ->
            (fun(Target_N67254) -> (erlang:get({Target_N67254, '$class'})):putF(Target_N67254, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'REMOVE'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N67321) -> (erlang:get({Target_N67321, '$class'})):remove(Target_N67321, GameFeature) end)(erlang:get({This, list})),
            (fun(Target_N67355) -> (erlang:get({Target_N67355, '$class'})):fireEvent(Target_N67355, 'GameFeatureEvent':new(GameFeature, (erlang:get({GameFeature, '$class'})):toString(GameFeature))) end)('GameFeatureEventHandler':getInstance());
            false -> ok
        end.

init(This) ->
        try
            GameFeatureFactory = 'GameFeatureFactory':getInstance(),
            InputFeatureFactory = 'InputFeatureFactory':getInstance(),
            SensorFeatureFactory = 'SensorFeatureFactory':getInstance(),
            TouchFeatureFactory = 'TouchFeatureFactory':getInstance(),
            (erlang:get({This, '$class'})):addDefault(This, erlang:get({GameFeatureFactory, 'ARTIFICIAL_INTELLEGENCE_PROCESSOR'})),
            (erlang:get({This, '$class'})):addDefault(This, erlang:get({GameFeatureFactory, 'COLLIDABLE_INTERFACE_LAYER_PROCESSOR'})),
            (erlang:get({This, '$class'})):addDefault(This, erlang:get({GameFeatureFactory, 'GAME_INPUT_LAYER_PROCESSOR'})),
            (erlang:get({This, '$class'})):addDefault(This, erlang:get({GameFeatureFactory, 'TICKABLE_LAYER_PROCESSOR'})),
            (erlang:get({This, '$class'})):addDefault(This, erlang:get({InputFeatureFactory, 'MULTI_KEY_PRESS'})),
            (erlang:get({This, '$class'})):addDefault(This, erlang:get({InputFeatureFactory, 'REMOVE_DUPLICATE_KEY_PRESSES'})),
            (erlang:get({This, '$class'})):addDefault(This, erlang:get({GameFeatureFactory, 'SCREEN_SHAKE'})),
            (erlang:get({This, '$class'})):addDefault(This, erlang:get({GameFeatureFactory, 'POST_IMAGE_LOADING_MODIFICATION'})),
            OperatingSystemInterface = (fun(Target_N67986) -> (erlang:get({Target_N67986, '$class'})):getOperatingSystemInstance(Target_N67986) end)('OperatingSystemFactory':getInstance()),
            case (erlang:get({OperatingSystemInterface, '$class'})):isOverScan(OperatingSystemInterface) of
                true ->
                (erlang:get({This, '$class'})):addDefault(This, erlang:get({SensorFeatureFactory, 'NO_ORIENTATION'})),
                (erlang:get({This, '$class'})):addDefault(This, erlang:get({TouchFeatureFactory, 'HIDE_SCREEN_BUTTONS'}));
                false ->
                (erlang:get({This, '$class'})):addDefault(This, erlang:get({SensorFeatureFactory, 'ORIENTATION_SENSORS'})),
                (erlang:get({This, '$class'})):addDefault(This, erlang:get({TouchFeatureFactory, 'AUTO_HIDE_SHOW_SCREEN_BUTTONS'}))
            end,
            (erlang:get({This, '$class'})):addDefault(This, erlang:get({TouchFeatureFactory, 'TOUCH_ENABLED'})),
            (erlang:get({This, '$class'})):addDefault(This, erlang:get({'MainFeatureFactory':getInstance(), 'FULL_SCREEN'})),
            (erlang:get({This, '$class'})):addDefault(This, erlang:get({'MainFeatureFactory':getInstance(), 'LOAD_ONDEMAND'}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':putOE(erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}), E)
        end.

isDefault(This, GameFeature) ->
        (fun(Target_N68466) -> (erlang:get({Target_N68466, '$class'})):contains(Target_N68466, GameFeature) end)(erlang:get({This, defaultList})).

isFeature(This, GameFeature) ->
        (fun(Target_N68557) -> (erlang:get({Target_N68557, '$class'})):contains(Target_N68557, GameFeature) end)(erlang:get({This, list})).

% throws Exception
toggle(This, GameFeature) ->
        case (erlang:get({This, '$class'})):isFeature(This, GameFeature) of
            true ->
            (erlang:get({This, '$class'})):remove(This, GameFeature);
            false ->
            (erlang:get({This, '$class'})):add(This, GameFeature)
        end.

