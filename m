Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398923;
	b=eMloBTx0ZYslom9LVYH+/ZmbyzxvQdDboA+tCPqW4+kj+HeuhSzjgQ1HpnumYOmjQOKn
	 fARMwvvvuDS+xZhTjs0tC8nYCg3fuxwnI/hJkbg9AY6vrwXGSZSuUun9svvfdac3xwpZ3
	 YnqancnvqqMZlHU62B4HYyYxIQOSCMEi4L1LgYfP42gxsXJ2YJokiWa5y3elOn5jYMnLl
	 7IUI1DaKQFotqhDAN/63LGD9qT5X+H2ZiFyAFnhWaCBGXiTIvQC3knYN32qoHup5Hd9/4
	 c5YlgOveTqHJtyMVKHWvD2YpkgBo+8eCQ1vksqPjmfVufAxbRUimnuT4q25uxj7Bhkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398923;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ju4RNZqBtpACv8P+jAiHJx+xECSlns6LMVoqOff0Ikc=;
	b=3LK8g4VEoNXOsOOZdoMgwnsCWQ8dt/msDf9jFkVlidl2QAX72sYTxwAk2TIS5ek0rEAY
	 1UUgSOm5Su249D38n6AuS01gsPI75usGaIAZwUR3JdNeeC0SHMxP6cStJvTGQspjTc4L7
	 ZhkSlCtw5ECIF66e8nzNwLy6thXpEohcTdf5yptz1q4mY7dURplG4i381tEY1iiI7KVN9
	 6QugNZ7e+Mj6+sFIW+6ixBPm8CTUTCj0YeFOS5vkfrxiHg5Q7Az9TX64ZrK7BbwKntPHZ
	 ntLU6IA+mbQXMWeAhFuGMFge9Au+w9fB1IKyYAsHHVWdLrbc3T0kC0a5s9jN1TfVt8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jf2pWH9k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 034B4606A322;
	Fri,  4 Dec 2026 15:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jf2pWH9k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 427951F00897;
	Fri,  4 Dec 2026 15:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398922;
	bh=Ju4RNZqBtpACv8P+jAiHJx+xECSlns6LMVoqOff0Ikc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jf2pWH9kNaoW0rVGOFBwu/oJwDiAsjusp/p45IUUQtIW8JmyUKP+KEoSkOcOQw0vZ
	 QH3jzU4DEA1A8rnxRmSFikhrOxXfXCbTGiN1CkqYc8RHw9S1TFfyahPCuWAU+4tZPz
	 dRWeFhQpeoPO3yTYjg7Z+3rFtLHiJHYy/gLNceW9MYJaxH/1QufhJH/lBrsALBJyv1
	 P73mKGKbVGjOWuTiODbyn8K5F0EipbBlL91H07nqmuMZkGRAg6JpPeNC5h+3TGBhVx
	 t0fy4BrMgHdW9nNlZf+JIGVuiZihyorMUZjLbN23qAg6eGlDP7a/qjA3nyGzLRhAtM
	 5M7wrI+m0XmLg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Song Liu <song@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Date: Sat, 05 Dec 2026 00:41:54 +0900
Message-ID: <undine-1796398914565982910-3410a3bada702b0f@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local> <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local> <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com> <undine-1796351292985256604-4bff1b4983af2813@undined.local> <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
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

On Thu, 3 Dec 2026 20:44:17 -0800, Song Liu <song@kernel.org> wrote:
> Hi Masami,
> 
> On Thu, Dec 3, 2026 at 6:28 PM Masami Hiramatsu (Google)
> <mhiramat@kernel.org> wrote:
[...]
> > On the other hand, if notrace is removed from inline macro without static
> > verification, an un-inlined "inline" helper called from notrace or
> > ftrace pre-recursion paths has no such safeguard. That is why I believe
> > we need compile-time validation (similar to noinstr checks) before
> > changing inline globally.
> 
> However, it appears that we are using "inline" as "notrace", which
> seems wrong. IIUC, recursion avoidance is the requirement for the
> tracing subsystem, but "inline means notrace" applies to the whole
> kernel.
> 
> Shall we review all the "inline" uses in the tracing subsystem, and
> add "notrace" to functions that cannot be traced. Then, we can
> remove notrace from "inline". Would this work? AFAICT, we may
> or may not need a static analysis tool for this.

Yes, I think that approach should work. In any case, I believe it would
be better to introduce a post-build tool that performs static analysis.
Steve, what do you think?

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
