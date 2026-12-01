Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796161567;
	b=BG8SMoYQHYImS1c1kwhfSvp7vL8BR2GKlvtbnTElTngoBd9L9MnbkPMcd6zQyjepqSVS
	 MY6x0xWskl40GzixvcMFSfd3iXOrF4mSfinuoQw72yhVqMRIN9zFwndRMCnN7luX3VwoF
	 Xp80TS0cJhvg8JXXS0CwG0jwzV73MJxmdb9hhaDwStmxOe/MnSf7csCPT/culbsdvyic6
	 XJ38Sm/W0qYuDDi2nmINERNcbutljUKSTT1vgV+7QAck95FSn1rRJW6LVuRULnpf5UPXk
	 ONXyHalsLSmOtP5doayncQ17fVCX2SROyJSKnndk4dzVTChKLXv0+8V/+JAJXeEJ2dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161567;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wUXSBYaUe6vHrh++UBlUPfAhplbrKQAGaYCULaMZXRA=;
	b=HxDbZIpS8TkW5IdnWeuOv8RwVA2mukJJ27XccZLA1vqAlYp6Zn395irPBntcNeGc0wFG
	 DFr9vGHJQ9t4AfZ8uc2g04QNzK9iWCIjm+lwtdO0eNgBW7kEr+UaAtirnxxLsumvLsdss
	 cHTp2GI7Y4Spqq1obRnB2tRoK5S7/veZz3S2n8PTVS/D6PBZe/ruyH2WvzuqnK+yA+/pf
	 DFibFZrSilfGsqMmda7DGKuzyxocmHR1xM3q6ZVjX4syLbupAsCwtxpchNP0BbJ0faypk
	 f4w3VhxGcjeaw5J6APHAOMCuCowsBW/XiyqFNsOHzcxrGBQMTS4apqC4AuFfZc8d4/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3fTBgFE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C4A606A322
	for <linux-arch@vger.kernel.org>; Tue,  1 Dec 2026 21:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3fTBgFE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60C861F0089C
	for <linux-arch@vger.kernel.org>; Tue,  1 Dec 2026 21:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796161567;
	bh=wUXSBYaUe6vHrh++UBlUPfAhplbrKQAGaYCULaMZXRA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=K3fTBgFEeoiUqz4c5A5Iyko6PMvXI88r0IjL063lm7fued40mbXWdvLqWGi24XEwG
	 4/BcNKCei3ms8Wjc/Ny+zpVsM7lYP9QzZnC6FDN1Oxtqhjpqf5UP2Apy9TaM6UWDND
	 tw7yn40vV9Fgm2blws7hSyKPVl6k/u4+lzVQktCC7OHJN4qEQr0BILHivG8uov/MaF
	 nxIi65ybJpkceVwdMnwN5R4FhfAHzpgp6WEf3u2BpJ9y4CtMSKmCWmm6bZzDoFiAXZ
	 /4x8BD8E0L7XuHN0GttAKtyd53zGGm/nXSUT8EQuN0O2gs4SYbJduAI3ohSOqF0jrE
	 4rorD9VQpg78A==
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94a08e4f95eso552887385a.1
        for <linux-arch@vger.kernel.org>; Tue, 01 Dec 2026 13:46:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHLi51BqvKkUkU0IAW3wFjCxe2QR6IC61MGjRjLOYxWtag0k66MajCUJJgoWaNw3u46oqQbVH2M4CXG@vger.kernel.org
X-Gm-Message-State: APuU4Z8/WOY8GhIt5tP2hoICNK3I7MWeiBNErNZSd3zFAiBWywJDBp5L
	ur3OuU97XOtypWcU0n7T54XTHTVzTMws4V2jAP77Cp3qe6aRXPpGZrxtAvlM9PFr6eQjT0zf4WI
	2mBwbutjPNqnMkGra+UJGB9jK7d0hEK0=
X-Received: by 2002:a05:620a:448e:b0:949:673f:72b8 with SMTP id
 af79cd13be357-949bab7c484mr6588776885a.82.1796161566275; Tue, 01 Dec 2026
 13:46:06 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <20261201042201.3199928-2-song@kernel.org>
 <20261201074353.GB2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261201074353.GB2883950@noisy.programming.kicks-ass.net>
From: Song Liu <song@kernel.org>
Date: Tue, 1 Dec 2026 13:45:54 -0800
X-Gmail-Original-Message-ID: <CAPhsuW5MhbQqfGxrvp9LyT2W6_7C=w5qxDF1y8PiktASztYdzQ@mail.gmail.com>
X-Gm-Features: Aa3M54r49r9vyLEjdDfWC1tX6EcCpBukCGA9PCKoevK80h8X1fUKb0drYHdd5N4
Message-ID: <CAPhsuW5MhbQqfGxrvp9LyT2W6_7C=w5qxDF1y8PiktASztYdzQ@mail.gmail.com>
Subject: Re: [PATCH v3 01/22] x86/paravirt: Mark native pv_ops helpers notrace
To: Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, tglx@kernel.org, 
	frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	ojeda@kernel.org, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:46=E2=80=AFAM Peter Zijlstra <peterz@infradead.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 08:21:40PM -0800, Song Liu wrote:
> > The native implementations of several pv_ops are static inline function=
s
> > in headers. pv_ops stores their address, so with CONFIG_PARAVIRT_XXL th=
e
> > compiler emits an out-of-line copy of each one, and pv_ops calls go to
> > that copy. Today these copies are not traced only because the inline
> > macro implies notrace.
> >
> > Some callers of these helpers must not be traced:
> > restore_processor_state() is notrace and runs during resume,
> > __switch_to() is __notrace_funcgraph, and arch/x86/kernel/cpu/common.c
> > and arch/x86/kernel/tsc.c, which call several of them, are built
> > without -pg.
> >
> > Mark these helpers notrace explicitly, like native_write_msr() and
> > native_write_msr_safe() already are, so they stay untraced if inline no
> > longer implies notrace. No functional change.
>
> I must say.. I hate this with a passion. This is unmaintainable garbage.

For these header files, shall we just s/inline/__always_inline/g?

Thanks,
Song
