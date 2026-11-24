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
% package org.allbinary.media.graphics.geography.map

-module('GeographicMapCompositeInterface').
-allbinary_package('org.allbinary.media.graphics.geography.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% Java interface


geographicMapCellTypeArray(This) ->
    erlang:error({abstract_method, geographicMapCellTypeArray}).

getGeographicMapInterface(This) ->
    erlang:error({abstract_method, getGeographicMapInterface}).

setGeographicMapInterface(This, GeographicMapInterface) when (is_tuple(GeographicMapInterface) orelse GeographicMapInterface =:= undefined) ->
    erlang:error({abstract_method, setGeographicMapInterface}).

