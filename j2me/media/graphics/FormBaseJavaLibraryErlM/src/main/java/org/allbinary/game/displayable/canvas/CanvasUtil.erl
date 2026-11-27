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
% package org.allbinary.game.displayable.canvas
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.string.CommonPhoneStrings

-module('CanvasUtil').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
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

getKeyName(Key) when is_integer(Key) ->
        try
        CommonPhoneStrings = 'CommonPhoneStrings':getInstance(),
        case (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'UP'))) of
            true ->
            throw({'$return', erlang:get({CommonPhoneStrings, 'UP'})});
            false ->
            case (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN'))) of
            true ->
            throw({'$return', erlang:get({CommonPhoneStrings, 'DOWN'})});
            false ->
            case (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT'))) of
            true ->
            throw({'$return', erlang:get({CommonPhoneStrings, 'RIGHT'})});
            false ->
            case (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT'))) of
            true ->
            throw({'$return', erlang:get({CommonPhoneStrings, 'LEFT'})});
            false ->
            case (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'FIRE'))) of
            true ->
            throw({'$return', erlang:get({CommonPhoneStrings, 'FIRE'})});
            false -> ok
        end
        end
        end
        end
        end,
        "UNKNOWN KEY"
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

