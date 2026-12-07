Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637779;
	b=Bsh98wHvtd3JtKYojnfxYAEpnl3cV8I60+twUit/NMOipY1aZucSqilJ2n9XTuZBOGOo
	 a+3f0XGoFqm3+1HdKR4whH71QZ6sve2gEOkixqP6oYAr+O4cHYzts8LO1wx3yt7NPUTxr
	 nyIY7xCmBPfCK1YTIwb25GIyamZhkX4iznu9gF/eDti/fUunLlqbrsufEEOv8wuqpRvTp
	 MsshCt6biNHZPFlqzKG4SYKMyVOJgTV1O2532oZwkncSq0zVWiV7M3/nc5HTLCZQMWgCe
	 px2soNFmRw9tbuopQDGGNBbq/qEaSa3DVniNQK9QL+4qdmAg50dn4ltEBuDXHFXvOnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637779;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=lj5KGBVgfloSgYuu6C7HSpAbDdoxIJE8/s1zS5S/x4I=;
	b=rfDMHdKfUCinK3hsw8ZEu8X2vnorWTsa4fYmIY0mdRcuMcOBewJuel0cYzr8u0LNIuUH
	 YrxHybJJj9zvThZSpAB+eaTaweh5g74UjnD6rfB1qs+H92hOoNLthScg0zSKfLvA3xoR6
	 ed9Wn5q0Idqj8cEHiF1FoCzaScmINWtj/YOAWYGqc1jAIT+B8gn5NWZnKsYbfTUQ2m6iK
	 J0Mq6CPTvjq9xHGLjwmdlixr7nS9eTxFL00y8KDshl9gw8ySzKgYuv7YzrH3ScCPaVdyz
	 f2oY0LAzZSb9AB+EffPv7u8VWkcvGAWh0zC+mNfqMJUqfwtOHefPHVNLfFGGl85T/jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=hNK6zskE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AmJRISY4;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91795606A332
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 10:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91795606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=hNK6zskE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AmJRISY4
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 3DDBE14000F0
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 05:02:57 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 05:02:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796637773;
	 x=1796724173; bh=lj5KGBVgfloSgYuu6C7HSpAbDdoxIJE8/s1zS5S/x4I=; b=
	hNK6zskEgnbSbQhx2E89MirGCr39iJ9uSj7ibWfw/Xmf0wn1fOVISOptmQSkrTMl
	7ehIgvr1DqF3Ztion46gzYeBSo6MrOIisdLc8ueML/pX45+1Miacic8ClALXTnKa
	RGmFag1gl1LYov/GKmxT3IhFfWXGwHTzAFRICFfskKzTQ6hgg2omyU4dvMXmb6XW
	FpKRjWE5JVZ2g3ie+WVnDhDh4TK6y83/h7HFV3OfwXsWe6a0fQy1jRvGdD/hxa3t
	Au60zDjf9OXKum1OMAJNvr5m0mRQURbi6IZse9n9uRQ7ECEq0hi9tgyCbNbaSuwc
	VBC6JG2GA7WNndWYDkfm/Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796637773; x=
	1796724173; bh=lj5KGBVgfloSgYuu6C7HSpAbDdoxIJE8/s1zS5S/x4I=; b=A
	mJRISY4/szE0aOuXZfYeyijd5HTngeu0cB0h2e+CB1MH8sQaN8fU5/TEBBZqDvFK
	iWacTRmrH9TAG9/k5s51jyk8sVvcrqpsfQzqa5kGy92JD4YGrfwGelnHnUvpQssJ
	uBRa1N6X1Ak1KQA8nnPquyqYtmLPIDfdG9oE3M5rtt66w6A/WBcvoGKqMRHtuITp
	emyHHYCL17PC0egY5f8yOcZE3UvH+mU5Nwi61mCTlcS85LMoR1UVl3RwL6EAbts8
	LT01c/vPIy/mXVPP3EhHa0Cce8N094tuX0umoLxri6mwo0hzGYV7xvfdR/0h7wau
	NVeyNZvXW7IX1lmhadthQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796637773; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFyY2hAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:GN5L1kP+zGv2syXchLz0nzdcZSLK+ugFCKT+tOsjEmF8Ano
	I6NxAtZwuhiDRwAPOt4Y2esCy7oNFziLoZ/odU0JM1jKtU7g+fOPG6eqKDN7oNAl
	UNFpbSclzJlPtyEJtwewNKO+RRgXxELH7tNAY/liLlsVo5e1he6WLTahge/W+qNq
	Rr5LOPLIGvAj7TzZIoHG/4Fzs12ugZMUGcIjyyS2v3NBTDYcMubWqylYQnvH/fg+
	mUeNd9Z2k2TPDtW8N2q4TXvp9aZJQoe53GsqqbuD4PM+stnb5T7yjiNr2JWPacpx
	DK2Ucm6w30eLqq0cCitCNJ/kP7iDa4XMt/NsJNQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:/UCcjvRd37EfsNK5EiTbLFoZgNMuQTaQpkjz/Q9cBdo=:ilm56Cm/TuUKIq0XiLmEE/WYTb5xNlqRtcIswCM9YbM=;
