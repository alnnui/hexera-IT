# 🎨 Изменения во фронтенде

## 📂 Структура проекта

```
src/
├── components/
│   ├── Auth/
│   │   └── AuthModal.tsx              ✨ НОВЫЙ - Модальное окно авторизации
│   ├── Forms/
│   │   ├── VolunteerForm.tsx          ✨ НОВЫЙ - Форма волонтёра
│   │   ├── PsychologistForm.tsx       ✨ НОВЫЙ - Форма психолога
│   │   ├── ChapterForm.tsx            ✨ НОВЫЙ - Форма филиала
│   │   └── PartnerForm.tsx            ✨ НОВЫЙ - Форма партнёра
│   └── Layout/
│       └── Header.tsx                 🔧 ИЗМЕНЁН - Добавлены кнопки Sign In/Up
├── contexts/
│   └── AuthContext.tsx                ✨ НОВЫЙ - Контекст авторизации
├── lib/
│   ├── supabase.ts                    🔧 ИЗМЕНЁН - Добавлены типы
│   └── translations.ts                🔧 ИЗМЕНЁН - Добавлены переводы
├── pages/
│   ├── GetInvolvedPage.tsx            🔧 ИЗМЕНЁН - Формы вместо Instagram
│   └── PartnerPage.tsx                🔧 ИЗМЕНЁН - Форма вместо mailto
└── App.tsx                             🔧 ИЗМЕНЁН - Добавлен AuthProvider
```

## 📝 Детальные изменения

### 1. src/components/Auth/AuthModal.tsx (НОВЫЙ)
**Функционал:**
- Модальное окно для входа/регистрации
- 3 режима: Sign In, Sign Up, Reset Password
- Валидация форм
- Обработка ошибок
- Многоязычность

**Использование:**
```tsx
<AuthModal 
  isOpen={authModalOpen}
  onClose={() => setAuthModalOpen(false)}
  defaultMode="signin"
/>
```

---

### 2. src/contexts/AuthContext.tsx (НОВЫЙ)
**Функционал:**
- Управление состоянием пользователя
- Автоматическая загрузка профиля
- Методы: signUp, signIn, signOut, resetPassword
- Отслеживание изменений сессии

**Использование:**
```tsx
const { user, profile, signIn, signOut } = useAuth();
```

---

### 3. src/components/Forms/ (4 НОВЫХ ФАЙЛА)

#### VolunteerForm.tsx
**Поля:**
- Full Name, Email, Phone, City
- Motivation (textarea)
- Availability (textarea)
- Skills (textarea, optional)

#### PsychologistForm.tsx
**Поля:**
- Full Name, Email, Phone, City
- Specialization
- Experience Years (number)
- License Number
- About (textarea)

#### ChapterForm.tsx
**Поля:**
- Full Name, Email, Phone, City
- Institution/Organization
- Team Size (number, optional)
- Proposal (textarea)

#### PartnerForm.tsx
**Поля:**
- Company Name
- Contact Name, Email, Phone
- Company Type (select)
- Message (textarea)

**Общие фичи всех форм:**
- ✅ Валидация полей
- ✅ Отправка в Supabase
- ✅ Success/Error сообщения
- ✅ Автоподстановка email для авторизованных
- ✅ Работа без авторизации
- ✅ Многоязычность

---

### 4. src/components/Layout/Header.tsx (ИЗМЕНЁН)

**Добавлено:**
```tsx
// Импорты
import { useAuth } from '../../contexts/AuthContext';
import { User, LogOut } from 'lucide-react';
import { AuthModal } from '../Auth/AuthModal';

// Состояние
const { user, profile, signOut } = useAuth();
const [authModalOpen, setAuthModalOpen] = useState(false);
const [authMode, setAuthMode] = useState<'signin' | 'signup'>('signin');

// Кнопки авторизации
{user ? (
  <div className="relative group">
    <button>
      <User /> {profile?.full_name || user.email}
    </button>
    <div className="dropdown">
      <button onClick={signOut}>
        <LogOut /> Sign Out
      </button>
    </div>
  </div>
) : (
  <>
    <button onClick={() => openAuthModal('signin')}>Sign In</button>
    <button onClick={() => openAuthModal('signup')}>Sign Up</button>
  </>
)}

// Модальное окно
<AuthModal 
  isOpen={authModalOpen}
  onClose={() => setAuthModalOpen(false)}
  defaultMode={authMode}
/>
```

