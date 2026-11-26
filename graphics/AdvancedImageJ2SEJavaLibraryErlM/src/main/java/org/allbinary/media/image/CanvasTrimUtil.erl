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
% import java.io.IOException
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil

-module('CanvasTrimUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CanvasTrimUtil':new()),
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
        erlang:get(allbinary_java:static_key('CanvasTrimUtil', instance)).

% throws IOException
process(This, ImageProcessorInput, CutCanvasFromLeftReduction, CutCanvasFromTopReduction, CutCanvasFromRightReduction, CutCanvasFromBottomReduction, Visitor) when is_integer(CutCanvasFromLeftReduction), is_integer(CutCanvasFromTopReduction), is_integer(CutCanvasFromRightReduction), is_integer(CutCanvasFromBottomReduction) ->
        BufferedImageArray = (erlang:get({ImageProcessorInput, '$class'})):getBufferedImageArray(ImageProcessorInput),
        erlang:put({local, ?MODULE, 'N65909', subBufferedImageArray}, array:new(array:size(BufferedImageArray), {default, undefined})),
        Size = array:size(BufferedImageArray),
        erlang:put({local, ?MODULE, 'N65909', bufferedImage}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65909', bufferedImage}, array:get(Index, BufferedImageArray)),
            erlang:put({local, ?MODULE, 'N65909', subBufferedImageArray}, array:set(Index, (fun(Target_N66191) -> (erlang:get({Target_N66191, '$class'})):getSubimage(Target_N66191, CutCanvasFromLeftReduction, CutCanvasFromTopReduction, (((fun(Target_N66232) -> (erlang:get({Target_N66232, '$class'})):getWidth(Target_N66232) end)(erlang:get({local, ?MODULE, 'N65909', bufferedImage})) - CutCanvasFromLeftReduction) - CutCanvasFromRightReduction), (((fun(Target_N66274) -> (erlang:get({Target_N66274, '$class'})):getHeight(Target_N66274) end)(erlang:get({local, ?MODULE, 'N65909', bufferedImage})) - CutCanvasFromTopReduction) - CutCanvasFromBottomReduction)) end)(erlang:get({local, ?MODULE, 'N65909', bufferedImage})), erlang:get({local, ?MODULE, 'N65909', subBufferedImageArray}))),
            (erlang:get({Visitor, '$class'})):visit(Visitor, array:get(Index, erlang:get({local, ?MODULE, 'N65909', subBufferedImageArray})), erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'}), Index)
        end, lists:seq(0, Size - 1)).

