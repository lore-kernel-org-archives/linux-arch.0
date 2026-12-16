Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797419515;
	b=tcVF3xveO5m60nEtQMUa/02gS/eIKv9KUjkfCqDjU8Z9NDRKrfeSFLS8sdIqL/COV/OM
	 9UJzbfrNs9HeD8zu6L89mqsw1/KGOMNaHsIpIffx2Wzg2W/bhQafD9PHPoAr4YN4YB/F7
	 nN1Qh8CrSA/boNiUThzCQGEqJrpwyyO0/G8+yy44asBxSrpBMABlFodM12DXKg4dw797U
	 acUN4qiQzFZ5MGsqUQhif9epbncOe27QP2A1sgtwPhlL+hE6zEjIbFTre8XlrgyxrA/ok
	 JGuUEmtNbTywBmq3akAWX2wuKjag7zVJtRNAashIAi3wXa0/ZPXCiehNooYca3UzqKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
	b=CL7W4ldWMj2RYygBxH4Zsfphufi0DHIUa5JWbO7EaEYN3X0nFjc7DQH7khmSLPm6EvVw
	 DbJrYme1FghP8S9fAgU8wJ4nDNQo0F+bRnOiWtqbl/QjbrK8ffu/DgCRGPM5c2IorPJ0C
	 yB5rDT4/saYKb2Pt1NbhTB1osDwdwrQrK/xr0baY90zFbebzclNACB96D+beKyEfcGsUX
	 Dwo5rC/w29tdNb33ZImVXAibTvuVbmaMe5T98yQ/Fblha75mymeCfK43BUdq+VKsIumX5
	 E4SbjPGrjfc22oXo55f3UYyHpEtkVbj5CeeJr+XrfVgpqM/26Ya32zPB5+rhjLIjpsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QlVERZeB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50CE606A320
	for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 11:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D50CE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QlVERZeB
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-48eee44b908so1028000fac.1
        for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 03:11:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797419514; cv=none;
        d=google.com; s=arc-20260327;
        b=lWThRhI/Tq2z8TNdOEtELma9MTwky8yDrIWPuuhDpPc5QjHDLX+FZt+G+B1jN3Vz77
         w827OwjLXlDuIDhqZpv423g/0uBw7j08UHJnL8WI9gONLFeDJTuKLSXpI7RZMB5PlZw0
         3B8yuSintxDxDzuXOWi1aFomdVVFi1Qqrd4t6a8q2fGBebHudh+1Bt6CmRBCeAlnb9yK
         aNL9eoVkDORmSl188woimnzsTe+owg8K+33Z+4nzjFtqdd3ojfUmI8oG7Dw6Hhb+jABl
         J5OHLiK22690gvf6iAOQGtucFrqeQnSLquOoRLFeOZfLjFAW7whrBO1loqxHjUCFZh82
         PyYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
        fh=o5FrbdElB2nvolmk/T9lHcPQllHITyYfJC928jy1sNA=;
        b=m/VK3m1KI3S7uQHSziurl7Eite8RPJ5b6SSxQX5DvjpFTHKgoMvmukxUb7PL8azQ6R
         u3QEO+JiP7VuI0LHwHLoLeZlr7KH2UiFNZYcS91wCC8ddGNNJzRqL40xVKWTu3HnL1s+
         OuKAQvm5vRAmgpuDDvJ2WZ2tfNQDSVQD/DS47ZM3ooIODoWarFn47KOIeb1qCcwWi/gl
         hfO048qQpnsbqc4MJLIoKftAEb4ZJwxJG1BtexC2gDCuE8VgbsAK55XJFWELcuKrsGjg
         5u9/l1Imse+54VXCc6t4ABVmrPiHnm6QYo46wVQZOo1ztXpThhbaMR8oq+SLnkklH0kr
         2/aA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797419514; x=1798024314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
        b=QlVERZeB/mLNOMZWMRuq+L8QrMSItcyfgUa2/QqQOjHomOqUuwL0St8bUGEbxLDFmw
         SwR3y+w/V2YS4it/71iXZjUqPs7GaAfgTXDqaK5DWPYVm5oihbQlAfVv5BZEHicsz+jD
         2l1/jL036vCu69GWcIOPUw0Kju/cbxE6KvNZScCujHAIaLTJ/i7jAE2UTvbQjLRvtPj6
         QiK5oBwKSUYdd1Af5S3KOTwCtTLPpNW72FIn7JV/j7vk/Y5K/WOI6Ggb9RwrIDPRXmR7
         38MkvKo5Ivjqs6MnwmEowQgO98zSVFbRQYFEyC8gF0lTi4GTCIs3bEmA+8pLNO07dRUm
         n3rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419514; x=1798024314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
        b=s8Lbv0ud1AOEo+k6jUr9G19uAwNhyDqX41/phOdbXoc3DR2iQUmHeHvo1oqFoXO0JX
         7gK+oaSrxS3tnulnNVIsxG2RMDwFM0KmpxNkmL2iyTWNRJyejttAzOBstdqpBQPYt0IE
         yb6xYq92iHjOK4RRjEo6gfneOzHS1oh1+T0Jr4j8gVj2hvBzvVCsvDFsWkwPUwc8tykw
         JHCn6UDREiIF4Yqa8WK901bwNv0+PQT6oHK0R8FHcDhZi/Nl0bI/UML/hlBRwmeGy3cl
         +ewj5YWpEqk3BzWNYD0Dv8xeKUkCWUmObHT0OFDdOisJx5QyqRFlr2oT975rXt/yY6G2
         Nc5w==
