Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657019;
	b=sBVaZkMDtotGIHK9UMkXYlHkhc65OC37iz/CwzhCeqHoH+zD/mwUn+oe1LPjg78Go+So
	 e+lSHCRGUH5gg0Bj63opviVcEeH4on85r8ibOdsdl4s/jF4Pb6RO3kGm9MJFuz7UB0POm
	 hYQl2wp4nu0AbpJBojOH2IOqz6Zy+BH4BqRLycwNscl+ful0FnggrbKiBQWBpsaBoqGBl
	 RTI9RadcAG890u4cPQNZSfjFt5K1AafuYBRT77Pa0Q5WOD767VVE7UHWPe5d7RFmA+DSP
	 RvEJW+esnOSsfo3oWGuUBka4uSKl36mWvrAAzyzth0VspNIFR/3FhDDsvPG1c+db0hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657019;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=O9lQIUbj5/mfbF32lHIk1CeA+s1aqfIhZlt4pvjmHkI=;
	b=Fppe/nYvI4iIEG/tViBDkD5L34QT2xjpKY/S+n+XNDFmvV0LlgyLM7bRizIFpQijR3lW
	 1J+MY7k3i8y7hDcAa1gexwBPCdXGW9lMKJCXqRIkd3isS4p73gxVAYWjHbxjkeWRWellX
	 66T6iWlR94ZR5Uwl7XTAdkUu+h9y9DYl4CEXLMxEwhGH8hMFi2t5HJVPPZuwx2adlb+wj
	 8tMKkphWGbxGHncElTN8YXsKNuZnkU0RSpPHLlxDeg/PCvSiZgOgfsq0GbhCpQOXiF63+
	 fD3zIYpfvBVsSsI/q2SgAawChDPj+jAP2RAC4S4z2N8anqtmYCfgcMfQQKq3x/dkiPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vLwlQQUV;
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCBD606A33D;
	Mon,  7 Dec 2026 15:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CCBD606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vLwlQQUV
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id DF2E11380100;
	Mon,  7 Dec 2026 10:23:37 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 10:23:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796657017; x=
	1796660617; bh=O9lQIUbj5/mfbF32lHIk1CeA+s1aqfIhZlt4pvjmHkI=; b=v
	LwlQQUVITUZUJ+bZj5nkxyRTvBy53spRl47rKoEljg8ZnNJCCoeW8hXmYupQJZiY
	iIUDxzRMwjlY+dqcjR65NowYIm/LIvkkFp58wVBa1yulDEmL11QXsyJfULZSc84i
	+SeutIsEN6QHRaRQr9rAwjOpGFJDOpE0YK73owVsFYRSINWGl7+Wdsz+GwfBdpy+
	t10sfRvcgg+udsGioKBHcey0LyYwIGYyNO9DW6n9U0JvYCYTDeVX21Sbfu1nXaq2
	eUQwPb7G4htQKYEz1uj0feElr6jDYAfI88LvQ6Srr7w+Q71NolSRny7rgj+MAvQf
	U1Swb+bC/tWwfUWrAtcjQ==
X-ME-Sender: <xms:eM8Wa5Z1BPDRocQm1DZ0Tr0p9-HnSrdvntqFduiXhOIOZMPKQtPvnA>
    <xme:eM8Wa7OoYYkzfks_mqDD02Dd0zu9rb_yvn3tAE4DS78QvphfMQLoI-WSnVLDWYX_0
    sJxCZ0fvfQK28rUa9afZdFx5YPtzbrRYMNxTLwtzLu2PmifYKFL0wiw>
X-ME-Proxy-Cause: dmFkZTEJ9sA/+AOPqoVcVnCBLvAj0s3h0lD7VdMMSTto7Nn//BumFC0/S2rhOhYUwgMXtf
    o/BMctty/kEt/HlI1Hn2dbwifvC14vjFGYdvXraUVomeR+zYrydr0d5l1iBCDT1ySv4Z0w
    PUFe96oa2Hqx3soV6pjxaUiBndE4V1CuYy/Y4kdeqcbOc+BWNkpRyZNuPI5wmgmuoSVkSa
    Xq5ZB+qZK3TW0R9Px/y8zRGZcTQ4plKJ5n0/0gHwPISZuQ8v1QrOfNCuo2dzxnvSX/ZZE5
    ueu+ccYCt/dXpsJ+yTeJ5B862YvRuJGmPxAwpCW6sdAKQXyp2lNN1WmZjtAcblxe1fEkLs
    UpIsxSIMvZ5INtlRvkFU9hSY3vIj+yivPur4hkhVxZWSvtgzHRN5RYzmp6DHzXWigciwcf
    il+dTq6MGrLHfaOGZxElcCNSvmlZN2MJyJtUF3KZKnQCASc4wKB1rgoRjgOmyAvvRMXO9t
    DRltVp9fwZO6N/yCdaqjLz+zIPyvyA/eu2RHRu8KYNaZroJCFLJY9sUG7JB3pWHSBAsoI0
    rQF6asRC1wWUax+6IDzjENTjg/Ij8q8YZGQTyv7gBmtVkLPsus522vBaDh1/SeCjJUHCqp
    3DplzDMMRCnZfg8JkpqufVX4fWDYdgnMZL27qkukzGM+orcFCieChhhS67yA
X-ME-Proxy: <xmx:ec8Wa4JPi8Mz29cgy-YUH7y4M75CVutfY9r6IVN230FG0bu2eUH6Hg>
    <xmx:ec8Wa6uGS6YDPZynIMm1TFKJYkFtAlypg6PmSZuPhaspZFDyiQiLKA>
    <xmx:ec8Wa8XN558g3d6nSp7ZNiZ73Hyp-OYwKxp37IG_F6mAMyg8bBbRHw>
    <xmx:ec8Wa1hQuu3Aujm_ssdmudY-uA5Fx-Iftwz3VhXn2IcxPk1DvFFE8g>
    <xmx:ec8Waymzs7-Wjt4srxxfDzz6zED1FrmLtDsFP85CqV3oH35yZjvMJaEO>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 913B8F8009C; Mon,  7 Dec 2026 10:23:36 -0500 (EST)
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
Date: Mon, 07 Dec 2026 16:23:16 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Thorsten Blum" <blum@kernel.org>
Cc: linux-alpha@vger.kernel.org, linux-m68k@lists.linux-m68k.org,
 linux-arch@vger.kernel.org,
 "Richard Henderson" <richard.henderson@linaro.org>,
 "Matt Turner" <mattst88@gmail.com>, "Magnus Lindholm" <linmag7@gmail.com>,
 "Arnd Bergmann" <arnd@arndb.de>
Message-Id: <0b841195-69d1-4a11-a1bf-311f95b53edc@app.fastmail.com>
In-Reply-To: <20261205122309.104396-11-blum@kernel.org>
References: <20261205122309.104396-7-blum@kernel.org>
 <20261205122309.104396-11-blum@kernel.org>
Subject: Re: [PATCH 4/5] m68k/serial: Use shared legacy UART I/O port constants
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sat, Dec 5, 2026, at 13:23, Thorsten Blum wrote:
> Replace the hard-coded port addresses in SERIAL_PORT_DFNS with
> PORT_TTYS*. Drop the redundant ttyS comments and align the columns.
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
