Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796204604;
	b=iYWOsM96spyL4LfpFdK2/OmrxfwC7/T0KMXIWTh/CW41VF11i+6htJ/4Zzf67PepbHEU
	 7RmHk/jQRrmy9GAuAoM4QbUDY9+fDdJHFf+zoa5YZomgnGY+GzQNWY9zrTJYMtmucisza
	 w2V8DOHTW/3OdUHyoymDd5ZcOmJhb1MbRYOBj7FbBedBRWbIvfA+SrvIz1EBDLtGj40U8
	 +v+8jQ5qdseEKtYzcal8B5cQt6AHg0c11xPhDrFpeVpvfozC5U/+v52RQAXiAVbiIwPPr
	 Vat3VC/BsCNDrjEmbj59SPUTRpgsKhuEeiyflvT7ZYVm8WBwBr6pNjTWQX2JGkTViJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1Ir+0bHnBurjXONPdlJilDajkJAWo3QDuYXFOfTZe0Y=;
	b=oR77c9t6EQ4SAk3Jr2YRlgBlHrt08ChGAuK4L/l0evhnDacoQoN/mSr652Skcsriin5V
	 5R64JddwlTE76XuccSzlLWJK3Y/FeZ3GY+4T8y8Jgb4Wqgxz3DKDULfWh3kjX17UXxEDY
	 Yyb9BQSp/OKiw4xYtqjDTvZKqzWKaAG1yNN4xWehJzzgZBk4cwmd1+P4xF3ZClL+scaU6
	 ImVaJrlgtTPiUG1XUIdU4+6SBoY8rr7fNrYLtWqlDATwhsl9xoVWZbn3jwDtCGvYYxqNv
	 AeVR6O0p8Gv5Ar/1uq1AK+FcWlgFg6Jl53woWtJhDcs+wueq5P+cv7bht0GbS/cyE0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WRMhYJLU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 150A8606A698
	for <linux-arch@vger.kernel.org>; Wed,  2 Dec 2026 09:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 150A8606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WRMhYJLU
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so65269035e9.3
        for <linux-arch@vger.kernel.org>; Wed, 02 Dec 2026 01:43:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796204601; cv=none;
        d=google.com; s=arc-20260327;
        b=Sq/1eh5/VPvc04Q98MBiqMESOcFixhNkO4OVMqyCErAbtCl6xeeUz7Dctj5z80GnSw
         jlrOh5XvNlZJwhEIzp6cCALIrM6LVjJvYkbM5Y23viBHB4tstz7QTV7dCCP9XxlE9LTz
         AXLAJ29/Qv/Ly5AMhxd1X8Jy4gVhmuBN5tRO5dlg0q+bRaOAiUTU5JCj4YxMXZBiKM+7
         Q8ADbaOrofchLUKuHcUQwS5h6Iww02GKUDjWQbqY+9nR7wEXsdkZYxUYI+E4Hr8R3nWR
         85xQp8XkMRx67STg5QcmE/724ZQ4CpyYhrDZYxPm3k91cll0JImXZ2tw4LmqyPT3nMEK
         xxbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1Ir+0bHnBurjXONPdlJilDajkJAWo3QDuYXFOfTZe0Y=;
        fh=vtKP37fpY4CjOFrEX12JHo+Pr5UTJYmRU3eKzpDgtHo=;
        b=keP0+fHtb1dBcDFKtxzlPOvRsYAATMT7SrSsIbBTiwn3WbUjaZK5+L+YIyxRxyuBBS
         UVzaBYdOO2Q6JcawblijtyBe0+wea792FOEATw40zoDy+kEd/6IxUAopKFfVJMok4rph
         uwqpIGFHRvn4djEmGcFn2zWBT4HcKElvMPZuAqTVpbfcql13LFAksw9oJ6pdFM9xNox0
         Dch4fpXye6SCIznx0GjnJ98Qz7LrT8lz8KVdO2bvIHUyEmESG3dkiexJKPJMlgzn5Qqc
         1zHu3wW2p83TUlwO98kGc54pqMwJ3itlpxyx43nL30n/u2s9+Bwze2D0ms5Oegbddf7e
         gwEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204601; x=1796809401; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Ir+0bHnBurjXONPdlJilDajkJAWo3QDuYXFOfTZe0Y=;
        b=WRMhYJLUPtaj4hc+uHjZV/TYTzn4SaH0rGCgfATlemRPKeyKchExkrWg9d3ZyDGHyO
         bXi8LtTOHtN4veFdg0jjIZGmJhJmyPpbXnYmXYck1I9Oeme/GHS/3byrwdm7M6OpZNJr
         ZiZY3iAWEyLYY2n7KXLSje6SoM6seqUuG2fITbC+/jaji5Dflb5MzCBdu7yC9VW+uH/O
         kXB4WWOU5Z6MwkkHrybVH+wCdxI1811OugyTvvsQflJGCSvWz7KYj4/pHv9LYXuKMAUJ
         BOa5CZqR6GO/EIJaNyr8gAB0QneHoWgmoutap5GCA2cAdXnRjP1540+Jggbdw319781G
         DWfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204601; x=1796809401;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ir+0bHnBurjXONPdlJilDajkJAWo3QDuYXFOfTZe0Y=;
        b=gJYoUsn6Mkwtv8FGv8a7r6PNfIcQmUySAhhF639CUd6Xebtosrt8Sq/lzahcr5lsnn
         eAkmzIWdHjEll18DzdZXFIlTevlU0oJT7e2HxYSQsgIZX89xbtjS6uZAwOOJGQUlrL0m
         BigB5pXn8GvgW/BEg4E5q2BmRxxogAR5smh2Jgp8VahLvYcby8XxH8924uhx3bpcF6Im
         eMpFYosoGNuJxMe4duXK8WWLsUsvORveG2DCojzAgkA9JSSTOYscrZ4/jY6m1zqySVLY
         TLeKHbmFMZoYLEYGzsF+Oe6aK6Z30SA5jrJj5SL5AeF+gwRAwaGKtNRUSyyBOAojp1qK
         8hCA==
