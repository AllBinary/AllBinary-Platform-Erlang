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
% package org.allbinary.logic.io.file
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringValidationUtil

-module('FilePathUtil').
-allbinary_package('org.allbinary.logic.io.file').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

adjust(Path) when (is_list(Path) orelse Path =:= undefined) ->
        erlang:put({local, ?MODULE, 'N65679', path}, Path),
        try
        AbPathData = 'AbPathData':getInstance(),
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        FilePathData = 'FilePathData':getInstance(),
        case (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, erlang:get({local, ?MODULE, 'N65679', path})) of
            true ->
            throw({'$return', erlang:get({FilePathData, 'PATH_START'})});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N65679', path}, (fun(Target_N65914) -> (erlang:get({Target_N65914, '$class'})):replace(Target_N65914, erlang:get({AbPathData, 'SEPARATORCHAR'}), erlang:get({FilePathData, 'SEPARATORCHAR'})) end)(erlang:get({local, ?MODULE, 'N65679', path}))),
        erlang:get({local, ?MODULE, 'N65679', path})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

