import asyncio

async def main():
    try:
        from winrt.windows.media.control import GlobalSystemMediaTransportControlsSessionManager
    except Exception as exc:
        print("No se pudo importar WinRT:", exc)
        return 2
    try:
        manager = await GlobalSystemMediaTransportControlsSessionManager.request_async()
    except Exception as exc:
        print("Windows no permitio acceder a las sesiones multimedia:", exc)
        return 3
    sessions = list(manager.get_sessions() or [])
    current = manager.get_current_session()
    if current is not None and all(current != item for item in sessions):
        sessions.append(current)
    if not sessions:
        print("Windows no muestra sesiones multimedia activas.")
        print("Inicia una cancion o video en Brave y vuelve a ejecutar esta prueba.")
        return 1
    print("SESIONES MULTIMEDIA DETECTADAS EN WINDOWS")
    for index, session in enumerate(sessions, 1):
        source = str(getattr(session, "source_app_user_model_id", "") or "(aplicacion desconocida)")
        playback = session.get_playback_info()
        status = str(playback.playback_status if playback else "desconocido")
        try:
            props = await session.try_get_media_properties_async()
            title = str(getattr(props, "title", "") or "(sin titulo/metadatos)")
            artist = str(getattr(props, "artist", "") or getattr(props, "album_artist", "") or "(sin artista)")
        except Exception as exc:
            title, artist = "(no se pudieron leer metadatos)", str(exc)
        marker = "  <-- SESION ACTUAL" if current is not None and session == current else ""
        print(f"\\n{index}. Aplicacion: {source}{marker}")
        print(f"   Estado: {status}\\n   Titulo: {title}\\n   Artista: {artist}")
    return 0

if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
