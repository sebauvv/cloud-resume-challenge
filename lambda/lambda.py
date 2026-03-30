import json
import boto3
import os

dynamodb = boto3.resource('dynamodb')

def lambda_handler(event, context):
    
    table_name = os.environ['TABLE_NAME']
    table = dynamodb.Table(table_name)

    key = {'id': 'counter'}

    try:
        response = table.update_item (
            Key = key,
            UpdateExpression = 'ADD #c :incr',
            ExpressionAttributeNames={'#c': 'count'},
            ExpressionAttributeValues={':incr': 1},
            ReturnValues='UPDATED_NEW'
        )

        new_count = response['Attributes']['count']
    
    except Exception as e:
        # Si falla (por ejemplo, la tabla está vacía), asumimos que debemos crear el ítem
        print(f"Error al actualizar: {str(e)}. Creando ítem inicial.")
        
        # ítem con count = 1 (primera visita)
        table.put_item(
            Item={
                'id': 'counter',
                'count': 1
            }
        )
        new_count = 1


    return {
        'statusCode': 200,
        'headers': {
            'Content-Type': 'application/json',
            'Access-Control-Allow-Origin': '*' 
        },
        'body': json.dumps({'count': int(new_count)})
    }
