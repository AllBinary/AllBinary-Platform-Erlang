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
% package org.allbinary.logic.control.contraints.size
% import org.w3c.dom.Node

-module('TwoDimensionalConstraint').
-allbinary_package('org.allbinary.logic.control.contraints.size').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TwoDimensionalConstraintInterface
-allbinary_implements(['TwoDimensionalConstraintInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, widthSizeConstraintInterface, undefined),
    allbinary_java:init_field(This, heightSizeConstraintInterface, undefined),
    ok.


new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    init_fields(This),
        ok.

getHeight(This) ->
        erlang:get({This, heightSizeConstraintInterface}).

getWidth(This) ->
        erlang:get({This, widthSizeConstraintInterface}).

setHeight(This, HeightSizeConstraintInterface) ->
        erlang:put({This, heightSizeConstraintInterface}, HeightSizeConstraintInterface).

setWidth(This, WidthSizeConstraintInterface) ->
        erlang:put({This, widthSizeConstraintInterface}, WidthSizeConstraintInterface).

