## Create index

# curl -X PUT "localhost:9200/my_index" \
#   -H 'Content-Type: application/json' \
#   -d '{
#     "settings": {
#       "number_of_shards": 1,
#       "number_of_replicas": 1
#     },
#     "mappings": {
#       "properties": {
#         "title": { "type": "text" },
#         "price": { "type": "float" },
#         "created_at": { "type": "date" }
#       }
#     }
#   }'

## Index a Document

# curl -X PUT "localhost:9200/my_index/_doc/1" \
#   -H 'Content-Type: application/json' \
#   -d '{
#     "title": "Product Name",
#     "price": 29.99,
#     "created_at": "2025-12-07"
#   }'

## Index Vector

# curl -X PUT "localhost:9200/hotels-index" \
#   -H 'Content-Type: application/json' \
#   -d '{
#   "settings": {
#     "index.knn": true
#   },
#   "mappings": {
#     "properties": {
#       "location": {
#         "type": "knn_vector",
#         "dimension": 2,
#         "space_type": "l2"
#       }
#     }
#   }
# }'

## Querry all

curl -X GET "http://localhost:9200/my_index/_search?pretty" -H 'Content-Type: application/json' -d'
{
  "query": {
    "match_all": {}
  }
}'