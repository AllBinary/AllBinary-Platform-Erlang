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
% package org.allbinary.data.tree.category
% import org.allbinary.business.category.CategoryFactoryInterface
% import org.allbinary.business.category.CategoryInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.directory.Directory
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CategoryModifierTree').
-allbinary_package('org.allbinary.data.tree.category').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CategoryModifierTreeInterface
-allbinary_super(['CategoryPrivateTree']).
-allbinary_implements(['CategoryModifierTreeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CategoryPrivateTree', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, directory}, 'Directory':getInstance()),
    ok.


new(CategoryFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CategoryFactoryInterface),
    This.

'$init'(This, CategoryFactoryInterface) ->
        'CategoryPrivateTree':'$init'(This, CategoryFactoryInterface),
        init_fields(This),
        case (fun(Target_N66102) -> (erlang:get({Target_N66102, '$class'})):contains(Target_N66102, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66161) -> (erlang:get({Target_N66161, '$class'})):putF(Target_N66161, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

insert(This, ParentCategoryInterface, NewChildCategoryInterface) ->
        try
            case (fun(Target_N66266) -> (erlang:get({Target_N66266, '$class'})):contains(Target_N66266, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66325) -> (erlang:get({Target_N66325, '$class'})):putF(Target_N66325, "Inserting", This, "insert()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (fun(Target_N66365) -> (erlang:get({Target_N66365, '$class'})):booleanValue(Target_N66365) end)((erlang:get({ParentCategoryInterface, '$class'})):isValid(ParentCategoryInterface)) of
                true ->
                (erlang:get({ParentCategoryInterface, '$class'})):addChild(ParentCategoryInterface, NewChildCategoryInterface),
                DirectoryToBeCreatedAbPath = 'AbPath':new(allbinary_java:string_concat([(fun(Target_N66480) -> (erlang:get({Target_N66480, '$class'})):toString(Target_N66480) end)((erlang:get({NewChildCategoryInterface, '$class'})):getRootFilePath(NewChildCategoryInterface)), (fun(Target_N66504) -> (erlang:get({Target_N66504, '$class'})):toString(Target_N66504) end)((erlang:get({NewChildCategoryInterface, '$class'})):getPath(NewChildCategoryInterface))]), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
                (fun(Target_N66574) -> (erlang:get({Target_N66574, '$class'})):create(Target_N66574, DirectoryToBeCreatedAbPath) end)(erlang:get({This, directory})),
                case (fun(Target_N66608) -> (erlang:get({Target_N66608, '$class'})):contains(Target_N66608, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N66667) -> (erlang:get({Target_N66667, '$class'})):putF(Target_N66667, "Saving", This, "insert()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({This, '$class'})):save(This, ParentCategoryInterface),
                (erlang:get({This, '$class'})):save(This, NewChildCategoryInterface);
                false ->
                erlang:error({'Exception', "Will Not Add Null Category"})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66774) -> (erlang:get({Target_N66774, '$class'})):contains(Target_N66774, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66833) -> (erlang:get({Target_N66833, '$class'})):put(Target_N66833, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "insert", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

delete(This, ParentCategoryInterface, ExistingChildCategoryInterface) ->
        try
            case (fun(Target_N66996) -> (erlang:get({Target_N66996, '$class'})):booleanValue(Target_N66996) end)((erlang:get({ParentCategoryInterface, '$class'})):isValid(ParentCategoryInterface)) of
                true ->
                (erlang:get({ParentCategoryInterface, '$class'})):addChild(ParentCategoryInterface, ExistingChildCategoryInterface),
                DirectoryToBeDeletedAbPath = 'AbPath':new(allbinary_java:string_concat([(fun(Target_N67107) -> (erlang:get({Target_N67107, '$class'})):toString(Target_N67107) end)((erlang:get({ExistingChildCategoryInterface, '$class'})):getRootFilePath(ExistingChildCategoryInterface)), (fun(Target_N67131) -> (erlang:get({Target_N67131, '$class'})):toString(Target_N67131) end)((erlang:get({ExistingChildCategoryInterface, '$class'})):getPath(ExistingChildCategoryInterface))]), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
                (erlang:get({This, '$class'})):delete(This, ExistingChildCategoryInterface),
                (erlang:get({ParentCategoryInterface, '$class'})):removeChild(ParentCategoryInterface, ExistingChildCategoryInterface),
                (erlang:get({This, '$class'})):save(This, ParentCategoryInterface),
                (fun(Target_N67284) -> (erlang:get({Target_N67284, '$class'})):remove(Target_N67284, DirectoryToBeDeletedAbPath) end)(erlang:get({This, directory}));
                false ->
                erlang:error({'Exception', "Will Not Add Null Category"})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67333) -> (erlang:get({Target_N67333, '$class'})):contains(Target_N67333, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67392) -> (erlang:get({Target_N67392, '$class'})):put(Target_N67392, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), delete}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