X-Forwarded-Encrypted: i=1; AL+hErH55LJFeSDAnw8IDIaBHjO3n5JHgYtbXo0ySMD2Z+qeqflO9BEAQNzSeWTGcpnz8Ne+nrlnnsyCE2Th@vger.kernel.org
X-Gm-Message-State: APuU4Z/NVZX8zfouXQVHrlx+THUGscmnOThM8Y/8tsMQOM01k9pdpRZO
	P/BRxJ13X3M/RxAwpT73zf4/oJBCO6VkHcHFOaO+tVgG4dV0/xdCMcajbJCc/4HVIAuM4JqU5zj
	PAmn325oDOiwehDQWyrrk9rwPhbaxM+o=
X-Gm-Gg: AZFdTZe0qmJaRIPWw+x4gEAD4s9fKUL/W4ajMwssN5wTaWeLFZ3oRrmMgi7HugCeirU
	vk8NzP2RxWy46MsPTI4Julo4ay5OMFM3RiXX3H9ubtEXhgT0Df2X46q6cO3IhWNJV2lsaT257yh
	Z4kBxWAQwDb6GT6l0ngCR7wQwZUkD6G955KdUfCmB+HhRqtNApOVJarbw0/Hn0XpwmVNGfDclkM
	AbwveKlo3EbM1pSQQDEDGec/U5/m+a0oZ7nxk/+yB0H+948SwU/TQC3AOHlAlqNMk5Gsv8rKElW
	AiScVznKjmzKVGmvNZvfyjZ0sa1LJpe9EDPT0dG/sSw5zFLZjc14GLOF79hFCvlITwuv4OmsiXH
	X0hgV3VNzTKY/HUk3/8On2SP2fERRUTPXxx6CX8+tXov6fiun7OsebBpT6TaMpIUxzzXuVvokUb
	CCb3npzZQJQFTLx2U8LA==
X-Received: by 2002:a05:600c:198b:b0:4bb:c483:ec99 with SMTP id
 5b1f17b1804b1-4bbc483edcfmr182948635e9.4.1796204600864; Wed, 02 Dec 2026
 01:43:20 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127130850.3343364-1-elver@google.com>
In-Reply-To: <20261127130850.3343364-1-elver@google.com>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Wed, 2 Dec 2026 17:43:09 +0800
X-Gm-Features: Aa3M54oeCDagdXP6xWL2WcPTx0hnZasp3SZlOGApnuOteXic67MmR_qRD_njfak
Message-ID: <CAN_Opa9r8jMWuSqsY5N+CeCjZwLF1OEsSW3+E8B6ooAYUEmciQ@mail.gmail.com>
Subject: Re: [PATCH v2] kcsan: Detect cross-CPU races on {READ,WRITE}_ONCE_THIS_CPU()
To: Marco Elver <elver@google.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, Alexander Potapenko <glider@google.com>, 
	Boqun Feng <boqun.feng@gmail.com>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>, 
	Dmitry Vyukov <dvyukov@google.com>, linux-arch@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 9:08=E2=80=AFPM Marco Elver <elver@google.com> wrot=
