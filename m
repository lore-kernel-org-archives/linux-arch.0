Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683004;
	b=Ul99zw/JqZ3htkH1HnKSrWIedfhgekeKk/64dbIAx+WzkKbjG4jKqFtOFLRuyFxkspyI
	 WPZaqFUoUFNkKDcUIfVzO4GGySq8nuVzdbmsQPCRjMJjKj62xOCGldtk+E0lEYpUvFNU1
	 +mG/HZ9j7EBAjIkgzvWnW+qN6kKLsnbawOEFAb96tIUnRkgxLmjVKIpByyockZwjvylA0
	 piee5/T4sVPnvOQPbm8ZC18YSwx+Sdnr9CkwHHhmShMpX/oIXuY4E5wVfTMmqv+zzNUhA
	 56gE8tiL1nqf/xu+oEkrHzi20im5CemNDL7YaUvPcWbNKYydjQxLGyd2/Pebvjyukig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=M3tyIGihdC2060DGW5FNjN2+MsDULQFbYuVjfQfdfJA=;
	b=rZRGfOs51GXsUITiIOAqEdQT9aoYSwa4yJtK3q+SGXs8TzbIzlAtc7IBG02sChi5hwge
	 j2bqa+Knx0UIsYw0WyR+1LsHjnmF1ZdWfXu+VFR0CDDF0XshMyKvN9mu2ZDZ49hmMTmSX
	 tl9ZZXXdCLU8Pf2OHF3s5rEHRAgjBt4DHX2Wd2mHIT6diPIk6lKqmie4YA4vxitXdwCB5
	 gOTkNxcz2Sh3G8pkMFmaDTHL2lYqArwvlEp9NS20/qE/6YAygyFXMcA04Kr3TnloBNTKR
	 7BklqpfAGOaV1GEB4pm8FWzLWwvfTp3Xtcpa3OahGeBAI7kpq9v369gPztYxpmmxvPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLjJJScT;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE58606A688
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 22:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE58606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLjJJScT
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3210091f8f.3
        for <linux-arch@vger.kernel.org>; Mon, 07 Dec 2026 14:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796683001; x=1797287801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M3tyIGihdC2060DGW5FNjN2+MsDULQFbYuVjfQfdfJA=;
        b=hLjJJScTsCJIyA/si0sayCuBJt6yCr9PAQZl5cc75CvkVJGuUn8HhNA4dt83YiR4HG
         kcOEuGJ7LkLRM8cYDdjXYdHmipc7Sf4MG9gCBaxH9iczY+OZPGa2u4ezkWBWA1R4NepR
         RUHiJSKx4bCMnBCmKF50vNl7X07tKj0yQAuKTcVw2mz1DN2BxmYKm+gCVBfXakdzAdZ+
         ono/DsAmT28tz5QTxf4urGwX8vXO3T+Asgo1gFOCsOFQr309HpI+wWXRNxgvN2xoiF+f
         OiBkE0wHYRrZXeKf+PJN1UBqTVNR0ExD5weVJQUPx55Qq5Z9xmgu11lTgGPb0ljJMbz7
         U+Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683001; x=1797287801;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3tyIGihdC2060DGW5FNjN2+MsDULQFbYuVjfQfdfJA=;
        b=rVDYKXvNnPUdL5ZILWJ362VkqMrf1xl+WBLc+srydarPy4/RL9DrlRbnsGdEsrSjTy
         ad/s/X/vsFbT/hXMHEgWsTcA0R3GdPCaadRKhS9k1yenV5vu4YmIY7g8pOPXq9aljteL
         EVHB567CgKYhBCxXaCl+YOUvOy4rHuL1PVDzLQusFL16VS/M0v0Ad8X5FJ/iXt35wWeW
         BHfAYIjSI9vKTu4Zlm+pzS7L01iX+f2Xit9xeQzE+p1q9Dl/ZMuoyaf7hSTh89jE914J
         S+/w7NqcYH5tmCE2jIRWhfjyKfBZRO90ouLSH2a7l6Yu0xyYIzbEd71ol8cBR2B+abLj
         yv8Q==
X-Forwarded-Encrypted: i=1; AL+hErFMzJtEq5e34pQTW4sArOYNuBfkLxRPBlVLr40C2Kfl+XWb4qnWWYok8XVL5LUBrqBEhsIpmYXIsn8D@vger.kernel.org
X-Gm-Message-State: AB4q+uF8AY0WLRwD54vTkTdgsX8SvjZLs12mEUXA0Kzii9M28VGry1yf
	+fO+Hu4A4f1+BJ5WILhNFJ3U/VPK3GK9DnOuqSgiQHdNr2uQnL3O4xOY
