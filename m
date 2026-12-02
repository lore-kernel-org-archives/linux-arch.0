Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219390;
	b=DAhFfWi3rs8nqTddlxGMs+g4FQTwLWOHjw3LhvWUz/NoeaDHvzveBKf7aMqvEt5MtBlY
	 5CDaHJJPHK7AYl3J9CtjP9bT8qFrTXfypWg+Q/PKWjnMxb+TjHWVK3NjzVSZ/ORIOzeSn
	 FJZ8d1EcVEvmNC9qg/kjg3wS1c3vdxpmxz/vGPvlsqIs1DIJu6jKj9XcncfFyL5QXqhKU
	 oqCp7RDjjmdkr/sx708seLmBLTeAeHU3LM35zflkblTcXBWa671w+XyUqwGcwA1GXp3cT
	 nXo+4hgQ+osKuo3OT9PYmG/UA2lX/wh4mLiLyx+hcnxCzxHCm+5bOrDfq/Y0Aq0PGuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219390;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aUDIGNso2AzPXD0hnaPTP0bw6YoOYESG1ChshDKC6Z4=;
	b=tKntOtjMk06DnUrjU47Z0Gr4WqpD9J9S44pNgIu5ovgNv6JbawIJlmyvDKXWt4kx3utq
	 cBeYlnuFFcSQEE1Eqt65d644dPLtqXWPSUSUlHSfTA8ju0eVMHtR1W/o8vHTqMvBZHn1r
	 IiGFA1AkHwWLB1xIm+LWNH/egpISs33X8sqC9VRHQBJ6xQfCqLG0y0pklQfiSD+FIN0pJ
	 YiXqCni7iVp7lc1tlrm7PG6BBCVzaCmUB6ynfSCmoCgXavF6FpXkutpt/q+rHL3ZHp1/p
	 7uAHfklDlawZoX05CwfCKjvW+KbxJxQVjo2qbLtU6G4O5PuMsyOnOte8iv6DZ6CTgsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWteNeJF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE23F606A31A;
	Wed,  2 Dec 2026 13:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWteNeJF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E8731F0089A;
	Wed,  2 Dec 2026 13:49:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219390;
	bh=aUDIGNso2AzPXD0hnaPTP0bw6YoOYESG1ChshDKC6Z4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mWteNeJF9xG2NcazAgecb3e7s5fHqsROj6oLwlrTCA4uvBUuPmYOGVQ3HurJ8yICU
	 0s4dbaEYBXQPUCE0Hl07I7wJffs782hRD8UwHCKL9n1gEadvOq7p89v7MeG8OWst1B
	 0ZMsntMvQxATYG1u4kx4a7ZvjKvqcr63Qdz9nng3yEgbNYKUWYZrUnOq7B9UC75sUA
	 jiNpQTLzjTWJTCkg2/ZezYM4AoKDYsjM+5q0tBkfgpQIP1YrF9z+hKrjUF3gesxexH
	 Jw3ZvrgD+ltrVxGZocOE69qSFxlyr9Tnq+7+mFyG/RZxFJdDFsE3/lI6uHn9nv6DUe
	 zrUJITAWr5UOQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: song@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Date: Wed, 02 Dec 2026 22:49:41 +0900
Message-ID: <undine-1796219381766788557-2cd50063816d16a4@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261201042201.3199928-1-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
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

On Mon, 30 Nov 2026 20:21:39 -0800
Song Liu <song@kernel.org> wrote:

> Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
> functions"), every function marked inline is also notrace. When the
> compiler does not inline such a function, the out-of-line copy cannot
> be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
> be livepatched. This series moves notrace from inline to
> __always_inline, so these copies become traceable. __always_inline
> functions, which are mostly low-level helpers, stay untraced.

I have fundamental concerns regarding making standard inline functions
traceable - specifically, the issue of recursion within the function tracer
and the function graph tracer.

In my view, ftrace operates on the following assumption: it is always
safe to call a standard `static inline` helper function from within a
function marked `notrace` (or from within the ftrace recursion-
protection path in code compiled for instrumentation).
If the `notrace` designation were removed from an inline function, that
function - should it be generated as standalone code rather than being
inlined - would become subject to tracing. This could trigger recursion
within ftrace or fgraph. If this occurs before the recursion-protection
flag is set, it could even lead to infinite recursion.

In v3, there are still some problems here:

- Patch 12 marks tracing_gen_ctx() and tracing_gen_ctx_flags() notrace,
  but arch_local_save_flags() and arch_irqs_disabled_flags() that they
  call remain plain static inline on arm, csky, loongarch, mips, and
  parisc.
- trace_test_and_set_recursion() reads current_thread_info() before
  setting current->trace_recursion, yet current_thread_info() in
  arch/microblaze/include/asm/thread_info.h is still plain static inline.
- Patch 14 marks is_kernel_text() notrace for core_kernel_text() (called
  by the MIPS function graph tracer), but in_gate_area_no_mm() that it
  calls remains plain static inline.

More importantly, there is a structural maintainability problem.
It is impossible to know in advance whether a `static inline` helper
function will actually be inlined or generated as standalone code.
Unlike `noinstr` on x86, there is no compile-time check tool
(such as objtool) detecting - across different architectures -
calls from a function marked `notrace` to a function that is
traceable.

So, I am opposed to making global semantic changes before such tools
are in place.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

