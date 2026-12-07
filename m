Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635985;
	b=DUy65Ae8McC/dFJK/4nUbTQ7tu8vQkS8pWihZDIdSKfdSggRTqoTATfs92Rwrp/CWToW
	 hsS7NIemspv3THSTpW3NOtbHEt8jxGbgWaldEcmI5QchSHYFs9yGqJAzquyZKmi55d8NO
	 +EHgU6JtLgjdCH4alzD8qkiIjs5ffNqMH7qxsImP4HWakBZXUJvB39gT8rH2Oa+T/qlb/
	 88ICjLUkGI6GT7uuzSGkd+mMh4RN9ZjkREthQxyxRqSLSd5PNfhmFWZ3m0sS+ZczRac9U
	 d7aTUCs9drZilrMsFFxg1xNhjGLeOkQ+dcEhols4GqQWS9n8BoFNDlyD+RUlaz5U3Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635985;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=OSnO1ns8Aa6OowWOAl1os/I9JSmolWsBMqOOtJtWXdo=;
	b=O4LJCRNg7ypGEeH7mBwMSjI+anav53LnuDFTVH//9y9264sYZ9pqOkyCN46zYJYevm+a
	 ctKDB/HhsmfMJR2JbTYTNHwGjX9vop+sIGLWMJ6fhnewgu0oxA0CwdRT3llUkDVPhWEGH
	 ED/1C+RIUZ3qpUpt+pV3VtaNMHFP2kx8Ja/L9AMbKRkn+cQ7FNupeS2VJlJ4cwofA8NT0
	 L9Qb3+whymeSRpmmQEW9ZUXVxMOQmzSbCg1da0aYbrBfNMy6YYLan6qwXvvqw+3hCEs/P
	 2rwctzPrt++RTEbaNKl2iISk8zwTnLThneRinilwOwiFCavtp6Vzc7qWB/GkTXbnOAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=LXZVKWdr;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KXITxMBV;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8973B606A680
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 09:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8973B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=LXZVKWdr;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KXITxMBV
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 99C59EC0386
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 04:32:58 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 04:32:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796635974;
	 x=1796722374; bh=OSnO1ns8Aa6OowWOAl1os/I9JSmolWsBMqOOtJtWXdo=; b=
	LXZVKWdr3UNj7P/bviRARXX//Hm0fT9lDtiZxLkr2G1yK/fNmFhVmgseyp5Lsgyz
	ttdibv2WXS89kAzQDelOpv0lLCKOi9z5PLnbXY0WkuX0YGn6QiNHNzyVQIKvl/PZ
	KPXr/cMXgt5DMN7RFZwsf9PXsZlqLOKEAThXZvdTHCjmeP17TeVhY/Z3/9dt+H3e
	+Y7TkZUkd7Ciu1VOZZE7NjBaHSjyL+mWiNY/2dp7zNGSQFMKwPcmzCkYvC4rYIQn
	/tGm5TrDeW4wEBZlZt147+FQdS2qQpBDCWyESWs30g7h/k9IrXI2OjaGjv1of9C2
	zIR7IJd+KIWd7eoT+Bp4xA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796635974; x=
	1796722374; bh=OSnO1ns8Aa6OowWOAl1os/I9JSmolWsBMqOOtJtWXdo=; b=K
	XITxMBVeBhHTjSymcRXv0EI1hOtiVKRbQ1k4i4JS9a9Kvw/AnAfrKDgZmPwvXr7M
	wiPf5Kpqox+PIaUz8ms0nrXmtKE9g0HLbjRCjKrVd8GpkrVY8eUPewABNLmmh7vA
	PO0VfMiz2S48JZHVVCRz4TtRt4az46h58r4JQR4sWTFeg3s08pYGJ8EnKXyYky2x
	/gMLqNZVpgJH83pu1WcqgB7TxsGAPm9SDn5oMS5lIsoTBmcZyAGM+Vi5WeCmGwKg
	3XhJqA6NvLhnrdC2oSs8QkppFEqSp3EusVUcy3C3BpeLTy1gONa8IJEPvCn8D543
	FFhaNTSUwRaCL9t3zGLhA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796635974; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFyY2hAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:eSCgtfWLLn+iW42zNqVrZWo2Z+mjR9/KUVjqF8WpMBnjRv4
	qrlOxRjGVu1pglYJe25z0ZisgiFzETEspdZ9HctKf0huJ0NCsSOhIDlexM4GgIQY
	Wcv5jrkDCKTj5sYCY17sYjJ2jzLCcg2ZfEjigpNDW/Ha0ioZ6MHBg3mBAmH7A3f1
	KWNRwz9bcGy8hV1ZQcKv7gJV9z4F78ok5VgI6vIs8+WzMFsJ7NTAkWhgFz3FHCwq
	pVVUhHuNHa6itJLMarmY8fz8AOzZYVtV7tVUWBthmfaP/1f1++f7atMo34hFcklE
	3g636gY7cO899f5t3FCJiwi/H3z7prLEaFdFjhg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:zEVaaRV0d6L4+ZR+a9jijfpmz8qmUpfE2VHKK05zfvs=:tVIVnObt1t7G88uoLqIgTp5t8Tf2KjkyuhmFBh01/wA=;
X-ME-Sender: <xms:Q30Wa2_SOSezozA-V1D99sI5F3nBqnoerbAimdjAC04DTtRBawZ7hA>
    <xme:Q30WaxgnkcIlrK36u22eWKUAfNEePRNyMYWDUcvFYY6RQCknCrFpa_3otxiB5sRrj
    rlW9Q_awlK28znVH9L1n9G3ZSgx3pYgp0E_KrWNdtu0-ZFHJSOvrCI>
