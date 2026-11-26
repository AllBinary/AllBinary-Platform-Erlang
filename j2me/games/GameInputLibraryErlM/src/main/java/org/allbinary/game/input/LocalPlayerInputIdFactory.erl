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
% package org.allbinary.game.input
% import org.allbinary.game.input.analog.AnalogLocationInputFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker

-module('LocalPlayerInputIdFactory').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'LocalPlayerInputIdFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'MAX_NUMBER_OF_PLAYERS'}, 6),
    erlang:put({This, 'MAX_FAST_DEVICEID'}, 65),
    erlang:put({This, deviceIdToplayerId}, array:new(erlang:get({This, 'MAX_FAST_DEVICEID'}), {default, 0})),
    erlang:put({This, playerIdToDeviceId}, array:new(erlang:get({This, 'MAX_NUMBER_OF_PLAYERS'}), {default, 0})),
    erlang:put({This, playersInPlay}, array:new(erlang:get({This, 'MAX_NUMBER_OF_PLAYERS'}), {default, false})),
    erlang:put({This, totalDevicesMapped}, 0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        lists:foreach(fun(Index) ->
            erlang:put({This, deviceIdToplayerId}, array:set(Index, (-1), erlang:get({This, deviceIdToplayerId})))
        end, lists:seq((array:size(erlang:get({This, deviceIdToplayerId})) - 1), 0, -1)).

getInstance() ->
        erlang:get(allbinary_java:static_key('LocalPlayerInputIdFactory', instance)).

getDeviceId(This, PlayerInputId) when is_integer(PlayerInputId) ->
        array:get(PlayerInputId, erlang:get({This, playerIdToDeviceId})).

getPlayerForDevice(This, DeviceId) when is_integer(DeviceId) ->
        try
        erlang:put({local, ?MODULE, 'N66344', index}, 0),
        case (DeviceId < erlang:get({This, 'MAX_FAST_DEVICEID'})) of
            true ->
            PlayerInputId = array:get(DeviceId, erlang:get({This, deviceIdToplayerId})),
            case (PlayerInputId =/= (-1)) of
                true ->
                throw({'$return', PlayerInputId});
                false -> ok
            end;
            false ->
            lists:foreach(fun(Index) ->
                case (array:get(erlang:get({local, ?MODULE, 'N66344', index}), erlang:get({This, playerIdToDeviceId})) =:= DeviceId) of
                    true ->
                    throw({'$return', erlang:get({local, ?MODULE, 'N66344', index})});
                    false -> ok
                end
            end, lists:seq((erlang:get({This, totalDevicesMapped}) - 1), 0, -1))
        end,
        erlang:put({local, ?MODULE, 'N66344', index}, erlang:get({This, totalDevicesMapped})),
        case (DeviceId < erlang:get({This, 'MAX_FAST_DEVICEID'})) of
            true ->
            erlang:put({This, deviceIdToplayerId}, array:set(DeviceId, erlang:get({local, ?MODULE, 'N66344', index}), erlang:get({This, deviceIdToplayerId})));
            false ->
            (fun(Target_N66718) -> (erlang:get({Target_N66718, '$class'})):putF(Target_N66718, (fun(Target_N66738) -> (erlang:get({Target_N66738, '$class'})):toString(Target_N66738) end)((fun(Target_N66745) -> (erlang:get({Target_N66745, '$class'})):append(Target_N66745, " beyond fast Id list") end)((fun(Target_N66752) -> (erlang:get({Target_N66752, '$class'})):appendint(Target_N66752, DeviceId) end)((fun(Target_N66759) -> (erlang:get({Target_N66759, '$class'})):append(Target_N66759, "Added DeviceId: ") end)('StringMaker':new())))), This, "getPlayerForDevice") end)(erlang:get({This, logUtil}))
        end,
        erlang:put({This, playerIdToDeviceId}, array:set(erlang:get({local, ?MODULE, 'N66344', index}), DeviceId, erlang:get({This, playerIdToDeviceId}))),
        (fun(Target_N66914) -> (erlang:get({Target_N66914, '$class'})):addPlayer(Target_N66914, erlang:get({This, totalDevicesMapped})) end)('AnalogLocationInputFactory':getInstance()),
        erlang:put({This, totalDevicesMapped}, erlang:get({This, totalDevicesMapped}) + 1),
        (fun(Target_N66976) -> (erlang:get({Target_N66976, '$class'})):putF(Target_N66976, (fun(Target_N66996) -> (erlang:get({Target_N66996, '$class'})):toString(Target_N66996) end)((fun(Target_N67003) -> (erlang:get({Target_N67003, '$class'})):appendint(Target_N67003, erlang:get({This, totalDevicesMapped})) end)((fun(Target_N67010) -> (erlang:get({Target_N67010, '$class'})):append(Target_N67010, " Total: ") end)((fun(Target_N67017) -> (erlang:get({Target_N67017, '$class'})):appendint(Target_N67017, erlang:get({local, ?MODULE, 'N66344', index})) end)((fun(Target_N67024) -> (erlang:get({Target_N67024, '$class'})):append(Target_N67024, " at: ") end)((fun(Target_N67031) -> (erlang:get({Target_N67031, '$class'})):appendint(Target_N67031, DeviceId) end)((fun(Target_N67038) -> (erlang:get({Target_N67038, '$class'})):append(Target_N67038, "Added DeviceId: ") end)('StringMaker':new()))))))), This, "getPlayerForDevice") end)(erlang:get({This, logUtil})),
        erlang:get({local, ?MODULE, 'N66344', index})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getTotalDevicesInPlay(This) ->
        erlang:put({local, ?MODULE, 'N67181', total}, 0),
        lists:foreach(fun(Index) ->
            case (array:get(Index, erlang:get({This, playersInPlay})) =:= true) of
                true ->
                erlang:put({local, ?MODULE, 'N67181', total}, erlang:get({local, ?MODULE, 'N67181', total}) + 1);
                false -> ok
            end
        end, lists:seq((erlang:get({This, totalDevicesMapped}) - 1), 0, -1)),
        erlang:get({local, ?MODULE, 'N67181', total}).

isPlayerInPlay(This, PlayerInputId) when is_integer(PlayerInputId) ->
        array:get(PlayerInputId, erlang:get({This, playersInPlay})).

setPlayerInPlay(This, PlayerInputId) when is_integer(PlayerInputId) ->
        (fun(Target_N67480) -> (erlang:get({Target_N67480, '$class'})):putF(Target_N67480, (fun(Target_N67500) -> (erlang:get({Target_N67500, '$class'})):toString(Target_N67500) end)((fun(Target_N67507) -> (erlang:get({Target_N67507, '$class'})):appendint(Target_N67507, PlayerInputId) end)((fun(Target_N67514) -> (erlang:get({Target_N67514, '$class'})):append(Target_N67514, "Setting PlayerInPlay with playerInputId: ") end)('StringMaker':new()))), This, "setPlayerInPlay") end)(erlang:get({This, logUtil})),
        erlang:put({This, playersInPlay}, array:set(PlayerInputId, true, erlang:get({This, playersInPlay}))).

setPlayerOutOfPlay(This, PlayerInputId) when is_integer(PlayerInputId) ->
        (fun(Target_N67644) -> (erlang:get({Target_N67644, '$class'})):putF(Target_N67644, (fun(Target_N67664) -> (erlang:get({Target_N67664, '$class'})):toString(Target_N67664) end)((fun(Target_N67671) -> (erlang:get({Target_N67671, '$class'})):appendint(Target_N67671, PlayerInputId) end)((fun(Target_N67678) -> (erlang:get({Target_N67678, '$class'})):append(Target_N67678, "Setting PlayerOutOfPlay with playerInputId: ") end)('StringMaker':new()))), This, "setPlayerOutOfPlay") end)(erlang:get({This, logUtil})),
        erlang:put({This, playersInPlay}, array:set(PlayerInputId, false, erlang:get({This, playersInPlay}))).

getPlayersInPlay(This) ->
        erlang:get({This, playersInPlay}).

