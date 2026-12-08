Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691131;
	b=X1BnqnCXpunerMQEQqM+UsOh9czg5Tyo4W81BIq9LCm/qI539AgJQ0dwZv7GgEH4OBcl
	 PsxIqToBoVjvW73/gqGIFQB2EgiB7rJvXBz6wpQdHHtsKnYOMDSjYNEAG01UfGhtNQbH2
	 saBrkVeCiogluPvKtVS2ESi48ku+w4e99IXLXt63RBJKYAmlESt74PUNlr3RJKuMByrUR
	 zH2nUSP04rhMKGQw10j7ETd3HKvxUkBvgN1Hsw5SUOsATJKeyp9AZjUT5X4HItyyl5JTD
	 JGA82S2zEq0YA5oo0DyfSSFUu4oyrN0NfjCDCRKVqJ5IcZNYE/oPc4DKsWMxR/KnJxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691131;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wwEsgke7vZiXqiVe4BLn0G02JpStVeEMMD3uX1D3XcE=;
	b=wxGiZo722UDAcLMA5u/IEi+DhIEkEpFQUeqv4OXjZThE7ObqRNNyXN7vE7FPqes4y/sI
	 ztIA69g3ZVlG/Nuukab5sFKcWAU8QQx3wYpxkDJtMewdXjwic1MWOFIsEByayj+S4MWZF
	 d8EQomXJbM6cDQlDQs7gglIw+lYexVM4CjDdcsgY7cgDCe0Ltkjp19jK467uh00V2T4Pa
	 CGTHHreyeSHVHKyGUGC4F20DLqAQ3UqfZ1wYh9ioVHSxs/zT+zebFYdZXcO6AaGmUq5p2
	 SbJFSLwbJGFf5da1EW+5UhJFG+YYlwSzrotzckq/imIMqYsPPMLlR1qQaiEP87y+B3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Zs/72Vuu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80F2606A32D;
	Tue,  8 Dec 2026 00:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zs/72Vuu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 083921F0092B;
	Tue,  8 Dec 2026 00:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691130;
	bh=wwEsgke7vZiXqiVe4BLn0G02JpStVeEMMD3uX1D3XcE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zs/72Vuu3Y9bxhFHziv/O6wzOKTInDHYXLppQa23oxUTUCOaUWIAl8WpLSDOvGJ90
	 HGOWDhrYFhpeNmDNPtwfiIuK95YVQmQciYTjR+Y5Sb3D0tlUc2F7+0nH3mqKBTniSY
	 AEhnWp0b0YIq6Y2b/baTIlZert9dGJ+TdDXX0vJ5wdOYnxJS6PTN4nciq881ORyp1H
	 wnHs3KF2YvPdhaO5G8PdJ+KMbwmTYI7yNVHimjgej/juQK56+ubf9pctEOw1fIVEIR
	 rQtHevR5cCnmNDL2eIzn0clx6gQd23sgzXr/nV3wDGMHLKpgyegBsTJWIjnjsH1W9s
	 QawTnSiTV95og==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: song@kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Date: Tue, 08 Dec 2026 09:52:02 +0900
Message-ID: <undine-1796691122241716059-d89128f96377d57d@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <CAPhsuW4C2LuYhgx49xxc8simnX9tU8H_khE8c77rjEDQ5KEP0w@mail.gmail.com>
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local> <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local> <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com> <undine-1796351292985256604-4bff1b4983af2813@undined.local> <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com> <undine-1796398914565982910-3410a3bada702b0f@undined.local> <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com> <20261207150759.0c42485d@gandalf.local.home> <CAPhsuW4C2LuYhgx49xxc8simnX9tU8H_khE8c77rjEDQ5KEP0w@mail.gmail.com>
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

On Mon, 7 Dec 2026 14:56:45 -0800
Song Liu <song@kernel.org> wrote:

> > You shouldn't need to look at the kernel/trace directory, as that's
> > something that shouldn't be bothered with it.
> 
> To confirm, we mostly need to look at ftrace.h and trace functions in
> arch/*. Is this correct?

Not only ftrace.h and arch/* trace functions: we also need to cover the
inline helpers in non-tracing headers that are called from notrace code
or before ftrace's recursion protection is acquired.

For example:
- tracing_gen_ctx() / tracing_gen_ctx_flags() (used before
  preempt_disable_notrace() and recursion checks) call
  arch_local_save_flags() and arch_irqs_disabled_flags() in
  arch/*/include/asm/irqflags.h.
- trace_test_and_set_recursion() uses current / current_thread_info()
  before setting current->trace_recursion.
- is_kernel_text() (called via core_kernel_text() in MIPS
  prepare_ftrace_return()) calls in_gate_area_no_mm().

> > Well, notrace shouldn't need to be part of __always_inline as an inlined
> > function is never traced ;-)
> 
> It appears to me that __always_inline doesn't guarantee there is no
> out-of-line version of the function. There are multiple reasons for this:
> 1. An __always_inline function can be called via a function pointer, for
>    example, tcp6_gro_receive.
> 2. An __always_inline function defined in .c file can be called from another
>    file, for example, current_obj_cgroup.
> 
> Therefore, I think we still need notrace in __always_inline. 22/22 of v2 here
> actually includes this change. WDYT?

Agreed. If that happens, keeping notrace on __always_inline preserves the
existing guarantee that those helpers stay untraced.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>


