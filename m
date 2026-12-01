Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796161730;
	b=5mqwpYfGYJjTncZXmhgB8nYkdrRptXx8g5gujBqO0OTtrcfb/ikq1/Td9AMal9dlHxsF
	 O3bQNtOSFSoVu1BrSLaA3xevQE36bokU2cO7O1bkFlHuKvkMkppmHZrqvTayN/oVw83pj
	 gv/UoZUG8htxqsn/NN/6vrEDZR2EEmkmWijV3EWTkfoFixLhrjigIcAii4bQf9RUiXevr
	 TEORyKG0upNsuJNcfRLMU92uMbVnBa0Vdu6f5OtAcLKOldF5KRVhTFlqRhhgXRvrFcS9X
	 wO3x2OHmnD3YEytwUzZ/xU+wN3FsJ+dDTbTqF+WPM/ulVBtKEKX7z0gKjaC9cejUmnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161730;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=Lwaol2NdH9Ds2Rnw6djcib2i7nqlrFF8UY7flFsGfzw=;
	b=yQbE9mC/0Ux/OUj+FwDK/+5s6lML8x6GLP3S1pUeWEr5jZAwZuGfvJk8E0oT/ivrgyDI
	 m0niBoB0/z1auYcvBZUzJdDIVsQaKTG0Ujd2kZOxuoY/lxtWc3clh3dQ6/0t8UQ1NkG2E
	 kSJjPzzXqNwCGt9R4tPWL2lN0I4/00pXzMNsRE7RmQ3PMl7gGInuDXXlv73Lx20tcIEOi
	 3Q5HtnlaYw9sc5rVkxVdKLlwsfYzSAzoYcMOS8Vtc2EF9XiFOto3SH/GDC5E7hVggwk9M
	 DjfCbS+T3auBIk2uzocfoEsT/8olBbFY+E8UCNLWu0MyU/eYt4oPmCcHzAeiJeX86cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biqcjAKf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4948B606A31A;
	Tue,  1 Dec 2026 21:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biqcjAKf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 941601F000C1;
	Tue,  1 Dec 2026 21:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796161729;
	bh=Lwaol2NdH9Ds2Rnw6djcib2i7nqlrFF8UY7flFsGfzw=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=biqcjAKfUyIlT+oJSVVviMOSXqZaCIDJRV1ndtnceqlUc/D4EVOa9upiaFyVf5Ggn
	 Az31kqkx/c8YRJSWz6axw01vVhPl6BIlxdcx8zyDxXPlceTU+Mtsosu/yJH4E1tm7s
	 g3jFe5yc8ppIdUqlVYHShl5D+zHs2joELN5mMsM36hhvZJk+KRbdUAWZxPf7JWwu2+
	 VLRkCNF1b0V6FWxxdy8UJhGmm0370HO8D4Rx+gqNtK1d42VHX8ehPZYwVyBNbzzwjE
	 cokDnLgdmgcpo79DrhCz1+l4LekNYCiQBUSkI+XbEhO7rHcvQeCIY/LdzJRv+tQrRT
	 dPsOTZJpIWeHQ==
Content-Type: multipart/mixed; boundary="===============4620686910326288090=="
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <0aab52f0c49692ab735e03b06e95cd138a85fc4ad37e76751d99d4cbbd517a46@mail.kernel.org>
In-Reply-To: <20261201042201.3199928-2-song@kernel.org>
References: <20261201042201.3199928-2-song@kernel.org>
Subject: Re: [PATCH v3 01/22] x86/paravirt: Mark native pv_ops helpers notrace
From: bot+bpf-ci@kernel.org
To: song@kernel.org,linux-kernel@vger.kernel.org,linux-trace-kernel@vger.kernel.org,live-patching@vger.kernel.org,linux-arch@vger.kernel.org,linux-arm-kernel@lists.infradead.org,linuxppc-dev@lists.ozlabs.org,linux-riscv@lists.infradead.org,bpf@vger.kernel.org
Cc: rostedt@goodmis.org,mhiramat@kernel.org,mark.rutland@arm.com,peterz@infradead.org,tglx@kernel.org,frederic@kernel.org,paulmck@kernel.org,catalin.marinas@arm.com,will@kernel.org,maddy@linux.ibm.com,mpe@ellerman.id.au,npiggin@gmail.com,chleroy@kernel.org,pjw@kernel.org,palmer@dabbelt.com,aou@eecs.berkeley.edu,alex@ghiti.fr,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,ojeda@kernel.org,kernel-team@meta.com,song@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 21:48:46 +0000 (UTC)

--===============4620686910326288090==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> x86/paravirt: Mark native pv_ops helpers notrace

TL;DR: Design question: Peter Zijlstra's v3 objection to sprinkling notrace on
native pv_ops helpers as unmaintainable looks unresolved; is there an
alternative, or was it settled elsewhere?

> diff --git a/arch/x86/include/asm/desc.h b/arch/x86/include/asm/desc.h
> --- a/arch/x86/include/asm/desc.h
> +++ b/arch/x86/include/asm/desc.h

[ ... ]

> -static inline void native_write_idt_entry(gate_desc *idt, int entry, const gate_desc *gate)
> +static inline void notrace native_write_idt_entry(gate_desc *idt, int entry, const gate_desc *gate)
>  {
>  	memcpy(&idt[entry], gate, sizeof(*gate));
>  }

In the v3 discussion, Peter Zijlstra objected to this approach:

  I must say.. I hate this with a passion. This is unmaintainable garbage.

Steven Rostedt asked for elaboration and defended the annotations as being
analogous to noinstr, but no further reply from Peter or the author is in
the thread.

Is there an alternative to sprinkling explicit notrace on each of these
native helpers that addresses that maintainability concern, or has the
objection been settled elsewhere?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46748297297
--===============4620686910326288090==--
