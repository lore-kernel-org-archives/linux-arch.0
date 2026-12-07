Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633568;
	b=CM39Nlk2bUir/CTldqKrI1Y0x02VgH1PGcHhdhsseRGF/E+VDxudPH9XStBI9uq1Ayfu
	 rO3xVkJLYAHhqWsvfFliRIwYMAnZmIGUFKYxcaWXEAiuIb0wbj+MbCTkhDAa4QH6Exd9x
	 kjbOAmOJVB4LF3Az1dVSA0RHEUwg9CTBDPBvU4EwuF8Qo3Qc5oP+fMKmMACZRny4H9fg3
	 e7mfx5PGLJfr4Lw/kRhBjiL8TFbbSywW2EoZ9I1UnRL0XHDDcV5FntYAIa/ZBgcJSuuF/
	 CQleNL2jF3Z8ZHEPSWFV2Q/ftTYxV/NWyXUMBO43V0GrVTl78Ucp9RB1lLcV8D061eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633568;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=78yNDh895I/fgB9sjbddiIrTwrA5iMTqJ8ea5zr0gZM=;
	b=bkUis8yg74uRooBP5Hy3P4lM4ETknjKqXGWi4nP0rcz4L9u/rpLMOu97Pn3/v9FHV0YI
	 XKHvrVOVYlDHPuwl6C0ljfUHDBhu8sSvVp1PRk7GC417LbAO029jU6zm+4YrSNcwFbrn8
	 njwvOZ94ly3o7mhLgAAlpDu/MFXuWtzVO520htuvMGWerEvPlrNQK1Zxu8Eqw9r+Wcz1K
	 4M5KLaVrjqZM3C12QN74ZzevaTD1hVhmbUKPPdNYIr2Hf+mgLlf1e3MdKxpiNjeuBuqun
	 WF7XIr628MxxsknIRp+Jo4p8ums6sFAdPZvJdpW+bPMHPHMndKnYq8aPZAAzrONAlGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Je1IEVEE;
	arc=none smtp.remote-ip=202.12.124.137
