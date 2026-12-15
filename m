Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295486;
	b=0URzluWpxJ7sKR+X9lWtR+/uToX3pFxeJQMAbDLwp8nER6vqSGOWuR3ZqYbmVM61jSQy
	 popANJJjZ2WK59j1u7IfyQtMARds6Ne89eLnjozTnVnY5BDJzUZtKuMbH2kF7MVcCCYcg
	 NI5K5AwmgsWDw6DZHnxRnroeWfGjAi8LjJJvC3lYxCIrAIl2GV8G5TVQFmZdnReSkOPx8
	 hnGIP8XfyOfZYvJvDzmGv4xQCB6ODHy/BvNrCbhZWaF1MfOu+UZ5idMjpSZQ2a8zFjxnq
	 xw5VGCKV0U//oQ1oSddkSMyc+Tt1huUjuuTXTPGIbGyibjgWvboXPAb02ykJaeCz22Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295486;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HJyN9yuYDzMnp4BdlmfgfXa8zTroOcFhxIBkLb0ePFs=;
	b=xaQkdG0PfTn9+s0elWibfZbRf7Lmw5ZroMIIIazEdalmVMdwM7uxcQfkoVYtgFf0wYx6
	 2hY0PRrhdeC6Z75a/tdSxFJKjlY5soYGW0jIC9tT1DEjfgaI0Kx+iYllPROv5Bx8aAVui
	 aYtBnidk3ITr8TWnO2ByxJAsutwTALhiwZlQifQAm8g4gwGYCYC9KKJBHfCCQW3M5o1sm
	 N7fqIfOqBa+QQrtnQZuTl9WdEZN8QSpuYHGWG/A5T8qOLUdxFrf1e/nmNSR8+SdfXD6g4
	 BAM1BcH092w5oT2xjRxM40bbx9qDRDq6wrvmJ2orkPpRyY5AX3BBZpbDYXTpwPpRY4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlWL3sLY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBB0606A336
	for <linux-arch@vger.kernel.org>; Tue, 15 Dec 2026 00:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlWL3sLY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D9DC1F01570
	for <linux-arch@vger.kernel.org>; Tue, 15 Dec 2026 00:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295486;
	bh=HJyN9yuYDzMnp4BdlmfgfXa8zTroOcFhxIBkLb0ePFs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BlWL3sLYcysWApIaiagOLwttJHA4yyjTQ/3zf3xLxpsjHjqPiq0Ozk0pAHVtvD48d
	 nwA86ZEDSYv15yHgCGTqx19amtEzouxuKOQ3qVekBBnjKc9x964IZqXWnigTpqWHsr
	 PS4JHmvVzcser/8IbpWcvQEDbsZGDYVtWUAVE6MbYyBmZGqEmPrnA+lGr7m6Bk6zu2
	 nx8aK9d/ypz4f5No5V0UpXRikzaiD9eK1dlmgXwy7ES6ZlOgowsZ2PqjpIti5tyEzZ
	 Lx/BMdcvEZn3KEIZaPQzuwkgz8hPTUwjtiohuY7c1o/ciX5HifU3GjA0PCrRUIcqms
	 6hly0ElfDjO2g==
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94b067cc4bdso27215585a.0
        for <linux-arch@vger.kernel.org>; Mon, 14 Dec 2026 16:44:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErElBPOGP3CGS/MoIUhRut672759xKP4vOyf1HnI6y2IxeaVtI7nQ/V003NGSI8DgYalHQHBzoJX22UW@vger.kernel.org
X-Gm-Message-State: APuU4Z+5+aVKA5vT1Cd2LjQlmYbkkW0rTk6ZzT6lT85yoif/N2IYF6jv
	EnrN8MXYcnn1AAewOTi4db9jBKle41Bk6GRgXsSrbQKTxHAGndWAyTzcX9ttE25DJZiIIQ4F3q3
	GbLKqyG5Y+2Ts91HtazNVuxmK9jVV+eA=
X-Received: by 2002:a05:620a:44d4:b0:94c:a6a7:6721 with SMTP id
 af79cd13be357-94caea1d272mr110980985a.48.1797295485748; Mon, 14 Dec 2026
 16:44:45 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <20261208212023.2149318-17-song@kernel.org>
 <af934a96-156f-4d6e-9a4e-44e79d4af21c@paulmck-laptop> <CAPhsuW62u8YpFYpmd0oKoua911i2853YS0G=ocdFkp=BXDrYig@mail.gmail.com>
In-Reply-To: <CAPhsuW62u8YpFYpmd0oKoua911i2853YS0G=ocdFkp=BXDrYig@mail.gmail.com>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 16:44:34 -0800
X-Gmail-Original-Message-ID: <CAPhsuW5QUCO=+yxdEgKW56Bz81TyxP9hrL7kGidnY5RXgLQ5=g@mail.gmail.com>
X-Gm-Features: Aa3M54qXY7vou4XdQkyiUIkfZ6Ks-6D5A-Rx_SiliKmjwFfHvytwiWMEs3aieKE
Message-ID: <CAPhsuW5QUCO=+yxdEgKW56Bz81TyxP9hrL7kGidnY5RXgLQ5=g@mail.gmail.com>
Subject: Re: [PATCH v4 16/31] rcu: Make the Tiny RCU rcu_is_watching() __always_inline
To: paulmck@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, 
	peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com, 
	kernel-team@meta.com, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 4:43=E2=80=AFPM Song Liu <song@kernel.org> wrote:
>
> Hi Paul,
>
> On Tue, Dec 8, 2026 at 3:57=E2=80=AFPM Paul E. McKenney <paulmck@kernel.o=
rg> wrote:
> >
> > On Tue, Dec 08, 2026 at 01:20:08PM -0800, Song Liu wrote:
> > > ftrace_test_recursion_trylock() calls rcu_is_watching() before it has
> > > taken the recursion lock. The Tree RCU version is a notrace function,
> > > but the Tiny RCU version is a plain inline function. An out-of-line c=
opy
> > > of it is untraced only because inline implies notrace.
> > >
> > > Make it __always_inline, which implies notrace. No functional change.
> > >
> > > Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
> > > Cc: Frederic Weisbecker <frederic@kernel.org>
> > > Cc: rcu@vger.kernel.org
> > > Assisted-by: Claude:claude-opus-5
> > > Signed-off-by: Song Liu <song@kernel.org>
> >
> > Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
> >
> > For both of these, I am guessing that you want to keep them with the
> > other patches in the series.  However, if you would instead prefer that
> > they go via RCU, just let us know.
>
> As discussed in [1], we prefer to land these changes via subsystem trees.
> Could you please apply these two patches to RCU tree?

Forgot to add [1].

Thanks,
Song

[1] https://lore.kernel.org/live-patching/20261214152708.56270e66@gandalf.l=
ocal.home/
