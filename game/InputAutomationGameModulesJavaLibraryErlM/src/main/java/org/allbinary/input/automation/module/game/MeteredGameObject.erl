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
% package org.allbinary.input.automation.module.game
% import java.awt.image.BufferedImage
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps

-module('MeteredGameObject').
-allbinary_package('org.allbinary.input.automation.module.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements MeteredGameObjectInterface
-allbinary_implements(['MeteredGameObjectInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, ratios, undefined),
    erlang:put({This, good}, false),
    erlang:put({This, dropping}, false),
    allbinary_java:init_field(This, minX, undefined),
    allbinary_java:init_field(This, maxX, undefined),
    allbinary_java:init_field(This, y, undefined),
    allbinary_java:init_field(This, size, undefined),
    erlang:put({This, 'RATIOS_LABEL'}, "Ratios: "),
    erlang:put({This, 'IS_GOOD_LABEL'}, "isGood: "),
    erlang:put({This, 'IS_DROPPPING_LABEL'}, "isDropping: "),
    ok.


new(BufferedImage, MinX, MaxX, Y) when (is_tuple(BufferedImage) orelse BufferedImage =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BufferedImage, MinX, MaxX, Y),
    This.

'$init'(This, BufferedImage, MinX, MaxX, Y) when (is_tuple(BufferedImage) orelse BufferedImage =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setRatios(This, array:new(array:size(BufferedImage), {default, undefined})),
        (erlang:get({This, '$class'})):setMinX(This, MinX),
        (erlang:get({This, '$class'})):setMaxX(This, MaxX),
        (erlang:get({This, '$class'})):setY(This, Y),
        (erlang:get({This, '$class'})):setSize(This, (MaxX - MinX)),
        lists:foreach(fun(Index) ->
            Nominator = 'GraphicsAnalysisUtil':getNominator(array:get(Index, BufferedImage), (erlang:get({This, '$class'})):getMinX(This), (erlang:get({This, '$class'})):getMaxX(This), (erlang:get({This, '$class'})):getY(This)),
            array:set(Index, (Nominator / (erlang:get({This, '$class'})):getSize(This)), (erlang:get({This, '$class'})):getRatios(This))
        end, lists:seq(0, array:size(BufferedImage) - 1)),
        case ((fun(Target_N66446) -> (erlang:get({Target_N66446, '$class'})):doubleValue(Target_N66446) end)(array:get((array:size(BufferedImage) - 1), (erlang:get({This, '$class'})):getRatios(This))) > 0.93) of
            true ->
            (erlang:get({This, '$class'})):setGood(This, true);
            false ->
            (erlang:get({This, '$class'})):setGood(This, false)
        end,
        case ((fun(Target_N66565) -> (erlang:get({Target_N66565, '$class'})):doubleValue(Target_N66565) end)(array:get((array:size(BufferedImage) - 1), (erlang:get({This, '$class'})):getRatios(This))) < (fun(Target_N66613) -> (erlang:get({Target_N66613, '$class'})):doubleValue(Target_N66613) end)(array:get(0, (erlang:get({This, '$class'})):getRatios(This)))) of
            true ->
            (erlang:get({This, '$class'})):setDropping(This, true);
            false ->
            (erlang:get({This, '$class'})):setDropping(This, false)
        end.

isGood(This) ->
        erlang:get({This, good}).

setGood(This, Good) when is_boolean(Good) ->
        erlang:put({This, good}, Good).

isDropping(This) ->
        erlang:get({This, dropping}).

setDropping(This, Dropping) when is_boolean(Dropping) ->
        erlang:put({This, dropping}, Dropping).

getRatios(This) ->
        erlang:get({This, ratios}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        CommonSeps = 'CommonSeps':getInstance(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'RATIOS_LABEL'})),
        lists:foreach(fun(Index) ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67276) -> (erlang:get({Target_N67276, '$class'})):toString(Target_N67276) end)(array:get(Index, (erlang:get({This, '$class'})):getRatios(This)))),
            case (Index < (array:size((erlang:get({This, '$class'})):getRatios(This)) - 1)) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'COMMA_SEP'}));
                false -> ok
            end
        end, lists:seq(0, array:size((erlang:get({This, '$class'})):getRatios(This)) - 1)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'IS_GOOD_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isGood(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'IS_DROPPPING_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isDropping(This)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

setRatios(This, Ratios) when (is_tuple(Ratios) orelse Ratios =:= undefined) ->
        erlang:put({This, ratios}, Ratios).

getMinX(This) ->
        erlang:get({This, minX}).

setMinX(This, MinX) ->
        erlang:put({This, minX}, MinX).

getMaxX(This) ->
        erlang:get({This, maxX}).

setMaxX(This, MaxX) ->
        erlang:put({This, maxX}, MaxX).

getY(This) ->
        erlang:get({This, y}).

setY(This, Y) ->
        erlang:put({This, y}, Y).

getSize(This) ->
        erlang:get({This, size}).

setSize(This, Size) ->
        erlang:put({This, size}, Size).

