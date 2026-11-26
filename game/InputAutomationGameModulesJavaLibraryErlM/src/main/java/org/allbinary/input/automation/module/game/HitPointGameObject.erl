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

-module('HitPointGameObject').
-allbinary_package('org.allbinary.input.automation.module.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements HitPointGameObjectInterface
-allbinary_super(['MeteredGameObject']).
-allbinary_implements(['HitPointGameObjectInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MeteredGameObject', Function, Arguments).

init_fields(This) ->
    erlang:put({This, damaged}, false),
    erlang:put({This, closeDeath}, false),
    erlang:put({This, 'HP_LABEL'}, "HP: "),
    erlang:put({This, 'IS_DAMAGED_LABEL'}, "isDamaged: "),
    erlang:put({This, 'IS_CLOSE_DEATH_LABEL'}, "isCloseDeath: "),
    ok.


new(BufferedImage, MinX, MaxX, Y) when (is_tuple(BufferedImage) orelse BufferedImage =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BufferedImage, MinX, MaxX, Y),
    This.

'$init'(This, BufferedImage, MinX, MaxX, Y) when (is_tuple(BufferedImage) orelse BufferedImage =:= undefined) ->
        'MeteredGameObject':'$init'(This, BufferedImage, MinX, MaxX, Y),
        init_fields(This),
        case ((fun(Target_N65924) -> (erlang:get({Target_N65924, '$class'})):doubleValue(Target_N65924) end)(array:get((array:size(BufferedImage) - 1), (erlang:get({This, '$class'})):getRatios(This))) < 1.0) of
            true ->
            (erlang:get({This, '$class'})):setDamaged(This, true);
            false ->
            (erlang:get({This, '$class'})):setDamaged(This, false)
        end,
        case ((fun(Target_N66043) -> (erlang:get({Target_N66043, '$class'})):doubleValue(Target_N66043) end)(array:get((array:size(BufferedImage) - 1), (erlang:get({This, '$class'})):getRatios(This))) > 0.25) of
            true ->
            erlang:put({This, closeDeath}, false);
            false ->
            erlang:put({This, closeDeath}, true)
        end.

isMoreThan(This, AFloat) when is_number(AFloat) ->
        try
        case ((fun(Target_N66275) -> (erlang:get({Target_N66275, '$class'})):doubleValue(Target_N66275) end)(array:get((array:size((erlang:get({This, '$class'})):getRatios(This)) - 1), (erlang:get({This, '$class'})):getRatios(This))) > AFloat) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
isMoreThan(This, Argument1) ->
    'MeteredGameObject':isMoreThan(This, Argument1).

isCloseDeath(This) ->
        erlang:get({This, closeDeath}).

setCloseDeath(This, CloseDeath) when is_boolean(CloseDeath) ->
        erlang:put({This, closeDeath}, CloseDeath);
setCloseDeath(This, Argument1) ->
    'MeteredGameObject':setCloseDeath(This, Argument1).

isDamaged(This) ->
        erlang:get({This, damaged}).

setDamaged(This, Damaged) when is_boolean(Damaged) ->
        erlang:put({This, damaged}, Damaged);
setDamaged(This, Argument1) ->
    'MeteredGameObject':setDamaged(This, Argument1).

toString(This) ->
        CommonSeps = 'CommonSeps':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'HP_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'MeteredGameObject':toString(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'IS_DAMAGED_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isDamaged(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'IS_CLOSE_DEATH_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isCloseDeath(This)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

