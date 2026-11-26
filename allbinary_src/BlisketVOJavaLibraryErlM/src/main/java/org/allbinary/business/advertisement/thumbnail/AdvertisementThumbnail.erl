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
% package org.allbinary.business.advertisement.thumbnail
% import org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface

-module('AdvertisementThumbnail').
-allbinary_package('org.allbinary.business.advertisement.thumbnail').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AdvertisementThumbnailInterface
-allbinary_implements(['AdvertisementThumbnailInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, imageFileName, undefined),
    allbinary_java:init_field(This, imageUrl, undefined),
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

getFileName(This) ->
        erlang:get({This, imageFileName}).

getUrl(This) ->
        erlang:get({This, imageUrl}).

getTwoDimensionalConstraint(This) ->
        erlang:get({This, constraint}).

