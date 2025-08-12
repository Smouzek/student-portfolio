
import { useState } from 'react';
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Button } from "@/components/ui/button";
import { Badge } from "@/components/ui/badge";
import { Loader2, Check, X, Server } from "lucide-react";
import { goApiClient } from '@/lib/goApiClient';

export default function ApiTest() {
  const [isConnected, setIsConnected] = useState<boolean | null>(null);
  const [isLoading, setIsLoading] = useState(false);
  const [errorMessage, setErrorMessage] = useState<string>('');

  const testConnection = async () => {
    setIsLoading(true);
    setIsConnected(null);
    setErrorMessage('');

    try {
      await goApiClient.testConnection();
      setIsConnected(true);
    } catch (error) {
      setIsConnected(false);
      setErrorMessage(error instanceof Error ? error.message : 'Неизвестная ошибка');
    } finally {
      setIsLoading(false);
    }
  };

  const getStatusIcon = () => {
    if (isLoading) return <Loader2 className="h-4 w-4 animate-spin" />;
    if (isConnected === true) return <Check className="h-4 w-4 text-green-600" />;
    if (isConnected === false) return <X className="h-4 w-4 text-red-600" />;
    return <Server className="h-4 w-4" />;
  };

  const getStatusBadge = () => {
    if (isLoading) return <Badge variant="secondary">Проверка...</Badge>;
    if (isConnected === true) return <Badge className="bg-green-100 text-green-800">Подключен</Badge>;
    if (isConnected === false) return <Badge variant="destructive">Ошибка</Badge>;
    return <Badge variant="outline">Не проверено</Badge>;
  };

  return (
    <div className="container mx-auto p-6">
      <div className="mb-6">
        <h1 className="text-3xl font-bold text-gray-900">Тест подключения</h1>
        <p className="text-gray-600 mt-2">
          Проверка подключения к Go серверу на порту 5001
        </p>
      </div>

      <Card>
        <CardHeader>
          <CardTitle className="flex items-center gap-2">
            <Server className="h-5 w-5" />
            Go Server
          </CardTitle>
          <CardDescription>
            Проверка работоспособности Go API сервера
          </CardDescription>
        </CardHeader>
        <CardContent className="space-y-4">
          <Button 
            onClick={testConnection} 
            disabled={isLoading}
            className="w-full"
          >
            {isLoading ? 'Проверка подключения...' : 'Проверить подключение'}
          </Button>

          <div className="flex items-center justify-between p-3 border rounded-lg">
            <div className="flex items-center space-x-3">
              {getStatusIcon()}
              <span className="font-medium">Go Server (localhost:5001)</span>
            </div>
            {getStatusBadge()}
          </div>

          {isConnected === false && errorMessage && (
            <div className="p-3 bg-red-50 border border-red-200 rounded-lg">
              <p className="text-sm text-red-600">
                <strong>Ошибка:</strong> {errorMessage}
              </p>
              <p className="text-xs text-gray-500 mt-1">
                Убедитесь, что Go сервер запущен на порту 5001
              </p>
            </div>
          )}

          {isConnected === true && (
            <div className="p-3 bg-green-50 border border-green-200 rounded-lg">
              <p className="text-sm text-green-600">
                ✅ Подключение к Go серверу успешно установлено
              </p>
            </div>
          )}
        </CardContent>
      </Card>
    </div>
  );
}
