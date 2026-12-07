Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657016;
	b=g1zTFvsGWwlaf0H/dqYsp3Q2MXDWFXZX1MfY+OQuV9Ak/5A2Q5+1ro8NfmNM+AetB8+q
	 ARocdepU9rCrpO0j/WtmWhVeFfV5uuCbdYTmc3dyvdrAiwqruYeb6JzgBaXeDkEEuirf0
	 NjrfOhCbzh3Dzqwgb89Mm3/ddsNmbEialCZb2N57fa5Tdo9Fu2p2Ih0Emr5DkstgNUkE7
	 YHKrk4d+UARCpzKqrIYsy+L3ufs8imMDkexDLSzyndSmEzquXpKooTYTamrDGVUlRvYb5
	 +QWezOquh9h/+ynhslvwgm4RLi0r6y03QJNjxuDBnb3vdGyXpwKgx3zXZ2ejXR8jazg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657016;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=C9APfFVBhcZLMOmPIrcc6I1Olb7UvrVXYr8bx2q9Y5s=;
	b=h+88sx4vDDKraPsOarY34H1ZltUQkHQNm7yjruhSBgqntS8NzHyjrFVWI8DW3BVAAxRy
	 uLuUew0JGnTXGwvwJ1JQFGWMvGC4HviF3yg8pIyNRWEi0MRG+sW0u5AyXU3T3LSiDJLsO
	 hY2AbDoCm+gTsEILvPeqXfoamggi9eL5PtI8zS+xbBuoYsROdJ+xvjIPhZ/3zj1Wldw+n
	 5iCUqJRP7QN6xmkZwCXouyq9Oyjk2c5QdZCza7QNeKFoVpTe7qTSjRncxkizLPF2YGLcG
	 c7nWa5DPRc0fFVRV751K88hMg2n8TtAagub8WRAlYg+Q2WW3gQCQb36c0DNk9iqsGWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UKRIzvsG;
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A6B606A695;
	Mon,  7 Dec 2026 15:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A6B606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UKRIzvsG
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 276201380106;
	Mon,  7 Dec 2026 10:23:34 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 10:23:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796657013; x=
	1796660613; bh=C9APfFVBhcZLMOmPIrcc6I1Olb7UvrVXYr8bx2q9Y5s=; b=U
	KRIzvsG3b3vjb6Fvt63I65mDFQZ6EMO3+h407XhLpapg969+QSIYyOIBwb8ULt8V
	mTbA5pCQONyKwF0+jGg0xVbJdjUh6Zaa+FbMSwBVBObJ0SIMN+lcIj0SiN1BcjXD
	veP5Ih61rwhs9iJI3176G6jicPRJCUDKANUo/J18Mo6Xx7OcZbj2JjXBEIEkJOjU
	RbxPlSajrl0qliM0vVcdF4BHbIfk+BwqvvppaM7Af8YpwBgovtx4Jl2d4Db+oPIs
	Sx2iVQwZGWgEVDssepkkeBUILPratr8dd7PBFQ1Ps9Bf01UfnFkg/el4QolhSso9
	Qp9PBdmtJbnkt29XK96hQ==
X-ME-Sender: <xms:cs8Wa1k1rIUCgvlvzkvfjbQzIuj6ah05Awfe1oJBWn1Fj-ohT0dCmg>
    <xme:cs8Wa7qA29mRXgO8xO__GUwvHyX0QP93Dt8tNC4uGQbFG30XHC-4Tbhy3etB_tJYv
    AxDQO04TwfXb2YGJUhHwSCDI3ieW-j6xbHkopivP9aPHlHztZIlP2HYYg>
X-ME-Proxy-Cause: dmFkZTEYCuB6SLIXqKBd1oB6Ye1JDJ1ABxlEqTpO/pThHGkSOXN8TLg2XgU2meR0QHJLFM
    fg4bIhnrNIyRnTyCWHMsK45ZjaQ24DLcBQyqZi25+lJYQReIeZbD+1rRWVBeT/v57Qdl5c
    iwbaG0g67lp6rh4YLOh0F9ituoDfh2kzdhLhm79Em/6i5sHNTRX/dkEiejP03VDaVioBhX
    63RDN3+p/Le6rCUd8ari1cwdZZgM7FLHqftmeoEBG3+10k3UFUyB27BsdApGmIMaD/jaBI
    ISSMkcHLV+ZR3rlmK3UNK54C0JE9LtHHBYXzj4iUNEeLXkVnQvS6rVJ8XOzLc3cde5aiOh
    AWQyz+nWAxIUzkof7Ls+rgqoK3vy+qfgmnBy3B1DD0MmzVNdh7Z4EyhCdU5LsNXEL5YiP6
    Ttls4ejHRXns2ovmZutbRX0UZYweIW+LHwSdWoBny6bQse7tqL4DAMUo1l5kQuXTFCorK5
    VO7+MenjoeisFlg6zQNWsV0bNRtZaHege1jW9t9Nic2bDXQDPq2zt2Jy1ANKBbKoi7iw3g
    luPHX1x0gvzPCJmdwUM0OwlYPJiq/I1zZE9kG2q5768UsMO5thcfThsYl7yAQZ4B4I7+zx
    Nui+qTvEL3mr3M0netvBo8NLpofYVahbZOV9pvqgue8kqrsOl+maqVId58ng
X-ME-Proxy: <xmx:dM8Wa-VgVhMNezP3P8eIrJzYQAlaOgfAbG5KqPBh7mHLXZ05Wl1Jzg>
    <xmx:dM8Wa9LfpPLFILNBVV2GbcLMqYaimxAJNQx_C8AQs3EpUaz2EcN9hg>
    <xmx:dM8Wa2DN_2l-5Nb6NoZjciUNpuZIF7i7iwTsUDF-d91gCN7T7Cevzg>
    <xmx:dM8Wa1dne5ZH4U_qzftvbVsJqaiYVpLZYoY1ruIiWVQfqLh24VhCIA>
    <xmx:dc8Wa6wawcZuBIFqsSq4dzxxUzb-hCl4LHvJbiT6kmPML1sUjKGBubv6>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 3D00BF8009C; Mon,  7 Dec 2026 10:23:30 -0500 (EST)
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
X-ThreadId: AGa_ltzesZ8Z
Date: Mon, 07 Dec 2026 16:23:10 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Thorsten Blum" <blum@kernel.org>
Cc: linux-alpha@vger.kernel.org, linux-m68k@lists.linux-m68k.org,
 linux-arch@vger.kernel.org,
 "Richard Henderson" <richard.henderson@linaro.org>,
 "Matt Turner" <mattst88@gmail.com>, "Magnus Lindholm" <linmag7@gmail.com>,
 "Arnd Bergmann" <arnd@arndb.de>
Message-Id: <a66a88fa-d63b-4338-979f-9709e8d26f4c@app.fastmail.com>
In-Reply-To: <20261205122309.104396-12-blum@kernel.org>
References: <20261205122309.104396-7-blum@kernel.org>
 <20261205122309.104396-12-blum@kernel.org>
Subject: Re: [PATCH 5/5] m68k: q40: Use shared legacy UART I/O port constants
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sat, Dec 5, 2026, at 13:23, Thorsten Blum wrote:
> Replace the hard-coded port addresses with PORT_TTYS*.
>
> Signed-off-by: Thorsten Blum <blum@kernel.org>

Acked-by: Geert Uytterhoeven <geert@linux-m68k.org>

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
