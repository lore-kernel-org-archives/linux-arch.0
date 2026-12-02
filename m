Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252207;
	b=XaABQNCl6CMcj07nsc1xJFzlq3q7TFacy0GrYNqvclw6nRyBF2XCM5BHb+Am8+qzBZKb
	 5tHfsc8hCCXP8ah4lE3WThAvKkRGIMfMPSfyy6uDbcFW1egh11Mf5+wcE/N4fPa7QwrCv
	 2enaTR7qjWKrxEhFk3ohkCYIo7itShIc5AVPXQsoIcLtvh1RM0rUaNzdee+Q6QtMBUrr2
	 gSIYXK9ZjRR+zBD8zlDUIiThZ1yKW9+Lsr3P8QCYTeILXF2tYbRowXBlsijK5L513pheo
	 GV7fjgiXKHEDS4CFtIhNj0Beyp7a2oVYQFbRtS9WnBRaLaFFCZaoxKO1cyZjJTG9luQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fqFw/jpaAGCbrUlW4e7a02H7PDS1BunsFWOVhQmEhes=;
	b=WH8xJql+Onni36oABs6aFn2AD1MsyWh+vgApncWPBHlXU3fE1HI3HXwmk7owObsnjHEg
	 VA0293+2yj0hL7KGYbEC+Y3nzSIA+dVCj+yGOcJc7e4bbhImw6AUOyZMvBidJMfNp7nr4
	 LwSP24eTP6Qq75/91dpfKNnlSgJ3gFBKCcWvNN7Ls62C50MfEHIadXTv/PC8JetQcBcc6
	 YMlYAwMW1lFOjYKGt4CEsMUG2NV6YewMiGqHu343ODhZ3UWpso4q1UI5rPLyq9zc+noCF
	 M6i9v4ok7dc7RvB+T46CmxbmFfKQr41rz97c2Bf+poqquAL6NFbYlZdwnNf6NQwrDiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0ww57Nc;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15342606A32F
	for <linux-arch@vger.kernel.org>; Wed,  2 Dec 2026 22:56:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15342606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0ww57Nc
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso12197682f8f.2
        for <linux-arch@vger.kernel.org>; Wed, 02 Dec 2026 14:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252205; x=1796857005; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fqFw/jpaAGCbrUlW4e7a02H7PDS1BunsFWOVhQmEhes=;
        b=G0ww57NcRPCRWn44jsI5UmoP8pc37ahqKF//0plP3VV0e2pXCZs0l2WVN5fCEnuLPa
         B9Ql8W1FiVmDOzKzRoBHe0k1lny0ywVuTLXxviFIQwOAXyCIs96r/xPOQzIZRluvsVQS
         HsLYjvekCLxcgZ3i+uXaE/3xd9d6vLiKBCOswj9Vo5qI8wxCIjNfgWghkHSDYdgBdG+f
         BOe3Do7SiJQzvFBHBAe2gKNl1t7CXe2LO6mVL0m9FS5DR2Rvw2ZzNxeAqu164zzKj5ck
         4gUQtGeknON/5Pzh1+5MWzai9niwpd0LLGWBEFThQVPsEgRJCTh0emSoZTmJHLN1wOEj
         RXqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252205; x=1796857005;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fqFw/jpaAGCbrUlW4e7a02H7PDS1BunsFWOVhQmEhes=;
        b=Bw/+eg7PyVU/KhYq/Xdt54QeT6CpFVA2ZeTZZbs0hc2JOAIFlOjDpoH9xpgF/MwiNV
         zPwTHsK1Ld6nFtrwOn36JUPNeAiJfqxfqskORsy/og3MyWigRDl7m23tI5+Yxj3UyzKC
         howaTsDWQvaODX1MkQZ6wai3KP6obSp4ZYt8zc/2z0VvLPuzZdreRL4HYv55Y58y98bW
         q+/PnsFOyeGsEsRs/ZwLFwOTdJnUjMekFwaVeATKm6dc5OEh63qR78Elf6mGCV5bfOlq
         j60K+5lAgZm0oJR92Z4AAhYCgsICHhtAG2IrVeEBCyFZxEz6cKPfKJsasc4YyL9fBJzs
         YzrQ==
X-Forwarded-Encrypted: i=1; AL+hErG0DgDUB+PXzxlhSQoTGQosHdBaMLbl2gtgrgGzFJfKAxMz+WOwIMK3q8h7R0FSR3NoC/Hj1ZfzBB8A@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZuRnHjG/SSrACOpsxHDo+AgmlFw9ssYFEai6nOrqteQj0gdHb
	1ujzb5yMybNK0soLzH7wkPHW/z7sjMsvhaL3FgMA07QuJAvSmf7p9p9C
