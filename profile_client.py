#!/usr/bin/env python3
"""
Клиент для тестирования gRPC сервиса получения профиля.
"""

import grpc
import profile_pb2
import profile_pb2_grpc


def get_profile(user_id):
    """Получить профиль пользователя."""
    with grpc.insecure_channel('localhost:50051') as channel:
        stub = profile_pb2_grpc.ProfileServiceStub(channel)
        request = profile_pb2.ProfileRequest(user_id=user_id)
        response = stub.GetProfile(request)
        return response


def main():
    """Тестирование сервиса."""
    print("Тестирование gRPC сервиса профиля...\n")
    
    # Тест 1: Существующий пользователь
    print("Запрос профиля для user_id='1':")
    response = get_profile("1")
    if response.found:
        p = response.profile
        print(f"  ID: {p.user_id}")
        print(f"  Имя: {p.name}")
        print(f"  Email: {p.email}")
        print(f"  Возраст: {p.age}")
        print(f"  Интересы: {', '.join(p.interests)}")
    else:
        print("  Профиль не найден")
    
    print()
    
    # Тест 2: Несуществующий пользователь
    print("Запрос профиля для user_id='999':")
    response = get_profile("999")
    if response.found:
        p = response.profile
        print(f"  ID: {p.user_id}")
        print(f"  Имя: {p.name}")
    else:
        print("  Профиль не найден (ожидаемо)")
    
    print("\nТестирование завершено!")


if __name__ == "__main__":
    main()
