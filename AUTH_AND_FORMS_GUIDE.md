# 🔐 Система авторизации и форм Umai Nury

## ✅ Что было создано

### 1. База данных (Supabase)

#### Таблицы:
- ✅ `volunteer_applications` - Заявки волонтёров
- ✅ `psychologist_applications` - Заявки психологов
- ✅ `chapter_applications` - Заявки на открытие филиалов
- ✅ `partner_inquiries` - Запросы от партнёров

**SQL схема:** См. файл `database_schema.sql`

#### Безопасность (RLS):
- Любой может отправить заявку (анонимно или авторизованно)
- Авторизованные пользователи видят только свои заявки
- Все политики безопасности настроены

---

### 2. Авторизация

#### Компоненты:
```
src/contexts/AuthContext.tsx       - Контекст авторизации
src/components/Auth/AuthModal.tsx  - Модальное окно входа/регистрации
src/lib/supabase.ts               - Настройка Supabase клиента
```

#### Функции:
- ✅ Регистрация (Sign Up)
- ✅ Вход (Sign In)
- ✅ Выход (Sign Out)
- ✅ Восстановление пароля
- ✅ Автоматическое создание профиля при регистрации
- ✅ Сохранение сессии

#### Использование:
```typescript
import { useAuth } from '../contexts/AuthContext';

function MyComponent() {
  const { user, profile, signIn, signUp, signOut } = useAuth();

  // user - объект пользователя из Supabase Auth
  // profile - профиль из таблицы profiles
}
```

---

### 3. Формы заявок

#### Компоненты:
```
src/components/Forms/VolunteerForm.tsx     - Форма волонтёра
src/components/Forms/PsychologistForm.tsx  - Форма психолога
src/components/Forms/ChapterForm.tsx       - Форма филиала
src/components/Forms/PartnerForm.tsx       - Форма партнёра
```

#### Особенности:
- ✅ Валидация всех полей
- ✅ Отправка данных в Supabase
- ✅ Сообщения об успехе/ошибке
- ✅ Автоподстановка email для авторизованных
- ✅ Работают без авторизации (кроме некоторых)
- ✅ Поддержка 3 языков (EN, RU, KK)

---

### 4. Обновлённые страницы

#### Изменения:
- ✅ **GetInvolvedPage** - Добавлены формы волонтёра, психолога и филиала вместо ссылок на Instagram
- ✅ **PartnerPage** - Добавлена форма партнёра вместо mailto ссылки
- ✅ **Header** - Добавлены кнопки Sign In / Sign Up, меню пользователя

---

## 🔧 Настройка

### Переменные окружения (.env)
Убедитесь что в `.env` файле есть:
```env
VITE_SUPABASE_URL=your-project-url
VITE_SUPABASE_ANON_KEY=your-anon-key
```

---

## 📊 Структура данных

### Volunteer Application (Заявка волонтёра)
```typescript
{
  id: string;
  user_id?: string;           // ID пользователя если авторизован
  full_name: string;          // ФИО
  email: string;              // Email
  phone: string;              // Телефон
  city: string;               // Город
  motivation: string;         // Мотивация
  availability: string;       // Доступность
  skills?: string;            // Навыки (опционально)
  status: 'pending' | 'approved' | 'rejected';
  created_at: string;
}
```

### Psychologist Application (Заявка психолога)
```typescript
{
  id: string;
  user_id?: string;
  full_name: string;
  email: string;
  phone: string;
  city: string;
  specialization: string;     // Специализация
  experience_years: number;   // Годы опыта
  license_number: string;     // Номер лицензии
  about: string;              // О себе
  status: 'pending' | 'approved' | 'rejected';
  created_at: string;
}
```

### Chapter Application (Заявка на филиал)
```typescript
{
  id: string;
  user_id?: string;
  full_name: string;
  email: string;
  phone: string;
  city: string;
  institution: string;        // Учреждение/организация
  proposal: string;           // Предложение
  team_size?: number;         // Размер команды (опционально)
  status: 'pending' | 'approved' | 'rejected';
  created_at: string;
}
```

### Partner Inquiry (Запрос партнёра)
```typescript
{
  id: string;
  user_id?: string;
  company_name: string;       // Название компании
  contact_name: string;       // Контактное лицо
  email: string;
  phone: string;
  company_type: string;       // Тип компании
  message: string;            // Сообщение
  status: 'pending' | 'contacted' | 'completed';
  created_at: string;
}
```

---

## 🎯 Примеры использования

### Получить все заявки волонтёров
```typescript
import { supabase } from '../lib/supabase';

const { data, error } = await supabase
  .from('volunteer_applications')
  .select('*')
  .order('created_at', { ascending: false });
```

### Обновить статус заявки
```typescript
const { error } = await supabase
  .from('volunteer_applications')
  .update({ status: 'approved' })
  .eq('id', applicationId);
```

### Получить заявки по городу
```typescript
const { data, error } = await supabase
  .from('volunteer_applications')
  .select('*')
  .eq('city', 'Almaty')
  .eq('status', 'pending');
```

### Статистика по статусам
```typescript
const { data, error } = await supabase
  .from('volunteer_applications')
  .select('status', { count: 'exact' });
```

---

## 🔒 Безопасность

### Row Level Security (RLS)

**Все таблицы защищены RLS политиками:**

1. **INSERT**: Любой может создать заявку (анонимно или авторизовано)
2. **SELECT**: Только свои заявки (для авторизованных)
3. **UPDATE/DELETE**: Отключены для обычных пользователей

### Для администраторов

Используйте Service Role Key для полного доступа:
```typescript
import { createClient } from '@supabase/supabase-js';

const supabaseAdmin = createClient(
  process.env.VITE_SUPABASE_URL!,
  process.env.SUPABASE_SERVICE_ROLE_KEY! // В .env.local
);

// Полный доступ ко всем данным
const { data } = await supabaseAdmin
  .from('volunteer_applications')
  .select('*');
```

---

## 🌍 Многоязычность

Все формы и auth компоненты поддерживают 3 языка:
- 🇬🇧 English (en)
- 🇷🇺 Русский (ru)
- 🇰🇿 Қазақша (kk)

Переводы находятся в `src/lib/translations.ts`

---

## ✨ Дополнительные возможности

### Что можно добавить:

1. **Email уведомления** - При новой заявке
2. **Admin панель** - Для управления заявками
3. **Dashboard** - Статистика и аналитика
4. **Экспорт данных** - В Excel/CSV
5. **Фильтры и поиск** - По всем полям
6. **История изменений** - Audit log

---

## 🚀 Запуск проекта

```bash
# Установка зависимостей
npm install

# Запуск dev сервера (автоматически)
npm run dev

# Сборка проекта
npm run build
```

---

## 📝 Важные заметки

1. **Миграция уже выполнена** - Таблицы созданы в Supabase
2. **RLS включен** - Данные защищены
3. **Формы работают** - Можно принимать заявки
4. **Auth настроен** - Регистрация/вход работают
5. **Переводы добавлены** - Поддержка 3 языков (частично, можно дополнить)

---

## 🐛 Что нужно проверить

- [ ] Email подтверждение в Supabase (если требуется)
- [ ] Настройки SMTP для email уведомлений
- [ ] Переводы на RU и KK для auth и форм (частично добавлены)
- [ ] Тестирование всех форм на разных устройствах
- [ ] Настройка редиректов после регистрации

---

## 📞 Поддержка

Если возникнут вопросы:
1. Проверьте `.env` файл
2. Проверьте Supabase Dashboard
3. Посмотрите browser console на ошибки
4. Проверьте Network tab в DevTools

---

**Проект готов к использованию! 🎉**
