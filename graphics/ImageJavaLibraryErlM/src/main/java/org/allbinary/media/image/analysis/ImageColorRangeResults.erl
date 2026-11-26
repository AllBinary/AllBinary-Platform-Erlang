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

-module('ImageColorRangeResults').
-allbinary_package('org.allbinary.media.image.analysis').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, colorRangeInterface, undefined),
    allbinary_java:init_field(This, matchingPixelsChecked, 0),
    allbinary_java:init_field(This, totalPixelsChecked, 0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setColorRangeInterface(This, 'ColorRange':new()).

getColorRangeInterface(This) ->
        erlang:get({This, colorRangeInterface}).

setColorRangeInterface(This, ColorRangeInterface) ->
        erlang:put({This, colorRangeInterface}, ColorRangeInterface).

getMatchingPixelsChecked(This) ->
        erlang:get({This, matchingPixelsChecked}).

setMatchingPixelsChecked(This, MatchingPixelsChecked) when is_integer(MatchingPixelsChecked) ->
        erlang:put({This, matchingPixelsChecked}, MatchingPixelsChecked).

addMatchingPixelsChecked(This) ->
        erlang:put({This, matchingPixelsChecked}, erlang:get({This, matchingPixelsChecked}) + 1).

getTotalPixelsChecked(This) ->
        erlang:get({This, totalPixelsChecked}).

addTotalPixelsChecked(This) ->
        erlang:put({This, totalPixelsChecked}, erlang:get({This, totalPixelsChecked}) + 1).

setTotalPixelsChecked(This, TotalPixelsChecked) when is_integer(TotalPixelsChecked) ->
        erlang:put({This, totalPixelsChecked}, TotalPixelsChecked).

getPercent(This) ->
        ((float((erlang:get({This, '$class'})):getMatchingPixelsChecked(This)) / float((erlang:get({This, '$class'})):getTotalPixelsChecked(This)))).

