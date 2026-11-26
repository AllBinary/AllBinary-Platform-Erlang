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
% package org.allbinary.game.combat.destroy.event
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.displayable.canvas.NullGameCanvas
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject

-module('DestroyedEvent').
-allbinary_package('org.allbinary.game.combat.destroy.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryEventObject']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryEventObject', Function, Arguments).

init_fields(This) ->
    erlang:put({This, allBinaryGameCanvas}, 'NullGameCanvas':getInstance()),
    erlang:put({This, allBinaryLayerInterface}, erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER'))),
    ok.


new(CombatGameCanvas) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CombatGameCanvas),
    This.

'$init'(This, CombatGameCanvas) ->
        'AllBinaryEventObject':'$init'(This, 'DestroyedEventHandler':getInstance()),
        init_fields(This),
        (erlang:get({This, '$class'})):setAllBinaryGameCanvas(This, CombatGameCanvas).

getAllBinaryGameCanvas(This) ->
        erlang:get({This, allBinaryGameCanvas}).

getLayerInterface(This) ->
        erlang:get({This, allBinaryLayerInterface}).

setAllBinaryGameCanvas(This, AllBinaryGameCanvas) ->
        erlang:put({This, allBinaryGameCanvas}, AllBinaryGameCanvas).

setLayerInterfaceForCircularStaticPool(This, AllBinaryLayerInterface) ->
        erlang:put({This, allBinaryLayerInterface}, AllBinaryLayerInterface).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "DestroyedEvent: \n"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "AllBinaryLayerInterface: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66363) -> (erlang:get({Target_N66363, '$class'})):toString(Target_N66363) end)(erlang:get({This, allBinaryLayerInterface}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nAllBinaryGameCanvas: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66432) -> (erlang:get({Target_N66432, '$class'})):toString(Target_N66432, (erlang:get({This, '$class'})):getAllBinaryGameCanvas(This)) end)('StringUtil':getInstance())),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

