Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796306530;
	b=yfMWsLV3aUf9Nou3GQ5McK1pe6lXNPDOTefidmW5r6tn+1qCvR3Z578NlzMu62UqN+0K
	 KT5M1MXK3dvUIdLdHYMVY8DYcHhINy7Efl/aw7pn92JF4Bds3l6qdKGJE9dKMwXojpDI+
	 A0yd5lQ58EjVPeGNng7cvVfcIp7xqJcT/71Hap06346Up4YzkLHyoU3fU6+t+fP7o3oSe
	 I8+mEldhNc+JQbkEN/kfCMGqfDhWtFZhf5zQxd7CdWCxX1n0WfK5DoZTSz2XhqqMnsdSg
	 OGJBAwKm4fgumC8I/wctgKS2m5zzIRGHtGPD7euNGTJcU228GcZ9UqOW69BGnZLNBjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
	b=lhDrsbtw5FNEED8oBBmhxTHdaa0xPK2/Dvgez4YO4V8L4UnEVG3tx7bTRyjfdKAsMxk2
	 ygRXedlLDrCFpF+rbBxub503LgaZYKLh3Pw4O/1hllNjrU6fvoDEqRuLAAB/NBhj99wjB
	 fG8XpbR3FYZY8AI1zruZR2/+85ZScbDc5gfEG4AXmK7SW4C0/2lNRFHazkv+zGCIsd4hM
	 FYehlywt8BMWpBEs+NcIYGOIjTSUGXc+PmEApXUUYF9ZyaDxAw0IMhYis4n1dkNz/TIrD
	 /YrFTgNIgBV4ARNNlJpXEdNwB1obBhMtDSBNsCHdgmqy/2u5IAZzaKog4SB86IPq7hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=K6VA7zAr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8BE606A330
	for <linux-arch@vger.kernel.org>; Thu,  3 Dec 2026 14:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8BE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=K6VA7zAr
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71aed54d4c5so7988334eaf.0
        for <linux-arch@vger.kernel.org>; Thu, 03 Dec 2026 06:02:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796306528; cv=none;
        d=google.com; s=arc-20260327;
        b=bNrZWq1rUNZarJpbnX7/kgBMwD831cbwPcusohVgcuH+yZrTRDGxTZ9bEpSsLDK+S7
         pyaHc3+cnpvxEWrUyXduqeTGF1+MUhtBQSZt3i2X1TfOcOAlfg9EBC66/VGxQ0nNJUEt
         LtxCwkRbfUXkyHWBMakoH+dB+6on6nuzmF+nzvGKeTJ+1bCvl2mh0ojs0KP9dY66F1Bl
         BchNdB942OdQXihxcuAAPRGc8rlfJyrXXagocVz8HvHrGO0bgnN4eslCw2nWsHxb78R3
         Nb7uuJcvn4Z5YO5fahhjDEIUxiEX+rct/B7G+BnA3Kbi/DNQ8GwACGYBuVY3A6RpZqia
         G/PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
        fh=mzl/GK70VE6zWfp1tV8c5ao/mEGwlAtwS5dqi76QiUA=;
        b=RgV2KTf3Rhh9vLy1mlxfo9OtoPW+1ZY32bd9Mciz9YslWlNDHXm32KtMFT/8bsPXV+
         NYumujhIje1Z2NV0YWzKOg/sMnkgxJGchSljrhFLFpcnvrEkMrev0Gf39TNzo+Y+1uzy
         JEyFgOERhJf4AyaoNj8a1wG/VOjWxjiErqv+WOUyINnCF/uiHLRmQRHMcBWJuLCZ7EWw
         YDvtbwClpfMijlwDK1pRboUDJ8W060nZZ1G7+ONN+D4+bZF+f38+TZ/WPZ3Hfky2w8bq
         FkAtCtCoOXCnnOjAoxc5+q9z/164Y03GxdMPZTPz8ICteGaJnbhz8ajNGpBkVa4gki4y
         dpqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306528; x=1796911328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
        b=K6VA7zAr6NLPXIypPue4AceShbu8tCAc7YINaPLIHuqEuKr+GdNGgsqq9P9ml3ZIfu
         7tzQKUu81+MvuLzSkbfyyW6PxbyyZLIagI9q6C+4+SpKT779RpVtBZ5caE2pE7HQ5pJ3
         Wll8D2SiouuUQjxXPcptRPupnS72un6bg/WjS/nHbwBGAUTaRLigfkzf1xF8k27XXnmi
         cMBHfDDO0Wu+Nwf7QNPfK7S5wlEFTieIISMk7OIK3TMhXxisl1NVQB6877Y8Zu35xUDg
         dhGtii8YgvofzURcd20LwBwMJiOgx3kE4w6lSeYFtJUYLIV6Rqr8F1iANPo1c4QOsc3c
         JjfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306528; x=1796911328;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
        b=fzu5mMiaFoB6Ti+SLWG/EB4Q4j4h7P1rDFPQ4zPwJeoZy2tRn/LMZte1AAqTRyAwtc
         MtSkCqmacKrk4Qx4Bom0KB75Q7b+8zDeaukWGhNDSrosT6fOpTT5FIv7130OKf6vhUKB
         +roF8x1bAZKmG6tMquqnM15Lkz8ruwp74si7MULy9dcTqrzXmBdW/qrSpNGniSqO8JxA
         EEan/JpGAvsTeEoffSc63M3C+s/egB6S5/4dGAUHUizhcaYyGc0k9KZZoSG+qXV7eYKN
         91TUx+TrjUmBo7OcneT5R0jKqsSINxC73h3Nd0M04IANNlU1DBeNq2s1VCGAYTtJ6pMA
         0mDg==
