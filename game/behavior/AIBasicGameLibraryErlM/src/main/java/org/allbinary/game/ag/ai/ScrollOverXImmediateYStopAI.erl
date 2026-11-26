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
% package org.allbinary.game.ag.ai
% import org.allbinary.game.ai.BasicAI
% import org.allbinary.game.input.GameInput
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager

-module('ScrollOverXImmediateYStopAI').
-allbinary_package('org.allbinary.game.ag.ai').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicAI']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicAI', Function, Arguments).

init_fields(This) ->
    ok.


new(OwnerLayerInterface, GameInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, OwnerLayerInterface, GameInput),
    This.

'$init'(This, OwnerLayerInterface, GameInput) ->
        'BasicAI':'$init'(This, OwnerLayerInterface, GameInput),
        init_fields(This).

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        OwnerLayerInterface = (get({This, '$class'})):getOwnerLayerInterface(This),
        X = (get({OwnerLayerInterface, '$class'})):getXP(OwnerLayerInterface),
        Y = (get({OwnerLayerInterface, '$class'})):getYP(OwnerLayerInterface),
        X2 = (get({OwnerLayerInterface, '$class'})):getX2(OwnerLayerInterface),
        Y2 = (get({OwnerLayerInterface, '$class'})):getY2(OwnerLayerInterface),
        Width = (get({OwnerLayerInterface, '$class'})):getWidth(OwnerLayerInterface),
        Height = (get({OwnerLayerInterface, '$class'})):getHeight(OwnerLayerInterface),
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        case (X2 > (get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo)) of
            true ->
            (get({OwnerLayerInterface, '$class'})):setPosition(OwnerLayerInterface, 0, Y, (get({OwnerLayerInterface, '$class'})):getZP(OwnerLayerInterface));
            false -> ok
        end,
        case (Y2 > (get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo)) of
            true ->
            (get({OwnerLayerInterface, '$class'})):setPosition(OwnerLayerInterface, X, ((get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo) - Height), (get({OwnerLayerInterface, '$class'})):getZP(OwnerLayerInterface));
            false -> ok
        end,
        case (X < 0) of
            true ->
            (get({OwnerLayerInterface, '$class'})):setPosition(OwnerLayerInterface, ((get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo) - Width), Y, (get({OwnerLayerInterface, '$class'})):getZP(OwnerLayerInterface));
            false -> ok
        end,
        case (Y < 0) of
            true ->
            (get({OwnerLayerInterface, '$class'})):setPosition(OwnerLayerInterface, X, 0, (get({OwnerLayerInterface, '$class'})):getZP(OwnerLayerInterface));
            false -> ok
        end.

