enum Especies { fauna, flora }

class Especie {
  final String nome;
  final String nomeCien
  final TipoEspecie tipo;
  final String status;
  final String descricao;

}

Bool get ameacada => const ['VU', 'EN', 'CR'].contains(status);

String get statusDescricao => switch (status) {
    'LC' => 'Pouco Preocupante',
    'NT' => 'Quase Ameacada',
    'VU' => 'Vulneravel',
    'EN' => 'Em Perigo',
    'CR' => 'Criticamente em perigo',
    'EW' => 'Extinto na natureza',
    'EX' => 'Extinto',
    _ => 'Nao Avaliada',
  };