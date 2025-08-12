
import { useState } from 'react';
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Button } from "@/components/ui/button";
import { Badge } from "@/components/ui/badge";
import { Loader2, Check, X, Server } from "lucide-react";
import { goApiClient } from '@/lib/phpApiClient';

interface ApiTestResult {
  endpoint: string;
  status: 'pending' | 'success' | 'error';
  data?: any;
  error?: string;
}

export default function ApiTest() {
  const [testResult, setTestResult] = useState<ApiTestResult | null>(null);
  const [isRunning, setIsRunning] = useState(false);

  const runConnectionTest = async () => {
    setIsRunning(true);
    setTestResult({
      endpoint: 'Тест подключения к Go серверу',
      status: 'pending'
    });

    try {
      const data = await goApiClient.testConnection();
      console.log('Connection test result:', data);

      setTestResult({
        endpoint: 'Тест подключения к Go серверу',
        status: 'success',
        data
      });
    } catch (error) {
      setTestResult({
        endpoint: 'Тест подключения к Go серверу',
        status: 'error',
        error: error instanceof Error ? error.message : 'Неизвестная ошибка'
      });
    }

    setIsRunning(false);
  };

  const getStatusIcon = (status: ApiTestResult['status']) => {
    switch (status) {
      case 'pending':
        return <Loader2 className="h-4 w-4 animate-spin" />;
      case 'success':
        return <Check className="h-4 w-4 text-green-600" />;
      case 'error':
        return <X className="h-4 w-4 text-red-600" />;
    }
  };

  const getStatusBadge = (status: ApiTestResult['status']) => {
    switch (status) {
      case 'pending':
        return <Badge variant="secondary">Выполняется</Badge>;
      case 'success':
        return <Badge variant="default" className="bg-green-100 text-green-800">Успешно</Badge>;
      case 'error':
        return <Badge variant="destructive">Ошибка</Badge>;
    }
  };

  return (
    <div className="container mx-auto p-6">
      <div className="mb-6">
        <h1 className="text-3xl font-bold text-gray-900">Тестирование Go API</h1>
        <p className="text-gray-600 mt-2">
          Проверка подключения к серверу Go на порту 5001
        </p>
      </div>

      <Card className="mb-6">
        <CardHeader>
          <CardTitle className="flex items-center gap-2">
            <Server className="h-5 w-5" />
            Тестирование подключения
          </CardTitle>
          <CardDescription>
            Проверка работоспособности Go сервера
          </CardDescription>
        </CardHeader>
        <CardContent>
          <Button 
            onClick={runConnectionTest} 
            disabled={isRunning}
            className="w-full mb-4"
          >
            {isRunning ? (
              <>
                <Loader2 className="mr-2 h-4 w-4 animate-spin" />
                Проверка подключения...
              </>
            ) : (
              'Проверить подключение'
            )}
          </Button>

          {testResult && (
            <div className="flex items-center justify-between p-3 border rounded-lg">
              <div className="flex items-center space-x-3">
                {getStatusIcon(testResult.status)}
                <span className="font-medium">{testResult.endpoint}</span>
              </div>
              <div className="flex items-center space-x-3">
                {getStatusBadge(testResult.status)}
                {testResult.data && (
                  <span className="text-sm text-gray-500">
                    Сервер отвечает
                  </span>
                )}
              </div>
            </div>
          )}
        </CardContent>
      </Card>

      {testResult && (
        <Card>
          <CardHeader>
            <CardTitle>Детали тестирования</CardTitle>
            <CardDescription>
              Подробная информация о результате теста
            </CardDescription>
          </CardHeader>
          <CardContent>
            <div className="border-l-4 border-gray-200 pl-4">
              <h4 className="font-semibold flex items-center gap-2">
                {getStatusIcon(testResult.status)}
                {testResult.endpoint}
              </h4>
              
              {testResult.status === 'success' && testResult.data && (
                <div className="mt-2">
                  <p className="text-sm text-gray-600 mb-2">Ответ сервера:</p>
                  <pre className="bg-gray-100 p-2 rounded text-xs overflow-auto max-h-32">
                    {JSON.stringify(testResult.data, null, 2)}
                  </pre>
                </div>
              )}
              
              {testResult.status === 'error' && testResult.error && (
                <div className="mt-2">
                  <p className="text-sm text-red-600">Ошибка: {testResult.error}</p>
                  <p className="text-xs text-gray-500 mt-1">
                    Убедитесь, что Go сервер запущен на порту 5001
                  </p>
                </div>
              )}
            </div>
          </CardContent>
        </Card>
      )}
    </div>
  );
}
