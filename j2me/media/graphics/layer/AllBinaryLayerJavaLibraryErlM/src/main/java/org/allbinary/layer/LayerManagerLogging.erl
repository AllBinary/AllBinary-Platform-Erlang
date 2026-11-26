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
% package org.allbinary.layer
% import org.allbinary.TsUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonSeps

-module('LayerManagerLogging').
-allbinary_package('org.allbinary.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['LayerManagerLoggingBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('LayerManagerLoggingBase', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'LayerManagerLogging':new()),
    erlang:put({?MODULE, removeFailed}, false),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, stringBuilder}, 'StringMaker':new()),
    erlang:put({This, 'APPEND'}, "append"),
    erlang:put({This, 'APPEND_'}, " append: "),
    erlang:put({This, '_AT_'}, " at: "),
    erlang:put({This, 'ATTEMPT_REMOVE_'}, " Remove Attempt: "),
    erlang:put({This, 'REMOVE_'}, " Remove: "),
    erlang:put({This, 'REMOVE'}, "remove"),
    erlang:put({This, 'DID_NOT_REMOVE'}, " Did not remove: "),
    erlang:put({This, 'CLEAR'}, " Clear List"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'LayerManagerLoggingBase':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('LayerManagerLogging', instance)).

% throws Exception
append(This, LayerInterface) ->
        (fun(Target_N66286) -> (erlang:get({Target_N66286, '$class'})):delete(Target_N66286, 0, (fun(Target_N66310) -> (erlang:get({Target_N66310, '$class'})):length(Target_N66310) end)(erlang:get({This, stringBuilder}))) end)(erlang:get({This, stringBuilder})),
        (fun(Target_N66335) -> (erlang:get({Target_N66335, '$class'})):putF(Target_N66335, (fun(Target_N66355) -> (erlang:get({Target_N66355, '$class'})):toString(Target_N66355) end)((fun(Target_N66362) -> (erlang:get({Target_N66362, '$class'})):append(Target_N66362, (erlang:get({LayerInterface, '$class'})):getName(LayerInterface)) end)((fun(Target_N66369) -> (erlang:get({Target_N66369, '$class'})):append(Target_N66369, erlang:get({This, 'APPEND_'})) end)((fun(Target_N66376) -> (erlang:get({Target_N66376, '$class'})):appendint(Target_N66376, trunc((fun(Target_N66396) -> (erlang:get({Target_N66396, '$class'})):hashCode(Target_N66396, This) end)('TsUtil':getInstance()))) end)(erlang:get({This, stringBuilder}))))), This, erlang:get({This, 'APPEND'})) end)(erlang:get({This, logUtil})).

appendAt(This, LayerInterface, Index) when is_integer(Index) ->
        (fun(Target_N66558) -> (erlang:get({Target_N66558, '$class'})):delete(Target_N66558, 0, (fun(Target_N66582) -> (erlang:get({Target_N66582, '$class'})):length(Target_N66582) end)(erlang:get({This, stringBuilder}))) end)(erlang:get({This, stringBuilder})),
        (fun(Target_N66607) -> (erlang:get({Target_N66607, '$class'})):putF(Target_N66607, (fun(Target_N66627) -> (erlang:get({Target_N66627, '$class'})):toString(Target_N66627) end)((fun(Target_N66634) -> (erlang:get({Target_N66634, '$class'})):appendint(Target_N66634, Index) end)((fun(Target_N66641) -> (erlang:get({Target_N66641, '$class'})):append(Target_N66641, erlang:get({This, '_AT_'})) end)((fun(Target_N66648) -> (erlang:get({Target_N66648, '$class'})):append(Target_N66648, (erlang:get({LayerInterface, '$class'})):getName(LayerInterface)) end)((fun(Target_N66655) -> (erlang:get({Target_N66655, '$class'})):append(Target_N66655, erlang:get({This, 'APPEND_'})) end)((fun(Target_N66662) -> (erlang:get({Target_N66662, '$class'})):appendint(Target_N66662, trunc((fun(Target_N66682) -> (erlang:get({Target_N66682, '$class'})):hashCode(Target_N66682, This) end)('TsUtil':getInstance()))) end)(erlang:get({This, stringBuilder}))))))), This, erlang:get({This, 'APPEND'})) end)(erlang:get({This, logUtil}));
