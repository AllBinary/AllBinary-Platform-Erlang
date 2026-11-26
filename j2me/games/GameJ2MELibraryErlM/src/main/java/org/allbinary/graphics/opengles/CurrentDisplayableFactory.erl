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
% package org.allbinary.graphics.opengles
% import javax.microedition.lcdui.Displayable
% import org.allbinary.J2MEUtil
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.displayable.canvas.DemoCanvas
% import org.allbinary.game.displayable.canvas.GameInputMappingCanvas
% import org.allbinary.game.displayable.canvas.GameInputMappingInstructionsCanvas
% import org.allbinary.game.displayable.canvas.GameRunnable
% import org.allbinary.game.displayable.canvas.NullDisplayable
% import org.allbinary.game.displayable.canvas.NullWaitGameRunnable
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.score.displayable.HighScoresCanvas
% import org.allbinary.graphics.GraphicsStrings
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.NullRunnable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('CurrentDisplayableFactory').
-allbinary_package('org.allbinary.graphics.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CurrentDisplayableFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, canvasStrings}, 'CanvasStrings':getInstance()),
    erlang:put({This, stringUtil}, 'StringUtil':getInstance()),
    erlang:put({This, 'SET_DISPLAYABLE'}, "setDisplayable"),
    erlang:put({This, 'SET_RUNNABLE'}, "setRunnable"),
    erlang:put({This, 'CLEAR_RUNNABLE'}, "clearRunnable"),
    erlang:put({This, 'SET_USED_RUNNABLE'}, "setUsedRunnable"),
    erlang:put({This, 'RUNNABLE'}, "Runnable: "),
    erlang:put({This, 'RUNNABLE_WAS_ALREADY_IN_USE'}, "Runnable was already in use: "),
    erlang:put({This, 'DEFAULT_CHILD_NAME_LIST'}, 'BasicArrayListD':new()),
    erlang:put({This, displayable}, 'NullDisplayable':getInstance()),
    erlang:put({This, openGlReadydisplayable}, 'NullDisplayable':getInstance()),
    erlang:put({This, runnable}, 'NullWaitGameRunnable':getInstance()),
    erlang:put({This, usedRunnable}, 'NullWaitGameRunnable':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('CurrentDisplayableFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (fun(Target_N67009) -> (erlang:get({Target_N67009, '$class'})):add(Target_N67009, erlang:get({erlang:get({This, canvasStrings}), 'ABOUT'})) end)(erlang:get({This, 'DEFAULT_CHILD_NAME_LIST'})),
        (fun(Target_N67054) -> (erlang:get({Target_N67054, '$class'})):add(Target_N67054, erlang:get({erlang:get({This, canvasStrings}), 'OPTIONS'})) end)(erlang:get({This, 'DEFAULT_CHILD_NAME_LIST'})),
        (fun(Target_N67099) -> (erlang:get({Target_N67099, '$class'})):add(Target_N67099, erlang:get(allbinary_java:static_key('GameInputMappingCanvas', 'NAME'))) end)(erlang:get({This, 'DEFAULT_CHILD_NAME_LIST'})),
        (fun(Target_N67141) -> (erlang:get({Target_N67141, '$class'})):add(Target_N67141, erlang:get(allbinary_java:static_key('GameInputMappingInstructionsCanvas', 'NAME'))) end)(erlang:get({This, 'DEFAULT_CHILD_NAME_LIST'})),
        (fun(Target_N67183) -> (erlang:get({Target_N67183, '$class'})):add(Target_N67183, erlang:get(allbinary_java:static_key('HighScoresCanvas', 'NAME'))) end)(erlang:get({This, 'DEFAULT_CHILD_NAME_LIST'})).

setMyCanvas(This, Displayable) ->
        try
        case allbinary_java:instance_of(erlang:get({This, displayable}), 'MyCanvas') of
            true ->
            case (erlang:get({Displayable, '$class'})):hasChild(Displayable, erlang:get({This, displayable})) of
                true ->
                'PreLogUtil':put((fun(Target_N67345) -> (erlang:get({Target_N67345, '$class'})):toString(Target_N67345) end)((fun(Target_N67352) -> (erlang:get({Target_N67352, '$class'})):append(Target_N67352, (fun(Target_N67388) -> (erlang:get({Target_N67388, '$class'})):toString(Target_N67388, Displayable) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N67359) -> (erlang:get({Target_N67359, '$class'})):append(Target_N67359, "Child Displayable is already set for: ") end)('StringMaker':new()))), This, erlang:get({This, 'SET_DISPLAYABLE'})),
                throw({'$return', ok});
                false -> ok
            end;
            false -> ok
        end,
        (erlang:get({This, '$class'})):setDisplayable(This, Displayable)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setDisplayable(This, Displayable) ->
        erlang:put({This, displayable}, Displayable),
        (erlang:get({This, '$class'})):setOpenGlReadydisplayable(This, Displayable).

setOpenGlReadydisplayable(This, OpenGlReadydisplayable) ->
        erlang:put({This, openGlReadydisplayable}, OpenGlReadydisplayable),
        (erlang:get({This, '$class'})):update(This).

getOpenGlReadydisplayable(This) ->
        erlang:get({This, openGlReadydisplayable}).

setRunnable(This, Runnable) ->
        'PreLogUtil':put((fun(Target_N67799) -> (erlang:get({Target_N67799, '$class'})):toString(Target_N67799) end)((fun(Target_N67806) -> (erlang:get({Target_N67806, '$class'})):append(Target_N67806, (fun(Target_N67849) -> (erlang:get({Target_N67849, '$class'})):toString(Target_N67849, Runnable) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N67813) -> (erlang:get({Target_N67813, '$class'})):append(Target_N67813, erlang:get({This, 'RUNNABLE'})) end)('StringMaker':new()))), This, erlang:get({This, 'SET_RUNNABLE'})),
        erlang:put({This, runnable}, Runnable),
        case (erlang:get({This, usedRunnable}) =/= erlang:get({This, runnable})) of
            true ->
            (erlang:get({This, '$class'})):update(This);
            false ->
            'PreLogUtil':put((fun(Target_N67982) -> (erlang:get({Target_N67982, '$class'})):toString(Target_N67982) end)((fun(Target_N67989) -> (erlang:get({Target_N67989, '$class'})):append(Target_N67989, (fun(Target_N68032) -> (erlang:get({Target_N68032, '$class'})):toString(Target_N68032, Runnable) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N67996) -> (erlang:get({Target_N67996, '$class'})):append(Target_N67996, erlang:get({This, 'RUNNABLE_WAS_ALREADY_IN_USE'})) end)('StringMaker':new()))), This, erlang:get({This, 'SET_RUNNABLE'}))
        end.

clearRunnable(This) ->
        'PreLogUtil':put((fun(Target_N68183) -> (erlang:get({Target_N68183, '$class'})):toString(Target_N68183) end)((fun(Target_N68190) -> (erlang:get({Target_N68190, '$class'})):append(Target_N68190, (fun(Target_N68233) -> (erlang:get({Target_N68233, '$class'})):toString(Target_N68233, 'NullRunnable':getInstance()) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N68197) -> (erlang:get({Target_N68197, '$class'})):append(Target_N68197, erlang:get({This, 'RUNNABLE'})) end)('StringMaker':new()))), This, erlang:get({This, 'CLEAR_RUNNABLE'})),
        (erlang:get({This, '$class'})):setUsedRunnable(This, 'NullWaitGameRunnable':getInstance()).

update(This) ->
        begin % synchronized
            CommonSeps = 'CommonSeps':getInstance(),
            Features = 'Features':getInstance(),
            StringMaker = 'StringMaker':new(),
            (erlang:get({StringMaker, '$class'})):append(StringMaker, (fun(Target_N68524) -> (erlang:get({Target_N68524, '$class'})):toString(Target_N68524, erlang:get({This, openGlReadydisplayable})) end)(erlang:get({This, stringUtil}))),
            case (erlang:get(allbinary_java:static_key('SWTUtil', isSWT)) andalso (not (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})))) of
                true ->
                'PreLogUtil':put((fun(Target_N69465) -> (erlang:get({Target_N69465, '$class'})):toString(Target_N69465) end)((fun(Target_N69472) -> (erlang:get({Target_N69472, '$class'})):append(Target_N69472, (fun(Target_N69592) -> (erlang:get({Target_N69592, '$class'})):toString(Target_N69592, 'NullRunnable':getInstance()) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N69479) -> (erlang:get({Target_N69479, '$class'})):append(Target_N69479, erlang:get({This, 'RUNNABLE'})) end)((fun(Target_N69486) -> (erlang:get({Target_N69486, '$class'})):append(Target_N69486, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N69493) -> (erlang:get({Target_N69493, '$class'})):append(Target_N69493, erlang:get(allbinary_java:static_key('SWTUtil', 'SWT'))) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({CommonSeps, 'SPACE'}))))))), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})),
                (erlang:get({This, '$class'})):setUsedRunnable(This, 'NullWaitGameRunnable':getInstance());
                false ->
                case 'J2MEUtil':isHTML() of
                true ->
                'PreLogUtil':put((fun(Target_N69212) -> (erlang:get({Target_N69212, '$class'})):toString(Target_N69212) end)((fun(Target_N69219) -> (erlang:get({Target_N69219, '$class'})):append(Target_N69219, (fun(Target_N69347) -> (erlang:get({Target_N69347, '$class'})):toString(Target_N69347, erlang:get({This, runnable})) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N69226) -> (erlang:get({Target_N69226, '$class'})):append(Target_N69226, erlang:get({This, 'RUNNABLE'})) end)((fun(Target_N69233) -> (erlang:get({Target_N69233, '$class'})):append(Target_N69233, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N69240) -> (erlang:get({Target_N69240, '$class'})):append(Target_N69240, erlang:get({'GraphicsStrings':getInstance(), 'HTML'})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({CommonSeps, 'SPACE'}))))))), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})),
                (erlang:get({This, '$class'})):setUsedRunnable(This, erlang:get({This, runnable}));
                false ->
                case ((allbinary_java:instance_of(erlang:get({This, openGlReadydisplayable}), 'DemoCanvas') orelse allbinary_java:instance_of(erlang:get({This, openGlReadydisplayable}), 'AllBinaryGameCanvas')) orelse (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'}))) of
                true ->
                'PreLogUtil':put((fun(Target_N68951) -> (erlang:get({Target_N68951, '$class'})):toString(Target_N68951) end)((fun(Target_N68958) -> (erlang:get({Target_N68958, '$class'})):append(Target_N68958, (fun(Target_N69094) -> (erlang:get({Target_N69094, '$class'})):toString(Target_N69094, erlang:get({This, runnable})) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N68965) -> (erlang:get({Target_N68965, '$class'})):append(Target_N68965, erlang:get({This, 'RUNNABLE'})) end)((fun(Target_N68972) -> (erlang:get({Target_N68972, '$class'})):append(Target_N68972, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N68979) -> (erlang:get({Target_N68979, '$class'})):append(Target_N68979, (fun(Target_N69023) -> (erlang:get({Target_N69023, '$class'})):toString(Target_N69023) end)(erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'}))) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({CommonSeps, 'SPACE'}))))))), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})),
                (erlang:get({This, '$class'})):setUsedRunnable(This, erlang:get({This, runnable}));
                false ->
                'PreLogUtil':put((fun(Target_N68778) -> (erlang:get({Target_N68778, '$class'})):toString(Target_N68778) end)((fun(Target_N68785) -> (erlang:get({Target_N68785, '$class'})):append(Target_N68785, (fun(Target_N68824) -> (erlang:get({Target_N68824, '$class'})):toString(Target_N68824, 'NullRunnable':getInstance()) end)(erlang:get({This, stringUtil}))) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({This, 'RUNNABLE'})))), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})),
                (erlang:get({This, '$class'})):setUsedRunnable(This, 'NullWaitGameRunnable':getInstance())
            end
            end
            end
        end.

getDisplayable(This) ->
        erlang:get({This, displayable}).

getUsedRunnable(This) ->
        erlang:get({This, usedRunnable}).

setUsedRunnable(This, UsedRunnable) ->
        'PreLogUtil':put((fun(Target_N69840) -> (erlang:get({Target_N69840, '$class'})):toString(Target_N69840) end)((fun(Target_N69847) -> (erlang:get({Target_N69847, '$class'})):append(Target_N69847, (fun(Target_N69969) -> (erlang:get({Target_N69969, '$class'})):toString(Target_N69969, UsedRunnable) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N69854) -> (erlang:get({Target_N69854, '$class'})):append(Target_N69854, erlang:get({'CommonSeps':getInstance(), 'COLON_SEP'})) end)((fun(Target_N69861) -> (erlang:get({Target_N69861, '$class'})):append(Target_N69861, (fun(Target_N69904) -> (erlang:get({Target_N69904, '$class'})):toString(Target_N69904, erlang:get({This, runnable})) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N69868) -> (erlang:get({Target_N69868, '$class'})):append(Target_N69868, erlang:get({This, 'RUNNABLE'})) end)('StringMaker':new()))))), This, erlang:get({This, 'SET_USED_RUNNABLE'})),
        erlang:put({This, usedRunnable}, UsedRunnable).

