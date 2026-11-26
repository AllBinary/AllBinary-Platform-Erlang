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
% package org.allbinary.media.image.analysis

-module('ImageAnalysisResults').
-allbinary_package('org.allbinary.media.image.analysis').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, imageColorRangeResults, undefined),
    allbinary_java:init_field(This, imageColorResults, undefined),
    allbinary_java:init_field(This, averageAmbientLevel, 0.0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, imageColorRangeResults}, 'ImageColorRangeResults':new()),
        erlang:put({This, imageColorResults}, 'ImageColorResults':new()).

getImageColorRangeResults(This) ->
        erlang:get({This, imageColorRangeResults}).

setImageColorRangeResults(This, ImageColorRangeResults) ->
        erlang:put({This, imageColorRangeResults}, ImageColorRangeResults).

getAverageAmbientLevel(This) ->
        erlang:get({This, averageAmbientLevel}).

setAverageAmbientLevel(This, AverageAmbientLevel) when is_number(AverageAmbientLevel) ->
        erlang:put({This, averageAmbientLevel}, AverageAmbientLevel).

getImageColorResults(This) ->
        erlang:get({This, imageColorResults}).

setImageColorResults(This, ImageColorResults) ->
        erlang:put({This, imageColorResults}, ImageColorResults).