X-ME-Sender: <xms:SoQWa27y1ByvBdI3XZOusxmwwLs3YmoVkmdxjowNrkopFEfbwN7wCw>
    <xme:SoQWa6vgcFXp26mEmQHSYCqsRsI-wEk8_mdezBzSQyTLNyjqr-oY21eeryoefj2Mf
    cbta9bi1dA3etWS417jWiK94WjV2Vj9U65M69tMPc40TpCkisG3iNI>
X-ME-Proxy-Cause: dmFkZTG4k6nvsVwQFuLEIM8S78ymp/rHwrm/G+q3b2ma69Mh4e34vxvhsrEXwAr6QA0hV2
    6BXNiRZ7mZBjkaoCbgqlJARt3lWChMQI+geffGjh2wGhkml9LFdvB6iMfNwxudarWpjoig
    LHz5kqbBol341qOWN1egswnazOCM2snsr/BXf3vXYbivAOvv94tbpM7g+mtO3N6gJlXVca
    k/oFxgPmWqtL6lweqy8L67k5bXHrBy2bp/VMyUtG0QGpEPbbPWexI6bOK9iHhDeA3a4Bb6
    uNxPBErBgyPHORqihKt6aHYLjaRxh+n9L6yHL3d5HypRipaq4anAs++x927NCQKAQS2zrk
    T2XM1cYIt2mB0c/zNYT8/KMdruUpEU4C5MvbOjy+fKRUSG5Zx6sYSG47yHRsZr7qSlBlGP
    i/2MTqXQ3z+PK8Y4xPLVcbbiRx6I/GWLS040kBvaZMEEK6J7kr57HG1mDtX0eKnsP20L2p
    0K9sTwDT22jB6/g8h4yTA6vpN1uqdTj92hCbZ+4DnjeC7YsjiNBOX5iFuzYSmVAnzLMslL
    /NvN5E+njqwakA8j+0WDRMpknLxCjl073VoI64c7O9EqFage/7tTly4iwqn5BtodNTCL9x
    Z/QmW/KWKG8Ra2zcO0GLS/Dh6O7qapu7syDLSMXnDy0MUYxYF3qaeu+Cab1w
X-ME-Proxy: <xmx:S4QWayY0zhNFjqqB7RZSvCIejGDvnSICLCGcuKEyglb629Xq0w-RUQ>
    <xmx:S4QWa4dZI-ky0NbEc3RmxGfsHZf5sXJe3EFBogQ59seS3moGg-FHnw>
    <xmx:S4QWa3lADv16tCexqRwZvcvtG7ImFtx58VCLF0xjCUyDgpTrBawwDg>
    <xmx:S4QWaw2hjMMOj_ueKv6nckh1N_Cl1eOtGuXhC-MCvl4O_NAs7DRA7w>
    <xmx:TYQWa91KlFN5O68LybEfw1Fsnc-ptb4SeusPGbRrkwvfhIZpJpb201g4>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 60AA132A0099; Mon,  7 Dec 2026 05:02:50 -0500 (EST)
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
Date: Mon, 07 Dec 2026 11:02:30 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Geert Uytterhoeven" <geert@linux-m68k.org>
Cc: linux-alpha@vger.kernel.org, linux-m68k@lists.linux-m68k.org,
 Linux-Arch <linux-arch@vger.kernel.org>, linux-serial@vger.kernel.org,
 "Thorsten Blum" <blum@kernel.org>,
 "Richard Henderson" <richard.henderson@linaro.org>,
 "Matt Turner" <mattst88@gmail.com>, "Magnus Lindholm" <linmag7@gmail.com>
Message-Id: <bed8a89b-6da4-47c0-ba2b-0b2412a92ae4@app.fastmail.com>
In-Reply-To: <c6de46b7-81d6-4685-8e7d-4b0e828f8d5a@app.fastmail.com>
References: <20261205122309.104396-7-blum@kernel.org>
 <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
 <cfd73ce2-ad77-49cc-aa9d-783b7eb63b55@app.fastmail.com>
 <d7f7343d-1db8-4782-a32a-9d8882c9199f@app.fastmail.com>
 <c6de46b7-81d6-4685-8e7d-4b0e828f8d5a@app.fastmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 7, 2026, at 10:44, Geert Uytterhoeven wrote:
> On Mon, Dec 7, 2026, at 10:32, Arnd Bergmann wrote:
>> On Mon, Dec 7, 2026, at 09:51, Geert Uytterhoeven wrote:
>>> On Sun, Dec 6, 2026, at 22:19, Arnd Bergmann wrote:
>>>
>>> On m68k. ISA is also enabled for AMIGA_PCMCIA, so perhaps the latter
>>> should be included, too?
>>
>> As far as I understand, the AMIGA_PCMCIA support only covers the
>> ne2000 network cards but not actual ISA slots that would have a
>> pre-PnP 8250 chips on the legacy addresses on them, unlike the
>> Q40 that comes with a builtin ttyS0/ttyS1 port and ISA slots.
>
> I don't remember if people ever made PCMCIA serial ports on Amiga
> work with Linux, at least SERIAL_8250 is disabled in amiga_defconfig.
> The built-in serial lacking a FIFO is a bit weak for use with a modem,
> so that use case would have made sense.
>
> But without adding a dependency on SERIAL_8250, SERIAL_8250_ISA becomes
> enabled due to !SERIAL_8250_PNP anyway.

Right, that dependency should be there. It won't make a functional
difference on configs with ISA=y and SERIAL_8250=n, but without the
dependency the 'make menuconfig' list would be messed up.

      Arnd
