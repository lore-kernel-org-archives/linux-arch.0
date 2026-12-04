Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796359470;
	b=5qeM9mpVCbrxNnHRrLWvzORQpWzLtaSek1QpdbP9/I5MbunC8ushmgdGRWQifiMqt2np
	 9Xvo/ym0xGH9d09nn/ZT9ZoKyhORpHEW8HXYExP8+lqFEIs+BZ9ufEZNSkZ5rG67RTZWO
	 piL0SYzh4T9CAmzaB9CFLJY/MEUXG9mlG6lqEWjTM7SXvZOKymaQpgyUlHbsarPZ/IINN
	 U6NDNARGHI/kD9GJ+JEdYh3P1rMpq5oWRKQ8ujyM+6imbrqfVvaCTqXceM9m3Z3lwe6PB
	 LuJ4aKFRng4RPSLiiyxZ0hBBszSowwwng4SsY96c4I/CmswC2l+anG0KNMw1c5rCsrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359470;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5PRs/i2tuPWnrnMo0DYTg62LfLn1rKNH28GRhrP+5Ck=;
	b=0Tx/XBR9NSL4XPi6Mpe43Zuoojr2Qz50rk9HH4ZE7/DJRlNW5Jvnz9C4ieoECJffPXIx
	 OIr06PMYv7rq0vQP0H/DBaSzDpFI/Qs246smFVUpficQkduyZTG1VwO9jTiJnXiH4AwG5
	 6Vt2MUORyMvIyLmjxaJc7Rl1zeQboFYH8Ziqz60ROfhZLFUSbAHDkOO9LLHzUKjzj6Xq8
	 w/9GFpPA8r3SgXZsGSna2NO5RBiAS43fHOiqrxI48SKJ+9ZZ9S286DQYT67OD7pMCO3XK
	 gpoB9/VQLHAho0mN3IOWa0DT2jdDOpVabAiSi/ZrcvWBD6hoYRpi8Mwcp0bFLuOPEiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SK/WBn38";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FD9606A688
	for <linux-arch@vger.kernel.org>; Fri,  4 Dec 2026 04:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SK/WBn38
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 756361F00939
	for <linux-arch@vger.kernel.org>; Fri,  4 Dec 2026 04:44:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796359470;
	bh=5PRs/i2tuPWnrnMo0DYTg62LfLn1rKNH28GRhrP+5Ck=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SK/WBn38dqB7gOr46EKn7y1HJRBWilffH/lT7NZ6YGP4nwe7icJAX3aGFLKe7uD/M
	 BLEKztI+UrIRojKEIGjVDHAj+HkSOyAaJ3sorHF3mZOujwbeEV1TnBNaIs/CuD0a/j
	 64AcKp63wN7BdgRYuGtMbnj/09wWCrV+7GBWCbVT5lsKQPHlIl+6JCWywalsMtzHle
	 SSSKcmdkyYhIzoOsEgnfqH3HBzRGZr6mYaMUfjPgqeWRBT8e4dqG8lhXm3eJ1w1JG/
	 F4jqCvfgSYrpTmupN/l4Zq5L/AOpt64c1cf1Z+RW0yca2G3XVC2Ot2OD5Zvd2E8HRu
	 2qFI4oOzDGMvw==
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93f20c3aaa5so40222185a.2
        for <linux-arch@vger.kernel.org>; Thu, 03 Dec 2026 20:44:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEO67JhnFa7evSArA8274pGQfm/Q0OdG7yT1Ec8xpXj/T2gNLD7wuOw5goEk3M0/QApmfzCGoymmV7J@vger.kernel.org
X-Gm-Message-State: APuU4Z9WwIP307ZxtQNpGe0pCPeJHQTKSvqh8WfvgTv/zOLRE3er/FL9
	yi++tyuOX6D4Oe3fdb1knRoDqIVtK77zHGlXB1xq75TKIzZwUlIkrcXETdq2AGDlfK6xJOAPS/I
	sFBlfUeUrDI+OL4fHajiVBAYrRgDFljI=