Received: from flow-b2-smtp.messagingengine.com (flow-b2-smtp.messagingengine.com [202.12.124.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CE6606A31D;
	Mon,  7 Dec 2026 08:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8CE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Je1IEVEE
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id D65811300165;
	Mon,  7 Dec 2026 03:52:45 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 03:52:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796633565; x=
	1796637165; bh=78yNDh895I/fgB9sjbddiIrTwrA5iMTqJ8ea5zr0gZM=; b=J
	e1IEVEE3k/6kO2sfWSgFL6YbED8W783nOwmIBefHUtFF/2WDEA/lHX3IPP24ayyp
	z/Czgx9oC/F6DWiv+fn23GOGJHPdkTJKmrgVhGHrNg383Pj2M2FLnq7NU90cONaZ
	o2f1B1BVjvxa9ZO8HJ/cPGs5M3EoJMYS72L6LQjyzHFO4llDGmxFAdyMreSvjmMS
	N+vUe1f0cZO1i+2K+0EPfSTw390YXBRkGG4AeEe7DOy2lcjC260rOX4JEuEKwq4T
	aokEP0o9fTxmKHEquNA3oqBggA0G1ituNjupNOi/R+CpmhdntFoUelOEI6bwGWMF
	M4VtnyYs3RdDK+khUb4Mg==
X-ME-Sender: <xms:2XMWa7L6r1S1KdqvoIUnne8Z4w4kfUnH8xcjj1eKMkY6c-_JYuSGbA>
    <xme:2XMWa5990H0dwpq1rysK9lU2SZfvkwQwvNl5QKZu97HIwilw17NoudPIR4jHua3n3
    kk2lZuAQCN4C8tqj6CpRE64oMGVyona3t9eop2dXqaMUY731SddOUJ->
X-ME-Proxy-Cause: dmFkZTGvc4Z9NJ/Ic9v6M5EopgerCEbhR9D5kX9TFRJ/UHBOA41j+2zS+Y3J0pPffjTZqd
    bdZbSB4Iwpi6LDxvx54VU8dwE3ODS2YtoAS32qlfqkL7b0DDoTq+AztOxf8SgsPSI3IdDb
    +dRunCksMpvsTvjkKUGViqgz6DifZfszHqdVx/hH5L0lVx2JFxUZOz+sDHpVWMZsp4q+hS
    dPbgBk2L3T1ClQUI/GJRml2thuFd8Rmo56v3eBO+B8uxO/RIu5KP1OLskBChSMPh8PwETl
    qsx5ust9VTgC+QMCnCbDklk6jcHG79Q45Tl5FQR1rjXcY9/72uYwk8vH71/cCDECEs7vib
    zhRkfPPOz4q3WmKOt7uogTNARNzeuMnOUhGY+zvpKBQ4S3oVDgIEVrhNISN2gOlQvn1ZsM
    bNmxiZaPaHXLdCrgJhHTv2WLwalq9bP26kv3evuIRzyPgZGopyVfVWrwlbdKO5VyzTj7TK
    4Izoq29gsybTt7MJEAMNFFMOo5Sr2K4457VtefdaIudm17hnx1tHdVVAk0SfcUhkCVrR6J
    NNAKJibEAkSPcnDW0CK0CwbfAF+4Pma/HnS5vXlTu+LKDu/o7tElz+FVJaqNsbx2wqDTWW
    7+f5cmfgvt20Hcs5Ac8Q/iN41tGQkcszf/C2WsUVgs96XKwF6wCN9OEWYv9w
X-ME-Proxy: <xmx:23MWa2oghWOZQSHSq1DBmS6fS11d3oI5q-tqvgP3feXhUOj4EEob4g>
    <xmx:23MWa3sK-_iChZaldH0TaNMYbcYaId4lJlsWd18SBSV4rHj0ofMVzQ>
    <xmx:23MWa13Qzz1rKpcRkEfogrbWYjeHdZx4ciSvIW_WG3qsftGaO1SJpA>
    <xmx:23MWayG9bZtKKIJvkRFvh1e09QmrPtlu84Z8drDCH0b1Lin_gT3xrg>
    <xmx:3XMWax9lDzohpOVcWDZI2JDQdoL-jJVV5hboIbbBGVk9Vj-qfGh1Fk2P>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 4A617F8009C; Mon,  7 Dec 2026 03:52:41 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A18ay0U8nVZk
Date: Mon, 07 Dec 2026 09:51:51 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Arnd Bergmann" <arnd@arndb.de>
Cc: linux-alpha@vger.kernel.org, linux-m68k@lists.linux-m68k.org,
 Linux-Arch <linux-arch@vger.kernel.org>, linux-serial@vger.kernel.org,
 "Thorsten Blum" <blum@kernel.org>,
 "Richard Henderson" <richard.henderson@linaro.org>,
 "Matt Turner" <mattst88@gmail.com>, "Magnus Lindholm" <linmag7@gmail.com>
Message-Id: <cfd73ce2-ad77-49cc-aa9d-783b7eb63b55@app.fastmail.com>
In-Reply-To: <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
References: <20261205122309.104396-7-blum@kernel.org>
 <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Arnd,

On Sun, Dec 6, 2026, at 22:19, Arnd Bergmann wrote:
> On Sat, Dec 5, 2026, at 13:23, Thorsten Blum wrote:
>> The legacy UART I/O port addresses are hard-coded in many places,
>> including architecture code and serial drivers.
>>
>> Define PORT_TTYS0 through PORT_TTYS3 in <asm-generic/serial.h> and start
>> by using them in Alpha and m68k code.
>>
>> No functional change.
>>
>> Thorsten Blum (5):
>>   asm-generic: serial: Define legacy UART I/O port addresses
>>   alpha/serial: Use shared legacy UART I/O port constants
>>   alpha: Use shared legacy UART I/O port constants
>>   m68k/serial: Use shared legacy UART I/O port constants
>>   m68k: q40: Use shared legacy UART I/O port constants
>
> I have looked at this a while ago and I think we should remove the
> macro entirely. Here is my old patch, please have a look to see
> if this one makes sense to you. This may need to be refreshed
> to account for other changes in the 8250 driver.

I like it!

> --- a/drivers/tty/serial/8250/Kconfig
> +++ b/drivers/tty/serial/8250/Kconfig
> @@ -34,6 +34,17 @@ config SERIAL_8250
>  	  Most people will say Y or M here, so that they can use serial mice,
>  	  modems and similar devices connecting to the standard serial ports.
> 
> +config SERIAL_8250_ISA
> +	bool "Probe PC-style ISA 8250 ports at 0x2f8/0x3f8/0x2e8/0x3e8" if EXPERT
> +	default (ALPHA || X86_32 || Q40 || !SERIAL_8250_PNP)

On m68k. ISA is also enabled for AMIGA_PCMCIA, so perhaps the latter
should be included, too?

I am a bit confused by !SERIAL_8250_PNP, as obviously that's true
on Q40 and Amiga, too.  In fact the only configs I have lying
around (disclaimer: I do much less compile-testing than you do)
that have CONFIG_SERIAL_8250_PNP=y are arm64 and x86, and anything
all{mod,yes}config of course.

> +	depends on X86 || ISA
> +	help
> +	  Old PC style serial ports are not discoverable other than poking
> +	  at well-known I/O ports. Generally these are now discovered through
> +	  one of the plug-and-play mechanisms (ACPI, ISAPNP, PNPBIOS), but
> +	  machines that support none of those can still get the four
> +	  default ports by enabling this.
> +
>  config SERIAL_8250_PNP
>  	bool "8250/16550 PNP device support" if EXPERT
>  	depends on SERIAL_8250 && PNP

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
