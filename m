Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351301;
	b=Lk6UTbzTZKkZ3yDYNP0B9N/X5EU6HKvcI6vy+RVD9Iv0RlOch8CZGyiXI2My7WzAKrH0
	 DVFpgf0t2SeimBaw2RVj7ymi3KHdBH+/vSGEqyKE4PUZBfzX5Wr1+NSg4g3AxeuQ1a9y1
	 XuM7jcsOwROGIdGqDhRheXpDw4jSZP+TyQWntRU51F5F0zvCsOsoTqp3osfoIBWK+i1TW
	 FpMxg8LUi6jdeSxy8+W9BwOHJfm9esg9YievBfQpnZCQhgSVzhEy/zTLBI4iiqP8Mo6Yf
	 5aJlLiEgOkdt/xs7z5ZwkU27hJzjsXnTBV6FAdaUvzREk0cXhbztJ/fp5gE1zK5keTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351301;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B2iw6l0hs9vi1yTgrvseq0o7b5tN3BDNrI9eraLPyww=;
	b=QE6OZkWeojLzS+j84lIEs0fqiLhgUOxGcU30YKgLeoL8P1yuPgAtzj3LA2XUGLFFDkgJ
	 h5ZioHbG78QcLepDYte8YuSn2acmDGNiLjTuuOVeVoPrctoBPQV9IecOiAjG6BQ1CkATx
	 4dC5tKnqmm4BaOv5C8SFQ3WASHMVCeE8HwZSbfxuZx92fiuZPJY966gJbVh5EXNUmAhhP
	 I6P3iCyC+6bH8E+MypsMAbDG8JMTD65Hg50xYWuoD2/B7wZUFLwv5KPaL85nZ9NPkaTnb
	 VPtyedAkKtO9C3uliiPpTXrnUizqU7ZijfptJb4BkKTxyLNitnkYBdBoLJHGwAdKJkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nPod/d05";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F438606A322;
	Fri,  4 Dec 2026 02:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPod/d05
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D160F1F000C2;
	Fri,  4 Dec 2026 02:28:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351301;
	bh=B2iw6l0hs9vi1yTgrvseq0o7b5tN3BDNrI9eraLPyww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nPod/d05FCZrT7yrLhtgkINU8oMPlAOD0k4/XRLIf/6SWH6FkBD7RwNSgjdBvxkTi
	 biVOKPZKNycax4WbpdH4Lnc1Jsbiry2t2jSIIewsEhuLOjGvFfldud3l4IEdwh2Nl5
	 N6t2INrDdKCpGOXcu+LukD/tkktRc9svLlTUUtl5dReIM8UB7KA705e1j0D7GvynkJ
	 JsQGEMf2nw/7+NoWyNawdM2f4+gpRK3hmR/wRcoGQQqqtlHoyuEEQxwhMy6Vq3yyPp
	 zo/5MwNUm4C09E6Hv31Y2EyIsv3We3Mx7MbbR5QBUReGnmgJLAu9Y7FZ3DJ3eybZdg
	 Znij/7YpUEAlg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: song@kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Date: Fri, 04 Dec 2026 11:28:12 +0900
Message-ID: <undine-1796351292985256604-4bff1b4983af2813@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local> <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local> <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Song,

On Wed, 2 Dec 2026 22:49:34 -0800, Song Liu <song@kernel.org> wrote:
> On Wed, Dec 2, 2026 at 6:33 PM Masami Hiramatsu (Google)
> <mhiramat@kernel.org> wrote:
[...]
> > As David mentioned, depends on the optimization level, normal
> > "static" functions can be inlined silently. Maybe what Song need is
> > a config option to set "-fno-inline". :(
>
> Static functions being inlined silently is not an issue for livepatch.
> The binary diff algorithm will figure out which function(s) really need
> livepatching.
>
> The issue is "inline annotation" plus "not inlined" (compiler decision)
> means not livepatch-able. The proposed fix is to make inline
> annotation does NOT automatically include "notrace".
>
> Does this make sense?

Yes, I understand the livepatch issue you are describing: when a function
is marked `inline` without `__always_inline` and the compiler generates
an instance, the implicit `notrace` on `inline` prevents ftrace (and
thus ftrace-based livepatching) from patching that copy, so you have to
convert it to `__always_inline` or drop `inline` for such cases.

My concern is that modifying inline macros globally could lead to the
exclusion of inline function calls, including those within the internal
execution paths of ftrace and call-graph tracing, from tracing (via
`notrace`), thus there is a risk of the loss of protection against
recursive calls.

-----
For example, `tracing_gen_ctx()` / `tracing_gen_ctx_flags()` (called in
`function_test_events_call()` before `preempt_disable_notrace()` and the
recursion counter check) call `arch_local_save_flags()` and
`arch_irqs_disabled_flags()`, `trace_test_and_set_recursion()` reads
`current` via `current_thread_info()` before setting
`current->trace_recursion`, and `is_kernel_text()` (called by
`core_kernel_text()` in MIPS `prepare_ftrace_return()` before
`function_graph_enter()`) calls `in_gate_area_no_mm()`. Across
architectures without an objtool-like static check for `notrace`, any
remaining or future plain `static inline` helper on those paths can
break silently.
-----

Also, regarding your earlier question about `__switch_to()`:

> Hmm.. Do we really have the protection today? For example, on x86,
> __switch_to is marked with __notrace_funcgraph. But __switch_to
> calls switch_to_extra, which calls __switch_to_xtra, and __switch_to_xtra
> is actually traceable.  Is this a problem?

That is actually fine, because __notrace_funcgraph on __switch_to()
is specifically for function_graph's current->ret_stack tracking across
the current task switch, not general ftrace recursion.

In __switch_to(), raw_cpu_write(current_task, next_p) updates `current`:
if __switch_to() itself were graph-traced, entry would push the return
address onto prev_p->ret_stack while return would pop from
next_p->ret_stack. On the other hand, switch_to_extra() is called after
current_task has already switched to next_p, so `current` remains
next_p across both entry and exit of __switch_to_xtra().
This consistency is important for function graph tracer.

On the other hand, if notrace is removed from inline macro without static
verification, an un-inlined "inline" helper called from notrace or
ftrace pre-recursion paths has no such safeguard. That is why I believe
we need compile-time validation (similar to noinstr checks) before
changing inline globally.

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

