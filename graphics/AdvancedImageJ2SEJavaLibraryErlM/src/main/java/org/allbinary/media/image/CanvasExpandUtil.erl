% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.media.image
% import java.awt.image.BufferedImage
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil

-module('CanvasExpandUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CanvasExpandUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, stringUtil}, 'StringUtil':getInstance()),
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
        erlang:get(allbinary_java:static_key('CanvasExpandUtil', instance)).

% throws Exception
process(This, ImageProcessorInput, IncreaseX, IncreaseY, Visitor) when is_integer(IncreaseX), is_integer(IncreaseY) ->
        ImageUtil = 'ImageUtil':getInstance(),
        BufferedImageArray = (erlang:get({ImageProcessorInput, '$class'})):getBufferedImageArray(ImageProcessorInput),
        erlang:put({local, ?MODULE, 'N65889', subBufferedImageArray}, array:new(array:size(BufferedImageArray), {default, undefined})),
        Size = array:size(BufferedImageArray),
        erlang:put({local, ?MODULE, 'N65889', bufferedImage}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65889', bufferedImage}, array:get(Index, BufferedImageArray)),
            erlang:put({local, ?MODULE, 'N65889', subBufferedImageArray}, array:set(Index, (erlang:get({ImageUtil, '$class'})):createBufferedImage(ImageUtil, erlang:get({local, ?MODULE, 'N65889', bufferedImage}), ((fun(Target_N66250) -> (erlang:get({Target_N66250, '$class'})):getWidth(Target_N66250) end)(erlang:get({local, ?MODULE, 'N65889', bufferedImage})) + IncreaseX), ((fun(Target_N66279) -> (erlang:get({Target_N66279, '$class'})):getHeight(Target_N66279) end)(erlang:get({local, ?MODULE, 'N65889', bufferedImage})) + IncreaseY), false), erlang:get({local, ?MODULE, 'N65889', subBufferedImageArray}))),
            (erlang:get({Visitor, '$class'})):visit(Visitor, array:get(Index, erlang:get({local, ?MODULE, 'N65889', subBufferedImageArray})), erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'}), Index)
        end, lists:seq(0, Size - 1)).

