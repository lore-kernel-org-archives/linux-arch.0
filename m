Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643341;
	b=yiAPzJMytQN7tlk1aap31GIUROnCgLD1EEmXYjPjFX53Yz0Pqp7O+1x5z9epVf02cH6e
	 upHfuYVDcES781hzPARpYKbenZEVvJc14XabNxftKaC7O7krgRPQvXz2AzQaCHyd6eRp9
	 fN7jxwPjLRukiTMKbu2mSocK6Mjk6MWVuIU4IIlPT2Kd4u2WLC4bopuksWBGaaU7iksli
	 q8FLJqquDA5VNeYpG96CAo0qmHRvp/PPt79xpeyZa3lcL8INSmcfsszYwspowWjBtdqYw
	 UZmzhXFgcw0oczTK2HizEgYHy6WalnILwHuxU1Ds6plAj/Y0xbyA5HMX2d8/styLs2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643341;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hkhKGvnsbg33eg3p8mAjE0Vg5ACvf6NxybKLDabeqg0=;
	b=PQgSEM/26kXSmgwn01wGIhemUL+BWYS1BZIXlmvm8nrZIGkp0NIVItPrnpo0LIJTbEOZ
	 uHcaX7jYZKDjRDbY3uLhJSz8Az8zO0PIriirfmlPMbsNYCBmKQxxUtHpkxp4xnFkon70h
	 IgZxu6OknYg7XJaGGO4TUE7qIr7XdoK3N42qMsUFeHttxcmzuDUJmJO2PNpCFvK21pHTP
	 94/jsxOh/w/AwFmw1jxWZypOPK9wzjoDeov0q6sRg2U8cWaMXoyH4Er50FEflM8vynI6n
	 dao1gjT+77Bt44YTdw83Sj1fIu4GxS8euQfq9Pb+Ki5GuES2WVYwJ6SFzM5dfQ5gxyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DDD6d2e/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F3C4606A31D;
	Mon,  7 Dec 2026 11:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDD6d2e/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6C7D1F00936;
	Mon,  7 Dec 2026 11:35:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643340;
	bh=hkhKGvnsbg33eg3p8mAjE0Vg5ACvf6NxybKLDabeqg0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DDD6d2e/wROFXse5co2Mu32ZxMmEejWyzPGdhBGOLYMeT+bHG+vqAJ9nIgddQNfxi
	 /upSjh058L0olXisi3jmcHnpSdIEINv9KvvZFdu/JlaQiPwm49gftNxoagvtVqH+qy
	 1obljcXFzw2bJjMd9jWMVEqMdfbzEIPuenK2ao2lzPzRZbnif01idfkY0atdjJ1a1w
	 wO0/qSIuxZX6CxfSm7ZSnA12bYS6XmNA/C5PC+aiqaKwcpuYVpBmsvii/15aF78CTZ
	 9s8qo+hZwZoNA5NubMPhJ6JW2E4Bcadng3pTf8TQYHi0xCb2yZWU+WXzOUIwUHhlEJ
	 eqXN7cWe4YIlg==
Date: Mon, 7 Dec 2026 12:35:35 +0100
From: Thorsten Blum <blum@kernel.org>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-alpha@vger.kernel.org, linux-m68k@lists.linux-m68k.org,
	Linux-Arch <linux-arch@vger.kernel.org>,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
Message-ID: <axaaB18hgF0mUc7t@kernel.org>
References: <20261205122309.104396-7-blum@kernel.org>
 <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>

On Sun, Dec 06, 2026 at 10:19:52PM +0100, Arnd Bergmann wrote:
> On Sat, Dec 5, 2026, at 13:23, Thorsten Blum wrote:
> > The legacy UART I/O port addresses are hard-coded in many places,
> > including architecture code and serial drivers.
> >
> > Define PORT_TTYS0 through PORT_TTYS3 in <asm-generic/serial.h> and start
> > by using them in Alpha and m68k code.
> >
> > No functional change.
> >
> > Thorsten Blum (5):
> >   asm-generic: serial: Define legacy UART I/O port addresses
> >   alpha/serial: Use shared legacy UART I/O port constants
> >   alpha: Use shared legacy UART I/O port constants
> >   m68k/serial: Use shared legacy UART I/O port constants
> >   m68k: q40: Use shared legacy UART I/O port constants
> 
> I have looked at this a while ago and I think we should remove the
> macro entirely.

Hi Arnd, Geert, Magnus,

I haven't caught up on all the details here yet, but removing
SERIAL_PORT_DFNS should be independent of this series, afaict.

Should I drop patches 2/5 and 4/5 and leave SERIAL_PORT_DFNS untouched
for now, or keep the series as is and have Arnd's patch remove the
macro? Any preferences?

Thanks,
Thorsten
