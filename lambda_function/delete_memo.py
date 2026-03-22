import json
import boto3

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
            
        response = table.get_item(Key={'id': id})
        
        if 'Item' not in response:
            return {
                'statusCode': 404,
                'body': json.dumps({'error': '削除対象のメモが見つかりません。'}, ensure_ascii=False)
            }
            
        table.delete_item(Key={'id': id})
        
        return {
            'statusCode': 200,
            'body': json.dumps({
                'message': 'メモの削除に成功しました。',
                'id': id
            }, ensure_ascii=False)
        }
    except Exception as e:
        print(f"Error: {str(e)}")
        return {
            'statusCode': 500,
            'body': json.dumps({'error': 'Internal server error'}, ensure_ascii=False)
        }
