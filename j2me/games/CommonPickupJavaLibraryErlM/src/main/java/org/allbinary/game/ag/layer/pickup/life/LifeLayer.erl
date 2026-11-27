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
% package org.allbinary.game.ag.layer.pickup.life
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.ag.life.Life
% import org.allbinary.game.ag.life.LifeVisitorInterface
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.view.ViewPosition

-module('LifeLayer').
-allbinary_package('org.allbinary.game.ag.layer.pickup.life').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements LifeVisitorInterface
-allbinary_super(['AllBinaryLayer']).
-allbinary_implements(['LifeVisitorInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryLayer', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AllBinaryLayer':'$init'(This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), 'GameRectangle':new(erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'}), 0, 0), 'ViewPosition':getInstanceD()),
        init_fields(This).

paint(This, Graphics) ->
        ok.

visit(This, LifeInterface) ->
        (erlang:get({LifeInterface, '$class'})):add(LifeInterface, 1).

