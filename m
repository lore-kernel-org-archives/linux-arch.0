Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725770;
	b=Ji1BEamlONoyHjErxG8U3c6aI+TNt22txgGtBpJOHfTY+w99AldSe03hCtl8itfb5HHl
	 1U1pkuCqdImxkmKI3Msc0iPPj4QMJz7QinbJNfZRdn/9TZLRK4h4Jv9V4kYJ3flff0MBw
	 J6ZHbxAxgbNEIvk+9lur2pCH629+ku6khrNTshrmMYZyCtyF0jrzZWO0heJOcB1cZhASU
	 rpgbyvh1/UUnt5qMxnJu41EgEhB0mENAQ98hiON/72g/2g0+DLqEdNrsSx8LdKmmyPgPd
	 nuW58B6DHBO1iNG8vuWMkKrBx7XSXY2DiUW2N+kwREO/CmrqF67qf8ScMNfovjMourw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725770;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9+mlsD4JwwttJkcHuHpDH+zPQIDEjTFMax2nJuzgHgw=;
	b=w1iHdbiBz8CL2Zxb0aY5+rKc4ERb5uzPwstc5QNeBqiU7Lso1NVBlW7Zhh2Y0haeRvTG
	 T082h9T9iQyqJQkuL3n7xcZ1Lu6zrs1V83jXKr5cHg0LvtcnK600a8UnvZBJlhaeXOJaf
	 aoeymZNk3z3VDVH7tHFjbHjaNIv83c0DFsuEeRpw4XCnrZ1VJk/0OW+lvM9SYii6oznfw
	 ij3wHpIX9ptNJZ3/s+yam2L685up1W05xNLIVz38uY9jvL5lGmjzYeLLzCLHJQnAKslT5
	 ZTOfgx5Up0pT8mLUVaJueSMFEJ+JFwPMZSYcySZXEaSUm2TTOkiOArb8hp7i7Sao/JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6sVr5Xl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6256C606A687;
	Tue,  8 Dec 2026 10:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6sVr5Xl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2A481F00A04;
	Tue,  8 Dec 2026 10:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725769;
	bh=9+mlsD4JwwttJkcHuHpDH+zPQIDEjTFMax2nJuzgHgw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a6sVr5XlyjVCZTmaK/krmR8POz3W/cQ0+dEecosfMz1Qnn60QCB6jiwRMR2063t/5
	 c5qAahRLXnoWjGwbVIrfTsTcaDgfBBfSI4PFpgAnf5iPBRxUPMbXos9Y4OentiCt8A
	 nEcydMqxp+x4aT8EBP2LirHyMZygEVC7uI75w1LXVjbPlkZNwWUlEqMI6QuwH8u7zy
	 p+sif4SuBleRIrO5r2Bw6bHdtZTHGLQ2QKmdLHdgCf329dq/T/zvEC/DWr5JmJrDW4
	 /3TO+pDn8z0rnwCbQUHc8sFFa2eLk6qW49pxlX0/H1v8f9FXwUxwB+fBF9q50Z4t7u
	 e8hMX7/CgN78w==
Date: Tue, 8 Dec 2026 11:29:24 +0100
From: Thorsten Blum <blum@kernel.org>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Magnus Lindholm <linmag7@gmail.com>,
	Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-alpha@vger.kernel.org, linux-m68k@lists.linux-m68k.org,
	Linux-Arch <linux-arch@vger.kernel.org>,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
Message-ID: <axfcBLWiTMcctQod@kernel.org>
References: <20261205122309.104396-7-blum@kernel.org>
 <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
 <axaaB18hgF0mUc7t@kernel.org>
 <CA+=Fv5RwWN0QtAxY0sZZqC2ostN1rdozHxjQrH9ngjKdGDoZVQ@mail.gmail.com>
 <e0db8b8d-5407-4c5d-8364-9860ed7f4612@app.fastmail.com>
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
In-Reply-To: <e0db8b8d-5407-4c5d-8364-9860ed7f4612@app.fastmail.com>

On Tue, Dec 08, 2026 at 10:31:15AM +0100, Arnd Bergmann wrote:

> Could we keep the constants out of asm-generic/serial.h though?

The constants can be used in many other places, I just left them out for
now to keep the series manageable:

  arch/arm/mach-footbridge/isa.c
  arch/mips/loongson2ef/common/uart_base.c
  arch/mips/mti-malta/malta-init.c
  arch/mips/mti-malta/malta-platform.c
  arch/mips/sni/a20r.c
  arch/mips/sni/pcimt.c
  arch/mips/sni/pcit.c
  arch/sh/include/asm/smc37c93x.h
  drivers/bus/hisi_lpc.c
  drivers/media/rc/serial_ir.c
  drivers/tty/serial/8250/8250_aspeed_vuart.c
  drivers/tty/serial/8250/8250_pnp.c
  drivers/tty/serial/8250/serial_cs.c
  drivers/bus/hisi_lpc.c
  drivers/media/rc/serial_ir.c

Best,
Thorsten