X-Forwarded-Encrypted: i=1; AL+hErGnQtulZAVAlmuxhT0Y1LqFQ1b0FcTEzmX6ctB99CnZHp2TU+pIq2HXEUZKK1BT5I/foftIUs88+oSz@vger.kernel.org
X-Gm-Message-State: AB4q+uFpNSWrTkQhCFmcKFkdd5QSSyoWKJsWHFSDi6VfgkM/lqQ2kboW
	blZfKEbRh26pz4zLhW2t28YCvs31/xqXrk9beTWvHN7VkJNV4zwpaxPbzd0f3b2cEB/G+yUCL8J
	yTL6TRV0fl4Clg0o3+XxNtyCp7M0VvPlV0l9MFEP7Cg==
X-Gm-Gg: AZFdTZf4A1oySVMJ+5K5fNgdOF79W+QP97YNrxOO5u3990W+u0r0qc1qEGesdqY9lSz
	3pBQoxq9MGogZfmTPS4vLL8FA7zSs/t5xVWAnDuC0xgtivVpZSghiUdR+MIUuJz31p3FDpS1Qdq
	s3QuZAcP7rC6QBapLYYpRYBZuo3pweMjF+SzQoWTt9fhClpnI5z/ntnXCx3yzlW2ZIi3sT+5NBb
	bmbqRpu5g+cD0jlOrx6lJF36ABOtUaeuCI3qU4auXns/XSY8w6TsBc1g/51BQq52hFfKbNHxR4R
	s6eH18tTI9DhFY4pv/e0sBwgXNVXN7Jzx7Yy26xa/1BhPwUMyGGguSpFGy2FIXq7qJKjD8amKu3
	dTGEGJX+zflGeMFCRKvATdGFowgBL3En9AyFZTo8Zxljrnw19499RVgmetQQdAmp5
X-Received: by 2002:a05:6820:a008:b0:6f5:467a:aedb with SMTP id
 006d021491bc7-71f57554d37mr1582985eaf.6.1797419513447; Wed, 16 Dec 2026
 03:11:53 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207023553.4591-9-cuiyunhui@bytedance.com>
 <20261208034923.62248-1-cuiyunhui@bytedance.com> <20261208090837.37fbdabf@pumpkin>
In-Reply-To: <20261208090837.37fbdabf@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 16 Dec 2026 19:11:41 +0800
X-Gm-Features: Aa3M54qLKpMXhQ9BQ0mzv7mYQJWsrKgvVgJhUuXiNVDxFYvcWX4TP2MCs-otgPs
Message-ID: <CAEEQ3w=_5+BzuHK94doGyxK_DPgQyPbs2mXK_=eXetzJrAN3Sg@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] riscv: clean up AMOCAS handling in
 this_cpu cmpxchg
To: David Laight <david.laight.linux@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, 
	thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, 
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, 
	debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, 
	menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, 
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, 
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com, 
	justinstitt@google.com, qingfang.deng@siflower.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

On Tue, Dec 8, 2026 at 5:08=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Tue,  8 Dec 2026 11:49:23 +0800
> Yunhui Cui <cuiyunhui@bytedance.com> wrote:
>
> > The native-width and subword AMOCAS paths duplicate the per-CPU address
> > handling and operand constraints. This is a cleanup suggested in review=
,
> > with no functional change.
> >
> > Factor out the shared assembly while preserving the expected-value
> > input/output constraint and helper interfaces.
> >
> > Link: https://sashiko.dev/#/patchset/20261207023553.4591-1-cuiyunhui%40=
bytedance.com?part=3D8
> > Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> > ---
> > Please fold this cleanup into [PATCH v13 8/10] "riscv: implement
> > preemptible this_cpu cmpxchg operations".
> >
> >  arch/riscv/include/asm/percpu.h | 51 ++++++++++++++++-----------------
> >  1 file changed, 24 insertions(+), 27 deletions(-)
> >
> > diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/p=
ercpu.h
> > index 275abdd1c5a76..1bb2d7e5d992d 100644
> > --- a/arch/riscv/include/asm/percpu.h
> > +++ b/arch/riscv/include/asm/percpu.h
> > @@ -290,30 +290,38 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsig=
ned long val)          \
> >  __PERCPU_8_16_XCHG_CASE(8, .b)
> >  __PERCPU_8_16_XCHG_CASE(16, .h)
> >
> > +#define __PERCPU_AMOCAS(sfx, isa, ret_arg, pcp_arg, new_arg)         \
> > +do {                                                                 \
> > +     __PCPU_OP_CONTEXT();                                            \
> > +                                                                     \
> > +     asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,           \
> > +                                     pcpu_offset)                    \
> > +             ".option push\n"                                        \
> > +             ".option arch, +" isa "\n"                              \
> > +             "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"           \
> > +             ".option pop\n"                                         \
> > +             __PCPU_GPRS_END(gprs)                                   \
> > +             : [gprs] "=3Dm" (__ti->pcpu_gprs),                       =
 \
