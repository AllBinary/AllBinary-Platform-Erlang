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

-module('ImageColorResults').
-allbinary_package('org.allbinary.media.image.analysis').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, colorRange, undefined),
    allbinary_java:init_field(This, colorAverage, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setColorRange(This, 'ColorRange':new()),
        (fun(Target_N65686) -> (erlang:get({Target_N65686, '$class'})):setMaxRed(Target_N65686, (-1)) end)((erlang:get({This, '$class'})):getColorRange(This)),
        (fun(Target_N65721) -> (erlang:get({Target_N65721, '$class'})):setMaxGreen(Target_N65721, (-1)) end)((erlang:get({This, '$class'})):getColorRange(This)),
        (fun(Target_N65756) -> (erlang:get({Target_N65756, '$class'})):setMaxBlue(Target_N65756, (-1)) end)((erlang:get({This, '$class'})):getColorRange(This)),
        (fun(Target_N65791) -> (erlang:get({Target_N65791, '$class'})):setMinRed(Target_N65791, 256) end)((erlang:get({This, '$class'})):getColorRange(This)),
        (fun(Target_N65821) -> (erlang:get({Target_N65821, '$class'})):setMinGreen(Target_N65821, 256) end)((erlang:get({This, '$class'})):getColorRange(This)),
        (fun(Target_N65851) -> (erlang:get({Target_N65851, '$class'})):setMinBlue(Target_N65851, 256) end)((erlang:get({This, '$class'})):getColorRange(This)),
        (erlang:get({This, '$class'})):setColorAverage(This, 'ColorAverage':new()).

getColorRange(This) ->
        erlang:get({This, colorRange}).

setColorRange(This, ColorRange) ->
        erlang:put({This, colorRange}, ColorRange).

getColorAverage(This) ->
        erlang:get({This, colorAverage}).

setColorAverage(This, ColorAverage) ->
        erlang:put({This, colorAverage}, ColorAverage).

