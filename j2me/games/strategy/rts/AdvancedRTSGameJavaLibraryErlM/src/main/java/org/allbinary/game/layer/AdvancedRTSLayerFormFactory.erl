% 
% AllBinary Open License Version 1 
% Copyright (c) 2006 AllBinary 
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
% import org.allbinary.game.input.RTSLayerFormFactory
% import org.allbinary.graphics.form.item.ABCustomItem
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.graphics.form.ScrollSelectionForm
% import org.allbinary.graphics.form.item.ItemArraySingletonFactoryInterface

-module('AdvancedRTSLayerFormFactory').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RTSLayerFormFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RTSLayerFormFactory', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, scrollSelectionForm, undefined),
    ok.


new(Label, ItemArrayFactoryInterface) when (is_list(Label) orelse Label =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Label, ItemArrayFactoryInterface),
    This.

'$init'(This, Label, ItemArrayFactoryInterface) when (is_list(Label) orelse Label =:= undefined) ->
    'RTSLayerFormFactory':'$init'(This),
    init_fields(This),
        erlang:put({local, ?MODULE, 'N65868', scrollSelectionForm}, 'ScrollSelectionForm':getNullScrollSelectionForm()),
        try
            Items = (erlang:get({ItemArrayFactoryInterface, '$class'})):getItems(ItemArrayFactoryInterface),
            erlang:put({local, ?MODULE, 'N65868', scrollSelectionForm}, 'RTSScrollSelectionFormFactory':getInstance(Label, Items))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66099) -> (erlang:get({Target_N66099, '$class'})):put(Target_N66099, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:put({This, scrollSelectionForm}, erlang:get({local, ?MODULE, 'N65868', scrollSelectionForm})).

getInstance(This, RtsLayer) ->
        erlang:get({This, scrollSelectionForm}).

