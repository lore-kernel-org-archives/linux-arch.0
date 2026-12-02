Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238747;
	b=ziNRzt168cJFNms1fr6AVZUH92NOfAM1JTMa0eOly2u7Y8hwHO1S/zt60nDuNFXVgTvW
	 +JJv5PnyY4lky/0lBVesdhuTi/iMiRFf2nrIU2dAwdl/EoojqTY0M3o+mdsjlUJ0wmnhF
	 KeHn8t9S5KvqEzJzDovzl5xa6hFQYAwmTRsD2U3H2FKnkp6D22e+xPkOhzuMSqhYRRMkR
	 qOMkTuKAP2uHX/E0VFNfPWAydMkAxVtpFior2WKcNbfOz6Rz8GRxORlMN91uRM6XbbYJd
	 Xq01YNlq6nxnSfPugCCtdqoJIzTOeOQpMOvd1AoB4HjZnpoiGqpEH+xo3i9D7Z13uMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238747;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MD82S1+FRuyfe5k6uZcW7ZIvveJ+CbPOBcICnpssa9I=;
	b=QK70UsfpI5ZB6RuhYKSVkmmwL0RXvskA8LrrkluJVVPYCGyPCZEmzqvY2wjxHK6IR+rS
	 eUj1Il+rIyFdrGAjthN4GfK0vSECMTDgPVpNHRgsRhDa6iQuS+iVam1ZboQqOuc7MKitI
	 GmYaYidEEe/kWYAhKRP2Xfa2zyMcJEcRqMswsRaSX6a2QUaCOg+q+1/ED0p2SoBxMjihI
	 fSARyoS34m6xqKAWQDM3DkFsQzLxbrf2i9tLKCRVU1VGOpRLTyqMICl2cKY1ow6MKEC+r
	 nYuWOcFysPiXVc7m6UBiOhg6v7tQinPSpiJE7+wujlqFWauVh55nlz+yjjWQH8xK2Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8aPej9Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3279F606A322
	for <linux-arch@vger.kernel.org>; Wed,  2 Dec 2026 19:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8aPej9Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A925F1F00893
	for <linux-arch@vger.kernel.org>; Wed,  2 Dec 2026 19:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796238741;
	bh=MD82S1+FRuyfe5k6uZcW7ZIvveJ+CbPOBcICnpssa9I=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=k8aPej9QFRQllQ+6kusAmdsvK31cg9EaAajvtNx2kJKsexYPC2XX4J7ACL6TfP59j
	 X0IJD6JbC2e6x+NLqMaAE5WtnR3pjDxKC8nailcm86bv0fZoMXYUuujgZbVVYMKszd
	 yX+YZF7uqitxx8mfu3TuhfSM7B/vMtYritnqyE1kFX0oO1E5n6JXn8RquZVv77oIR7
	 E5mVPBvjbbrMAJZcCVPBZPHyWDEvqHu0lsKzo4rvRTl7w62WyG9cka3HNR5IcQQZb9
	 ANomHp7hBhKbXLngKShD42uznaCf0wjkvc+hu0bClDTDwG4DBPzHcaiLl7qCnqrbZY
	 OO2YXYQJcACLQ==
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-949589c1495so1205483685a.3
        for <linux-arch@vger.kernel.org>; Wed, 02 Dec 2026 11:12:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFEZp4cqzC+xoo1ASUsLfZATQ7Gd19AzdLorHcNFQHOBF5VfA1DF4/tpvaVrnKje34QLN083mUeaZFl@vger.kernel.org
X-Gm-Message-State: APuU4Z/2jxi6QLjwawUzNnolLAxNHQV2HODR6TiM8me36+LHx3FbI8kD
	MWhBA1z/ySj23HmzT8kG7oJ8Br7OmdVex4evmoFwbIeNpBH9KO1t2O9MtKuiLXV+vIi4EDVhpP/
	a/YpfmeindR5axzaDTKFoMXuVurH4l/I=
X-Received: by 2002:a05:620a:29c5:b0:947:7857:bb7c with SMTP id
 af79cd13be357-949ba9e257emr7316034085a.33.1796238740973; Wed, 02 Dec 2026
 11:12:20 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
In-Reply-To: <undine-1796219381766788557-2cd50063816d16a4@undined.local>
From: Song Liu <song@kernel.org>
Date: Wed, 2 Dec 2026 11:12:09 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com>
X-Gm-Features: Aa3M54pI0o_OcGvkUgmuiuAITeRz_AxzB-OfeF7wAhHhaWl_Mkp97eXkiWBh-v0
Message-ID: <CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, 
	mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, 
	frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	ojeda@kernel.org, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Masami,

Thanks for your review!

On Wed, Dec 2, 2026 at 6:49=E2=80=AFAM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
[...]
>
> In my view, ftrace operates on the following assumption: it is always
> safe to call a standard `static inline` helper function from within a
> function marked `notrace` (or from within the ftrace recursion-
> protection path in code compiled for instrumentation).

Hmm.. Do we really have the protection today? For example, on x86,
__switch_to is marked with __notrace_funcgraph. But __switch_to
calls switch_to_extra, which calls __switch_to_xtra, and __switch_to_xtra
is actually traceable.  Is this a problem?

> If the `notrace` designation were removed from an inline function, that
> function - should it be generated as standalone code rather than being
> inlined - would become subject to tracing. This could trigger recursion
> within ftrace or fgraph. If this occurs before the recursion-protection
> flag is set, it could even lead to infinite recursion.
>
> In v3, there are still some problems here:
>
> - Patch 12 marks tracing_gen_ctx() and tracing_gen_ctx_flags() notrace,
>   but arch_local_save_flags() and arch_irqs_disabled_flags() that they
>   call remain plain static inline on arm, csky, loongarch, mips, and
>   parisc.
> - trace_test_and_set_recursion() reads current_thread_info() before
>   setting current->trace_recursion, yet current_thread_info() in
>   arch/microblaze/include/asm/thread_info.h is still plain static inline.
> - Patch 14 marks is_kernel_text() notrace for core_kernel_text() (called
>   by the MIPS function graph tracer), but in_gate_area_no_mm() that it
>   calls remains plain static inline.
>
> More importantly, there is a structural maintainability problem.
> It is impossible to know in advance whether a `static inline` helper
> function will actually be inlined or generated as standalone code.
> Unlike `noinstr` on x86, there is no compile-time check tool
> (such as objtool) detecting - across different architectures -
> calls from a function marked `notrace` to a function that is
> traceable.

To clarify, the motivation is not to trace functions marked with
"inline". We observed the issue when we want to livepatch a
function marked with "inline". If the function is actually inlined
by the compiler, we will livepatch the callers of it, which works
as-is. However, if the compiler decides not to inline this function,
we need extra work for the livepatch (basically apply a bunch of
s/inline/__always_inline/). This is not too difficult or too much
work. However, I still don't think "inline" means "if not inlined,
still not traceable/livepatchable".

Thanks,
Song
