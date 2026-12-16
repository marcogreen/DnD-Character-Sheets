// Único punto de acceso al backend. Todos los errores pasan por aquí.

export class ApiError extends Error {
  constructor(message, status) {
    super(message);
    this.status = status;
  }
}

let token = null;

try {
  token = sessionStorage.getItem('dm_token');
} catch {
  // El almacenamiento de sesión puede no estar disponible.
}

let onError = (msg) => console.error(msg);

export const setErrorHandler = (fn) => {
  onError = fn;
};

export const hasDmToken = () => !!token;

export function setDmToken(value) {
  token = value;

  try {
    value
      ? sessionStorage.setItem('dm_token', value)
      : sessionStorage.removeItem('dm_token');
  } catch {
    // Ignorar errores de almacenamiento.
  }
}

async function request(method, url, body, { silent = false } = {}) {
  const headers = { 'Content-Type': 'application/json' };

  if (token) {
    headers.Authorization = `Bearer ${token}`;
  }

  try {
    const res = await fetch(url, {
      method,
      headers,
      body: body === undefined ? undefined : JSON.stringify(body),
    });

    let data = null;

    try {
      data = await res.json();
    } catch {
      // Respuesta sin cuerpo JSON.
    }

    if (!res.ok) {
      if (res.status === 401 && token) {
        const message = data?.error || '';

      if (
        message.includes('sesión de administrador') ||
        message.includes('autenticación de administrador')
      ) {
        setDmToken(null);
      }
    }

      throw new ApiError(
        (data && data.error) || `Error ${res.status}`,
        res.status
      );
    }

    return data;
  } catch (err) {
    const error = err instanceof ApiError
      ? err
      : new ApiError('No se pudo conectar con el servidor.', 0);

    if (!silent) onError(error.message);

    throw error;
  }
}

// Autenticación del DM.
export async function dmAuth(action, password, newPassword, setupSecret) {
  const payload = { action, password };

  if (newPassword !== undefined) payload.newPassword = newPassword;
  if (setupSecret !== undefined) payload.setupSecret = setupSecret;

  const { token: newToken } = await request(
    'POST',
    '/api/auth',
    payload
  );

  setDmToken(newToken);
  return newToken;
}

// Personajes.
export const listCharacters = () =>
  request('GET', '/api/characters');

export const getCharacter = async (id) =>
  (await request('GET', `/api/characters/${encodeURIComponent(id)}`)).character;

export const createCharacter = (payload) =>
  request('POST', '/api/characters', payload);

export const updateCharacter = async (id, payload) =>
  (await request('PUT', `/api/characters/${encodeURIComponent(id)}`, payload)).character;

export const deleteCharacter = (id) =>
  request('DELETE', `/api/characters/${encodeURIComponent(id)}`);


// Recursos.
export const createResource = (payload) =>
  request('POST', '/api/resources', payload);

export const updateResource = async (id, payload) =>
  (await request(
    'PUT',
    `/api/resources/${encodeURIComponent(id)}`,
    payload
  )).resource;

export const deleteResource = (id) =>
  request('DELETE', `/api/resources/${encodeURIComponent(id)}`);

export const changeResource = (id, change) =>
  request('PATCH', `/api/resources/${encodeURIComponent(id)}`, change);

export const rest = (characterId, kind) =>
  request(
    'PATCH',
    `/api/resources/${encodeURIComponent(characterId)}`,
    { rest: kind, characterId }
  );


// Entradas: habilidades, conjuros, animales e inventario.
export const createEntry = (payload) =>
  request('POST', '/api/entries', payload);

export const updateEntry = async (id, payload) =>
  (await request('PUT', `/api/entries/${encodeURIComponent(id)}`, payload)).entry;

export const deleteEntry = (id) =>
  request('DELETE', `/api/entries/${encodeURIComponent(id)}`);

export const transferInventory = (payload) =>
  request('POST', '/api/inventory/transfer', payload);

// Sincronización y feed.
export const sync = (since, characterId) =>
  request(
    'GET',
    `/api/sync?since=${since}&characterId=${encodeURIComponent(characterId || '')}`,
    undefined,
    { silent: true }
  );

export const getFeed = () =>
  request('GET', '/api/feed');

export const clearFeed = () =>
  request('DELETE', '/api/feed');

// Registra un evento (tirada) en el feed compartido. Silencioso: no bloquea la UI.
export const postFeed = (payload) =>
  request('POST', '/api/feed', { eventType: 'roll', ...payload }, { silent: true });
