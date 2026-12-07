Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671275;
	b=I2HCTTsfMBhKq0IrjR/GHY9Ae7GK1fthw6OLmuLLndN5R9IGkF99JJw+PGaFy+fvj6bM
	 I/aGAOX+XMcFSlIdOqqEKJ9ZriYNT1CtpKmdPF2f9pfkvSSSI+g4xQ8SM2TqY+pBgpvhe
	 grn5HL28PNPI0iKD0U60ISeUkxZXSG93zehfuo08xDI7DfdHgnjZb8HcZIuuIp+1tZUe/
	 NWL8hjeDhVC07RRJKXRw6egiJwPndHqVeNlrk8hw8CEnI4pjz3n4nzc55GGJrBsXaHX9V
	 0K8dWKY7XUpiAH1bAkDlJYyMuzl8CqzjLYPNoVBuSvxpCdWSNhFLkaKVZ7WmEKl27fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
	b=tIrYdVT0CKAHBWxIEE9/mE9kGzljrAdtaIl5gwx2zlrntpHv8aPyf3PWkwYnyo68jz/M
	 ZoZz7OXqUEsMZ5ZEYY4o8j1yfQSH88+uo9SzVTOD4Uy+/eKDQcO2n7BWcQSIkvJHbVy4X
	 3gW647H90Ctuv4WjAaFgakZpdM7kP+2Ds8PWCYltQpwrAM2lwgDkgvtf0KjJrUvmVXJgj
	 QR9rhJi42MhBSufe99w1yfs/tNbDQSRi2tLFAxTC2BPyIQ2fCB7jDbGfrSqW53+onaRtT
	 K6Vj/iQJeLcyTaL3E8ZLPsSuC50PP2jX3K/s56eDsiKL0hZE8m6cUecjsBegREBkeBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7AO7KId;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E4D606A330
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 19:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E4D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7AO7KId
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55be673e029so37911cf.1
        for <linux-arch@vger.kernel.org>; Mon, 07 Dec 2026 11:21:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671274; cv=none;
        d=google.com; s=arc-20260327;
        b=P3VDQMuMcxFSaBQ1GIhnYLjbhOOpxXqrQzON3+W0Zf51Cz/dQNagvonoHOBtGPRUFd
         WgXkCWrWhMiY5fklZg2FgiU22aigO5797+oAMwSfOBmWOOa7JA8BkF3+PO0c3sT7iQ9a
         H1COBinrzFf/QUPuiprA/fhqFXUVe8brrDJWdE1YOavjcF9rPifcn6FpU0FCnA374rgv
         ePeGpo6X7HmOHsWYGUnrGc+FQvahmzwRiard7QUmkJcFi96qPgLQU24mcT5uI4rdtyrZ
         kF7mnWV2MhJWfS5LJ0HbHKeNkrL3AqUqzmBhphbCwpg6uiTVzH+TrsV4UjgL4KqCmod1
         rmTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        fh=vPv3W3946qiI95hmvZZuXPaXukN0WzMCPCwLzqrC1B4=;
        b=iNxt/yOVizYQrsDH4ygJJz33LDB1pGWGgljAARaUnsnBAyiYKefrmSbcfSRjWDojfm
         e0fRXfllaxidz31JHb/TPL8xaa9VzA8ZmA8Mot33bzi8YH6PucRh8O/URMLG1KioYZ8N
         PZgRDrIm9l0J2aNu3njbvUrTXGqeA8Z+V5vhyOPDfarot9uJ/Zr5haxP/nryJtq1zR2i
         zw+2tQP1PUuYTAJCffJOS5faJAFGIbZLaYrTb5mxSoNY5ZKfwMXYxArQE4MVD850UGdm
         srA/fpp5V+y12BxZusM/tOtfcpefrbdNETs9Sec+1mqGb28jQ8xecT9eGS02oQTKQPZU
         3u9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671274; x=1797276074; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=g7AO7KIdgg9r7wnhEDcZZ1UBct4LNP7hKH8l5ek0XM9/TbE5htbcrRLy/I5P+2yAlL
         pXQi6+zfux2m7y9WZz1SVejMUVZqvaF+anP4taqrjXI3d0oWjCh8p7zolH3/1Ji1axyx
         LrKE419tAKs+T8aQccg435cUwQoSTXwwJ4+Y+7nD2a8ScBMJyUTi9wM7x4TH7gwfJDEm
         0wQVPRpi4oZPfVLrZQo1N3G8wnjyixzsQjNuRr3uEc87AsihBu8LTfi1rDO2NDJ3vQX8
         HGk7cYb7CiMYIpDPjrwl+r+Y+tmjLjZ/I3/d/ThnfT0F1hLTN3thtJO2nCWbRgjcO2li
         Hfgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671274; x=1797276074;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=sJf+eQk0H14duoH91rqB8XAaH/7M1K7OoOMNZpj7xazKtWItPdopIJOAX7qGHprSbK
         lIWxzgcdh5rugO9RhLGBGs/BWrsXjZIqIWqFpB2Rv6sMLXltqVlkn6T9uCC4D/CaWILL
         PpcrQcqPs3kprHP/SPNKLyXityFXsWgn5tIC06Hd1n4xclBfe35Wdwy46Y6p2NBgNohE
         R89/hbO8vf3Rm0YTv21rJAVZSbzbX0GsWRE/BFwGy8pQlt4G5wV/oUC8DswvWqVTgUyX
         vWJyzOKdF4c0GhLK4eUSHOPtMT6+1Yb75wyhf4SYlAsgBdXX27K9Ikuc9MdIbF/0fOpl
         nq4w==
