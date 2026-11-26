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
% import org.allbinary.game.input.mapping.InputToGameKeyMapping
% import org.allbinary.input.motion.button.BasicTouchInputFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('PlatformFormInputMappingFactory').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, inputToGameKeyMapping}, 'InputToGameKeyMapping':getNullInstance()),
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
        case (erlang:get(allbinary_java:static_key('PlatformFormInputMappingFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('PlatformFormInputMappingFactory', instance), 'PlatformFormInputMappingFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('PlatformFormInputMappingFactory', instance)).

getOrCreate(This) ->
        try
            case (erlang:get({This, inputToGameKeyMapping}) =:= 'InputToGameKeyMapping':getNullInstance()) of
                true ->
                PcKeyFactory = 'PCKeyFactory':getInstance(),
                InputToGameKeyMapping = 'InputToGameKeyMapping':new(),
                GameKeyFactory = 'GameKeyFactory':getInstance(),
                BasicTouchInputFactory = 'BasicTouchInputFactory':getInstance(),
                (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'UP'}), erlang:get({PcKeyFactory, 'DPAD_UP'})),
                (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'DOWN'}), erlang:get({PcKeyFactory, 'DPAD_DOWN'})),
                (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'LEFT'}), erlang:get({PcKeyFactory, 'DPAD_LEFT'})),
                (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'RIGHT'}), erlang:get({PcKeyFactory, 'DPAD_RIGHT'})),
                (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM1'}), erlang:get({PcKeyFactory, 'ENTER'})),
                (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'UP'}), erlang:get({BasicTouchInputFactory, 'UP'})),
                (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'LEFT'}), erlang:get({BasicTouchInputFactory, 'LEFT'})),
                (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'RIGHT'}), erlang:get({BasicTouchInputFactory, 'RIGHT'})),
                (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'DOWN'}), erlang:get({BasicTouchInputFactory, 'DOWN'})),
                erlang:put({This, inputToGameKeyMapping}, InputToGameKeyMapping);
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66891) -> (erlang:get({Target_N66891, '$class'})):put(Target_N66891, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:get({This, inputToGameKeyMapping}).

