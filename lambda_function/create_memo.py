import json
import boto3
import uuid
import datetime

dynamodb = boto3.resource('dynamodb', region_name='ap-northeast-1')
table = dynamodb.Table('memos')

def lambda_handler(event, context):
    try:
        body = json.loads(event.get('body') or '{}')
        
        title = str(body.get('title', '')).strip()
        content = str(body.get('content', '')).strip()
        
        errors = []
        if not title:
            errors.append('titleは必須です。')
        if not content:
            errors.append('contentは必須です。')
            
        if errors:
            return {
                'statusCode': 400,
                'body': json.dumps({'errors': errors}, ensure_ascii=False)
            }
            
        new_id = str(uuid.uuid4())
        jst = datetime.timezone(datetime.timedelta(hours=9))
        current_time = datetime.datetime.now(jst).strftime('%Y-%m-%d %H:%M:%S %z')
        
        item = {
            'id': new_id,
            'title': title,
            'content': content,
            'createdAt': current_time,
            'updatedAt': current_time
        }
        
        table.put_item(Item=item)
        
        return {
            'statusCode': 200,
            'body': json.dumps({
                'message': 'メモの作成に成功しました。',
                'id': new_id
            }, ensure_ascii=False)
        }
    except Exception as e:
        print(f"Error: {str(e)}")
        return {
            'statusCode': 500,
            'body': json.dumps({'error': 'Internal server error'}, ensure_ascii=False)
        }