X-Forwarded-Encrypted: i=1; AL+hErHHrQeWEK7eBgBKFSCD1KNUGO3u7+mccHYzq+Be+6yuEE5E6O3HOnSfWmq1Cw9Gd8dZnuyDNlHOkWwZ@vger.kernel.org
X-Gm-Message-State: APuU4Z8tqJqn6UyA9odJLtntCGJ0EY0o7psUVlbO9BZyHS3kIZSLnma/
	0ZFCVvWrHQmJUFvGBudbqyg/rVjIbtVN9yK4xRrtE0tfQfnnmmPJeIRStdSq+oi++/wI3DPJSlX
	tS6oh05Ye2u4nO/z/D6E9f2u03JWHwkExSWG4XZ3+
X-Gm-Gg: AZFdTZeSZ7RDAWrwjRxD6qbgzWCY6bKV+YyQlhjcMpkvGfZHQi9Im+HBdNxG5++v62Y
	Kj05lxmMXq3ivzAxJvnDjoU4szKTRu2OOLaXPXSEZ9WaKpx9wLlO4RLucMzq/gHEE0OCsoYoTjY
	aUkpdvQrHqXsyMSAYZ4TIeDsmn0C/Q7/d+R3zSQlqV7B8xCjT50IX4jC5vyxf9am5Rf59mMVBjO
	u69auOTnl8IzldetfVyPLCl3Tabo5Sz7Rx9tMThB6dFgvk2SKtnpt+0anz4RSeKVcG8UL1+xo45
	jC+kyKup0/gSfgPRR8NRQApiu5x0omGnul7wf+ae4Dn9Mxsk65jx+yp/ToO9yvVwj5jM2hj3SMe
	hb7x0c7dStLQVqWHCfj5lAE6D5udiP3DiiYoC1A/lU1pmiR66b+0MbjB9OFVzs/zmS8o=
X-Received: by 2002:a05:622a:191b:b0:55b:d494:187f with SMTP id
 d75a77b69052e-55e6847295amr908901cf.5.1796671273721; Mon, 07 Dec 2026
 11:21:13 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:21:02 -0800
X-Gm-Features: Aa3M54qdfq3-mpCDCMAzaTXzMznYtZWpAMsizzE1eIwL9kUTqFNrbbwponGaphQ
Message-ID: <CAP-5=fVW6A-UGYWTUH_DMfHrxs4M_iXXkJnwLuKVDyw6iT9pAA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 00/30] unwind: Minimal DWARF CFI unwinding for user
 and kernel space
To: Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, jremus@linux.ibm.com, 
	wnliu@google.com, dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 2, 2026 at 5:38 AM Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Nov 24, 2026 at 10:14:53PM -0800, Ian Rogers wrote:
> >  - x86-64 (arch/x86/kernel/unwind_dwarf.c & stacktrace.c): Unwinds
> >    vmlinux and RCU module .eh_frame tables, recovers CFA-keyed
> >    ftrace_graph and rethook return addresses, sets state->error on any
> >    missing or invalid FDE, and rejects stacks containing in-kernel
> >    pt_regs boundaries in arch_stack_walk_reliable() (matching
> >    CONFIG_FRAME_POINTER because inline asm such as pushf; pop adjusts
> >    %rsp without .cfi_adjust_cfa_offset across preemption).
>
> I'm thinking we very much to not want .eh_frame unwinding for kernel
> space on x86_64. There is no interest in adding .cfi annotations to the
> asm files and even less interest in chasing toolchain bugs in this area.
>
> ORC works and is fully under our own control.

Hi Peter,

Thanks for the feedback. Minified .eh_frame does produce smaller unwind
tables than ORC in my measurements, so I think optional kernel-space
CFI is still worth revisiting once the toolchain issues are addressed,
but I understand the reluctance to touch x86 assembly files or chase
toolchain bugs right now.

To avoid blocking the user-space work on x86 kernel unwinding, I am
restructuring RFC v3 into smaller, focused series:

1. RFC v3 (8 patches): User-space deferred unwinding (unwind_user /
   PERF_RECORD_CALLCHAIN_DEFERRED) only -- the core Minimal DWARF CFI
   interpreter, KUnit tests, generic unwind_user CFI support, x86/arm64/
   riscv unwind_user hooks, and the perf_events kselftest. All kernel
   unwinders, x86 .cfi_* assembly annotations, kbuild changes, and the
   build-time minifier are deferred out of this series.

2. Companion RFC (9 patches): The optional standalone libLLVM static
   verifier under tools/unwind/, renamed from verify_cfi to
   verify_unwind and extended with standalone x86-64 ORC verification so
   it can verify stock CONFIG_UNWINDER_ORC=y vmlinux binaries directly
   without .eh_frame, as well as user-space ELF .eh_frame tables. Your
   point about toolchain bugs is well taken -- verify_unwind has already
   caught real CFI bugs in LLD 21 (--eh-frame-hdr unsigned sorting),
   Clang 21 (AArch64 post-RA prologue CFI scheduling), and GCC 15.2
   (AArch64 epilogue CFI scheduling), so having an optional static
   verifier helps surface and fix toolchain/assembly issues for both
   user-space CFI and ORC before revisiting optional kernel-space CFI
   support down the road.

Sending out RFC v3 for unwind_user shortly.

Thanks,
Ian
