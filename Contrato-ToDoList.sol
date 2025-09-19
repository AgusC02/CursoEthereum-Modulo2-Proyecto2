// SPDX-License-Identifier: MIT
pragma solidity 0.8.26;

/*
	*@title Contrato que cria e administra uma lista de tarefas
	*@author i3arba - 77 Innovation Labs
	*@notice Esse é um contrato simples para fins educacionais
	*@custom:security Não use esse código em produção
*/
contract ToDoList {

    ///@notice Struct para almacenar datos relacionados con las tareas
    struct Task {
	string description;
	uint256 timestamp;
	bool completed;
    }
    Task[] public s_tasks;

    event ToDoList_TaskCreated(Task task);
    event ToDoList_TaskCompleted(Task task);
    event ToDoList_TaskDeleted(string description ,uint256  timestamp);


    function createTask(string memory _description) external{ // external: se llama de afuera
    Task memory newTask = Task ({
       description: _description,
       timestamp: block.timestamp, // Fecha y hora del bloque
       completed: false
    });

    s_tasks.push(newTask);

    emit ToDoList_TaskCreated(newTask);
    }

    function getTask(uint256 _index) external view returns (Task memory _task){
        _task = s_tasks[_index];
    
        return _task;
    }
 
    function completeTask(uint256 _index) external{
        s_tasks[_index].completed = true;
    
        emit ToDoList_TaskCompleted(s_tasks[_index]);
    }

    function deleteTask(string memory _description) external{ // Comparo hash del string que quiero borrar con los de la listas de tareas, si son iguales es por que es el mismo elemento
        uint256 arrayLength = s_tasks.length;

        for (uint256 i = 0; i < arrayLength; i++){
            if (keccak256(abi.encodePacked(s_tasks[i].description)) == keccak256(abi.encodePacked(_description))){
                s_tasks[i] = s_tasks[arrayLength - 1];
                s_tasks.pop();

                emit ToDoList_TaskDeleted(_description, block.timestamp);
            }
        }
        return;
    }
  


}

