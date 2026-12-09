# robosys26_report1

## 概要

![test](https://github.com/koumoriya/robosys26_report1/actions/workflows/test.yml/badge.svg)

長さと質量の単位を変換するコマンドである。

## インストール方法

以下のコマンドでリポジトリを取得する。

```bash
$ git clone https://github.com/koumoriya/robosys26_report1.git
$ cd robosys26_report1
$ chmod +x unitconv test.bash
```

Python 3.10以上が必要である。
外部ライブラリのインストールは不要である。

## 使用方法

標準入力から数値、変換前単位、変換後単位を入力する。

```bash
$ echo "120 mm cm" | ./unitconv
12.0
```

## 対応単位

### 長さ
- mm
- cm
- m
- km
- inch
- ft

### 質量
- mg
- g
- kg
- t
- lb (ポンド)

## 実行例

120 mmをcmに変換する。

```bash
$ echo "120 mm cm" | ./unitconv
12.0
```

2.5 mをmmに変換する。

```bash
$ echo "2.5 m mm" | ./unitconv
2500.0
```

1 inchをmmに変換する。

```bash
$ echo "1 inch mm" | ./unitconv
25.4
```

1 kgをgに変換する。

```bash
$ echo "1 kg g" | ./unitconv
1000.0
```

## エラー

以下の場合はエラーメッセージを表示し、終了コード1を返す。

- 対応していない単位
- 数値以外の入力
- 入力項目の不足
- 異なる種類の単位の入力

## テスト

以下のコマンドでテストを実行できる。

```bash
$ ./test.bash
```

GitHub Actionsを利用し、push時に複数のPythonバージョンで自動テストを行う。

## 必要なソフトウェア

- Python
  - テスト済みバージョン: 3.10〜3.14

## テスト環境

- Ubuntu 24.04 LTS

## ライセンス

このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可される。

Copyright 2026 Kou Moriyama
