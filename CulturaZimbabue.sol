// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title CulturaZimbabue
 * @dev Registro de polimerizacion de maiz y preservacion por secado solar.
 * Serie: Sabores de Africa (19/54)
 */
contract CulturaZimbabue {

    struct Plato {
        string nombre;
        string ingredientes;
        string preparacion;
        uint256 consistenciaSadza; // Escala de firmeza (1-10)
        uint256 diasSecadoSolar;   // Para vegetales Mufushwa (1-5 dias)
        bool requiereBlanqueado;   // Proceso previo al secado
        uint256 likes;
        uint256 dislikes;
    }

    mapping(uint256 => Plato) public registroCulinario;
    uint256 public totalRegistros;
    address public owner;

    constructor() {
        owner = msg.sender;
        // Inauguramos con el Sadza (El pilar de la dieta)
        registrarPlato(
            "Sadza", 
            "Harina de maiz blanco (Mealie-meal), agua.",
            "Mezclar harina con agua fria, hervir hasta espesar y anadir mas harina batiendo con fuerza hasta que sea firme.",
            9, 
            0, 
            false
        );
    }

    function registrarPlato(
        string memory _nombre, 
        string memory _ingredientes,
        string memory _preparacion,
        uint256 _consistencia, 
        uint256 _secado,
        bool _blanqueado
    ) public {
        require(bytes(_nombre).length > 0, "Nombre requerido");
        require(_consistencia <= 10, "Escala consistencia: 1 a 10");

        totalRegistros++;
        registroCulinario[totalRegistros] = Plato({
            nombre: _nombre,
            ingredientes: _ingredientes,
            preparacion: _preparacion,
            consistenciaSadza: _consistencia,
            diasSecadoSolar: _secado,
            requiereBlanqueado: _blanqueado,
            likes: 0,
            dislikes: 0
        });
    }

    function darLike(uint256 _id) public {
        require(_id > 0 && _id <= totalRegistros, "ID invalido");
        registroCulinario[_id].likes++;
    }

    function darDislike(uint256 _id) public {
        require(_id > 0 && _id <= totalRegistros, "ID invalido");
        registroCulinario[_id].dislikes++;
    }

    function consultarPlato(uint256 _id) public view returns (
        string memory nombre,
        uint256 consistencia,
        uint256 secado,
        bool blanqueado
    ) {
        require(_id > 0 && _id <= totalRegistros, "ID inexistente");
        Plato storage p = registroCulinario[_id];
        return (p.nombre, p.consistenciaSadza, p.diasSecadoSolar, p.requiereBlanqueado);
    }
}
