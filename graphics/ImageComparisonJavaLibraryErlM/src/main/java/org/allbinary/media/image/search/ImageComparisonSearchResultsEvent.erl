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
% package org.allbinary.media.image.search
% import org.allbinary.logic.util.event.AllBinaryEventObject

-module('ImageComparisonSearchResultsEvent').
-allbinary_package('org.allbinary.media.image.search').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryEventObject']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryEventObject', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, imageComparisonSearch, undefined),
    ok.


new(AnyType, ImageComparisonSearch) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnyType, ImageComparisonSearch),
    This.

'$init'(This, AnyType, ImageComparisonSearch) ->
        'AllBinaryEventObject':'$init'(This, AnyType),
        init_fields(This),
        (erlang:get({This, '$class'})):setImageComparisonSearch(This, ImageComparisonSearch).

getImageComparisonSearch(This) ->
        erlang:get({This, imageComparisonSearch}).

setImageComparisonSearch(This, ImageComparisonSearch) ->
        erlang:put({This, imageComparisonSearch}, ImageComparisonSearch).