appendAt(This, Argument1, Argument2) ->
    'LayerManagerLoggingBase':appendAt(This, Argument1, Argument2).

remove(This, LayerInterface) ->
        case (LayerInterface =:= undefined) of
            true ->
            (fun(Target_N67109) -> (erlang:get({Target_N67109, '$class'})):delete(Target_N67109, 0, (fun(Target_N67133) -> (erlang:get({Target_N67133, '$class'})):length(Target_N67133) end)(erlang:get({This, stringBuilder}))) end)(erlang:get({This, stringBuilder})),
            (fun(Target_N67158) -> (erlang:get({Target_N67158, '$class'})):putF(Target_N67158, (fun(Target_N67178) -> (erlang:get({Target_N67178, '$class'})):toString(Target_N67178) end)((fun(Target_N67185) -> (erlang:get({Target_N67185, '$class'})):append(Target_N67185, (fun(Target_N67268) -> (erlang:get({Target_N67268, '$class'})):toString(Target_N67268, LayerInterface) end)('StringUtil':getInstance())) end)((fun(Target_N67192) -> (erlang:get({Target_N67192, '$class'})):append(Target_N67192, erlang:get({This, 'ATTEMPT_REMOVE_'})) end)((fun(Target_N67199) -> (erlang:get({Target_N67199, '$class'})):appendint(Target_N67199, trunc((fun(Target_N67219) -> (erlang:get({Target_N67219, '$class'})):hashCode(Target_N67219, This) end)('TsUtil':getInstance()))) end)(erlang:get({This, stringBuilder}))))), This, erlang:get({This, 'REMOVE'})) end)(erlang:get({This, logUtil}));
            false ->
            (fun(Target_N66904) -> (erlang:get({Target_N66904, '$class'})):delete(Target_N66904, 0, (fun(Target_N66928) -> (erlang:get({Target_N66928, '$class'})):length(Target_N66928) end)(erlang:get({This, stringBuilder}))) end)(erlang:get({This, stringBuilder})),
            (fun(Target_N66953) -> (erlang:get({Target_N66953, '$class'})):putF(Target_N66953, (fun(Target_N66973) -> (erlang:get({Target_N66973, '$class'})):toString(Target_N66973) end)((fun(Target_N66980) -> (erlang:get({Target_N66980, '$class'})):append(Target_N66980, (erlang:get({LayerInterface, '$class'})):getName(LayerInterface)) end)((fun(Target_N66987) -> (erlang:get({Target_N66987, '$class'})):append(Target_N66987, erlang:get({This, 'ATTEMPT_REMOVE_'})) end)((fun(Target_N66994) -> (erlang:get({Target_N66994, '$class'})):appendint(Target_N66994, trunc((fun(Target_N67014) -> (erlang:get({Target_N67014, '$class'})):hashCode(Target_N67014, This) end)('TsUtil':getInstance()))) end)(erlang:get({This, stringBuilder}))))), This, erlang:get({This, 'REMOVE'})) end)(erlang:get({This, logUtil}))
        end.