---

### 5. src/pages/GetInvolvedPage.tsx (ИЗМЕНЁН)

**Было:**
```tsx
// Instagram ссылки
<a href="https://instagram.com/umainury_org">
  <Instagram /> @umainury_org
</a>
```

**Стало:**
```tsx
// Формы приложений
import { VolunteerForm } from '../components/Forms/VolunteerForm';
import { PsychologistForm } from '../components/Forms/PsychologistForm';
import { ChapterForm } from '../components/Forms/ChapterForm';

const [activeForm, setActiveForm] = useState<'volunteer' | 'psychologist' | 'chapter' | null>(null);

// Кнопки для открытия форм
<button onClick={() => setActiveForm('volunteer')}>
  Apply Now
</button>

// Условный рендеринг форм
{activeForm === 'volunteer' && <VolunteerForm />}
{activeForm === 'psychologist' && <PsychologistForm />}
{activeForm === 'chapter' && <ChapterForm />}
```

---

### 6. src/pages/PartnerPage.tsx (ИЗМЕНЁН)

**Было:**
```tsx
// mailto ссылка
<a href="mailto:umainury@outlook.com">
  <Mail /> umainury@outlook.com
</a>
```

**Стало:**
```tsx
// Форма партнёра
import { PartnerForm } from '../components/Forms/PartnerForm';

<PartnerForm />
```

---

### 7. src/App.tsx (ИЗМЕНЁН)

**Добавлено:**
```tsx
import { AuthProvider } from './contexts/AuthContext';

function App() {
  return (
    <AuthProvider>
      <div className="min-h-screen">
        {/* Весь контент обёрнут в AuthProvider */}
      </div>
    </AuthProvider>
  );
}
```

---

### 8. src/lib/supabase.ts (ИЗМЕНЁН)

**Добавлено:**
```tsx
// TypeScript типы
export type Profile = {
  id: string;
  email?: string;
  full_name?: string;
  phone?: string;
  city?: string;
  is_verified?: boolean;
  is_admin?: boolean;
  created_at?: string;
  updated_at?: string;
};

export type VolunteerApplication = { ... };
export type PsychologistApplication = { ... };
export type ChapterApplication = { ... };
export type PartnerInquiry = { ... };
```

---

### 9. src/lib/translations.ts (ИЗМЕНЁН)

**Добавлено ~100 новых переводов:**
```tsx
auth: {
  signIn: 'Sign In',
  signUp: 'Sign Up',
  signOut: 'Sign Out',
  email: 'Email',
  password: 'Password',
  fullName: 'Full Name',
  // ... ещё 10+ ключей
},
forms: {
  fullName: 'Full Name',
  email: 'Email',
  phone: 'Phone',
  city: 'City',
  submit: 'Submit Application',
  volunteerTitle: 'Volunteer Application',
  psychologistTitle: 'Psychologist Application',
  // ... ещё 50+ ключей
}
```

---

## 🎯 Что работает

### Авторизация:
✅ Регистрация новых пользователей
✅ Вход существующих пользователей
✅ Выход из системы
✅ Восстановление пароля
✅ Автоматическое создание профиля
✅ Сохранение сессии

### Формы:
✅ Отправка заявок волонтёров
✅ Отправка заявок психологов
✅ Отправка заявок на филиалы
✅ Отправка запросов партнёров
✅ Валидация всех полей
✅ Сообщения об успехе/ошибках

### UI/UX:
✅ Responsive дизайн
✅ Кнопки Sign In/Up в Header
✅ Меню пользователя с Sign Out
✅ Модальное окно авторизации
✅ Анимации и переходы
✅ Многоязычность (EN, частично RU/KK)

---

## 📦 Сборка проекта

```bash
npm run build
```

**Результат:**
```
✓ 1563 modules transformed
dist/index.html                   0.79 kB
dist/assets/index-BOFuJJfZ.css   27.92 kB
dist/assets/index-CFr0gdAq.js   405.76 kB
✓ built successfully
```

---

## 🔗 Связь с бэкендом

Все формы отправляют данные в Supabase:
```tsx
const { error } = await supabase
  .from('volunteer_applications')
  .insert([application]);
```

Авторизация использует Supabase Auth:
```tsx
const { error } = await supabase.auth.signUp({
  email,
  password,
  options: { data: { full_name: fullName } }
});
```

---

**Все изменения протестированы и работают! ✅**
