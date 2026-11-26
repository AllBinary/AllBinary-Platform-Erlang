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
% package org.allbinary.android.input.motion
% import org.allbinary.game.input.analog.AnalogLocationInput
% import org.allbinary.game.input.analog.AnalogLocationInputFactory
% import org.allbinary.layer.AllBinaryLayerManager

-module('SingleAnalogControllerVisitor').
-allbinary_package('org.allbinary.android.input.motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AnalogControllerVisitor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AnalogControllerVisitor', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, playerInputId, 0),
    ok.


new(PlayerInputId) when is_integer(PlayerInputId) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PlayerInputId),
    This.

'$init'(This, PlayerInputId) when is_integer(PlayerInputId) ->
    'AnalogControllerVisitor':'$init'(This),
    init_fields(This),
        erlang:put({This, playerInputId}, PlayerInputId).

process(This, AllbinaryLayerManager, AnalogLocationInputProcessor) ->
        AnalogLocationInput = (fun(Target_N65823) -> (erlang:get({Target_N65823, '$class'})):getInstanceForPlayer(Target_N65823, erlang:get({This, playerInputId})) end)('AnalogLocationInputFactory':getInstance()),
        (erlang:get({AnalogLocationInputProcessor, '$class'})):process(AnalogLocationInputProcessor, AllbinaryLayerManager, AnalogLocationInput).

