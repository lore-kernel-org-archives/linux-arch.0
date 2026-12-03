Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261596;
	b=DxKs6kh0Y/tMxHVdRBal82R9A5KKmXH6hxRTpkxj4kIf2QJpUxIMPzFpzloeNuhJD66T
	 RbFp479Or15Q7it/UVYMW6KUoUqDhLUNrRPYiEwVJNG04cKMQ+wPdSZu0yAa2KKn9KJei
	 JKo42ew3TeJmH7+fBhvdlN0pNFxKfm7/NmkXGGgN8FeWN0WgwjOEghd+pGEu1gkF+XtcQ
	 WT4ZO8KSeLDEr3tCKz7MwumExFao84HVI6tVYx+ijJ0mIn0Vk54Am+f2NF0fd5l8ucka+
	 RstFnYFmToMtJAz5/rgT6oqrP2DoV/Y+nkjHec1evTjqpbt91mzuNEEnT6TuihI+Z9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3BNco6Qnyt4W/anFSVkM6M4KuD70BsN+mivmzavT2Ww=;
	b=ptwGUC75neCn/XSg+eai3/wQ+RLuoaC3V61uQO4ccs1ZnAAYLvGyIaIb2N3iZfzGIbUM
	 ULqeWorjd2mVIzOEo0Wj0/Wena/5mMAVHlJy33XrpBcas2c0ZEhSDd4K/rrvAxnZVDQji
	 mG2CrnBpHRxOTTzX1jfaTas556h6ZNhvTCJ5RI9wME8aUYsapaevpfSkRYHlIKZxDojaC
	 6P2dSUyO0yzxwGGYmR1e01Wj70M8ZaQRR322Od3QuQ38z2BF6GVh52moU/XkJB7pSc7JA
	 V+ZFW3Yo1VKKgtdzhndjS+R/THdIYtLDpnHxoaZ14xXTATDdtL/U9SAlp+sL7X67IMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsDpx0DQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3598606A322;
	Thu,  3 Dec 2026 01:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsDpx0DQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 182381F000C1;
	Thu,  3 Dec 2026 01:33:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796261596;
	bh=3BNco6Qnyt4W/anFSVkM6M4KuD70BsN+mivmzavT2Ww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SsDpx0DQN8Hh15jUWp6HJXwYZxwGO/J0jJN49rDnawYxNM6zb+SsRoITOWFT6mhWh
	 OXQICs2WMfjqjRSVCPkWXL3/UjY+s1hwxcTcw7FlVAZPsDDMN8YeoKJdrCIjdnKRnW
	 EUoe/G5ngYJaXwFr1izPBpsxZuhpUI7vc0xrKmti67DwXaIuxgYQMZJImgUuyLsMIO
	 6k5UWxofSdFpWWmP9fLj0KNqGENgLp8NRs6hDQxPrFWQz/jKJiWFB3oDd1fBP8L1ZZ
	 Qv7zvAv4EroCOeAn2O5MNhTDR45FwzOZHmSN7LdeJie26Fv4WIauTvt+eIti9C7zZr
	 RCk+f7aS1jcCA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: song@kernel.org, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Date: Thu, 03 Dec 2026 10:33:09 +0900
Message-ID: <undine-1796261589185057774-8ff3144da289638c@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261202121150.15e37fc8@gandalf.local.home>
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local> <20261202121150.15e37fc8@gandalf.local.home>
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

On Wed, 2 Dec 2026 12:11:50 -0500, Steven Rostedt <rostedt@goodmis.org> wrote:
> On Wed, 02 Dec 2026 22:49:41 +0900
> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> 
> > More importantly, there is a structural maintainability problem.
> > It is impossible to know in advance whether a `static inline` helper
> > function will actually be inlined or generated as standalone code.
> > Unlike `noinstr` on x86, there is no compile-time check tool
> > (such as objtool) detecting - across different architectures -
> > calls from a function marked `notrace` to a function that is
> > traceable.
> > 
> > So, I am opposed to making global semantic changes before such tools
> > are in place.
> 
> Could simply add a config to make all inline nops. If you really need
> something inlined, you use __always_inline.

As David mentioned, depends on the optimization level, normal
"static" functions can be inlined silently. Maybe what Song need is
a config option to set "-fno-inline". :( 

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