removeResult(This, LayerManager, LayerInterface, Result) when is_boolean(Result) ->
        case (LayerInterface =:= undefined) of
            true ->
            (fun(Target_N67902) -> (erlang:get({Target_N67902, '$class'})):delete(Target_N67902, 0, (fun(Target_N67926) -> (erlang:get({Target_N67926, '$class'})):length(Target_N67926) end)(erlang:get({This, stringBuilder}))) end)(erlang:get({This, stringBuilder})),
            (fun(Target_N67951) -> (erlang:get({Target_N67951, '$class'})):putF(Target_N67951, (fun(Target_N67971) -> (erlang:get({Target_N67971, '$class'})):toString(Target_N67971) end)((fun(Target_N67978) -> (erlang:get({Target_N67978, '$class'})):append(Target_N67978, (fun(Target_N68061) -> (erlang:get({Target_N68061, '$class'})):toString(Target_N68061, LayerInterface) end)('StringUtil':getInstance())) end)((fun(Target_N67985) -> (erlang:get({Target_N67985, '$class'})):append(Target_N67985, erlang:get({This, 'REMOVE_'})) end)((fun(Target_N67992) -> (erlang:get({Target_N67992, '$class'})):appendint(Target_N67992, trunc((fun(Target_N68012) -> (erlang:get({Target_N68012, '$class'})):hashCode(Target_N68012, This) end)('TsUtil':getInstance()))) end)(erlang:get({This, stringBuilder}))))), This, erlang:get({This, 'REMOVE'})) end)(erlang:get({This, logUtil}));
            false ->
            case Result of
            true ->
            case erlang:get(allbinary_java:static_key('LayerManagerLogging', removeFailed)) of
                true ->
                (fun(Target_N67693) -> (erlang:get({Target_N67693, '$class'})):delete(Target_N67693, 0, (fun(Target_N67717) -> (erlang:get({Target_N67717, '$class'})):length(Target_N67717) end)(erlang:get({This, stringBuilder}))) end)(erlang:get({This, stringBuilder})),
                (fun(Target_N67742) -> (erlang:get({Target_N67742, '$class'})):putF(Target_N67742, (fun(Target_N67762) -> (erlang:get({Target_N67762, '$class'})):toString(Target_N67762) end)((fun(Target_N67769) -> (erlang:get({Target_N67769, '$class'})):append(Target_N67769, (erlang:get({LayerInterface, '$class'})):getName(LayerInterface)) end)((fun(Target_N67776) -> (erlang:get({Target_N67776, '$class'})):append(Target_N67776, erlang:get({This, 'REMOVE_'})) end)((fun(Target_N67783) -> (erlang:get({Target_N67783, '$class'})):appendint(Target_N67783, trunc((fun(Target_N67803) -> (erlang:get({Target_N67803, '$class'})):hashCode(Target_N67803, This) end)('TsUtil':getInstance()))) end)(erlang:get({This, stringBuilder}))))), This, erlang:get({This, 'REMOVE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end;
            false ->
            (fun(Target_N67427) -> (erlang:get({Target_N67427, '$class'})):delete(Target_N67427, 0, (fun(Target_N67451) -> (erlang:get({Target_N67451, '$class'})):length(Target_N67451) end)(erlang:get({This, stringBuilder}))) end)(erlang:get({This, stringBuilder})),
            (fun(Target_N67476) -> (erlang:get({Target_N67476, '$class'})):putF(Target_N67476, (fun(Target_N67496) -> (erlang:get({Target_N67496, '$class'})):toString(Target_N67496) end)((fun(Target_N67503) -> (erlang:get({Target_N67503, '$class'})):append(Target_N67503, (erlang:get({LayerInterface, '$class'})):getName(LayerInterface)) end)((fun(Target_N67510) -> (erlang:get({Target_N67510, '$class'})):append(Target_N67510, erlang:get({This, 'DID_NOT_REMOVE'})) end)((fun(Target_N67517) -> (erlang:get({Target_N67517, '$class'})):appendint(Target_N67517, trunc((fun(Target_N67537) -> (erlang:get({Target_N67537, '$class'})):hashCode(Target_N67537, This) end)('TsUtil':getInstance()))) end)(erlang:get({This, stringBuilder}))))), This, erlang:get({This, 'REMOVE'})) end)(erlang:get({This, logUtil})),
            erlang:put(allbinary_java:static_key('LayerManagerLogging', removeFailed), true)
        end
        end;
removeResult(This, Argument1, Argument2, Argument3) ->
    'LayerManagerLoggingBase':removeResult(This, Argument1, Argument2, Argument3).

log(This, LayerManager) ->
        (fun(Target_N68229) -> (erlang:get({Target_N68229, '$class'})):delete(Target_N68229, 0, (fun(Target_N68253) -> (erlang:get({Target_N68253, '$class'})):length(Target_N68253) end)(erlang:get({This, stringBuilder}))) end)(erlang:get({This, stringBuilder})),
        Size = (erlang:get({LayerManager, '$class'})):getSize(LayerManager),
        CommonSeps = 'CommonSeps':getInstance(),
        (fun(Target_N68374) -> (erlang:get({Target_N68374, '$class'})):append(Target_N68374, erlang:get({CommonSeps, 'COLON_SEP'})) end)((fun(Target_N68381) -> (erlang:get({Target_N68381, '$class'})):append(Target_N68381, integer_to_list((fun(Target_N68418) -> (erlang:get({Target_N68418, '$class'})):hashCode(Target_N68418, LayerManager) end)('TsUtil':getInstance()), 16)) end)(erlang:get({This, stringBuilder}))),
        (fun(Target_N68481) -> (erlang:get({Target_N68481, '$class'})):append(Target_N68481, erlang:get({CommonSeps, 'COLON_SEP'})) end)((fun(Target_N68488) -> (erlang:get({Target_N68488, '$class'})):appendint(Target_N68488, Size) end)(erlang:get({This, stringBuilder}))),
        erlang:put({local, ?MODULE, 'N68218', allBinaryLayer}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68218', allBinaryLayer}, ((erlang:get({LayerManager, '$class'})):getLayerAt(LayerManager, Index))),
            (fun(Target_N68637) -> (erlang:get({Target_N68637, '$class'})):append(Target_N68637, erlang:get({CommonSeps, 'COMMA'})) end)((fun(Target_N68644) -> (erlang:get({Target_N68644, '$class'})):append(Target_N68644, (fun(Target_N68664) -> (erlang:get({Target_N68664, '$class'})):getName(Target_N68664) end)(erlang:get({local, ?MODULE, 'N68218', allBinaryLayer}))) end)(erlang:get({This, stringBuilder})))
        end, lists:seq(0, Size - 1)),
        (fun(Target_N68772) -> (erlang:get({Target_N68772, '$class'})):putF(Target_N68772, (fun(Target_N68792) -> (erlang:get({Target_N68792, '$class'})):toString(Target_N68792) end)(erlang:get({This, stringBuilder})), This, erlang:get({This, 'REMOVE'})) end)(erlang:get({This, logUtil})).

clear(This) ->
        (fun(Target_N68883) -> (erlang:get({Target_N68883, '$class'})):delete(Target_N68883, 0, (fun(Target_N68907) -> (erlang:get({Target_N68907, '$class'})):length(Target_N68907) end)(erlang:get({This, stringBuilder}))) end)(erlang:get({This, stringBuilder})),
        (fun(Target_N68932) -> (erlang:get({Target_N68932, '$class'})):putF(Target_N68932, (fun(Target_N68952) -> (erlang:get({Target_N68952, '$class'})):toString(Target_N68952) end)((fun(Target_N68959) -> (erlang:get({Target_N68959, '$class'})):append(Target_N68959, erlang:get({This, 'CLEAR'})) end)((fun(Target_N68966) -> (erlang:get({Target_N68966, '$class'})):appendint(Target_N68966, trunc((fun(Target_N68986) -> (erlang:get({Target_N68986, '$class'})):hashCode(Target_N68986, This) end)('TsUtil':getInstance()))) end)(erlang:get({This, stringBuilder})))), This, erlang:get({This, 'CLEAR'})) end)(erlang:get({This, logUtil})).

