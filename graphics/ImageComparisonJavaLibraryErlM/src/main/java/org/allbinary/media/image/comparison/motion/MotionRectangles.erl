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
% package org.allbinary.media.image.comparison.motion
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.media.image.comparison.ImageComparisonResult

-module('MotionRectangles').
-allbinary_package('org.allbinary.media.image.comparison.motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, rectangleVector, undefined),
    allbinary_java:init_field(This, imageComparisonResult, undefined),
    erlang:put({This, 'MAX_PIXEL_DISTANCE_THRESHOLD'}, 2),
    ok.


new(Name, ImageComparisonResult) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, ImageComparisonResult),
    This.

'$init'(This, Name, ImageComparisonResult) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        (erlang:get({This, '$class'})):setImageComparisonResult(This, ImageComparisonResult),
        (erlang:get({This, '$class'})):setVector(This, 'BasicArrayListD':new()).

getVector(This) ->
        erlang:get({This, rectangleVector}).

setVector(This, RectangleVector) ->
        erlang:put({This, rectangleVector}, RectangleVector).

getName(This) ->
        erlang:get({This, name}).

getImageComparisonResult(This) ->
        erlang:get({This, imageComparisonResult}).

setImageComparisonResult(This, ImageComparisonResult) ->
        erlang:put({This, imageComparisonResult}, ImageComparisonResult).