e:
>
> READ_ONCE_THIS_CPU() and WRITE_ONCE_THIS_CPU() identify accesses to
> per-CPU data that are intended to race only with other contexts on the
> same CPU. So far they are plain READ_ONCE() and WRITE_ONCE(): no marked
> accesses involving them are reported, incl. from other CPUs.
>
> Make the new accessors assert exclusivity but ignore same-CPU accesses:
> READ_ONCE_THIS_CPU() asserts no concurrent writers,
> WRITE_ONCE_THIS_CPU() asserts no concurrent accesses.
>
> For KCSAN to ignore racing accesses from other contexts on the same CPU,
> introduce KCSAN_ACCESS_THIS_CPU, which makes KCSAN keep interrupts
> disabled while the watchpoint is set up. A value change without a racing
> access is not reported for these accesses, since it may be due to a
> permitted write from an NMI on the same CPU.
>
> With that, any racing accesses (incl. marked ones) from other CPUs
> involving READ_ONCE_THIS_CPU() and WRITE_ONCE_THIS_CPU() will be
> reported as "KCSAN: assert: race ...".
>
> Suggested-by: Kunwu Chan <kunwu.chan@gmail.com>
> Tested-by: Kunwu Chan <kunwu.chan@gmail.com>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Cc: Thomas Gleixner <tglx@kernel.org>
> Cc: Paul E. McKenney <paulmck@kernel.org>
> Signed-off-by: Marco Elver <elver@google.com>
> ---
> v2:
> * Avoid unknown-origin reports from NMI (Kunwu).
> * Fix flaky test (remote_read) (Kunwu).
> ---
>  include/asm-generic/rwonce.h | 22 ++++++--
>  include/linux/kcsan-checks.h |  1 +
>  kernel/kcsan/core.c          | 10 +++-
>  kernel/kcsan/kcsan_test.c    | 99 ++++++++++++++++++++++++++++++++++++
>  4 files changed, 126 insertions(+), 6 deletions(-)
>
> diff --git a/include/asm-generic/rwonce.h b/include/asm-generic/rwonce.h
> index 3dc65a3310fb..e2d563096738 100644
> --- a/include/asm-generic/rwonce.h
> +++ b/include/asm-generic/rwonce.h
> @@ -66,11 +66,25 @@ do {                                                 =
                       \
>   * which are intended to race only with accesses from other execution
>   * contexts on the same CPU, e.g. task and interrupt context.
>   *
> - * For now, these are simple wrappers around READ_ONCE() and
> - * WRITE_ONCE().
> + * With KCSAN, concurrent writes (for READ_ONCE_THIS_CPU()) or any concu=
rrent
> + * accesses (for WRITE_ONCE_THIS_CPU()) from other CPUs are reported.
>   */
> -#define READ_ONCE_THIS_CPU(x)          READ_ONCE(x)
> -#define WRITE_ONCE_THIS_CPU(x, val)    WRITE_ONCE(x, val)
> +#define READ_ONCE_THIS_CPU(x)                                          \
> +({                                                                     \
> +       auto __tc_p =3D &(x);                                            =
 \
> +       kcsan_check_access(__tc_p, sizeof(*__tc_p),                     \
> +                          KCSAN_ACCESS_ASSERT | KCSAN_ACCESS_THIS_CPU);\
> +       READ_ONCE(*__tc_p);                                             \
> +})
> +
> +#define WRITE_ONCE_THIS_CPU(x, val)                                    \
> +do {                                                                   \
> +       auto __tc_p =3D &(x);                                            =
 \
> +       kcsan_check_access(__tc_p, sizeof(*__tc_p),                     \
> +                          KCSAN_ACCESS_ASSERT | KCSAN_ACCESS_WRITE |   \
> +                          KCSAN_ACCESS_THIS_CPU);                      \
> +       WRITE_ONCE(*__tc_p, val);                                       \
> +} while (0)
>
>  static __no_sanitize_or_inline
>  unsigned long __read_once_word_nocheck(const void *addr)
> diff --git a/include/linux/kcsan-checks.h b/include/linux/kcsan-checks.h
> index e135dacaa90f..afe50fe351fa 100644
> --- a/include/linux/kcsan-checks.h
> +++ b/include/linux/kcsan-checks.h
> @@ -20,6 +20,7 @@
>  /* The following are special, and never due to compiler instrumentation.=
 */
>  #define KCSAN_ACCESS_ASSERT    (1 << 3) /* Access is an assertion. */
>  #define KCSAN_ACCESS_SCOPED    (1 << 4) /* Access is a scoped access. */
> +#define KCSAN_ACCESS_THIS_CPU  (1 << 5) /* Ignore races from same-CPU ac=
cesses. */
>
>  /*
>   * __kcsan_*: Always calls into the runtime when KCSAN is enabled. This =
may be used
> diff --git a/kernel/kcsan/core.c b/kernel/kcsan/core.c
> index 26755add7cdb..b3e0c2627712 100644
> --- a/kernel/kcsan/core.c
> +++ b/kernel/kcsan/core.c
> @@ -567,9 +567,13 @@ kcsan_setup_watchpoint(const volatile void *ptr, siz=
e_t size, int type, unsigned
>          *      1. Races of the reordered access with interrupts. To avoi=
d, if
>          *         the current access is reorder_access, disable interrup=
ts.
>          *      2. Avoid races of scoped accesses from nested interrupts =
(below).
> +        *
> +        * Similarly, KCSAN_ACCESS_THIS_CPU accesses may only race with
> +        * interrupts on the same CPU: disable interrupts, so that only r=
aces
> +        * with other CPUs are detected.
>          */
>         is_reorder_access =3D find_reorder_access(ctx, ptr, size, type, i=
p);
> -       if (is_reorder_access)
> +       if (is_reorder_access || (type & KCSAN_ACCESS_THIS_CPU))
>                 interrupt_watcher =3D false;
>         /*
>          * Avoid races of scoped accesses from nested interrupts (or sche=
duler).
> @@ -685,7 +689,9 @@ kcsan_setup_watchpoint(const volatile void *ptr, size=
_t size, int type, unsigned
>                 kcsan_report_known_origin(ptr, size, type, ip,
>                                           value_change, watchpoint - watc=
hpoints,
>                                           old, new, access_mask);
> -       } else if (value_change =3D=3D KCSAN_VALUE_CHANGE_TRUE) {
> +       } else if (value_change =3D=3D KCSAN_VALUE_CHANGE_TRUE &&
> +                  /* May be due to a permitted write from NMI on this CP=
U. */
> +                  !(type & KCSAN_ACCESS_THIS_CPU)) {
>                 /* Inferring a race, since the value should not have chan=
ged. */
>
>                 atomic_long_inc(&kcsan_counters[KCSAN_COUNTER_RACES_UNKNO=
WN_ORIGIN]);
> diff --git a/kernel/kcsan/kcsan_test.c b/kernel/kcsan/kcsan_test.c
> index 1c8853f14dae..1edf9f3539d4 100644
> --- a/kernel/kcsan/kcsan_test.c
> +++ b/kernel/kcsan/kcsan_test.c
> @@ -22,6 +22,7 @@
>  #include <linux/kcsan-checks.h>
>  #include <linux/kernel.h>
>  #include <linux/mutex.h>
> +#include <linux/percpu.h>
>  #include <linux/sched.h>
>  #include <linux/seqlock.h>
>  #include <linux/spinlock.h>
> @@ -337,6 +338,7 @@ static struct {
>         long val[8];
>  } test_struct;
>  static long __data_racy test_data_racy;
> +static DEFINE_PER_CPU(long, test_pcpu_var);
>  static DEFINE_SEQLOCK(test_seqlock);
>  static DEFINE_SPINLOCK(test_spinlock);
>  static DEFINE_MUTEX(test_mutex);
> @@ -403,6 +405,42 @@ static noinline void test_kernel_assert_access(void)
>         ASSERT_EXCLUSIVE_ACCESS(test_var);
>  }
>
> +static noinline void test_kernel_read_this_cpu(void)
> +{
> +       sink_value(READ_ONCE_THIS_CPU(test_var));
> +}
> +
> +static noinline void test_kernel_write_this_cpu(void)
> +{
> +       preempt_disable();
> +       WRITE_ONCE_THIS_CPU(*this_cpu_ptr(&test_pcpu_var), 42);
> +       preempt_enable();
> +}
> +
> +/* Plain reads of other CPUs' instances. */
> +static noinline void test_kernel_read_remote_cpus(void)
> +{
> +       int this_cpu =3D get_cpu();
> +       int cpu;
> +
> +       for_each_online_cpu(cpu) {
> +               if (cpu !=3D this_cpu)
> +                       sink_value(per_cpu(test_pcpu_var, cpu));
> +       }
> +       put_cpu();
> +}
> +
> +static noinline void test_kernel_reset_this_cpu(void)
> +{
> +       long *p;
> +
> +       preempt_disable();
> +       p =3D this_cpu_ptr(&test_pcpu_var);
> +       if (READ_ONCE_THIS_CPU(*p))
> +               WRITE_ONCE_THIS_CPU(*p, 0);
> +       preempt_enable();
> +}
> +
>  #define TEST_CHANGE_BITS 0xff00ff00
>
>  static noinline void test_kernel_change_bits(void)
> @@ -1223,6 +1261,64 @@ static void test_assert_exclusive_access_scoped(st=
ruct kunit *test)
>         KUNIT_EXPECT_FALSE(test, match_expect_inscope);
>  }
>
> +/* Test that remote writes racing with READ_ONCE_THIS_CPU() are reported=
. */
> +__no_kcsan
> +static void test_this_cpu_remote_write(struct kunit *test)
> +{
> +       struct expect_report expect =3D {
> +               .access =3D {
> +                       { test_kernel_read_this_cpu, &test_var, sizeof(te=
st_var), KCSAN_ACCESS_ASSERT },
> +                       { test_kernel_write_atomic, &test_var, sizeof(tes=
t_var), KCSAN_ACCESS_WRITE | KCSAN_ACCESS_ATOMIC },
> +               },
> +       };
> +       bool match_expect =3D false;
> +
> +       KCSAN_TEST_REQUIRES(test, !IS_ENABLED(CONFIG_KCSAN_IGNORE_ATOMICS=
));
> +
> +       begin_test_checks(test_kernel_read_this_cpu, test_kernel_write_at=
omic);
> +       do {
> +               match_expect =3D report_matches(&expect);
> +       } while (!end_test_checks(match_expect));
> +       KUNIT_EXPECT_TRUE(test, match_expect);
> +}
> +
> +/* Test that remote reads racing with WRITE_ONCE_THIS_CPU() are reported=
. */
> +__no_kcsan
> +static void test_this_cpu_remote_read(struct kunit *test)
> +{
> +       struct expect_report expect =3D {
> +               .access =3D {
> +                       /* Address unchecked: may be any CPU's instance. =
*/
> +                       { test_kernel_write_this_cpu, NULL, 0, KCSAN_ACCE=
SS_ASSERT | KCSAN_ACCESS_WRITE },
> +                       { test_kernel_read_remote_cpus, NULL, 0, 0 },
> +               },
> +       };
> +       bool match_expect =3D false;
> +
> +       begin_test_checks(test_kernel_write_this_cpu, test_kernel_read_re=
mote_cpus);
> +       do {
> +               match_expect =3D report_matches(&expect);
> +       } while (!end_test_checks(match_expect));
> +       KUNIT_EXPECT_TRUE(test, match_expect);
> +}
> +
> +/*
> + * Test that races between task and interrupt on the same CPU's instance=
 are not
> + * reported; the test threads' timers access the same per-CPU instance a=
s the
> + * interrupted thread. Only meaningful with CONFIG_KCSAN_INTERRUPT_WATCH=
ER=3Dy.
> + */
> +__no_kcsan
> +static void test_this_cpu_local_noreport(struct kunit *test)
> +{
> +       bool match_never =3D false;
> +
> +       begin_test_checks(test_kernel_write_this_cpu, test_kernel_reset_t=
his_cpu);
> +       do {
> +               match_never =3D report_available();
> +       } while (!end_test_checks(match_never));
> +       KUNIT_EXPECT_FALSE(test, match_never);
> +}
> +
>  /*
>   * jiffies is special (declared to be volatile) and its accesses are typ=
ically
>   * not marked; this test ensures that the compiler nor KCSAN gets confus=
ed about
> @@ -1485,6 +1581,9 @@ static struct kunit_case kcsan_test_cases[] =3D {
>         KCSAN_KUNIT_CASE(test_assert_exclusive_bits_nochange),
>         KCSAN_KUNIT_CASE(test_assert_exclusive_writer_scoped),
>         KCSAN_KUNIT_CASE(test_assert_exclusive_access_scoped),
> +       KCSAN_KUNIT_CASE(test_this_cpu_remote_write),
> +       KCSAN_KUNIT_CASE(test_this_cpu_remote_read),
> +       KCSAN_KUNIT_CASE(test_this_cpu_local_noreport),
>         KCSAN_KUNIT_CASE(test_jiffies_noreport),
>         KCSAN_KUNIT_CASE(test_seqlock_noreport),
>         KCSAN_KUNIT_CASE(test_atomic_builtins),
> --
> 2.56.1.839.g22a8290db9-goog
>

Hi Marco,

I posted my v2 test results in the original thread [1].
My Tested-by applies to this version.

Thanks,
Kunwu

[1] https://lore.kernel.org/all/CAN_Opa8chz9BJS7zDAWkfFvqVLesSYS8zTzUpP6rtJ=
rQa2nLQQ@mail.gmail.com/
