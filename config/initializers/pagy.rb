require "pagy/extras/bootstrap" # если планируете использовать стили Bootstrap
require "pagy/extras/overflow"  # полезно, если введут несуществующую страницу

Pagy::DEFAULT[:items] = 30