X-Received: by 2002:a05:620a:468f:b0:949:6d95:f63a with SMTP id
 af79cd13be357-94a82f179e3mr137129485a.78.1796359469233; Thu, 03 Dec 2026
 20:44:29 -0800 (PST)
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
 <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local>
 <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com> <undine-1796351292985256604-4bff1b4983af2813@undined.local>
In-Reply-To: <undine-1796351292985256604-4bff1b4983af2813@undined.local>
From: Song Liu <song@kernel.org>
Date: Thu, 3 Dec 2026 20:44:17 -0800
X-Gmail-Original-Message-ID: <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
X-Gm-Features: Aa3M54qzHdML2ey9EJpKWSmcRDb7YjeeKZ4J0JhPJ36NEj4bYZhLLWKkE5YU6NM
Message-ID: <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, 
	bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Masami,

On Thu, Dec 3, 2026 at 6:28=E2=80=AFPM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
[...]
> >
> > Does this make sense?
>
> Yes, I understand the livepatch issue you are describing: when a function
> is marked `inline` without `__always_inline` and the compiler generates
> an instance, the implicit `notrace` on `inline` prevents ftrace (and
> thus ftrace-based livepatching) from patching that copy, so you have to
> convert it to `__always_inline` or drop `inline` for such cases.
>
> My concern is that modifying inline macros globally could lead to the
> exclusion of inline function calls, including those within the internal
> execution paths of ftrace and call-graph tracing, from tracing (via
> `notrace`), thus there is a risk of the loss of protection against
> recursive calls.
>
> -----
> For example, `tracing_gen_ctx()` / `tracing_gen_ctx_flags()` (called in
> `function_test_events_call()` before `preempt_disable_notrace()` and the
> recursion counter check) call `arch_local_save_flags()` and
> `arch_irqs_disabled_flags()`, `trace_test_and_set_recursion()` reads
> `current` via `current_thread_info()` before setting
> `current->trace_recursion`, and `is_kernel_text()` (called by
> `core_kernel_text()` in MIPS `prepare_ftrace_return()` before
> `function_graph_enter()`) calls `in_gate_area_no_mm()`. Across
> architectures without an objtool-like static check for `notrace`, any
> remaining or future plain `static inline` helper on those paths can
> break silently.
> -----
>
> Also, regarding your earlier question about `__switch_to()`:
>
> > Hmm.. Do we really have the protection today? For example, on x86,
> > __switch_to is marked with __notrace_funcgraph. But __switch_to
> > calls switch_to_extra, which calls __switch_to_xtra, and __switch_to_xt=
ra
> > is actually traceable.  Is this a problem?
>
> That is actually fine, because __notrace_funcgraph on __switch_to()
> is specifically for function_graph's current->ret_stack tracking across
> the current task switch, not general ftrace recursion.
>
> In __switch_to(), raw_cpu_write(current_task, next_p) updates `current`:
> if __switch_to() itself were graph-traced, entry would push the return
> address onto prev_p->ret_stack while return would pop from
> next_p->ret_stack. On the other hand, switch_to_extra() is called after
> current_task has already switched to next_p, so `current` remains
> next_p across both entry and exit of __switch_to_xtra().
> This consistency is important for function graph tracer.

Thanks for the explanation! I can understand the concern here.

> On the other hand, if notrace is removed from inline macro without static
> verification, an un-inlined "inline" helper called from notrace or
> ftrace pre-recursion paths has no such safeguard. That is why I believe
> we need compile-time validation (similar to noinstr checks) before
> changing inline globally.

However, it appears that we are using "inline" as "notrace", which
seems wrong. IIUC, recursion avoidance is the requirement for the
tracing subsystem, but "inline means notrace" applies to the whole
kernel.

Shall we review all the "inline" uses in the tracing subsystem, and
add "notrace" to functions that cannot be traced. Then, we can
remove notrace from "inline". Would this work? AFAICT, we may
or may not need a static analysis tool for this.

Thanks,
Song
