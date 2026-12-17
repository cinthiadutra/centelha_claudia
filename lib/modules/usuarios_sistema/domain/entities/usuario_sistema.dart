import 'package:equatable/equatable.dart';

/// Entidade que representa um usuário do sistema
/// Diferente do Usuario (cadastro geral), este é para acesso ao sistema
class UsuarioSistema extends Equatable {
  final String id;
  final String numeroCadastro; // Link com cadastro de membro
  final String nome;
  final String? username; // Nome de usuário para login (alternativa ao email)
  final String email;
  final int nivelPermissao; // 1, 2, 3 ou 4
  final bool financeiro;
  final bool ativo;
  final DateTime dataCriacao;
  final DateTime? dataUltimaAlteracao;
  final String? observacoes;

  const UsuarioSistema({
    required this.id,
    this.financeiro = false,
    required this.numeroCadastro,
    required this.nome,
    this.username,
    required this.email,
    required this.nivelPermissao,
    required this.ativo,
    required this.dataCriacao,
    this.dataUltimaAlteracao,
    this.observacoes,
  });

  String get nivelPermissaoTexto {
    switch (nivelPermissao) {
      case 1:
        return 'Nível 1 - Acesso próprio';
      case 2:
        return 'Nível 2 - Secretaria';
      case 3:
        return 'Nível 3 - Líder espiritual';
      case 4:
        return 'Nível 4 - Administrador';
      default:
        return 'Nível desconhecido';
    }
  }

  @override
  List<Object?> get props => [
    id,
    numeroCadastro,
    nome,
    username,
    email,
    nivelPermissao,
    financeiro,
    ativo,
    dataCriacao,
    dataUltimaAlteracao,
    observacoes,
  ];

  UsuarioSistema copyWith({
    String? id,
    String? numeroCadastro,
    String? nome,
    String? username,
    String? email,
    int? nivelPermissao,
    bool? financeiro,
    bool? ativo,
    DateTime? dataCriacao,
    DateTime? dataUltimaAlteracao,
    String? observacoes,
  }) {
    return UsuarioSistema(
      id: id ?? this.id,
      numeroCadastro: numeroCadastro ?? this.numeroCadastro,
      nome: nome ?? this.nome,
      username: username ?? this.username,
      email: email ?? this.email,
      nivelPermissao: nivelPermissao ?? this.nivelPermissao,
      financeiro: financeiro ?? this.financeiro,
      ativo: ativo ?? this.ativo,
      dataCriacao: dataCriacao ?? this.dataCriacao,
      dataUltimaAlteracao: dataUltimaAlteracao ?? this.dataUltimaAlteracao,
      observacoes: observacoes ?? this.observacoes,
    );
  }
}
