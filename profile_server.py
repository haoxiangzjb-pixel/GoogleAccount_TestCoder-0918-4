#!/usr/bin/env python3
"""
gRPC сервер для сервиса получения профиля пользователя.
"""

import grpc
from concurrent import futures
import profile_pb2
import profile_pb2_grpc


class ProfileServiceServicer(profile_pb2_grpc.ProfileServiceServicer):
    """Реализация сервиса ProfileService."""

    def GetProfile(self, request, context):
        """Получить профиль пользователя по user_id."""
        user_id = request.user_id

        # Пример данных профиля (в реальном приложении - из БД)
        profiles_db = {
            "1": {
                "user_id": "1",
                "name": "Иван Иванов",
                "email": "ivan@example.com",
                "age": 30,
                "interests": ["программирование", "спорт", "музыка"]
            },
            "2": {
                "user_id": "2",
                "name": "Мария Петрова",
                "email": "maria@example.com",
                "age": 25,
                "interests": ["дизайн", "фотография"]
            }
        }

        if user_id in profiles_db:
            data = profiles_db[user_id]
            profile = profile_pb2.Profile(
                user_id=data["user_id"],
                name=data["name"],
                email=data["email"],
                age=data["age"],
                interests=data["interests"]
            )
            return profile_pb2.ProfileResponse(profile=profile, found=True)
        else:
            return profile_pb2.ProfileResponse(
                profile=profile_pb2.Profile(),
                found=False
            )


def serve():
    """Запуск gRPC сервера."""
    server = grpc.server(futures.ThreadPoolExecutor(max_workers=10))
    profile_pb2_grpc.add_ProfileServiceServicer_to_server(
        ProfileServiceServicer(), server
    )
    
    port = "[::]:50051"
    server.add_insecure_port(port)
    server.start()
    print(f"gRPC сервер запущен на порту {port}")
    server.wait_for_termination()


if __name__ == "__main__":
    serve()
