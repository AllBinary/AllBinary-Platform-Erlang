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
% package org.allbinary.logic.control.validate
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListUtil
% import org.allbinary.util.ABHashtable

-module('ValidatorBase').
-allbinary_package('org.allbinary.logic.control.validate').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidatorBaseInterface
-allbinary_implements(['ValidatorBaseInterface']).

static_init() ->
    erlang:put({?MODULE, instance}, 'ValidatorBase':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ValidatorBase', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

isValid(This) ->
        erlang:get({'BooleanFactory':getInstance(), 'TRUE'}).

validationInfo(This) ->
        erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}).

toHashtable(This) ->
        erlang:get({'StdUtil':getInstance(), 'NULL_TABLE'}).

toList(This) ->
        (fun(Target_N66135) -> (erlang:get({Target_N66135, '$class'})):getImmutableInstance(Target_N66135) end)('BasicArrayListUtil':getInstance()).

