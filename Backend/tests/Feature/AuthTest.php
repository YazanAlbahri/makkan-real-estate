<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Foundation\Testing\WithFaker;
use Tests\TestCase;
use App\Models\User;
use Illuminate\Support\Facades\Hash;

class AuthTest extends TestCase
{
    use RefreshDatabase; // يمسح قاعدة البيانات بعد كل اختبار

    /** @test */
    public function user_can_login_with_correct_credentials()
    {
        // إنشاء مستخدم تجريبي
        $user = User::factory()->create([
            'email' => 'test@example.com',
            'password' => Hash::make('password123'), // تأكد من التشفير
        ]);

        // محاولة تسجيل الدخول
        $response = $this->post('/login', [
            'email' => 'test@example.com',
            'password' => 'password123',
        ]);

        // طباعة الاستجابة للتحقق
        $response->dump();

        // تحقق من أن المستخدم تم تسجيل دخوله
        $this->assertAuthenticatedAs($user);

        // تحقق من إعادة التوجيه إلى المسار الصحيح
        $response->assertRedirect('/dashboard');
    }

    /** @test */
    public function user_cannot_login_with_wrong_password()
    {
        // إنشاء مستخدم
        $user = User::factory()->create([
            'email' => 'test@example.com',
            'password' => Hash::make('password123'),
        ]);

        // محاولة تسجيل الدخول بكلمة مرور خاطئة
        $response = $this->post('/login', [
            'email' => 'test@example.com',
            'password' => 'wrongpassword',
        ]);

        // تحقق من أن المستخدم لم يتم تسجيل دخوله
        $this->assertGuest();

        // تحقق من ظهور رسالة خطأ
        $response->assertSessionHasErrors('email');
    }
}
