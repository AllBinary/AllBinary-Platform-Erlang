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
% import org.allbinary.util.BasicArrayList

-module('AllAnalogControllerVisitor').
-allbinary_package('org.allbinary.android.input.motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AnalogControllerVisitor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AnalogControllerVisitor', Function, Arguments).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'AnalogControllerVisitor':'$init'(This),
    init_fields(This).


process(This, AllbinaryLayerManager, AnalogLocationInputProcessor) ->
        AnalogLocationInputList = (fun(Target_N65745) -> (erlang:get({Target_N65745, '$class'})):getList(Target_N65745) end)('AnalogLocationInputFactory':getInstance()),
        erlang:put({local, ?MODULE, 'N65719', analogLocationInput}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65719', analogLocationInput}, (erlang:get({AnalogLocationInputList, '$class'})):get(AnalogLocationInputList, Index)),
            (erlang:get({AnalogLocationInputProcessor, '$class'})):process(AnalogLocationInputProcessor, AllbinaryLayerManager, erlang:get({local, ?MODULE, 'N65719', analogLocationInput}))
        end, lists:seq(((erlang:get({AnalogLocationInputList, '$class'})):size(AnalogLocationInputList) - 1), 0, -1)).

