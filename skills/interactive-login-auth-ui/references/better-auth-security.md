# Better Auth + Interactive Login UI Security Integration

Pair the runnable HTML presets in `templates/` with **Better Auth** (`https://www.better-auth.com` and `vendor-skills/better-auth/`) plus `vibe-coding-security-guard` so every login, registration, PIN, and 6-digit OTP screen is production-hardened out of the box.

## 1. Hardened Server Setup (`src/lib/auth.ts`)

```ts
import { betterAuth } from "better-auth";
import { emailOTP, twoFactor } from "better-auth/plugins";

export const auth = betterAuth({
  secret: process.env.BETTER_AUTH_SECRET!, // >= 32 random bytes in .env (never commit)
  baseURL: process.env.BETTER_AUTH_URL!,
  trustedOrigins: [process.env.APP_ORIGIN!], // strict allowlist, never wildcard "*"

  emailAndPassword: {
    enabled: true,
    minPasswordLength: 8,
    maxPasswordLength: 128,
    requireEmailVerification: true,
  },

  rateLimit: {
    enabled: true,
    window: 60, // seconds
    max: 30,
    customRules: {
      "/sign-in/email": { window: 60, max: 5 },
      "/sign-in/email-otp": { window: 60, max: 5 },
      "/email-otp/send-verification-otp": { window: 60, max: 3 },
      "/email-otp/verify-email": { window: 60, max: 5 },
      "/email-otp/request-password-reset": { window: 60, max: 3 },
      "/request-password-reset": { window: 60, max: 3 },
      "/two-factor/verify-otp": { window: 60, max: 5 },
      "/two-factor/verify-totp": { window: 60, max: 5 },
    },
  },

  advanced: {
    useSecureCookies: process.env.NODE_ENV === "production",
    defaultCookieAttributes: {
      httpOnly: true,
      sameSite: "lax",
      secure: process.env.NODE_ENV === "production",
    },
  },

  plugins: [
    twoFactor({ issuer: "YourAppName" }),
    emailOTP({
      otpLength: 6,
      expiresIn: 300, // 5 minutes
      allowedAttempts: 5, // lock OTP after 5 wrong guesses
      // disableSignUp: true, // set true if OTP sign-in must not auto-register unknown emails
      async sendVerificationOTP({ email, otp, type }) {
        // Handle type: "sign-in" | "email-verification" | "forget-password"
        // Send via your transactional email provider (Resend, Postmark, SES)
        // Never log raw OTP codes in production logs
      },
    }),
  ],
});
```

## 2. Client Adapter (`src/lib/auth-client.ts`)

```ts
import { createAuthClient } from "better-auth/client";
import { emailOTPClient, twoFactorClient } from "better-auth/client/plugins";

export const authClient = createAuthClient({
  baseURL: process.env.NEXT_PUBLIC_APP_URL,
  plugins: [emailOTPClient(), twoFactorClient()],
});
```

## 3. Mapping Each HTML Preset to Real Better Auth Calls

Replace `betterAuthAdapter` inside any file in `templates/` with these exact calls:

| HTML Template | Better Auth Client Call | Anti-Enumeration Error Rule |
| :--- | :--- | :--- |
| `../templates/preset-a-soft-neumorphic-otp.html` | **Passwordless sign-in**: `sendVerificationOtp({ email, type: "sign-in" })` -> `authClient.signIn.emailOtp({ email, otp })`. **Email verify**: `authClient.emailOtp.verifyEmail({ email, otp })`. **2FA**: `authClient.twoFactor.verifyOtp({ code })` | Always display `"Invalid or expired code."` |
| `../templates/preset-b-liquid-wave-split-auth.html` | `authClient.signIn.email({ email, password })`, `authClient.signUp.email({ name, email, password })`, `authClient.requestPasswordReset({ email, redirectTo })` | Always display `"Email or password does not match."` on sign-in failure; on forgot-password always return `"If an account exists, a reset link has been sent."` |
| `../templates/preset-c-brass-key-padlock-pin.html` | `authClient.twoFactor.verifyTotp({ code })` (or server-hashed admin PIN route behind VPN/Zero-Trust) | Never validate admin PIN in frontend JS; rate-limit to 5 tries/min |
| `../templates/preset-d-keylock-dual-mode.html` | Tab 1: `authClient.signIn.email({ email, password })` + Tab 2: `authClient.emailOtp.sendVerificationOtp({ email, type: "sign-in" })` -> `authClient.signIn.emailOtp({ email, otp })` | Keep both tabs on identical generic error messages |
| `../templates/preset-e-orbital-ring-morph-otp.html` | **Passwordless sign-in**: `authClient.signIn.emailOtp({ email, otp })`. **Email verify**: `authClient.emailOtp.verifyEmail({ email, otp })`. **2FA**: `authClient.twoFactor.verifyOtp({ code })` | Clear OTP input after failure and enforce `expiresIn: 300` + `allowedAttempts: 5` |

## 4. Mandatory 8-Point Auth Security Checklist

1. **Server-side session verification**: Always validate sessions on the server via `auth.api.getSession({ headers })` before returning protected data or running mutations.
2. **Never trust client redirects**: Validate any `callbackUrl` / `redirectTo` query param against a strict relative-path allowlist (`url.startsWith("/") && !url.startsWith("//")`) to block Open Redirects.
3. **Strict `trustedOrigins` & CSRF**: Keep Better Auth's built-in CSRF protection enabled and list only exact production origins in `trustedOrigins`.
4. **Cookie hardening**: Enforce `HttpOnly`, `Secure`, and `SameSite=Lax` (or `Strict`) on session cookies; never store session tokens in `localStorage`.
5. **Rate limiting on auth & OTP endpoints**: Enforce tight per-IP/per-account caps (`5 requests / 60s`) on login, OTP verify, and password reset endpoints.
6. **Secret hygiene**: Store `BETTER_AUTH_SECRET` and email/OAuth credentials strictly in `.env` / platform secrets (never in Git or client bundles).
7. **Admin surface isolation**: For Preset C (Admin/Owner PIN) and `/admin` routes, layer **IP allowlist, VPN, or Zero-Trust Access** (Cloudflare Access / Tailscale) in front of Better Auth.
8. **Deep Better Auth reference**: If `vendor-skills/better-auth/` is installed locally, also read `vendor-skills/better-auth/better-auth/best-practices/SKILL.md` and `vendor-skills/better-auth/security/SKILL.md`.