> > +               [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),        =
   \
> > +               [ret] "+&r" (ret_arg)                                 \
> > +             : [pcpu_offset] "m" (__ti->pcpu_offset),                \
> > +               [pcp] "r" (pcp_arg), [new] "r" (new_arg)              \
> > +             : "memory");                                            \
> > +} while (0)
> > +
>
> Don't believe everything the AI bots suggest :-)
>

Thanks for the suggestion. The duplication noted by Sashiko is real,
and you're right that the current helper hides the operand constraints
from the call sites.

> This adds back hidden arguments.
> Something like:
> #define AMOCAS(sfx, ...) \
>         ".option push\n"        \
>         ".option arch +zacas +zabha\n"  \
>         "amocas" #sfx ", " #__VA_ARGS__ "\n"    \
>         ".option pop\n"
> with the define below then having:
>         AMOCAS(sfx, %[ret], %[new], 0(%[addr]))
> would factor out most of the repeated mess.
>
> Although for grepability passing amocas_sfx through instead of
> pasting on the suffix wouldn't do any harm.
> In which case the name of the define could be more generic.
>

The helper is used only internally, defines its own context and
temporary variables, and takes explicit data arguments. Keeping the
common constraints in one place also keeps the call sites concise.
Does that sound reasonable to you?

Thanks,
Yunhui

> The ".option arch" is there to stop the assembler rejecting the opcode.
> It can't matter if all the possible extensions are always requested
> provided the same version of the assembler adds them all.
>
> David
>
> >  #define __PERCPU_CMPXCHG_CASE(sz, sfx)                                =
       \
> >  static __always_inline unsigned long                                 \
> >  __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,    \
> >                          unsigned long new)                           \
> >  {                                                                    \
> > -     __PCPU_OP_CONTEXT();                                            \
> >       u##sz ret =3D (u##sz)old;                                        =
 \
> >                                                                       \
> >       if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&                       \
> >           IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&                   \
> >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {        \
> > -             asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcp=
u_offset)\
> > -                     ".option push\n"                                \
> > -                     ".option arch, +zacas\n"                        \
> > -                     "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"   \
> > -                     ".option pop\n"                                 \
> > -                     __PCPU_GPRS_END(gprs)                           \
> > -                     : [gprs] "=3Dm" (__ti->pcpu_gprs),               =
 \
> > -                       [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),=
   \
> > -                       [ret] "+&r" (ret)                             \
> > -                     : [pcpu_offset] "m" (__ti->pcpu_offset),        \
> > -                       [pcp] "r" (pcp), [new] "r" ((u##sz)new)       \
> > -                     : "memory");                                    \
> > +             __PERCPU_AMOCAS(sfx, "zacas", ret, pcp, (u##sz)new);    \
> >       } else {                                                        \
> > +             __PCPU_OP_CONTEXT();                                    \
> >               const long cmp =3D (long)(s##sz)(u##sz)old;              =
 \
> >               unsigned long rc;                                       \
> >                                                                       \
> > @@ -357,20 +365,8 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, uns=
igned long old,        \
> >           IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&                   \
> >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&        \
> >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {        \
> > -             __PCPU_OP_CONTEXT();                                    \
> > -                                                                     \
> > -             asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcp=
u_offset)\
> > -                     ".option push\n"                                \
> > -                     ".option arch, +zacas, +zabha\n"                \
> > -                     "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"   \
> > -                     ".option pop\n"                                 \
> > -                     __PCPU_GPRS_END(gprs)                           \
> > -                     : [gprs] "=3Dm" (__ti->pcpu_gprs),               =
 \
> > -                       [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),=
   \
> > -                       [ret] "+&r" (ret)                             \
> > -                     : [pcpu_offset] "m" (__ti->pcpu_offset),        \
> > -                       [pcp] "r" (pcp), [new] "r" ((u##sz)new)       \
> > -                     : "memory");                                    \
> > +             __PERCPU_AMOCAS(sfx, "zacas, +zabha", ret, pcp,         \
> > +                             (u##sz)new);                            \
> >       } else {                                                        \
> >               __PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);       \
> >               const unsigned long old_field =3D                        =
 \
> > @@ -532,6 +528,7 @@ __percpu_cmpxchg128_case(void __percpu *pcp, u128 o=
ld, u128 new)
> >  #undef __PERCPU_8_16_OP_CASE
> >  #undef __PERCPU_XCHG_AMO_CASE
> >  #undef __PERCPU_8_16_XCHG_CASE
> > +#undef __PERCPU_AMOCAS
> >  #undef __PERCPU_CMPXCHG_CASE
> >  #undef __PERCPU_8_16_CMPXCHG_CASE
> >  #undef __PCPU_8_16_LRSC_CONTEXT
> >
> > base-commit: 3e9715c757358569d1fadd1231c04667139d0055
>