X-Forwarded-Encrypted: i=1; AL+hErF0R6FPojWS7i/J+23w6Vs4dVWjbb4LOGlrYs3YoiciShMOUW04wOT5P5/6AG9S3fDADiSlAPGm2efR@vger.kernel.org
X-Gm-Message-State: APuU4Z+c19lE1Akofp4faL0gHbIVa/AJxiKgeL9YGOOn34sE5z34MnkR
	l+lHqALVr3JMd5Vb1Kw1VCyGXAlTsycCboy1zQC9g5n36nPUIhdGq9h3DcjyjMHYaP4a+Jdlf5f
	asKqEIPsY7zlppBdZW9Ef98tZsCU0cX9O+uE+niP1KA==
X-Gm-Gg: AZFdTZfWP9FUJYRPzKnmz+lTdj3V6QzRs3BkjI2DHlBuUnWIyeegp8uLJvIBuqw032D
	Z1ZzvdnZNDABsViQnuLAwNdVgjtB55+lgaFNFtLxcNZYcKpTgEUAZO1Djh0C2/FY+xjjyh0sf0q
	VNyTW52nFhkx6XS60ge+UifGmAufWduzpBTRePvqWY0YXiODUsS1Y/6vQu/CMtaR1dYJ+79GRWw
	RMtVJojDvyjuPl68F4s6vIjuewjQePOREY7J4AkgmA35PNHAltX4ZVz40kcxdFKhOuEHJVcSF3v
	dacr4bjT/LijDqt2UlCqJ1jtgQqbLuQC9JXL32aO2ZwCkt/dRyjE5Nl79pkYOZOGcsqrvEgioSP
	ZINB3+01wCSxoB7s7rjnczVX9An4DxAXJRRFOUv43W68=
X-Received: by 2002:a05:6820:1342:b0:71b:78a4:3892 with SMTP id
 006d021491bc7-71b78a43e5emr25854487eaf.85.1796306527954; Thu, 03 Dec 2026
 06:02:07 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112104149.38589-1-cuiyunhui@bytedance.com> <avWsuYF7R5Qiowp_@xhacker>
