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
% package org.allbinary.animation.vector
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.graphics.color.BasicColor

-module('AdjustedCircleAnimation').
-allbinary_package('org.allbinary.animation.vector').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CircleAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CircleAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'xAdjustment_pAdjustedCircleAnimation', 0),
    allbinary_java:init_field(This, 'yAdjustment_pAdjustedCircleAnimation', 0),
    ok.


createAnimation(Width, Height, XAdjustment, YAdjustment, BasicColor) when is_integer(Width), is_integer(Height), is_integer(XAdjustment), is_integer(YAdjustment) ->
        AdjustedCircleAnimation = 'AdjustedCircleAnimation':new(Width, Height, BasicColor),
        (erlang:get({AdjustedCircleAnimation, '$class'})):initXY(AdjustedCircleAnimation, XAdjustment, YAdjustment),
        AdjustedCircleAnimation;
createAnimation(Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'CircleAnimation':createAnimation(Argument1, Argument2, Argument3, Argument4, Argument5).

createW(Width, Height, InnerWidth, BasicColor) when is_integer(Width), is_integer(Height), is_integer(InnerWidth) ->
        AdjustedCircleAnimation = 'AdjustedCircleAnimation':new(Width, Height, BasicColor),
        (erlang:get({AdjustedCircleAnimation, '$class'})):init(AdjustedCircleAnimation, InnerWidth),
        AdjustedCircleAnimation;
createW(Argument1, Argument2, Argument3, Argument4) ->
    'CircleAnimation':createW(Argument1, Argument2, Argument3, Argument4).

new(Width, Height, BasicColor) when is_integer(Width), is_integer(Height) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Width, Height, BasicColor),
    This.

'$init'(This, Width, Height, BasicColor) when is_integer(Width), is_integer(Height) ->
        'CircleAnimation':'$init'(This, Width, Height, BasicColor),
        init_fields(This).

initXY(This, XAdjustment, YAdjustment) when is_integer(XAdjustment), is_integer(YAdjustment) ->
        erlang:put({This, 'xAdjustment_pAdjustedCircleAnimation'}, XAdjustment),
        erlang:put({This, 'yAdjustment_pAdjustedCircleAnimation'}, YAdjustment);
initXY(This, Argument1, Argument2) ->
    'CircleAnimation':initXY(This, Argument1, Argument2).

init(This, InnerWidth) when is_integer(InnerWidth) ->
        case 'AndroidUtil':isAndroid() of
            true ->
            WidthPortion = ((((((InnerWidth div 3)) * 10)) div 7)),
            erlang:put({This, 'xAdjustment_pAdjustedCircleAnimation'}, (-(((erlang:get({This, width}) bsr 1)) - WidthPortion))),
            erlang:put({This, 'yAdjustment_pAdjustedCircleAnimation'}, erlang:get({This, 'xAdjustment_pAdjustedCircleAnimation'}));
            false ->
            erlang:put({This, 'xAdjustment_pAdjustedCircleAnimation'}, (-(((erlang:get({This, width}) bsr 1)) - InnerWidth))),
            erlang:put({This, 'yAdjustment_pAdjustedCircleAnimation'}, erlang:get({This, 'xAdjustment_pAdjustedCircleAnimation'}))
        end;
init(This, Argument1) ->
    'CircleAnimation':init(This, Argument1).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N66829) -> (erlang:get({Target_N66829, '$class'})):setBasicColorP3(Target_N66829, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This), (erlang:get({This, '$class'})):getColor(This)) end)(erlang:get({This, basicSetColorUtil})),
        (erlang:get({Graphics, '$class'})):drawArc(Graphics, (X + erlang:get({This, 'xAdjustment_pAdjustedCircleAnimation'})), (Y + erlang:get({This, 'yAdjustment_pAdjustedCircleAnimation'})), erlang:get({This, width}), erlang:get({This, height}), 0, erlang:get({This, 'TOTAL_ANGLE'}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'CircleAnimation':paintXY(This, Argument1, Argument2, Argument3).

