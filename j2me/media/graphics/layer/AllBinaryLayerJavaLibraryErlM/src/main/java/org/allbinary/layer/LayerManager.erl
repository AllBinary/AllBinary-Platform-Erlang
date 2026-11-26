% Generated Code Do Not Modify
% package org.allbinary.layer
% import javax.microedition.lcdui.Graphics
% import org.allbinary.TsUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.SynchObject
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.ABSystemWrapper

-module('LayerManager').
-allbinary_package('org.allbinary.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, systemWrapper}, 'ABSystemWrapper':getInstance()),
    erlang:put({This, tsUtil}, 'TsUtil':getInstance()),
    allbinary_java:init_field(This, layerManagerLogging, undefined),
    erlang:put({This, list}, 'BasicArrayListD':new()),
    erlang:put({This, anyType}, 'SynchObject':new()),
    ok.


new(LayerManagerLogging) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LayerManagerLogging),
    This.

'$init'(This, LayerManagerLogging) ->
    init_fields(This),
        (fun(Target_N66116) -> (erlang:get({Target_N66116, '$class'})):putF(Target_N66116, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, layerManagerLogging}, LayerManagerLogging).

contains(This, LayerInterface) ->
        (fun(Target_N66260) -> (erlang:get({Target_N66260, '$class'})):contains(Target_N66260, LayerInterface) end)(erlang:get({This, list})).

% throws Exception
update(This, LayerInterface) ->
        try
        Had = (fun(Target_N66355) -> (erlang:get({Target_N66355, '$class'})):remove(Target_N66355, LayerInterface) end)(erlang:get({This, list})),
        case Had of
            true ->
            erlang:put({local, ?MODULE, 'N66336', nextLayerInterface}, undefined),
            Size = (fun(Target_N66458) -> (erlang:get({Target_N66458, '$class'})):size(Target_N66458) end)(erlang:get({This, list})),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66336', nextLayerInterface}, (fun(Target_N66515) -> (erlang:get({Target_N66515, '$class'})):get(Target_N66515, Index) end)(erlang:get({This, list}))),
                case ((erlang:get({LayerInterface, '$class'})):getZP(LayerInterface) > (fun(Target_N66579) -> (erlang:get({Target_N66579, '$class'})):getZP(Target_N66579) end)(erlang:get({local, ?MODULE, 'N66336', nextLayerInterface}))) of
                    true ->
                    (fun(Target_N66604) -> (erlang:get({Target_N66604, '$class'})):addAt(Target_N66604, Index, LayerInterface) end)(erlang:get({This, list})),
                    throw({'$return', ok});
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            (fun(Target_N66718) -> (erlang:get({Target_N66718, '$class'})):add(Target_N66718, LayerInterface) end)(erlang:get({This, list}));
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
insert(This, LayerInterface) ->
        try
        erlang:put({local, ?MODULE, 'N66807', nextLayerInterface}, undefined),
        Size = (fun(Target_N66860) -> (erlang:get({Target_N66860, '$class'})):size(Target_N66860) end)(erlang:get({This, list})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66807', nextLayerInterface}, (fun(Target_N66917) -> (erlang:get({Target_N66917, '$class'})):get(Target_N66917, Index) end)(erlang:get({This, list}))),
            case ((erlang:get({LayerInterface, '$class'})):getZP(LayerInterface) > (fun(Target_N66981) -> (erlang:get({Target_N66981, '$class'})):getZP(Target_N66981) end)(erlang:get({local, ?MODULE, 'N66807', nextLayerInterface}))) of
                true ->
                (erlang:get({This, '$class'})):appendAt(This, LayerInterface, Index),
                throw({'$return', ok});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):append(This, LayerInterface)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
append(This, LayerInterface) ->
        (fun(Target_N67201) -> (erlang:get({Target_N67201, '$class'})):append(Target_N67201, LayerInterface) end)(erlang:get({This, layerManagerLogging})),
        (fun(Target_N67235) -> (erlang:get({Target_N67235, '$class'})):add(Target_N67235, LayerInterface) end)(erlang:get({This, list})).

% throws Exception
appendAt(This, LayerInterface, Index) when is_integer(Index) ->
        (fun(Target_N67332) -> (erlang:get({Target_N67332, '$class'})):appendAt(Target_N67332, LayerInterface, Index) end)(erlang:get({This, layerManagerLogging})),
        (fun(Target_N67374) -> (erlang:get({Target_N67374, '$class'})):addAt(Target_N67374, Index, LayerInterface) end)(erlang:get({This, list})).

% throws Exception
remove(This, LayerInterface) ->
        begin % synchronized
            (fun(Target_N67507) -> (erlang:get({Target_N67507, '$class'})):remove(Target_N67507, LayerInterface) end)(erlang:get({This, layerManagerLogging})),
            Result = (fun(Target_N67556) -> (erlang:get({Target_N67556, '$class'})):remove(Target_N67556, LayerInterface) end)(erlang:get({This, list})),
            (fun(Target_N67601) -> (erlang:get({Target_N67601, '$class'})):removeResult(Target_N67601, This, LayerInterface, Result) end)(erlang:get({This, layerManagerLogging}))
        end.

getLayerAt(This, Index) when is_integer(Index) ->
        array:get(Index, erlang:get({erlang:get({This, list}), objectArray})).

getSize(This) ->
        (fun(Target_N67823) -> (erlang:get({Target_N67823, '$class'})):size(Target_N67823) end)(erlang:get({This, list})).

% throws Exception
cleanup(This) ->
        begin % synchronized
            (fun(Target_N67880) -> (erlang:get({Target_N67880, '$class'})):clear(Target_N67880) end)(erlang:get({This, list})),
            (fun(Target_N67903) -> (erlang:get({Target_N67903, '$class'})):clear(Target_N67903) end)(erlang:get({This, layerManagerLogging})),
            (fun(Target_N67926) -> (erlang:get({Target_N67926, '$class'})):gc(Target_N67926) end)(erlang:get({This, tsUtil})),
            (fun(Target_N67949) -> (erlang:get({Target_N67949, '$class'})):gc(Target_N67949) end)(erlang:get({This, tsUtil}))
        end.

paint(This, G, X, Y) when is_integer(X), is_integer(Y) ->
        begin % synchronized
            erlang:put({local, ?MODULE, 'N68015', comp}, undefined),
            erlang:put({local, ?MODULE, 'N68015', index}, (fun(Target_N68247) -> (erlang:get({Target_N68247, '$class'})):size(Target_N68247) end)(erlang:get({This, list}))),
            (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N68015', index}, erlang:get({local, ?MODULE, 'N68015', index}) - 1), erlang:get({local, ?MODULE, 'N68015', index}) end >= 0) of true ->
                erlang:put({local, ?MODULE, 'N68015', comp}, array:get(erlang:get({local, ?MODULE, 'N68015', index}), erlang:get({erlang:get({This, list}), objectArray}))),
                case ((erlang:get({local, ?MODULE, 'N68015', comp}) =/= undefined) andalso (fun(Target_N68153) -> (erlang:get({Target_N68153, '$class'})):isVisible(Target_N68153) end)(erlang:get({local, ?MODULE, 'N68015', comp}))) of
                    true ->
                    (fun(Target_N68178) -> (erlang:get({Target_N68178, '$class'})):paint(Target_N68178, G) end)(erlang:get({local, ?MODULE, 'N68015', comp}));
                    false -> ok
                end,
                Loop();
            false -> ok end end)()
        end.