In-Reply-To: <avWsuYF7R5Qiowp_@xhacker>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 22:01:55 +0800
X-Gm-Features: Aa3M54qxhVHGfg4bHy1f6JJ2CKy7ltyfY6POCa28KLdEsYM5ixF2iuahTwEB4yo
Message-ID: <CAEEQ3wkEo4CRZ-V1DLK=b38YdMQJH2W22KGtTMYQVAN0N4UzMA@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v10 0/9] riscv: optimize percpu access
To: Jisheng Zhang <jszhang@kernel.org>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	david.laight.linux@gmail.com, tglx@kernel.org, conor.dooley@microchip.com, 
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

Hi Jisheng,

On Thu, Nov 12, 2026 at 8:31=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> =
wrote:
>
> On Thu, Nov 12, 2026 at 06:41:40PM +0800, Yunhui Cui wrote:
> > RISC-V has no asm/percpu.h, so this_cpu_*() read-modify-write
> > operations use generic fallbacks that disable local interrupts. Per-CPU
> > addressing also derives the current offset from the CPU number and
> > __per_cpu_offset[].
> >
> > Cache the per-CPU offset in thread_info and implement preemptible this_=
cpu
> > operations using recoverable GPR critical sections. Each operation reco=
rds
> > the registers used to form its per-CPU address so exception return can
> > repair them if the task resumes on a different CPU. Use AMOs for
> > native-width operations. Use Zabha for 8-bit and 16-bit operations when
> > available, or a 32-bit LR/SC fallback otherwise. Finally, select
> > HAVE_CMPXCHG_LOCAL so common per-CPU counter users can use
> > this_cpu_try_cmpxchg().
> >
> > The recoverable-GPR scheme follows the arm64 design. Only the protocol =
is
> > common, however: RISC-V uses a cached offset in thread_info, its own GP=
R
> > encoding and exception entry code, and AMO/LR/SC operation sequences.
> > Factoring these pieces into generic code would share little beyond the
> > field layout while coupling architecture entry paths, so keep the
> > implementation under arch/riscv.
> >
> > As with arm64's SDEI path, independent NMI-like entry paths must
> > participate in the entry-state protocol directly. Keep the save, clear =
and
> > restore operations in common RISC-V assembly macros so SBI Supervisor
> > Software Events (SSE) can preserve an interrupted per-CPU operation. SB=
I
> > SSE support is developed separately and is not a dependency of this
> > series.
> >
> > With CONFIG_PREEMPT_LAZY=3Dy, GCC 15, the same linux-next base and
> > configuration, an in-kernel microbenchmark pinned to one CPU ran each
> > operation 2,000,000 times for 15 rounds. The table reports the median
> > empty-loop-adjusted time; lower is better.
> >
> >   operation                 v9 (ns/op)   v10 (ns/op)   change
> >   this_cpu_read(u64)            5.668         0.333     -94.1%
> >   this_cpu_write(u64)           5.668         0.395     -93.0%
> >   this_cpu_add(u64)             8.002         8.004      +0.0%
> >   this_cpu_add_return(u64)      8.335         8.004      -4.0%
> >   this_cpu_xchg(u64)            8.278         8.004      -3.3%
> >   this_cpu_cmpxchg(u64)        18.713        16.133     -13.8%
>
> Hi Yunhui,
>
> Thanks for this series. Could you plz run some benchmark to compare the
> performance between v9 and v10? We can use some benchmarks used in arm64
> version:
> https://lore.kernel.org/linux-arm-kernel/28978498-348e-4cfd-af72-1146a106=
e96b@arm.com/

The v9 vs. v10 benchmark results are in the v11 cover letter:
https://lore.kernel.org/all/20261203135328.32990-1-cuiyunhui@bytedance.com/

Thanks,
Yunhui

