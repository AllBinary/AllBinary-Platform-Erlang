% Generated Code Do Not Modify
% package org.allbinary.time
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.util.visitor.Visitor
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.ThreadObjectUtil

-module('StupidTimer').
-allbinary_package('org.allbinary.time').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, nullUtil}, 'NullUtil':getInstance()),
    erlang:put({This, threadObjectUtil}, 'ThreadObjectUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


visitBool(This, VisitorInterface) ->
        Result = (erlang:get({VisitorInterface, '$class'})):visit(VisitorInterface, erlang:get({erlang:get({This, nullUtil}), 'NULL_OBJECT'})),
        Result2 = (erlang:get({Result, '$class'})):booleanValue(Result),
        Result2.

% throws Exception
visit(This, VisitorInterface, TimeDelayHelper) ->
        erlang:put({local, ?MODULE, 'N66209', tookTooLong}, false),
        WAITING_FOR = "Waiting for: ",
        'PreLogUtil':put((fun(Target_N66302) -> (erlang:get({Target_N66302, '$class'})):toString(Target_N66302) end)((fun(Target_N66309) -> (erlang:get({Target_N66309, '$class'})):append(Target_N66309, (fun(Target_N66349) -> (erlang:get({Target_N66349, '$class'})):toString(Target_N66349, VisitorInterface) end)('StringUtil':getInstance())) end)((fun(Target_N66316) -> (erlang:get({Target_N66316, '$class'})):append(Target_N66316, WAITING_FOR) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'VISIT'})),
        erlang:put({local, ?MODULE, 'N66209', index}, 0),
        try (fun Loop() -> case (erlang:get({This, '$class'})):visitBool(This, VisitorInterface) of true ->
            case ((erlang:get({local, ?MODULE, 'N66209', index}) rem 10) =:= 0) of
                true ->
                'PreLogUtil':put((fun(Target_N66505) -> (erlang:get({Target_N66505, '$class'})):toString(Target_N66505) end)((fun(Target_N66512) -> (erlang:get({Target_N66512, '$class'})):appendint(Target_N66512, erlang:get({local, ?MODULE, 'N66209', index})) end)((fun(Target_N66519) -> (erlang:get({Target_N66519, '$class'})):append(Target_N66519, WAITING_FOR) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'VISIT'}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66209', index}, erlang:get({local, ?MODULE, 'N66209', index}) + 1),
            begin % synchronized
                (fun(Target_N66619) -> (erlang:get({Target_N66619, '$class'})):waitObjectFor(Target_N66619, This, 1800) end)(erlang:get({This, threadObjectUtil}))
            end,
            case (erlang:get({TimeDelayHelper, '$class'})):isTimeTNT(TimeDelayHelper) of
                true ->
                erlang:put({local, ?MODULE, 'N66209', tookTooLong}, true),
                throw('$break');
                false -> ok
            end,
            Loop();
        false -> ok end end)() catch throw:'$break' -> ok end,
        case erlang:get({local, ?MODULE, 'N66209', tookTooLong}) of
            true ->
            (fun(Target_N66818) -> (erlang:get({Target_N66818, '$class'})):put(Target_N66818, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'VISIT'}), {'Exception', (fun(Target_N66892) -> (erlang:get({Target_N66892, '$class'})):toString(Target_N66892) end)((fun(Target_N66899) -> (erlang:get({Target_N66899, '$class'})):append(Target_N66899, (fun(Target_N66935) -> (erlang:get({Target_N66935, '$class'})):toString(Target_N66935, VisitorInterface) end)('StringUtil':getInstance())) end)((fun(Target_N66906) -> (erlang:get({Target_N66906, '$class'})):append(Target_N66906, "Took Too Long: ") end)('StringMaker':new())))}) end)(erlang:get({This, logUtil}));
            false ->
            'PreLogUtil':put((erlang:get({TimeDelayHelper, '$class'})):toString(TimeDelayHelper), This, erlang:get({erlang:get({This, commonStrings}), 'VISIT'}))
        end.

% throws Exception
stopWaiting(This) ->
        begin % synchronized
            (fun(Target_N67083) -> (erlang:get({Target_N67083, '$class'})):notifyObject(Target_N67083, This) end)(erlang:get({This, threadObjectUtil}))
        end.

