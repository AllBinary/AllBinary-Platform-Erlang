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
% package org.allbinary.game.health
% import javax.microedition.khronos.opengles.GL10
% import javax.microedition.lcdui.Graphics
% import min3d.core.ColorBufferList
% import min3d.core.Number3dBufferList
% import min3d.objectPrimitives.Rectangle
% import min3d.vos.Number3d
% import org.allbinary.device.OpenGLESGraphics
% import org.allbinary.graphics.threed.min3d.renderer.Object3dProcessor
% import org.allbinary.graphics.threed.min3d.renderer.Object3dProcessorUtil
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.view.ViewPositionBase

-module('HealthBarThreedAnimation').
-allbinary_package('org.allbinary.game.health').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HealthBarAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HealthBarAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, rectangle, undefined),
    erlang:put({This, basicColorFactory}, 'BasicColorFactory':getInstance()),
    erlang:put({This, object3dProcessor}, (fun(Target_N67382) -> (erlang:get({Target_N67382, '$class'})):getInstanceObject3dProcessor(Target_N67382) end)('Object3dProcessorUtil':getInstance())),
    ok.


new(LayerInterface, Location) when is_integer(Location) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LayerInterface, Location),
    This.

'$init'(This, LayerInterface, Location) when is_integer(Location) ->
        'HealthBarAnimation':'$init'(This, LayerInterface, Location),
        init_fields(This),
        erlang:put({This, basicColor}, erlang:get({erlang:get({This, basicColorFactory}), 'GREEN'})),
        erlang:put({This, colorP}, (fun(Target_N66087) -> (erlang:get({Target_N66087, '$class'})):intValue(Target_N66087) end)(erlang:get({This, basicColor}))),
        erlang:put({This, rectangle}, 'Rectangle':new(0, 0, 1, 1, erlang:get({This, basicColor}))),
        (fun(Target_N66173) -> (erlang:get({Target_N66173, '$class'})):setDoubleSidedEnabled(Target_N66173, true) end)(erlang:get({This, rectangle})),
        (fun(Target_N66203) -> (erlang:get({Target_N66203, '$class'})):setNormalsEnabled(Target_N66203, false) end)(erlang:get({This, rectangle})),
        (fun(Target_N66233) -> (erlang:get({Target_N66233, '$class'})):setTexturesEnabled(Target_N66233, false) end)(erlang:get({This, rectangle})).

updateColor(This) ->
        ColorBufferList = (fun(Target_N66337) -> (erlang:get({Target_N66337, '$class'})):getColor4BufferList(Target_N66337) end)((fun(Target_N66344) -> (erlang:get({Target_N66344, '$class'})):getVertices(Target_N66344) end)(erlang:get({This, rectangle}))),
        Size = (erlang:get({ColorBufferList, '$class'})):size(ColorBufferList),
        erlang:put({local, ?MODULE, 'N66318', index}, Size),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66318', index}, erlang:get({local, ?MODULE, 'N66318', index}) - 1), erlang:get({local, ?MODULE, 'N66318', index}) end >= 0) of true ->
            (erlang:get({ColorBufferList, '$class'})):set(ColorBufferList, erlang:get({local, ?MODULE, 'N66318', index}), erlang:get({This, basicColor})),
            Loop();
        false -> ok end end)().

updateSize(This) ->
        Number3dBufferList = (fun(Target_N66567) -> (erlang:get({Target_N66567, '$class'})):getPointsOnFacesNumber3dBufferList(Target_N66567) end)((fun(Target_N66574) -> (erlang:get({Target_N66574, '$class'})):getVertices(Target_N66574) end)(erlang:get({This, rectangle}))),
        Width = erlang:get({This, x2}),
        Height = (erlang:get({This, thickness}) * 2),
        SegsH = 1,
        SegsW = 1,
        erlang:put({local, ?MODULE, 'N66541', row}, 0),
        erlang:put({local, ?MODULE, 'N66541', col}, 0),
        W = float((Width div SegsW)),
        H = float((Height div SegsH)),
        Width5 = (float(Width) / 2.0),
        Height5 = (float(Height) / 2.0),
        erlang:put({local, ?MODULE, 'N66541', index}, 0),
        lists:foreach(fun(Row) ->
            lists:foreach(fun(Col) ->
                (erlang:get({Number3dBufferList, '$class'})):set(Number3dBufferList, allbinary_java:first(erlang:get({local, ?MODULE, 'N66541', index}), erlang:put({local, ?MODULE, 'N66541', index}, erlang:get({local, ?MODULE, 'N66541', index}) + 1)), ((float(erlang:get({local, ?MODULE, 'N66541', col})) * W) - Width5), ((float(erlang:get({local, ?MODULE, 'N66541', row})) * H) - Height5), 0.0)
            end, lists:seq(0, SegsW))
        end, lists:seq(0, SegsH)).

onHealthChange(This, NewX2) when is_integer(NewX2) ->
        'HealthBarAnimation':onHealthChange(This, NewX2),
        (erlang:get({This, '$class'})):updateColor(This),
        (erlang:get({This, '$class'})):updateSize(This);
onHealthChange(This, Argument1) ->
    'HealthBarAnimation':onHealthChange(This, Argument1).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        OpenGLESGraphics = Graphics,
        Gl = (erlang:get({OpenGLESGraphics, '$class'})):getGl10(OpenGLESGraphics),
        ViewPosition = (fun(Target_N67551) -> (erlang:get({Target_N67551, '$class'})):getViewPosition(Target_N67551) end)(erlang:get({This, allbinaryLayer})),
        PositionNumber3d = (fun(Target_N67604) -> (erlang:get({Target_N67604, '$class'})):getPosition(Target_N67604) end)(erlang:get({This, rectangle})),
        erlang:put({PositionNumber3d, x}, (-float((erlang:get({ViewPosition, '$class'})):getX(ViewPosition)))),
        erlang:put({PositionNumber3d, z}, (-float((erlang:get({ViewPosition, '$class'})):getY(ViewPosition)))),
        erlang:put({PositionNumber3d, y}, ((erlang:get({ViewPosition, '$class'})):getZ(ViewPosition) + (fun(Target_N67802) -> (erlang:get({Target_N67802, '$class'})):getHeight(Target_N67802) end)(erlang:get({This, allbinaryLayer})))),
        (fun(Target_N67827) -> (erlang:get({Target_N67827, '$class'})):drawObject(Target_N67827, Gl, erlang:get({This, rectangle})) end)(erlang:get({This, object3dProcessor}));
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'HealthBarAnimation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