>
> Something in my mind: hackbench, kernbench, sysbench-cpu, sysbench-mutex,
> sysbench-thread, perf/futex , perf/sched and perf/syscall.
>
> I will read the code during this weekend.
>
> Thanks
>
> >
> > With the same configuration, vmlinux .text decreased from 14,369,618 to
> > 14,212,882 bytes (-156,736 bytes, -1.09%). percpu_counter_add_batch()
> > decreased from 330 to 228 bytes.
> >
> > Changes since v9:
> >
> > - Rework the this_cpu operations to remain preemptible using recoverabl=
e
> >   GPR critical sections, as suggested by David Laight and Jisheng Zhang=
.
> > - Put the cached per-CPU offset first, then split the exception/fixup
> >   infrastructure and operation classes into independently reviewable
> >   patches.
> > - Keep GPR-state save and restore in reusable assembly macros for NMI-l=
ike
> >   entry paths such as SBI SSE.
> > - Keep masked LR/SC cmpxchg operands XLEN-wide so RV64 high-byte and
> >   high-halfword comparisons are not affected by LR.W sign extension.
> > - Force both halves of the AMOCAS.Q new value into fixed registers so t=
he
> >   implicit register pair remains valid when either half is zero.
> > - Use TYPEOF_UNQUAL() in wrappers and fully parenthesize this_cpu_write=
()
> >   values.
> >
> > Changes since v8:
> >
> > - Drop the PIO helper patch, which has already been merged.
> > - Rename the first patch and update its changelog as suggested by
> >   Davidlohr Bueso.
> > - Use value-returning AMOs instead of rd=3Dx0 for CPU-local operations.
> > - Remove unnecessary memory clobbers from the new relaxed AMO and LR/SC
> >   code.
> > - Use .option arch,+zabha for the Zabha inline asm, matching the
> >   existing RISC-V cmpxchg implementation.
> > - Isolate arch_cmpxchg_relaxed() behind typed always-inline helpers to
> >   avoid macro variable capture while preserving atomic instrumentation.
> > - Make the cmpxchg128 fallback use the already resolved per-CPU pointer=
,
> >   avoiding the same macro variable capture.
> > - Copy the cached per-CPU offset from prev to next during context switc=
h,
> >   as suggested by Thomas Gleixner.
> > - Initialize secondary idle tasks in the common startup path, covering
> >   parallel bringup and CPU hotplug, and remove the duplicate initializa=
tion
> >   from smp_callin(), as reported by Sashiko.
> > - Select HAVE_CMPXCHG_LOCAL in a separate patch.
> >
> > Yunhui Cui (9):
> >   riscv: store percpu offset into thread_info
> >   riscv: add infrastructure for preemptible this_cpu operations
> >   riscv: implement preemptible this_cpu read and write operations
> >   riscv: implement preemptible this_cpu void RMW operations
> >   riscv: implement preemptible this_cpu add_return operations
> >   riscv: implement preemptible this_cpu xchg operations
> >   riscv: implement preemptible this_cpu cmpxchg operations
> >   riscv: implement preemptible this_cpu cmpxchg128
> >   riscv: select HAVE_CMPXCHG_LOCAL
> >
> >  arch/riscv/Kconfig                   |   1 +
> >  arch/riscv/include/asm/asm.h         |  25 +-
> >  arch/riscv/include/asm/percpu.h      | 701 +++++++++++++++++++++++++++
> >  arch/riscv/include/asm/ptrace.h      |  15 +
> >  arch/riscv/include/asm/switch_to.h   |   9 +
> >  arch/riscv/include/asm/thread_info.h |   4 +-
> >  arch/riscv/kernel/Makefile           |   1 +
> >  arch/riscv/kernel/asm-offsets.c      |   4 +-
> >  arch/riscv/kernel/entry-common.c     |  32 ++
> >  arch/riscv/kernel/entry.S            |  10 +
> >  arch/riscv/kernel/smpboot.c          |  10 +-
> >  arch/riscv/net/bpf_jit_comp64.c      |   9 +-
> >  12 files changed, 805 insertions(+), 16 deletions(-)
> >  create mode 100644 arch/riscv/include/asm/percpu.h
> >  create mode 100644 arch/riscv/kernel/entry-common.c
> >
> >
> > base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
> > --
> > 2.39.5
> >
