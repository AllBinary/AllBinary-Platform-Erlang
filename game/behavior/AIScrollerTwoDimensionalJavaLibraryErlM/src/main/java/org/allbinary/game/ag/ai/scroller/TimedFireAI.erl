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
% package org.allbinary.game.ag.ai.scroller
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.game.ai.BasicAI
% import org.allbinary.game.input.GameInput
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper

-module('TimedFireAI').
-allbinary_package('org.allbinary.game.ag.ai.scroller').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicAI']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicAI', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'TIME'}, (fun(Target_N65843) -> (erlang:get({Target_N65843, '$class'})):getAt(Target_N65843, 1) end)('SmallIntegerSingletonFactory':getInstance())),
    ok.

init_fields(This) ->
    erlang:put({This, maxFireDelayTimeHelper}, 'TimeDelayHelper':new(0)),
    allbinary_java:init_field(This, delay, 0),
    ok.


new(Delay, OwnerLayerInterface, GameInput) when is_integer(Delay) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Delay, OwnerLayerInterface, GameInput),
    This.

'$init'(This, Delay, OwnerLayerInterface, GameInput) when is_integer(Delay) ->
        'BasicAI':'$init'(This, OwnerLayerInterface, GameInput),
        init_fields(This),
        erlang:put({This, delay}, Delay).

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        TimeFiredInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        case ((fun(Target_N66172) -> (erlang:get({Target_N66172, '$class'})):isTime(Target_N66172, erlang:get({'GameTickTimeDelayHelperFactory':getInstance(), startTime})) end)(erlang:get({This, maxFireDelayTimeHelper})) andalso (((erlang:get({TimeFiredInterface, '$class'})):getLastFireTime(TimeFiredInterface) + erlang:get({erlang:get({This, maxFireDelayTimeHelper}), delay})) < (fun(Target_N66262) -> (erlang:get({Target_N66262, '$class'})):getStartTime(Target_N66262) end)(erlang:get({This, maxFireDelayTimeHelper})))) of
            true ->
            'BasicAI':processKeyAI(This, erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1'))),
            erlang:put({erlang:get({This, maxFireDelayTimeHelper}), delay}, erlang:get({This, delay}));
            false -> ok
        end.

