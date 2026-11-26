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
% package org.allbinary.graphics.color

-module('BasicColorUtil').
-allbinary_package('org.allbinary.graphics.color').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'BasicColorUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'ZERO_ARRAY'}, array:new(0, {default, undefined})),
    erlang:put({This, 'ALPHA'}, 16#FF000000),
    erlang:put({This, isAlpha}, true),
    erlang:put({This, ffOpaque}, true),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('BasicColorUtil', instance)).

getRGB(This, Red, Green, Blue) when is_integer(Red), is_integer(Green), is_integer(Blue) ->
        erlang:put({local, ?MODULE, 'N65856', value}, 0),
        case erlang:get({This, isAlpha}) of
            true ->
            case erlang:get({This, ffOpaque}) of
                true ->
                erlang:put({local, ?MODULE, 'N65856', value}, erlang:get({This, 'ALPHA'}));
                false -> ok
            end;
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N65856', value}, (((Red bsl 16)) bor erlang:get({local, ?MODULE, 'N65856', value}))),
        erlang:put({local, ?MODULE, 'N65856', value}, (((Green bsl 8)) bor erlang:get({local, ?MODULE, 'N65856', value}))),
        erlang:put({local, ?MODULE, 'N65856', value}, (Blue bor erlang:get({local, ?MODULE, 'N65856', value}))),
        erlang:get({local, ?MODULE, 'N65856', value}).

getARGB(This, AlphaValue, R, G, B) when is_integer(AlphaValue), is_integer(R), is_integer(G), is_integer(B) ->
        (((((((AlphaValue bsl 24)) band erlang:get({This, 'ALPHA'}))) + ((((R bsl 16)) band 16#00FF0000))) + ((((G bsl 8)) band 16#0000FF00))) + ((B band 16#000000FF))).

get(This, AlphaValue, Color) when is_integer(AlphaValue), is_integer(Color) ->
        (((((AlphaValue bsl 24)) band erlang:get({This, 'ALPHA'}))) + Color).

invert(This, Color) when is_integer(Color) ->
        (((16#FFFFFF - Color)) bor erlang:get({This, 'ALPHA'})).

