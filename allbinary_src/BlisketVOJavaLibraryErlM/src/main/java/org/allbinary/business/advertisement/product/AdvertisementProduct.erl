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
% package org.allbinary.business.advertisement.product
% import org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface

-module('AdvertisementProduct').
-allbinary_package('org.allbinary.business.advertisement.product').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AdvertisementProductInterface
-allbinary_implements(['AdvertisementProductInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, type, undefined),
    allbinary_java:init_field(This, link, undefined),
    allbinary_java:init_field(This, number, 0),
    allbinary_java:init_field(This, constraint, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getType(This) ->
        erlang:get({This, type}).

getLink(This) ->
        erlang:get({This, link}).

getNumber(This) ->
        erlang:get({This, number}).

getTwoDimensionalConstraint(This) ->
        erlang:get({This, constraint}).

