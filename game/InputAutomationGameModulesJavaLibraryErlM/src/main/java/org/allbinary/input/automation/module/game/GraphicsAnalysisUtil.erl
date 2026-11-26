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
% import java.awt.Color
% import java.awt.image.BufferedImage
% import org.allbinary.graphics.color.ColorCacheFactory
% import org.allbinary.graphics.color.ColorCacheable
% import org.allbinary.logic.util.cache.AutomaticCacheInterface

-module('GraphicsAnalysisUtil').
-allbinary_package('org.allbinary.input.automation.module.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'MAX'}, 122),
    ok.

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

% throws Exception
getNominator(BufferedImage, Min_x, Max_x, Y) ->
        try
        lists:foreach(fun(Index) ->
            ColorInteger = allbinary_java:to_string((erlang:get({BufferedImage, '$class'})):getRGB(BufferedImage, Index, (erlang:get({Y, '$class'})):intValue(Y))),
            AutomaticCacheInterface = 'ColorCacheFactory':getInstance(),
            ColorCacheable = (erlang:get({AutomaticCacheInterface, '$class'})):get(AutomaticCacheInterface, ColorInteger),
            Color = (erlang:get({ColorCacheable, '$class'})):getColor(ColorCacheable),
            case ((((erlang:get({Color, '$class'})):getRed(Color) < erlang:get(allbinary_java:static_key('GraphicsAnalysisUtil', 'MAX'))) andalso ((erlang:get({Color, '$class'})):getGreen(Color) < erlang:get(allbinary_java:static_key('GraphicsAnalysisUtil', 'MAX')))) andalso ((erlang:get({Color, '$class'})):getBlue(Color) < erlang:get(allbinary_java:static_key('GraphicsAnalysisUtil', 'MAX')))) of
                true ->
                ok;
                false ->
                throw({'$return', (Index - (erlang:get({Min_x, '$class'})):intValue(Min_x))})
            end
        end, lists:seq((erlang:get({Max_x, '$class'})):intValue(Max_x), (erlang:get({Min_x, '$class'})):intValue(Min_x) + 1, -1)),
        0.0
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

