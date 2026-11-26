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
% package org.allbinary.layer
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings

-module('Layer').
-allbinary_package('org.allbinary.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'ID'}, (fun(Target_N65830) -> (erlang:get({Target_N65830, '$class'})):getAt(Target_N65830, 0) end)('SmallIntegerSingletonFactory':getInstance())),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, x, 0),
    allbinary_java:init_field(This, y, 0),
    erlang:put({This, z}, 3),
    allbinary_java:init_field(This, width, 0),
    allbinary_java:init_field(This, height, 0),
    erlang:put({This, visible}, true),
    ok.


new(Width, Height) when is_integer(Width), is_integer(Height) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Width, Height),
    This.

'$init'(This, Width, Height) when is_integer(Width), is_integer(Height) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setLayerWidth(This, Width),
        (erlang:get({This, '$class'})):setLayerHeight(This, Height).

setPosition(This, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        erlang:put({This, x}, X),
        erlang:put({This, y}, Y),
        erlang:put({This, z}, Z).

moveDXY(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        erlang:put({This, x}, (erlang:get({This, x}) + Dx)),
        erlang:put({This, y}, (erlang:get({This, y}) + Dy)).

moveDXYZ(This, Dx, Dy, Dz) when is_integer(Dx), is_integer(Dy), is_integer(Dz) ->
        erlang:put({This, x}, (erlang:get({This, x}) + Dx)),
        erlang:put({This, y}, (erlang:get({This, y}) + Dy)),
        erlang:put({This, z}, (erlang:get({This, z}) + Dz)).

getXP(This) ->
        erlang:get({This, x}).

getYP(This) ->
        erlang:get({This, y}).

getZP(This) ->
        erlang:get({This, z}).

getWidth(This) ->
        erlang:get({This, width}).

getHeight(This) ->
        erlang:get({This, height}).

getDepth(This) ->
        0.

setVisible(This, Visible) when is_boolean(Visible) ->
        erlang:put({This, visible}, Visible).

isVisible(This) ->
        erlang:get({This, visible}).

paint(This, Graphics) ->
        CommonStrings = 'CommonStrings':getInstance(),
        CanvasStrings = 'CanvasStrings':getInstance(),
        (fun(Target_N67049) -> (erlang:get({Target_N67049, '$class'})):putF(Target_N67049, erlang:get({CommonStrings, 'NOT_IMPLEMENTED'}), This, erlang:get({CanvasStrings, 'PAINT'})) end)(erlang:get({This, logUtil})).

setLayerWidth(This, Width) when is_integer(Width) ->
        case (Width < 0) of
            true ->
            erlang:error({'IllegalArgumentException'});
            false -> ok
        end,
        erlang:put({This, width}, Width).

setLayerHeight(This, Height) when is_integer(Height) ->
        case (Height < 0) of
            true ->
            erlang:error({'IllegalArgumentException'});
            false -> ok
        end,
        erlang:put({This, height}, Height).

toStringAppend(This, StringBuffer) ->
        ok.

