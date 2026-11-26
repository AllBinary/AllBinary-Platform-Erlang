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
% package org.allbinary.thread
% import org.allbinary.J2MEUtil
% import org.allbinary.canvas.RunnableCanvas
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.displayable.canvas.DemoCanvas
% import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface
% import org.allbinary.game.displayable.canvas.RunnableCanvasSingleThreadStartRunnable
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings

-module('ThreadFactoryUtil').
-allbinary_package('org.allbinary.thread').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ThreadFactoryUtil':new()),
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
        erlang:get(allbinary_java:static_key('ThreadFactoryUtil', instance)).

getInstanceGameCanvasRunnable(This, Runnable) ->
        (erlang:get({This, '$class'})):getInstanceType(This, Runnable, (erlang:get({Runnable, '$class'})):getType(Runnable)).

getInstanceForRunnable(This, Runnable) ->
        (erlang:get({This, '$class'})):getInstanceType(This, Runnable, (erlang:get({Runnable, '$class'})):getType(Runnable)).

getInstanceType(This, Runnable, Type) when is_integer(Type) ->
        CommonStrings = 'CommonStrings':getInstance(),
        case 'J2MEUtil':isHTML() of
            true ->
            case ((Type =:= erlang:get(allbinary_java:static_key('DemoCanvas', 'TYPE'))) orelse (Type =:= erlang:get(allbinary_java:static_key('AllBinaryGameCanvas', 'TYPE')))) of
                true ->
                DemoGameSingleThreadStartRunnable = 'RunnableCanvasSingleThreadStartRunnable':new(Runnable),
                'PreLogUtil':put((fun(Target_N66720) -> (erlang:get({Target_N66720, '$class'})):toString(Target_N66720) end)((fun(Target_N66727) -> (erlang:get({Target_N66727, '$class'})):append(Target_N66727, (fun(Target_N66763) -> (erlang:get({Target_N66763, '$class'})):toString(Target_N66763, Runnable) end)('StringUtil':getInstance())) end)((fun(Target_N66734) -> (erlang:get({Target_N66734, '$class'})):append(Target_N66734, "Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: ") end)('StringMaker':new()))), This, erlang:get({CommonStrings, 'CONSTRUCTOR'})),
                erlang:put({local, ?MODULE, 'N66270', primaryThreadPool}, 'PrimaryThreadPool':getInstance()),
                (fun(Target_N66876) -> (erlang:get({Target_N66876, '$class'})):runTask(Target_N66876, DemoGameSingleThreadStartRunnable) end)(erlang:get({local, ?MODULE, 'N66270', primaryThreadPool}));
                false ->
                'PreLogUtil':put((fun(Target_N66443) -> (erlang:get({Target_N66443, '$class'})):toString(Target_N66443) end)((fun(Target_N66450) -> (erlang:get({Target_N66450, '$class'})):append(Target_N66450, (fun(Target_N66486) -> (erlang:get({Target_N66486, '$class'})):toString(Target_N66486, Runnable) end)('StringUtil':getInstance())) end)((fun(Target_N66457) -> (erlang:get({Target_N66457, '$class'})):append(Target_N66457, "Using Pseudo Thread for Runnable under PlayN/HTML5: ") end)('StringMaker':new()))), This, erlang:get({CommonStrings, 'CONSTRUCTOR'})),
                erlang:put({local, ?MODULE, 'N66270', primaryThreadPool}, 'PrimaryThreadPool':getInstance()),
                (fun(Target_N66592) -> (erlang:get({Target_N66592, '$class'})):runTask(Target_N66592, Runnable) end)(erlang:get({local, ?MODULE, 'N66270', primaryThreadPool}))
            end;
            false -> ok
        end,
        Thread = 'Thread':new(Runnable, (erlang:get({Runnable, '$class'})):toString(Runnable)),
        (fun(Target_N66986) -> (erlang:get({Target_N66986, '$class'})):putF(Target_N66986, (erlang:get({Thread, '$class'})):toString(Thread), This, erlang:get({CommonStrings, 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        Thread.

start(This, Thread) ->
        (erlang:get({Thread, '$class'})):start(Thread).

