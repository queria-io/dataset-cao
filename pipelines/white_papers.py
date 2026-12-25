"""白書の掲載ページから、年版ごとの PDF の一覧・原本・文字起こしを取り込む。

取り込みは shared/white_papers.py。

出力: cao._source.white_paper_links（1 行 = 掲載ページの PDF へのリンク）、
      cao._source.white_paper_files（1 行 = 取得した PDF。ページごとの文字起こしを持つ）
"""

import os

from shared.white_papers import WhitePaper, ingest_white_papers

PAPERS = [
    WhitePaper("経済財政白書", "https://www5.cao.go.jp/keizai3/whitepaper.html"),
    WhitePaper("防災白書", "https://www.bousai.go.jp/kaigirep/hakusho/index.html"),
    WhitePaper("高齢社会白書", "https://www8.cao.go.jp/kourei/whitepaper/index-w.html"),
    WhitePaper("障害者白書", "https://www8.cao.go.jp/shougai/whitepaper/index-w.html"),
    WhitePaper("交通安全白書", "https://www8.cao.go.jp/koutu/taisaku/index-t.html"),
    WhitePaper("男女共同参画白書", "https://www.gender.go.jp/about_danjo/whitepaper/index.html"),
    WhitePaper("原子力白書", "https://www.aec.go.jp/kettei/hakusho/"),
]
# これを超えたら次の PDF に進まず、残りを次の回に回す
MAX_MINUTES = int(os.environ.get("WHITE_PAPERS_MAX_MINUTES", "60"))


def download_white_papers() -> None:
    ingest_white_papers("cao", PAPERS, user_agent="queria-dataset-cao (+https://queria.io/)", max_minutes=MAX_MINUTES)