X-Gm-Gg: AZFdTZdpMkEkLnLa0p2ovkh6jBfNpzHcGJcU9Gw5UKV8OjickthbsSvdNJOcqu3hfpy
	uZP8XCv2CqpcwS1+uPnn+KFSLKesUK94p+ffHbd0wS0oX0kD8T2BtqsZpxfDraz8RCqL2+EUWlC
	OohJMk1+exMo7JVDP9gy5qShHMkOltMIX5XXBp/HLPAeNe+C2JXZhf0eXfoMtUk0mocPLazbMnq
	YlvkNVy2JBHjedQFgMVHn1Jg9JdiN07UH1dWCokc/AiTGZooULBcvHKEwbTiQ6ObJRN0AvCJ+Ek
	Rb22nibWORIKuducKT4WH+yIcZrAGdTzGUmuN6Gh21jdv5SQ7i9fAIVACJyGPeHhuwnbD/+EViu
	iTBOmhvfmDAvwIM5PzOhs27GtuPfBvGZ+p9NhMSSYiAEWjdDcxgd2j3cd3tGmr60V0qdrx/aiS4
	IsLG7+puW+gV7migNQZh/hTUUoHCS0x1VnnjFDnmca24x9A5w0ECh51gKMgWNZFlDIIBNvdChl4
	HWX+Xx7/H55oPPWvsQ2Flx0f/mAgxoIp5rhs1xYFwRA5uvi7SVAnAJunbe5stzpeb1544v+JBXK
	bg4amlkI4M7wb4gLsGTlyl0vZdqIE2j7TivxbtZkTAM6Ky0uTtJbpOgYvou8MHTE
X-Received: by 2002:a05:6000:98f:b0:492:3982:a80c with SMTP id ffacd0b85a97d-4d1ea1d4b61mr26849787f8f.29.1796683001373;
        Mon, 07 Dec 2026 14:36:41 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm27294313f8f.43.2026.12.07.14.36.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:36:41 -0800 (PST)
Date: Mon, 7 Dec 2026 22:36:39 +0000
From: David Laight <david.laight.linux@gmail.com>
To: yunhui cui <cuiyunhui@bytedance.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
 alex@ghiti.fr, dennis@kernel.org, tj@kernel.org, cl@gentwo.org,
 oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com,
 puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net,
 jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com,
 thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk,
 rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com,
 debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com,
 menglong8.dong@gmail.com, cyrilbur@tenstorrent.com,
 wangruikang@iscas.ac.cn, atishp@rivosinc.com, apatel@ventanamicro.com,
 arnd@arndb.de, nathan@kernel.org, nick.desaulniers+lkml@gmail.com,
 morbo@google.com, justinstitt@google.com, qingfang.deng@siflower.com.cn,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org,
 llvm@lists.linux.dev
Subject: Re: [External] Re: [PATCH v12 02/10] riscv: add infrastructure for
 preemptible this_cpu operations
Message-ID: <20261207223639.571fcbfe@pumpkin>
In-Reply-To: <CAEEQ3w=+mRwnqw+grEvzJe_WVoF7uG_4w67Hy35eBFTz4MBCDA@mail.gmail.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
	<20261204085859.42277-3-cuiyunhui@bytedance.com>
	<20261204100934.41d214ff@pumpkin>
	<CAEEQ3w=+mRwnqw+grEvzJe_WVoF7uG_4w67Hy35eBFTz4MBCDA@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, 7 Dec 2026 10:20:06 +0800
yunhui cui <cuiyunhui@bytedance.com> wrote:

