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
% package org.allbinary.layer.relationship
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.RelativeRelationship
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.util.BasicArrayList

-module('RelativeLayerRelationship').
-allbinary_package('org.allbinary.layer.relationship').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RelativeRelationship']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RelativeRelationship', Function, Arguments).

init_fields(This) ->
    erlang:put({This, layer}, erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER'))),
    ok.


new(Layer, Point, TypesAllowedList) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Layer, Point, TypesAllowedList),
    This.

'$init'(This, Layer, Point, TypesAllowedList) ->
        'RelativeRelationship':'$init'(This, Point, TypesAllowedList),
        init_fields(This),
        erlang:put({This, layer}, Layer).

getX(This) ->
        ((fun(Target_N65904) -> (erlang:get({Target_N65904, '$class'})):getXP(Target_N65904) end)(erlang:get({This, layer})) + 'RelativeRelationship':getX(This)).

getY(This) ->
        ((fun(Target_N65980) -> (erlang:get({Target_N65980, '$class'})):getYP(Target_N65980) end)(erlang:get({This, layer})) + 'RelativeRelationship':getY(This)).

getZ(This) ->
        ((fun(Target_N66056) -> (erlang:get({Target_N66056, '$class'})):getZP(Target_N66056) end)(erlang:get({This, layer})) + 'RelativeRelationship':getZ(This)).

