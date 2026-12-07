Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674098;
	b=30J2mGKnoRUjt8rY8mslrJqGsV692y3rWSMWmVf8lymEhRK92oYfZfMBWA+dNCZw8JAX
	 aMYqm5pCUBZ3QARKl1+My6M3FHG4n8ACdsqlWV0I33+1NdWTOjZ0r1ms78n7/9k9XbBvP
	 BKeJf1Er5n7vEA/p8faDTv/frEYeWlGT+zqdn39O2qSqGA5LWhvLOgzRj5tUk/kuEXv9D
	 T9qMIVXhK6Ae/vXd3aFCNB1YvI1RWVXysEGqjw5yIl+sHtl13LVlyE+7kwkW3PGJTIJJJ
	 vRctKQgon0QZE9Zn9Z4SrJqvFbATMsEl4BdMTfHKtN/mFAznkD8+j8HgBO+IWCOyP/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674098;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=b5wjGXb7rVOaZ2SnRLp7tHg+ub3rJXamL3wuJWMjFqU=;
	b=W2xcDiuqCsJmLdsZosVFiIOR/DK4Nnb44Gpq8A+oXP/7w8ZcYsw9do/RZczK65B2Vrqn
	 3DwyjepbywsILnJV3kmCniapUKeGrebfZFkqtZaPsXpu41AKPuNrJszAQ8wWLh3o/E0Xl
	 8f40Kh2GhDfovmfhX3emuif1ldkp3iJzrtB2Y0wcZWn6kpAfIgmrKR8OMWdJ73K/YngTF
	 BllzdY98XFLRuXULQIu05g80ui+zaGya1zpzqfH1bEPk1qZyhArqg+Jie8KGPkLIEM+6u
	 IeFmU+Kxawi+atRqWhtqL17W89jagSv/xAldDmQ9MB92tlN+EA5u6usDdpdDm5LSAdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=vdpNmdQN;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B81E606A31D;
	Mon,  7 Dec 2026 20:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B81E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=vdpNmdQN
Received: from omf14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AB9B9807EF;
	Mon,  7 Dec 2026 20:08:06 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf14.hostedemail.com (Postfix) with ESMTPA id D8B133C;
	Mon,  7 Dec 2026 20:08:00 +0000 (UTC)
Date: Mon, 7 Dec 2026 15:07:59 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Song Liu <song@kernel.org>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, bpf@vger.kernel.org, mark.rutland@arm.com,
 peterz@infradead.org, tglx@kernel.org, frederic@kernel.org,
 paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org,
 maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
 chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261207150759.0c42485d@gandalf.local.home>
In-Reply-To: <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com>
References: <20261201042201.3199928-1-song@kernel.org>
	<undine-1796219381766788557-2cd50063816d16a4@undined.local>
	<20261202121150.15e37fc8@gandalf.local.home>
	<undine-1796261589185057774-8ff3144da289638c@undined.local>
	<CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
	<undine-1796351292985256604-4bff1b4983af2813@undined.local>
	<CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
	<undine-1796398914565982910-3410a3bada702b0f@undined.local>
	<CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: D8B133C
X-Stat-Signature: z1jfm31ss8qt73a9kfdjc6h7efafnqb9
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/V/rhHtHpsvJFGJ0S7EOeHirjIrhRidYU=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=b5wjGXb7rVOaZ2SnRLp7tHg+ub3rJXamL3wuJWMjFqU=; b=vdpNmdQN8g3W3IcBjTeYykAC+wvaBBA01WRGJhcpdtvtggBscdtKK6TcoBlC3h7jmqwVkykaHVuQjS4Vhglqk3+BKMvKNenZt1Fdja7+fAaMOXnmLb7d1tvd7Qzy7y0IYpPr6MLf0VaZx8VLuVAEi0sx8V2lNO6PLRtkdAj4vR4=
X-HE-Tag: 1796674080-912907
X-HE-Meta: U2FsdGVkX1/x6e9QuuDCJp/c67UJbvscE01RlN8Qvs0tDzgIOjU8uPmqhSlNUMZ8oSrlrvTqUIBXNfhQQBBD5V9tOkO0ArSoGBXCqv9qaOWCOku3QwsprIysgCdzbQEhWBF/fOOkKofc7nXCWbRNife5a7MyauUkDgozkPMNJFDw3NPNi8A1Ci8lUK227M7WmrqfQUprJxq2s0Q3+iHl2d2+HggkIziY8U2UJuOMrTrZyEHZJrvfdeOaPd65hGpBXP6p2wgiLEZcjDfZN1n9mQwenSN50c+WFuKuPAOxCbKr5iNMugb75nsbSZ/rTVCWA25xBXBLVlHnn19DpEpjCMQAsKGyNIzQX5Jm7i9vyMvqoewSi8Po4Fsx/s+tupEK

On Mon, 7 Dec 2026 10:47:16 -0800
Song Liu <song@kernel.org> wrote:

> On Fri, Dec 4, 2026 at 7:42=E2=80=AFAM Masami Hiramatsu (Google)
> <mhiramat@kernel.org> wrote:
> >
> > On Thu, 3 Dec 2026 20:44:17 -0800, Song Liu <song@kernel.org> wrote: =20
> > > Hi Masami,
> > >
> > > On Thu, Dec 3, 2026 at 6:28=E2=80=AFPM Masami Hiramatsu (Google)
> > > <mhiramat@kernel.org> wrote: =20
> > [...] =20
> > > > On the other hand, if notrace is removed from inline macro without =
static
> > > > verification, an un-inlined "inline" helper called from notrace or
> > > > ftrace pre-recursion paths has no such safeguard. That is why I bel=
ieve
> > > > we need compile-time validation (similar to noinstr checks) before
> > > > changing inline globally. =20
> > >
> > > However, it appears that we are using "inline" as "notrace", which
> > > seems wrong. IIUC, recursion avoidance is the requirement for the
> > > tracing subsystem, but "inline means notrace" applies to the whole
> > > kernel.
> > >
> > > Shall we review all the "inline" uses in the tracing subsystem, and
> > > add "notrace" to functions that cannot be traced. Then, we can
> > > remove notrace from "inline". Would this work? AFAICT, we may
> > > or may not need a static analysis tool for this. =20
> >

Note, all of kernel/trace has notrace by default, unless you enable the new
config CONFIG_FUNCTION_SELF_TRACING, which does selective enabling of files
in the directory and makes sure all functions that should not be traced are
marked with notrace.

There are likely a few places in ftrace.h that needs no trace that
currently has inline (like function_graph_enter()).

> > Yes, I think that approach should work. In any case, I believe it would
> > be better to introduce a post-build tool that performs static analysis.
> > Steve, what do you think? =20
>=20
> Thanks Masami!
>=20
> To ensure we are on the same page, the next step would be:
>=20
> 1. Thoroughly review all instances of "inline" in the tracing subsystem.
>    Add necessary "notrace" to functions that should not be traced.

You shouldn't need to look at the kernel/trace directory, as that's
something that shouldn't be bothered with it.

> 2. Move notrace from "inline" to "__always_inline". This is just like the
>    set does now.

Well, notrace shouldn't need to be part of __always_inline as an inlined
function is never traced ;-)

>=20
> Did I missing anything?
>=20
> Steven,
>=20
> Does this plan look good to you?

Yeah sure.

-- Steve