> Hi David,
>=20
> On Fri, Dec 4, 2026 at 6:09=E2=80=AFPM David Laight
> <david.laight.linux@gmail.com> wrote:
> >
> > On Fri,  4 Dec 2026 16:58:50 +0800
> > Yunhui Cui <cuiyunhui@bytedance.com> wrote:
> > =20
> > > Generic this_cpu operations disable preemption or local interrupts to
> > > keep per-CPU accesses on the current CPU. Provide infrastructure for
> > > RISC-V operations to remain preemptible.
> > >
> > > Track the registers used for per-CPU address generation so exception
> > > return can repair an interrupted operation after CPU migration.
> > >
> > > Preserve this state across exception handlers so handlers can use
> > > per-CPU operations independently. Make the entry/exit protocol availa=
ble
> > > to NMI-like paths, including SBI Supervisor Software Events.
> > >
> > > Suggested-by: David Laight <david.laight.linux@gmail.com>
> > > Link: https://lore.kernel.org/r/20261108213254.67805ef0@pumpkin
> > > Suggested-by: Jisheng Zhang <jszhang@kernel.org>
> > > Link: https://lore.kernel.org/r/avG07pmpcLGkq5i-@xhacker
> > > Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> > > ---
> > >  arch/riscv/include/asm/asm.h         | 21 ++++++++++++
> > >  arch/riscv/include/asm/percpu.h      | 50 ++++++++++++++++++++++++++=
+-
> > >  arch/riscv/include/asm/ptrace.h      | 26 +++++++++++++++
> > >  arch/riscv/include/asm/thread_info.h |  3 ++
> > >  arch/riscv/kernel/Makefile           |  6 ++++
> > >  arch/riscv/kernel/asm-offsets.c      |  4 +++
> > >  arch/riscv/kernel/entry-common.c     | 30 +++++++++++++++++
> > >  arch/riscv/kernel/entry.S            | 17 ++++++++++
> > >  arch/riscv/mm/extable.c              | 18 ----------
> > >  9 files changed, 156 insertions(+), 19 deletions(-)
> > >  create mode 100644 arch/riscv/kernel/entry-common.c
> > >
> > > diff --git a/arch/riscv/include/asm/asm.h b/arch/riscv/include/asm/as=
m.h
> > > index 06ac38f733b0a..6515adb29dc60 100644
> > > --- a/arch/riscv/include/asm/asm.h
> > > +++ b/arch/riscv/include/asm/asm.h
> > > @@ -81,6 +81,27 @@
> > >
> > >  /* Common assembly source macros */
> > >
> > > +#ifdef CONFIG_SMP
> > > +/*
> > > + * Save and clear the active per-CPU GPR state on exception entry. E=
ntry
> > > + * paths which bypass handle_exception, such as SBI Supervisor Softw=
are
> > > + * Events (SSE), must pair this with pcpu_gprs_exit around their han=
dlers.
> > > + */
> > > +.macro pcpu_gprs_entry tsk regs tmp
> > > +     lhu \tmp, TASK_TI_PCPU_GPRS(\tsk)
> > > +     REG_S \tmp, PT_PCPU_GPRS(\regs)
> > > +     sh zero, TASK_TI_PCPU_GPRS(\tsk)
> > > +.endm
> > > +
> > > +/*
> > > + * Restore the saved state before resuming the interrupted context. =
tmp must
> > > + * contain PT_PCPU_GPRS from the interrupted frame.
> > > + */
> > > +.macro pcpu_gprs_exit tsk tmp
> > > +     sh \tmp, TASK_TI_PCPU_GPRS(\tsk)
> > > +.endm
> > > +#endif
> > > +
> > >  /*
> > >   * NOP sequence
> > >   */
> > > diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm=
/percpu.h
> > > index bbb88a42b48f8..4d88c6830a7e5 100644
> > > --- a/arch/riscv/include/asm/percpu.h
> > > +++ b/arch/riscv/include/asm/percpu.h
> > > @@ -3,13 +3,61 @@
> > >  #ifndef __ASM_PERCPU_H
> > >  #define __ASM_PERCPU_H
> > >
> > > +#include <linux/bits.h>
> > > +#include <linux/stringify.h>
> > >  #include <linux/thread_info.h>
> > >
> > > +#include <asm/asm.h>
> > >  #include <asm/current.h>
> > > +#include <asm/gpr-num.h>
> > >
> > >  #ifdef CONFIG_SMP
> > >  #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offse=
t)
> > > -#endif
> > > +
> > > +#define PCPU_GPR_PCP_SHIFT   0
> > > +#define PCPU_GPR_PCP         GENMASK(4, 0)
> > > +#define PCPU_GPR_OFF_SHIFT   5
> > > +#define PCPU_GPR_OFF         GENMASK(9, 5)
> > > +#define PCPU_GPR_ADDR_SHIFT  10
> > > +#define PCPU_GPR_ADDR                GENMASK(14, 10)
> > > +
> > > +#define __PCPU_GPR_NUM(gpr)  ".L__gpr_num_%[" __stringify(gpr) "]"
> > > +
> > > +#define __PCPU_GPRS_VALUE                                           =
 \
> > > +     "("                                                            =
 \
> > > +             "(.L__pcpu_gpr_pcp << " __stringify(PCPU_GPR_PCP_SHIFT)=
 ") | " \
