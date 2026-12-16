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
% package org.allbinary.game.layer.geographic.map
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.NullImage
% import org.allbinary.graphics.Anchor
% import org.allbinary.image.PaintableToImageUtil
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.view.ViewPositionBase

-module('ImageMiniMapLayer').
-allbinary_package('org.allbinary.game.layer.geographic.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['MiniMapLayer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MiniMapLayer', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'image_pImageMiniMapLayer'}, erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))),
    erlang:put({This, 'anchor_pImageMiniMapLayer'}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    ok.


new(GeographicMapInterface, ViewPosition) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GeographicMapInterface, ViewPosition),
    This.

'$init'(This, GeographicMapInterface, ViewPosition) ->
        'MiniMapLayer':'$init'(This, GeographicMapInterface, ViewPosition),
        init_fields(This).

% throws Exception
init(This) ->
        AWidth = (fun(Target_N65959) -> (erlang:get({Target_N65959, '$class'})):getWidth(Target_N65959) end)(erlang:get({This, allBinaryTiledLayer})),
        AHeight = (fun(Target_N66001) -> (erlang:get({Target_N66001, '$class'})):getHeight(Target_N66001) end)(erlang:get({This, allBinaryTiledLayer})),
        erlang:put({This, 'image_pImageMiniMapLayer'}, 'PaintableToImageUtil':getImage(erlang:get({This, allBinaryTiledLayer}), AWidth, AHeight)).

paint(This, Graphics) ->
        (erlang:get({Graphics, '$class'})):drawImage(Graphics, erlang:get({This, 'image_pImageMiniMapLayer'}), erlang:get({This, x}), erlang:get({This, y}), erlang:get({This, 'anchor_pImageMiniMapLayer'})),
        (erlang:get({This, '$class'})):paintDots(This, Graphics).

