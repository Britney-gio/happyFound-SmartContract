// SPDX-License-Identifier: MIT 

pragma solidity ^0.8.0;

contract HappyFound {   
   
       //Definizione dati che utilizzeremo
   address payable AddresManager;   
   uint Balance;  
   uint public Donors; 
   uint public Goal;
   uint Donor;

   // Calcoli necessari al funzionamento dello smart contract :
   
    constructor(uint _EnterGoalFound) { 
        //Definizione dati iniziali
        AddresManager = payable(msg.sender);
        Goal=_EnterGoalFound;
    }   

    receive() external payable {  
          // Fare Donazioni e Contare Totale Donatori
        require(msg.value>0);
        Donor = msg.value+Donor;
        Donors++;     
    }


    function getBalance() public view returns (uint) {  
        // Visualizzare saldo del Fondo
        return address(this).balance;
    }
  

    function CheckGoal() public view returns (bool) { 
        // Verificare raggiungiamento obbiettivo
        if (getBalance()>=Goal) {
        return true;
        }
        return false;
    }


    function Withdrawal() public {  
        // Funzione di prelievo esclusivo per il Manager Found
        require(msg.sender==AddresManager); 
        payable(msg.sender).transfer(address(this).balance);
    }


}
