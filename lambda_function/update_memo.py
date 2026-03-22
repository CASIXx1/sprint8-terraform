import json
import boto3
import datetime

dynamodb = boto3.resource('dynamodb', region_name='ap-northeast-1')
table = dynamodb.Table('memos')

def lambda_handler(event, context):
    try:
        path_params = event.get('pathParameters') or {}
        id = path_params.get('id')
        
        if not id or not str(id).strip():
            return {
                'statusCode': 400,
                'body': json.dumps({'error': 'idをパスパラメータに入れてください。'}, ensure_ascii=False)
            }
            
        body = json.loads(event.get('body') or '{}')
        title = str(body.get('title', '')).strip()
        content = str(body.get('content', '')).strip()
        
        if not title and not content:
            return {
                'statusCode': 400,
                'body': json.dumps({'errors': ['titleまたはcontentが必須です。']}, ensure_ascii=False)
            }
            
        response = table.get_item(Key={'id': id})
        
        if 'Item' not in response:
            return {
                'statusCode': 404,
                'body': json.dumps({'error': '更新対象のメモが見つかりません。'}, ensure_ascii=False)
            }
            
        item = response['Item']
        if title:
            item['title'] = title
        if content:
            item['content'] = content
            
        jst = datetime.timezone(datetime.timedelta(hours=9))
        item['updatedAt'] = datetime.datetime.now(jst).strftime('%Y-%m-%d %H:%M:%S %z')
        
        table.put_item(Item=item)
        
        return {
            'statusCode': 200,
            'body': json.dumps({
                'message': 'メモの更新に成功しました。',
                'id': id
            }, ensure_ascii=False)
        }
    except Exception as e:
        print(f"Error: {str(e)}")
        return {
            'statusCode': 500,
            'body': json.dumps({'error': 'Internal server error'}, ensure_ascii=False)
        }
