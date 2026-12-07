Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636707;
	b=h25Cusd+HXC5ZUbRJ3iHeRbYgsnO7iKBVqndZSc+zIub4eFiE9+MQYGTe9F6mLPQbWrg
	 lH9JII04YDAArpan6XFpMYy/Sv/IC+hqCAJsKxsaavjOlrQN91viNswoJTzZ3zGN7nF+/
	 qQvuvRbqSz81pDYFLj11k33ZvOvFicKef97gkHvdH3Hg6yaxuzW/P0FnOFsQf1xElnJoU
	 789Mnq3XkbThuk9O220USr48pHa19A03bi7WpvIh0LYlHkTgXAJjYWVTjTa8lCqcDK68V
	 YPJXOsAF7yR9CJwTvcyJtBg148oaEI0ttl29u/20ja4Zg8Ue3VcuSiP8pciTQ/dkWsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636707;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=6sEu1RXV+A/8Lm+Zk/8w32CHrBP3c/6LV6ubBaVs/hw=;
	b=3MFBdtTiIyK951hTVpZKCokC2vAc5eyBxB1g8E/932n//JlYDBkznefKJaTFYQHR+0hn
	 C84pAQRbfPb+isqAlGwIYwA+7PkZjU+8whNqW/Av/4M4f1XhAheECc7kVTmqdu2E3wZHH
	 NYPpg2Dk0qW7PGsfSpmES3WvAproLmgiTE0Xmmu04mgXfiJL4WscL/PhhkgrA+pZUE36i
	 8ePgjZV6sSdhlzXkxG3MYv1BWKzeVPFCrdgxNw+k54OWcVdz/2Tt2OEf9TolHT/g+B5x1
	 zEzXparA2HmyTFbrM87JfsXmb3KhstfbrI6qh+URCoCQ8kGaY/EqmRdjQsnpn7bLWxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SJxJPuRO;
	arc=none smtp.remote-ip=202.12.124.137
