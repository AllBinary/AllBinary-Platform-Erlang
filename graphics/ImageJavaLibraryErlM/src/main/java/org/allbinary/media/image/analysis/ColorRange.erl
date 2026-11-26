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
% import java.awt.Color
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps

-module('ColorRange').
-allbinary_package('org.allbinary.media.image.analysis').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ColorRangeInterface
-allbinary_implements(['ColorRangeInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, minRed, 0),
    allbinary_java:init_field(This, maxRed, 0),
    allbinary_java:init_field(This, minGreen, 0),
    allbinary_java:init_field(This, maxGreen, 0),
    allbinary_java:init_field(This, minBlue, 0),
    allbinary_java:init_field(This, maxBlue, 0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, minRed}, 0),
        erlang:put({This, maxRed}, 0),
        erlang:put({This, minGreen}, 0),
        erlang:put({This, maxGreen}, 0),
        erlang:put({This, minBlue}, 0),
        erlang:put({This, maxBlue}, 0).

getMinRed(This) ->
        erlang:get({This, minRed}).

setMinRed(This, MinRed) when is_integer(MinRed) ->
        erlang:put({This, minRed}, MinRed).

getMaxRed(This) ->
        erlang:get({This, maxRed}).

setMaxRed(This, MaxRed) when is_integer(MaxRed) ->
        erlang:put({This, maxRed}, MaxRed).

getMinGreen(This) ->
        erlang:get({This, minGreen}).

setMinGreen(This, MinGreen) when is_integer(MinGreen) ->
        erlang:put({This, minGreen}, MinGreen).

getMaxGreen(This) ->
        erlang:get({This, maxGreen}).

setMaxGreen(This, MaxGreen) when is_integer(MaxGreen) ->
        erlang:put({This, maxGreen}, MaxGreen).

getMinBlue(This) ->
        erlang:get({This, minBlue}).

setMinBlue(This, MinBlue) when is_integer(MinBlue) ->
        erlang:put({This, minBlue}, MinBlue).

getMaxBlue(This) ->
        erlang:get({This, maxBlue}).

setMaxBlue(This, MaxBlue) when is_integer(MaxBlue) ->
        erlang:put({This, maxBlue}, MaxBlue).

isInRange(This, Color) ->
        try
        case (((((((erlang:get({Color, '$class'})):getRed(Color) >= (erlang:get({This, '$class'})):getMinRed(This)) andalso ((erlang:get({Color, '$class'})):getRed(Color) =< (erlang:get({This, '$class'})):getMaxRed(This))) andalso ((erlang:get({Color, '$class'})):getGreen(Color) >= (erlang:get({This, '$class'})):getMinGreen(This))) andalso ((erlang:get({Color, '$class'})):getGreen(Color) =< (erlang:get({This, '$class'})):getMaxGreen(This))) andalso ((erlang:get({Color, '$class'})):getBlue(Color) >= (erlang:get({This, '$class'})):getMinBlue(This))) andalso ((erlang:get({Color, '$class'})):getBlue(Color) =< (erlang:get({This, '$class'})):getMaxBlue(This))) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "getMinRed(): "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getMinRed(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "getMaxRed(): "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getMaxRed(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "getMinGreen(): "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getMinGreen(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "getMaxGreen(): "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getMaxGreen(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "getMinBlue(): "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getMinGreen(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "getMaxBlue(): "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getMaxBlue(This)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

