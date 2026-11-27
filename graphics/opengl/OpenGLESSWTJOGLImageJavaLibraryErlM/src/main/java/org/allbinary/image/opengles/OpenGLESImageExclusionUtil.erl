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
% package org.allbinary.image.opengles
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('OpenGLESImageExclusionUtil').
-allbinary_package('org.allbinary.image.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'OpenGLESImageExclusionUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'EXCLUSION'}, "font"),
    erlang:put({This, list}, 'BasicArrayListD':new()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('OpenGLESImageExclusionUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

isCustomScaling(This, Image) ->
        try
        ImageName = (erlang:get({Image, '$class'})):getName(Image),
        erlang:put({local, ?MODULE, 'N65873', isNormalScaling}, (((fun(Target_N65950) -> (erlang:get({Target_N65950, '$class'})):size(Target_N65950) end)(erlang:get({This, list})) =:= 0) orelse lists:prefix(erlang:get({This, 'EXCLUSION'}), ImageName))),
        case erlang:get({local, ?MODULE, 'N65873', isNormalScaling}) of
            true ->
            throw({'$return', false});
            false ->
            Size = (fun(Target_N66051) -> (erlang:get({Target_N66051, '$class'})):size(Target_N66051) end)(erlang:get({This, list})),
            erlang:put({local, ?MODULE, 'N65873', name}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N65873', name}, (fun(Target_N66135) -> (erlang:get({Target_N66135, '$class'})):get(Target_N66135, Index) end)(erlang:get({This, list}))),
                case lists:prefix(erlang:get({local, ?MODULE, 'N65873', name}), ImageName) of
                    true ->
                    erlang:put({local, ?MODULE, 'N65873', isNormalScaling}, true);
                    false -> ok
                end
            end, lists:seq(0, Size - 1))
        end,
        case erlang:get({local, ?MODULE, 'N65873', isNormalScaling}) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