Received: from flow-b2-smtp.messagingengine.com (flow-b2-smtp.messagingengine.com [202.12.124.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19B4B606A326;
	Mon,  7 Dec 2026 09:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19B4B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SJxJPuRO
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 6534A1300577;
	Mon,  7 Dec 2026 04:45:05 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 04:45:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796636704; x=
	1796640304; bh=6sEu1RXV+A/8Lm+Zk/8w32CHrBP3c/6LV6ubBaVs/hw=; b=S
	JxJPuROGzrB8BHk68yhTaKGUYJnrwA/TE+EOy8E/CsG7vUi9gLam4mfoCnoTHjhQ
	c6mltHrW/A1rzFGQvEfYHEbv2Q5lVz9fCjSOWz0GqBX1A4zl0RE1xn+xu12F9nwo
	xPZpFPBix6oAeTfQ6FJS3dRLcNUQqUpJ3MqbSTfqsmBQ7T4Cvf+Rh7iP9uan4rS4
	LyqCi7TjRq+m0n52pz4UA3s2yxD0WJ/BjeA4n4/nceJXwFmm2tnzrOFTI72NxdKT
	fYR2dDGN+QJK10uPpeoFxdNi18hhY6lfxkH7upAGLfrE69U3OC564FAS7VRoeLOk
	Bd9+GH4XM/O9M3MHEJANA==
X-ME-Sender: <xms:HYAWaxwQriUJwNwN2xR28xb0sisJGij-h4ikhlAGxfpw0bACQ73nig>
    <xme:HYAWa8HX9GqhWuBjtt4pxLxDZed6majfogfjRU1x1vm5SOwrHV5CTberzzz5dlZBT
    K6ihikM797oVqu0S1wZiaNWDbR3Q9HpdBJx0mhygeaqRFcjWjCYxhJE>
X-ME-Proxy-Cause: dmFkZTFJiEzLoS6rZkn+Xg20GFVqo9T/QKTAeMNHLATnbmw7+Orf6tAafQHcJZ5dFvNT+B
    o+cYjKVH3TFCbHiACGIB7El/TDwDFAOme18DKdGsGncJlt5u5BNGsZZkF0z/7DwjdnKxEp
    2M/d0q/EYe84TfIrSmfjWDTQTHyjaJQ3giDduPx+aHvNvoQnoqn9rySWQgivskyGYm2V1K
    Ywscyl1KdmTkgWuBg6pxp/1bvTVS98bAH/ApvY6o+LlP1Qyr4Ixoi+AcIVF4wyztNdf0z9
    E+VedAvSbwa7F7sxGg9CFeM0sC8/1CtGb5LTzeX2xHZfAl0tRZ7gKkOoh/dEDo8xr/blTg
    1QyX6cg10XV2TKDFqtObaGpwoNCeASkn1I++2pmRw7X7pQOa2/vtNxG2FwYXF5t/VOEoNX
    lxFtSM+RAKxy5vJ5JmR1IY9EC16GSxAapaq918EM5XSnWm9ZWQwv1+umPVd/XBvRXdJMYJ
    4Zr61hDTein0mN/7iX5hcWYKKI0kmiP6LnUL8ki9N48N1kLv0MNIJuF5eYO3+vHxSs4/En
    62tducpOZet8lo11cDLCR2fVkbYNRErFlfHTKPbflf4Ug0RaeAQnAl0uAPwvHB1HiZSPje
    wPL22I7d5kuKdF8XpDRwNkbZk1hbLDPnqg9SKdhVhQk6ItOo8IY0G8EsbqIg
X-ME-Proxy: <xmx:H4AWa51W08OSlXmCAVNtXemGgltFUz5zcfQr-CGc2O4EKjUgd3TQRw>
    <xmx:H4AWa9fGppuRVAxnF0xRk7tSAX1Iq1agkBvnkXMra-So6cp3c9ZAXg>
    <xmx:H4AWaxNL3rUNzE0hQq9MLSLJNCBwlelT0Kslb42muOs9H4pKTH5fdA>
    <xmx:H4AWaxVyXWqrdLy5M8AwYcr5iBNjW7chbd81drVWlgY1gtiWiSCPvQ>
    <xmx:IIAWa1e1Z6XSDeaV8WG0yI1vcicnVqSTPoeoQ23-yhAR38cnht8H8Qps>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 3F4B9F8009C; Mon,  7 Dec 2026 04:45:01 -0500 (EST)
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
Date: Mon, 07 Dec 2026 10:44:40 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Arnd Bergmann" <arnd@arndb.de>
Cc: linux-alpha@vger.kernel.org, linux-m68k@lists.linux-m68k.org,
 Linux-Arch <linux-arch@vger.kernel.org>, linux-serial@vger.kernel.org,
 "Thorsten Blum" <blum@kernel.org>,
 "Richard Henderson" <richard.henderson@linaro.org>,
 "Matt Turner" <mattst88@gmail.com>, "Magnus Lindholm" <linmag7@gmail.com>
Message-Id: <c6de46b7-81d6-4685-8e7d-4b0e828f8d5a@app.fastmail.com>
In-Reply-To: <d7f7343d-1db8-4782-a32a-9d8882c9199f@app.fastmail.com>
References: <20261205122309.104396-7-blum@kernel.org>
 <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
 <cfd73ce2-ad77-49cc-aa9d-783b7eb63b55@app.fastmail.com>
 <d7f7343d-1db8-4782-a32a-9d8882c9199f@app.fastmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Arnd,

On Mon, Dec 7, 2026, at 10:32, Arnd Bergmann wrote:
> On Mon, Dec 7, 2026, at 09:51, Geert Uytterhoeven wrote:
>> On Sun, Dec 6, 2026, at 22:19, Arnd Bergmann wrote:
>>> On Sat, Dec 5, 2026, at 13:23, Thorsten Blum wrote:
>>> --- a/drivers/tty/serial/8250/Kconfig
>>> +++ b/drivers/tty/serial/8250/Kconfig
>>> @@ -34,6 +34,17 @@ config SERIAL_8250
>>>  	  Most people will say Y or M here, so that they can use serial mice,
>>>  	  modems and similar devices connecting to the standard serial ports.
>>> 
>>> +config SERIAL_8250_ISA
>>> +	bool "Probe PC-style ISA 8250 ports at 0x2f8/0x3f8/0x2e8/0x3e8" if EXPERT
>>> +	default (ALPHA || X86_32 || Q40 || !SERIAL_8250_PNP)
>>
>> On m68k. ISA is also enabled for AMIGA_PCMCIA, so perhaps the latter
>> should be included, too?
>
> As far as I understand, the AMIGA_PCMCIA support only covers the
> ne2000 network cards but not actual ISA slots that would have a
> pre-PnP 8250 chips on the legacy addresses on them, unlike the
> Q40 that comes with a builtin ttyS0/ttyS1 port and ISA slots.

I don't remember if people ever made PCMCIA serial ports on Amiga
work with Linux, at least SERIAL_8250 is disabled in amiga_defconfig.
The built-in serial lacking a FIFO is a bit weak for use with a modem,
so that use case would have made sense.

But without adding a dependency on SERIAL_8250, SERIAL_8250_ISA becomes
enabled due to !SERIAL_8250_PNP anyway.

>> I am a bit confused by !SERIAL_8250_PNP, as obviously that's true
>> on Q40 and Amiga, too.  In fact the only configs I have lying
>> around (disclaimer: I do much less compile-testing than you do)
>> that have CONFIG_SERIAL_8250_PNP=y are arm64 and x86, and anything
>> all{mod,yes}config of course.
>
> On machines with CONFIG_PNP enabled, all 8250 ports should be
> discoverable the through the serial_pnp_driver when ACPI,
> PNPBIOS or ISAPNP is available, but when SERIAL_8250_PNP is
> disabled, the PC compatible port numbers are probed through
> the hardcoded list.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