> > > +             "(.L__pcpu_gpr_off << " __stringify(PCPU_GPR_OFF_SHIFT)=
 ") | " \
> > > +             "(.L__pcpu_gpr_addr << " __stringify(PCPU_GPR_ADDR_SHIF=
T) ")" \
> > > +     ")"
> > > +
> > > +#define __PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)                 =
 \
> > > +     ".set .L__pcpu_gpr_pcp, " __PCPU_GPR_NUM(pcp) "\n" \
> > > +     ".set .L__pcpu_gpr_off, " __PCPU_GPR_NUM(off) "\n" \
> > > +     ".set .L__pcpu_gpr_addr, " __PCPU_GPR_NUM(addr) "\n" \
> > > +     ".if ((.L__pcpu_gpr_pcp =3D=3D .L__pcpu_gpr_off) || " \
> > > +           "(.L__pcpu_gpr_pcp =3D=3D .L__pcpu_gpr_addr) || " \
> > > +           "(.L__pcpu_gpr_off =3D=3D .L__pcpu_gpr_addr))\n" \
> > > +     ".error \"PCPU GPRs overlap\"\n" \
> > > +     ".endif\n"
> > > +
> > > +/*
> > > + * Mark a region where the per-CPU offset and address registers may =
need to
> > > + * be rewritten by exception return after migration.  The three regi=
sters
> > > + * must remain distinct for the whole region.
> > > + */
> > > +#define __PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)        =
 \
> > > +     __DEFINE_ASM_GPR_NUMS                                          =
 \
> > > +     __PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)                    =
 \
> > > +     "li %[" __stringify(off) "], " __PCPU_GPRS_VALUE "\n"   \
> > > +     "sh %[" __stringify(off) "], %[" __stringify(gprs) "]\n"       =
 \
> > > +     REG_L " %[" __stringify(off) "], %[" __stringify(pcpu_offset) "=
]\n" \
> > > +     "add %[" __stringify(addr) "], %[" __stringify(pcp) "], "      =
 \
> > > +          "%[" __stringify(off) "]\n"
> > > +
> > > +#define __PCPU_GPRS_END(gprs)                                       =
         \