X-Gm-Gg: AZFdTZcBpc9hCxWRMutAshryrJhAIdARhFF3w/k23ToWZCRFKfgDwDkl2hzAqAX/IAD
	a/5NSj3IMK0Z8N1U4aiUI7MYs620cXROAgpK3LYsjPTfevPw+JqLbCINaNcTkKiYVIufvCcvCEo
	fVMYM0oCj2kDjtypCuhxzDjG7NPVyUVMyl6Xzn136sWddhmI6sSZzvy0xTa5FKaET43b6gEftzL
	PizpzKgbm2qxFVndervhSlebPzLUc3qfVI22X28MSK060c1SoGtacICfGuqEke0jKXAFT81pCgF
	LX9ituTmnOAjHE8MeuMcnDtrCY5A5tnljOf4BfcWWDTiI1LBEHCZvMqip4KRgcZUlgQzVj/wXBq
	qnXge37WCybNnRWcwtYwhi45svDdoSTa2tGYh6gO0wHPiiE5ptOhxNbd3uOzPykrEscgkpkQhEx
	AZCFsO2pZr61Wt4fX28NgCliC1OuRGWwSKrJMnOlS+0Eo6wJHxvcFnHKo/TimM1xnTHI2p2DGnK
	M5YyUOC6EqWux2E4/wtWUi0zQv8hY+Z7Gtk0gT5GJxz/49Vkx1ChUidIohHHujPbh3Lr/6XDFKs
	VXsv5bwxyb97sLOqD/HgmnqQoQ26aXOiun0qONYjJZKAwVJGYNZZ+GXza7LtNzz3pecFO+3LNqZ
	ybZXa6Jo82Q==
X-Received: by 2002:a05:6000:428a:b0:4a9:dcdb:2e11 with SMTP id ffacd0b85a97d-4abb8406ea4mr84829745f8f.41.1796252205424;
        Wed, 02 Dec 2026 14:56:45 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm79902710f8f.10.2026.12.02.14.56.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:56:44 -0800 (PST)
Date: Wed, 2 Dec 2026 22:56:43 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Song Liu <song@kernel.org>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org,
 mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org,
 frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com,
 will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261202225643.0004cfb1@pumpkin>
In-Reply-To: <CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com>
References: <20261201042201.3199928-1-song@kernel.org>
	<undine-1796219381766788557-2cd50063816d16a4@undined.local>
	<CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com>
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

On Wed, 2 Dec 2026 11:12:09 -0800
Song Liu <song@kernel.org> wrote:

> Hi Masami,
>=20
> Thanks for your review!
>=20
> On Wed, Dec 2, 2026 at 6:49=E2=80=AFAM Masami Hiramatsu (Google)
> <mhiramat@kernel.org> wrote:
> [...]
> >
> > In my view, ftrace operates on the following assumption: it is always
> > safe to call a standard `static inline` helper function from within a
> > function marked `notrace` (or from within the ftrace recursion-
> > protection path in code compiled for instrumentation). =20
>=20
> Hmm.. Do we really have the protection today? For example, on x86,
> __switch_to is marked with __notrace_funcgraph. But __switch_to
> calls switch_to_extra, which calls __switch_to_xtra, and __switch_to_xtra
> is actually traceable.  Is this a problem?
>=20
> > If the `notrace` designation were removed from an inline function, that
> > function - should it be generated as standalone code rather than being
> > inlined - would become subject to tracing. This could trigger recursion
> > within ftrace or fgraph. If this occurs before the recursion-protection
> > flag is set, it could even lead to infinite recursion.
> >
> > In v3, there are still some problems here:
> >
> > - Patch 12 marks tracing_gen_ctx() and tracing_gen_ctx_flags() notrace,
> >   but arch_local_save_flags() and arch_irqs_disabled_flags() that they
> >   call remain plain static inline on arm, csky, loongarch, mips, and
> >   parisc.
> > - trace_test_and_set_recursion() reads current_thread_info() before
> >   setting current->trace_recursion, yet current_thread_info() in
> >   arch/microblaze/include/asm/thread_info.h is still plain static inlin=
e.
> > - Patch 14 marks is_kernel_text() notrace for core_kernel_text() (called
> >   by the MIPS function graph tracer), but in_gate_area_no_mm() that it
> >   calls remains plain static inline.
> >
> > More importantly, there is a structural maintainability problem.
> > It is impossible to know in advance whether a `static inline` helper
> > function will actually be inlined or generated as standalone code.
> > Unlike `noinstr` on x86, there is no compile-time check tool
> > (such as objtool) detecting - across different architectures -
> > calls from a function marked `notrace` to a function that is
> > traceable. =20
>=20
> To clarify, the motivation is not to trace functions marked with
> "inline". We observed the issue when we want to livepatch a
> function marked with "inline". If the function is actually inlined
> by the compiler, we will livepatch the callers of it, which works
> as-is. However, if the compiler decides not to inline this function,
> we need extra work for the livepatch (basically apply a bunch of
> s/inline/__always_inline/). This is not too difficult or too much
> work. However, I still don't think "inline" means "if not inlined,
> still not traceable/livepatchable".

Well, the compiler can inline some (but not all) calls to a static
function and also inline calls to a non-static function.
So unless you force everything either noinline or always_inline
you'll always get multiple copies.
Not to mention the 'constprop' alternatives it can generate when one
argument is constant.

David

>=20
> Thanks,
> Song
>=20