X-ME-Proxy-Cause: dmFkZTEBxbV9SFy3GOqMjr+2vpCYmHItLrs+aM5oS2k6niC2gHBYvREiAB9TnNLidfgRc9
    5TT6Boi6ezCYzZw7MhLKMGCv0vzM0v4pWI0YOaWKedw/5vFtPrD+ekfOViO0M9RFm1sH2r
    ZzLKbDPNRNomQgeIBoLxe7fNY+4JOyRdYi6cAiJ5KTdoYQmMWW4fxgkznC+79OLY3BhVMF
    QyuE7mGDXbilldYTZ90OeRm6xzD/4Cr93dbe724E5dVE56k8E3l1ur5RFhBnyxiaEB6aVU
    wjsAEYmoOYdqb1E7Q8ST9Hp8sGCIvEe/qYJxWSGK1C8KK5KVX2B069KlUvZHxQWltch+I5
    TX/AhQriyPWKJeyxAgxGBPhUnbdQHhlAvnFvuRhjRV8BWWLtsSPj0uR5zFpzUqMDwfkLHI
    7AviNL5EgPJCIVpQhAl4msl/2nrriKzF3g1R4GFKNfSXkLxBj8cWlY0Pak24Lc1b3+ul6y
    i5Eff9XJ6QOY1nrFoV3BFEdVu8/O7e8sUJXaB0ZY+YH9bE1whsLkozDZlMdmTUk+cXlPR0
    gvIm2Y/gtbopmxNzew0qyStf0ty8O6CEkdoQq8v40jm89/V79SfNP4M4XeQNGuqy5AOcmD
    aHInI2zd4n+B5gI+M20ru+goeE3RYKrzsvuGugwh9A0V1bvqAadkARnHnOUg
X-ME-Proxy: <xmx:RH0Wayd9kUpexN4GEM_Z0cpXiPQnIcXK_lfXGrH5Z22R_vzUPdsoUA>
    <xmx:RH0Wa_RUzNisaCpugUhHHa5qeCybQOnzbz7gHHqtUdyF5_naK2DakA>
    <xmx:RH0Wa-I7YSiYPeT9dyfN78UUFqItBx9Q148cNWtpxHoPfjdDwwbVQw>
    <xmx:RH0Wa8ICjpYxDVGLmgO6bTaT9AqLxsnAg4aC5A_Jy9nZC9kqKFZB1A>
    <xmx:Rn0Waza0DZ4IVUgxaCnD3DXSrkdjT4uSzDCIxBGokenEIFu1HacU9Y-c>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id E8C6432A0099; Mon,  7 Dec 2026 04:32:50 -0500 (EST)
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
X-ThreadId: AaQ6nIyYvnaw
Date: Mon, 07 Dec 2026 10:32:30 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Geert Uytterhoeven" <geert@linux-m68k.org>
Cc: linux-alpha@vger.kernel.org, linux-m68k@lists.linux-m68k.org,
 Linux-Arch <linux-arch@vger.kernel.org>, linux-serial@vger.kernel.org,
 "Thorsten Blum" <blum@kernel.org>,
 "Richard Henderson" <richard.henderson@linaro.org>,
 "Matt Turner" <mattst88@gmail.com>, "Magnus Lindholm" <linmag7@gmail.com>
Message-Id: <d7f7343d-1db8-4782-a32a-9d8882c9199f@app.fastmail.com>
In-Reply-To: <cfd73ce2-ad77-49cc-aa9d-783b7eb63b55@app.fastmail.com>
References: <20261205122309.104396-7-blum@kernel.org>
 <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
 <cfd73ce2-ad77-49cc-aa9d-783b7eb63b55@app.fastmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 7, 2026, at 09:51, Geert Uytterhoeven wrote:
> On Sun, Dec 6, 2026, at 22:19, Arnd Bergmann wrote:
>> On Sat, Dec 5, 2026, at 13:23, Thorsten Blum wrote:
>> --- a/drivers/tty/serial/8250/Kconfig
>> +++ b/drivers/tty/serial/8250/Kconfig
>> @@ -34,6 +34,17 @@ config SERIAL_8250
>>  	  Most people will say Y or M here, so that they can use serial mice,
>>  	  modems and similar devices connecting to the standard serial ports.
>> 
>> +config SERIAL_8250_ISA
>> +	bool "Probe PC-style ISA 8250 ports at 0x2f8/0x3f8/0x2e8/0x3e8" if EXPERT
>> +	default (ALPHA || X86_32 || Q40 || !SERIAL_8250_PNP)
>
> On m68k. ISA is also enabled for AMIGA_PCMCIA, so perhaps the latter
> should be included, too?

As far as I understand, the AMIGA_PCMCIA support only covers the
ne2000 network cards but not actual ISA slots that would have a
pre-PnP 8250 chips on the legacy addresses on them, unlike the
Q40 that comes with a builtin ttyS0/ttyS1 port and ISA slots.

> I am a bit confused by !SERIAL_8250_PNP, as obviously that's true
> on Q40 and Amiga, too.  In fact the only configs I have lying
> around (disclaimer: I do much less compile-testing than you do)
> that have CONFIG_SERIAL_8250_PNP=y are arm64 and x86, and anything
> all{mod,yes}config of course.

On machines with CONFIG_PNP enabled, all 8250 ports should be
discoverable the through the serial_pnp_driver when ACPI,
PNPBIOS or ISAPNP is available, but when SERIAL_8250_PNP is
disabled, the PC compatible port numbers are probed through
the hardcoded list.

     Arnd