> > > +     "sh zero, %[" __stringify(gprs) "]\n"
> > > +
> > > +#endif /* CONFIG_SMP */
> > >
> > >  #include <asm-generic/percpu.h>
> > >
> > > diff --git a/arch/riscv/include/asm/ptrace.h b/arch/riscv/include/asm=
/ptrace.h
> > > index addc8188152f7..338612cb5d28d 100644
> > > --- a/arch/riscv/include/asm/ptrace.h
> > > +++ b/arch/riscv/include/asm/ptrace.h
> > > @@ -53,6 +53,10 @@ struct pt_regs {
> > >       unsigned long cause;
> > >       /* a0 value before the syscall */
> > >       unsigned long orig_a0;
> > > +#ifdef CONFIG_SMP
> > > +     /* Active preemptible per-CPU operation, if any. */
> > > +     unsigned long pcpu_gprs;
> > > +#endif
> > >  };
> > >
> > >  #define PTRACE_SYSEMU                        0x1f
> > > @@ -145,6 +149,28 @@ static inline unsigned long regs_get_register(st=
ruct pt_regs *regs,
> > >       return *(unsigned long *)((unsigned long)regs + offset);
> > >  }
> > >
> > > +static __always_inline unsigned long
> > > +regs_get_gpr(struct pt_regs *regs, unsigned int offset)
> > > +{
> > > +     if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
> > > +             return 0;
> > > +
> > > +     return *(unsigned long *)((unsigned long)regs + offset);
> > > +}
> > > +
> > > +static __always_inline void regs_set_gpr(struct pt_regs *regs,
> > > +                                      unsigned int offset, unsigned =
long val)
> > > +{
> > > +     if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
> > > +             return;
> > > +
> > > +     *(unsigned long *)((unsigned long)regs + offset) =3D val;
> > > +}
> > > +
> > > +#ifdef CONFIG_SMP
> > > +void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs);
> > > +#endif
> > > +
> > >  /**
> > >   * regs_get_kernel_argument() - get Nth function argument in kernel
> > >   * @regs:       pt_regs of that context
> > > diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/includ=
e/asm/thread_info.h
> > > index 523e95c1eedb8..4a123d40fbf4d 100644
> > > --- a/arch/riscv/include/asm/thread_info.h
> > > +++ b/arch/riscv/include/asm/thread_info.h
> > > @@ -79,6 +79,9 @@ struct thread_info {
> > >  #ifdef CONFIG_RISCV_USER_CFI
> > >       struct cfi_state        user_cfi_state;
> > >  #endif
> > > +#ifdef CONFIG_SMP
> > > +     unsigned short          pcpu_gprs;
> > > +#endif =20
> >
> > While the value is only 16 bits, making this 'short' starts looking like
> > a 'recipe for disaster', especially since the field name is the same as
> > 64bit fields in other structures and the local variables are 'long'
> > not even 'int'.
> > It isn't as though you've dropped into some padding. =20
>=20
> Okay. In v13, I'll use unsigned long for pcpu_gprs with matching assembly
> accesses, and place it next to pcpu_offset in the first cacheline.

If you just used 'unsigned int' for the locals it would look better.
It is probably worth keeping struct thread_info small, and I suspect
the pt_regs field has to be long.

Davod=20

>=20
> Thanks,
> Yunhui
>=20
> >
> > David
> > =20
> > >  };
> > >
> > >  #ifdef CONFIG_SHADOW_CALL_STACK
> > > diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
> > > index f54c336bf547c..1f0639d807f1a 100644
> > > --- a/arch/riscv/kernel/Makefile
> > > +++ b/arch/riscv/kernel/Makefile
> > > @@ -3,6 +3,11 @@
> > >  # Makefile for the RISC-V Linux kernel
> > >  #
> > >
> > > +KASAN_SANITIZE_entry-common.o :=3D n
> > > +UBSAN_SANITIZE_entry-common.o :=3D n
> > > +KCOV_INSTRUMENT_entry-common.o :=3D n
> > > +CFLAGS_entry-common.o +=3D -DDISABLE_BRANCH_PROFILING
> > > +
> > >  CFLAGS_syscall_table.o       +=3D $(call cc-disable-warning, overrid=
e-init)
> > >  CFLAGS_compat_syscall_table.o +=3D $(call cc-disable-warning, overri=
de-init)
> > >
> > > @@ -52,6 +57,7 @@ obj-y       +=3D alternative.o
> > >  obj-y        +=3D cpu.o
> > >  obj-y        +=3D cpufeature.o
> > >  obj-y        +=3D entry.o
> > > +obj-$(CONFIG_SMP) +=3D entry-common.o
> > >  obj-y        +=3D irq.o
> > >  obj-y        +=3D process.o
> > >  obj-y        +=3D ptrace.o
> > > diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-=
offsets.c
> > > index 50fdfe75eaf78..9cfd0ee8e6316 100644
> > > --- a/arch/riscv/kernel/asm-offsets.c
> > > +++ b/arch/riscv/kernel/asm-offsets.c
> > > @@ -40,6 +40,7 @@ void asm_offsets(void)
> > >       OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
> > >  #ifdef CONFIG_SMP
> > >       OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_offse=
t);
> > > +     OFFSET(TASK_TI_PCPU_GPRS, task_struct, thread_info.pcpu_gprs);
> > >  #endif
> > >       OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preempt_=
count);
> > >       OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp);
> > > @@ -132,6 +133,9 @@ void asm_offsets(void)
> > >       OFFSET(PT_STATUS, pt_regs, status);
> > >       OFFSET(PT_BADADDR, pt_regs, badaddr);
> > >       OFFSET(PT_CAUSE, pt_regs, cause);
> > > +#ifdef CONFIG_SMP
> > > +     OFFSET(PT_PCPU_GPRS, pt_regs, pcpu_gprs);
> > > +#endif
> > >
> > >       OFFSET(SUSPEND_CONTEXT_REGS, suspend_context, regs);
> > >
> > > diff --git a/arch/riscv/kernel/entry-common.c b/arch/riscv/kernel/ent=
ry-common.c
> > > new file mode 100644
> > > index 0000000000000..164505962d131
> > > --- /dev/null
> > > +++ b/arch/riscv/kernel/entry-common.c
> > > @@ -0,0 +1,30 @@
> > > +// SPDX-License-Identifier: GPL-2.0-only
> > > +
> > > +#include <linux/bitfield.h>
> > > +#include <linux/compiler.h>
> > > +#include <linux/percpu.h>
> > > +
> > > +#include <asm/current.h>
> > > +#include <asm/ptrace.h>
> > > +
> > > +/*
> > > + * If the interrupted context had an active per-CPU operation, rewri=
te its
> > > + * saved offset and address registers for the CPU on which it will r=
esume.
> > > + */
> > > +void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs)
> > > +{
> > > +     unsigned long pcpu_offset =3D __my_cpu_offset;
> > > +     unsigned long gprs =3D regs->pcpu_gprs;
> > > +     unsigned long pcp;
> > > +     unsigned int reg_pcp;
> > > +     unsigned int reg_off;
> > > +     unsigned int reg_addr;
> > > +
> > > +     reg_pcp =3D FIELD_GET(PCPU_GPR_PCP, gprs);
> > > +     reg_off =3D FIELD_GET(PCPU_GPR_OFF, gprs);
> > > +     reg_addr =3D FIELD_GET(PCPU_GPR_ADDR, gprs);
> > > +
> > > +     pcp =3D regs_get_gpr(regs, reg_pcp * sizeof(unsigned long));
> > > +     regs_set_gpr(regs, reg_off * sizeof(unsigned long), pcpu_offset=
);
> > > +     regs_set_gpr(regs, reg_addr * sizeof(unsigned long), pcp + pcpu=
_offset);
> > > +}
> > > diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
> > > index 628b85e3915a7..bb50317deecc5 100644
> > > --- a/arch/riscv/kernel/entry.S
> > > +++ b/arch/riscv/kernel/entry.S
> > > @@ -198,6 +198,10 @@ SYM_CODE_START(handle_exception)
> > >       REG_S s4, PT_CAUSE(sp)
> > >       REG_S s5, PT_TP(sp)
> > >
> > > +#ifdef CONFIG_SMP
> > > +     pcpu_gprs_entry tp sp s0
> > > +#endif
> > > +
> > >       /*
> > >        * Set the scratch register to 0, so that if a recursive except=
ion
> > >        * occurs, the exception vector knows it came from the kernel
> > > @@ -281,6 +285,16 @@ SYM_CODE_START_NOALIGN(ret_from_exception)
> > >       move a0, sp
> > >       call riscv_v_context_nesting_end
> > >  #endif
> > > +#ifdef CONFIG_SMP
> > > +     REG_L t0, PT_PCPU_GPRS(sp)
> > > +     beqz t0, .Lpcpu_regs_restored
> > > +     move a0, sp
> > > +     call riscv_pcpu_regs_fixup
> > > +     REG_L t0, PT_PCPU_GPRS(sp)
> > > +     pcpu_gprs_exit tp t0
> > > +.Lpcpu_regs_restored:
> > > +#endif
> > > +
> > >       REG_L a0, PT_STATUS(sp)
> > >       restore_userssp s3, a0
> > >       /*
> > > @@ -341,6 +355,9 @@ SYM_CODE_START_LOCAL(handle_kernel_stack_overflow)
> > >       REG_S x3,  PT_GP(sp)
> > >       REG_S x5,  PT_T0(sp)
> > >       save_from_x6_to_x31
> > > +#ifdef CONFIG_SMP
> > > +     pcpu_gprs_entry tp sp s0
> > > +#endif
> > >
> > >       REG_L s0, TASK_TI_KERNEL_SP(tp)
> > >       csrr s1, CSR_STATUS
> > > diff --git a/arch/riscv/mm/extable.c b/arch/riscv/mm/extable.c
> > > index e252eba55edec..cb64c58148a83 100644
> > > --- a/arch/riscv/mm/extable.c
> > > +++ b/arch/riscv/mm/extable.c
> > > @@ -27,24 +27,6 @@ static bool ex_handler_fixup(const struct exceptio=
n_table_entry *ex,
> > >       return true;
> > >  }
> > >
> > > -static inline unsigned long regs_get_gpr(struct pt_regs *regs, unsig=
ned int offset)
> > > -{
> > > -     if (unlikely(!offset || offset > MAX_REG_OFFSET))
> > > -             return 0;
> > > -
> > > -     return *(unsigned long *)((unsigned long)regs + offset);
> > > -}
> > > -
> > > -static inline void regs_set_gpr(struct pt_regs *regs, unsigned int o=
ffset,
> > > -                             unsigned long val)
> > > -{
> > > -     if (unlikely(offset > MAX_REG_OFFSET))
> > > -             return;
> > > -
> > > -     if (offset)
> > > -             *(unsigned long *)((unsigned long)regs + offset) =3D va=
l;
> > > -}
> > > -
> > >  static bool ex_handler_uaccess_err_zero(const struct exception_table=
_entry *ex,
> > >                                       struct pt_regs *regs)
> > >  { =20
> >
> > =20
>=20

