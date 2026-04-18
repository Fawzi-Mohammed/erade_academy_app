<?php

namespace App\Services;

use App\Models\User;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Password;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

class AuthService
{
    public function register(array $attributes): array
    {
        $user = User::query()->create([
            'name' => $attributes['name'],
            'username' => $attributes['username'],
            'email' => $attributes['email'],
            'phone_number' => $attributes['phone_number'] ?? null,
            'academic_status' => $attributes['academic_status'],
            'password' => Hash::make($attributes['password']),
        ]);

        return [
            'user' => $user,
            'token' => $user->createToken('mobile-token')->plainTextToken,
        ];
    }

    public function login(array $credentials): array
    {
        if (!Auth::attempt([
            'email' => $credentials['email'],
            'password' => $credentials['password'],
        ])) {
            throw ValidationException::withMessages([
                'email' => ['The provided credentials do not match our records.'],
            ]);
        }

        $user = User::query()->where('email', $credentials['email'])->firstOrFail();
        $user->tokens()->delete();

        return [
            'user' => $user,
            'token' => $user->createToken('mobile-token')->plainTextToken,
        ];
    }

    public function logout(User $user): void
    {
        $user->currentAccessToken()?->delete();
    }

    public function forgotPassword(array $attributes): string
    {
        $status = Password::sendResetLink([
            'email' => $attributes['email'],
        ]);

        if ($status !== Password::RESET_LINK_SENT) {
            throw ValidationException::withMessages([
                'email' => [__($status)],
            ]);
        }

        return $status;
    }

    public function resetPassword(array $attributes): string
    {
        $status = Password::reset(
            $attributes,
            function (User $user, string $password): void {
                $user->forceFill([
                    'password' => Hash::make($password),
                    'remember_token' => Str::random(60),
                ])->save();

                $user->tokens()->delete();
            },
        );

        if ($status !== Password::PASSWORD_RESET) {
            throw ValidationException::withMessages([
                'email' => [__($status)],
            ]);
        }

        return $status;
    }
}
