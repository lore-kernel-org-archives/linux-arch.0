Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836015;
	b=gv1o3vM4OdstvkUrIWEhQOaHl14zWhJWafGTPgB4hdSPDT1Z6LeJZjE684dFtPFrnpmG
	 D8Qj48WoJUgNOxeP+wmc+LeWNO0u+3k9rZuov95wdr88R7fj0DK+muvbptDdKLovng1rZ
	 2TdVN7sW5bvy6eDnXggUY1Izwxh3BIjKFCHYVD0O6EJtxfJudecLZj/EICOIYKhiTSovI
	 CvahS9W0qHoevb6/uOfHOrSF4w5GQfAYznv6sUemYhbN6Zh2XI8R4VY5mOVqkgG/vauUs
	 Y3ztLBM3qsMpc8CoIlaLELOonBNl3Z8O8nTMYVOcXPenPHfbhb5WPvYiYfGwo8tZslw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836015;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=shxCa2CPNR//3z/GL2J8nngIyZmYuJPzojOLDBkDnxI=;
	b=D/1REbRsQUElT+IWNMCXaog+zeursZKoVu5BecnXMqkxaiBGKWbYDL+tLw+BvwNS7ArT
	 uOs7RVEtV68BmNdsRhI11IlANJ8Fmntc0sjDdy1dcev8z2uOFwnPV66eq9MvDWWursY5E
	 pB2DtA8r0sOSW7aD/VynSBjBC+EZfaa6j2HTscQMiR7OYPDENqMse6XRX9vkcLgjnYpfY
	 naeRhak4/cZwHEOXL5hUVNb6sjX2B/gL3g82LSBeWuVDRT4zaJ4lfGlS7xlP54W5/nIt4
	 TQHudGFQt0iyfxoYfKmt6qWT7w/b4doLYX5KBFerX+J8XpXQM58YFcfCoO1NTRgfGUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etqh72dr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0036C606A338
	for <linux-arch@vger.kernel.org>; Wed,  9 Dec 2026 17:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etqh72dr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B588D1F00A15
	for <linux-arch@vger.kernel.org>; Wed,  9 Dec 2026 17:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836014;
	bh=shxCa2CPNR//3z/GL2J8nngIyZmYuJPzojOLDBkDnxI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=etqh72drTLBfEx9LEzXfnJZnjdIUpOhBWydrpj+ck9Gi4hAR6ojO1kNIwoXdBtNxn
	 axzVrN3Pe888LN55TmuShZD2gX5jUL0fT9Db9LkUhLHnIEgtaVVROoBGQuvQhY2bgb
	 v/6yNmkJKIKqNe1OUPw/IhLDJdSmfGEtq/5NsG9f5zDFjL485Y9RL0uKi3S8QIj8ep
	 0Rd8PIYkMyZNAIoGkwXm0kHXxTRuyeNEyViRa3LNG+zuiLOR1E+FDt0tN9Zt7L24dW
	 gyChAjovOIsmqAC8yD9Gui47QvUFmn2IInez/CVsxkRP5cpVHE1l7u3fpkTH00nmkj
	 ObpNl1RVhuGlQ==
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94965745d92so129501585a.2
        for <linux-arch@vger.kernel.org>; Wed, 09 Dec 2026 09:06:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGj20rqYfZxxigGPtBcnSlQJOIdBORL8ZW5UaYzydpi0ePsJmrNPK50tYrY9t4f3vPiA8KIRpGel5pn@vger.kernel.org
X-Gm-Message-State: APuU4Z8+UBhOB+26e5h6ZVcBHz96Uo2sTskvg9mCUgH4sd5oXU4esJ2I
	60KWDmO1JESgjOjVL/6/ABcD/QcwuP+cy088ok+9mZzQIt/9NagvBH0RJJCHtP3MqdLEUmF16Kn
	W17nOx4Vy5PCZtpvtPZuGPJZ6P5+8vew=
X-Received: by 2002:a05:620a:284b:b0:944:12d5:fd45 with SMTP id
 af79cd13be357-94ac2f9586amr605144385a.70.1796836013929; Wed, 09 Dec 2026
 09:06:53 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <20261208212023.2149318-12-song@kernel.org>
 <20261209112810.023c2c0c@gandalf.local.home>
In-Reply-To: <20261209112810.023c2c0c@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Wed, 9 Dec 2026 09:06:42 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6mEv7G6Hwb8iPHT3to9hVmAqgFp_RoGsGDOqk15c4F2Q@mail.gmail.com>
X-Gm-Features: Aa3M54q4OFxjuNsQ_W1fANhtDq7hLp7xsd2kErPIO4MoGYuoeUNAQRHo_YEXuaU
Message-ID: <CAPhsuW6mEv7G6Hwb8iPHT3to9hVmAqgFp_RoGsGDOqk15c4F2Q@mail.gmail.com>
Subject: Re: [PATCH v4 11/31] tracepoint: Mark __do_trace_##name() notrace
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 8:28=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org>=
 wrote:
[...]
> >
> >  #define __DECLARE_TRACE_SYSCALL(name, proto, args, data_proto)        =
       \
> >       __DECLARE_TRACE_COMMON(name, PARAMS(proto), PARAMS(args), PARAMS(=
data_proto)) \
> > -     static inline void __do_trace_##name(proto)                     \
> > +     static inline void notrace __do_trace_##name(proto)             \
>
> I actually do not think this is needed.
>
> There's really nothing wrong if this gets function traced. If the user
> doesn't want it, they can simply add it to the set_ftrace_notrace filter.

We can drop this patch in the next revision, or when we apply this version.

Thanks,
Song
