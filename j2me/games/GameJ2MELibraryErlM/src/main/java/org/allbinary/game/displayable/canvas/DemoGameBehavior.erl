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
% package org.allbinary.game.displayable.canvas
% import org.allbinary.game.GameTypeFactory
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonStrings

-module('DemoGameBehavior').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'DemoGameBehavior':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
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
        erlang:get(allbinary_java:static_key('DemoGameBehavior', instance)).

% throws Exception
init(This) ->
        ok.

pause(This, AllBinaryGameCanvas) ->
        ok.

unPause(This, AllBinaryGameCanvas) ->
        ok.

% throws Exception
updateTouch(This, AllBinaryGameCanvas) ->
        ok.

% throws Exception
updateScreenButtonPaintable(This, AllBinaryGameCanvas) ->
        (erlang:get({AllBinaryGameCanvas, '$class'})):setTouchPaintableP(AllBinaryGameCanvas, 'NullPaintable':getInstance()).

% throws Exception
setGameState(This, AllBinaryGameCanvas) ->
        ok.

removeAllGameKeyInputListeners(This, AllBinaryGameCanvas) ->
        ok.

% throws Exception
updateEndGameProcessor(This, AllBinaryGameCanvas) ->
        ok.

% throws Exception
buildGame(This, AllBinaryGameCanvas) ->
        ok.

% throws Exception
run(This, AllBinaryGameCanvas) ->
        CommonStrings = 'CommonStrings':getInstance(),
        (fun(Target_N66484) -> (erlang:get({Target_N66484, '$class'})):putF(Target_N66484, (fun(Target_N66504) -> (erlang:get({Target_N66504, '$class'})):toString(Target_N66504) end)(erlang:get({'GameTypeFactory':getInstance(), 'BOT'})), This, erlang:get({CommonStrings, 'RUN'})) end)(erlang:get({This, logUtil})).

% throws Exception
setHighScore(This, AbeClientInformation, AllBinaryGameCanvas, Name, Score, AutoSubmit, IsLast) when (is_list(Name) orelse Name =:= undefined), is_integer(Score), is_boolean(AutoSubmit), is_boolean(IsLast) ->
        ok.

