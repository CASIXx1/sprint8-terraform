import json
import pytest
from unittest.mock import MagicMock, patch
from lambda_function.create_memo import lambda_handler as create_handler
from lambda_function.get_memos import lambda_handler as get_all_handler
from lambda_function.get_memo import lambda_handler as get_one_handler
from lambda_function.update_memo import lambda_handler as update_handler
from lambda_function.delete_memo import lambda_handler as delete_handler

def test_create_memo_success():
    event = {'body': json.dumps({'title': 'Test Title', 'content': 'Test Content'})}
    with patch('lambda_function.create_memo.table') as mock_table:
        response = create_handler(event, None)
        assert response['statusCode'] == 200
        body = json.loads(response['body'])
        assert body['message'] == 'メモの作成に成功しました。'
        assert 'id' in body
        mock_table.put_item.assert_called_once()

def test_get_memos_success():
    items = [{'id': '1', 'title': 'Title 1', 'content': 'Content 1'}]
    with patch('lambda_function.get_memos.table') as mock_table:
        mock_table.scan.return_value = {'Items': items}
        response = get_all_handler({}, None)
        assert response['statusCode'] == 200
        assert json.loads(response['body']) == items

def test_get_memo_success():
    item = {'id': '1', 'title': 'Title 1', 'content': 'Content 1'}
    event = {'pathParameters': {'id': '1'}}
    with patch('lambda_function.get_memo.table') as mock_table:
        mock_table.get_item.return_value = {'Item': item}
        response = get_one_handler(event, None)
        assert response['statusCode'] == 200
        assert json.loads(response['body']) == item

def test_get_memo_missing_id():
    event = {'pathParameters': None}
    response = get_one_handler(event, None)
    assert response['statusCode'] == 400
    assert json.loads(response['body'])['error'] == 'idをパスパラメータに入れてください。'

def test_update_memo_success():
    item = {'id': '1', 'title': 'Old Title', 'content': 'Old Content'}
    event = {
        'pathParameters': {'id': '1'},
        'body': json.dumps({'title': 'New Title'})
    }
    with patch('lambda_function.update_memo.table') as mock_table:
        mock_table.get_item.return_value = {'Item': item}
        response = update_handler(event, None)
        assert response['statusCode'] == 200
        body = json.loads(response['body'])
        assert body['message'] == 'メモの更新に成功しました。'
        mock_table.put_item.assert_called_once()

def test_update_memo_missing_id():
    event = {'pathParameters': None}
    response = update_handler(event, None)
    assert response['statusCode'] == 400
    assert json.loads(response['body'])['error'] == 'idをパスパラメータに入れてください。'

def test_delete_memo_success():
    item = {'id': '1', 'title': 'Title', 'content': 'Content'}
    event = {'pathParameters': {'id': '1'}}
    with patch('lambda_function.delete_memo.table') as mock_table:
        mock_table.get_item.return_value = {'Item': item}
        response = delete_handler(event, None)
        assert response['statusCode'] == 200
        body = json.loads(response['body'])
        assert body['message'] == 'メモの削除に成功しました。'
        mock_table.delete_item.assert_called_once()

def test_delete_memo_missing_id():
    event = {'pathParameters': None}
    response = delete_handler(event, None)
    assert response['statusCode'] == 400
    assert json.loads(response['body'])['error'] == 'idをパスパラメータに入れてください。'
