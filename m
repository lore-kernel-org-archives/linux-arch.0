Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023826;
	b=hajGy9I3vnxNB8R2RYVx6+QUa1QGM90BrXSeS1wK99ArS736yN0LmR66gLg24Dk8rj96
	 K/rGRG/2uvG2Tsgl4myA7M6OfYx4HhzUbVNGGv2tY7INdLWaj/AnkdR/bCVoTN6XZIwgU
	 HQkpxHAiDjPDT5GsPIu9lUCaEiUugQxxvZ6AkvtZxAFqv1GMcERzZ4QiND+HCdNlenWfU
	 POZHvotJkSK7Zj22KsUsyIuSGKDZKziJ9ylXM0C9Oxt/otxXpCIjpL4lvnxjV3pWSATo6
	 SSEddZ9JnK2X3sAKUcDbUZHjQ1jGoYtwfITa/2/edt+089d/LwVypEOx/dOHiI2YBzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023826;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=XtqKdQ26z/lKWbFPQ8itgIJs70NKLZUf02UhHFtpyf4=;
	b=c6bnj+g49qWRO4gE6SGXPE6/XKHEBqTLMMFv7Ya+/2K8kPfHr3j9hZ/lBKedb/HHgTiC
	 QZ6IvtlGzmcOD7j/OqYpIjGRdihYnQ77T0wKr/ZBF5H+16yl/1bTcpwHxSoUsp0Ma8vLj
	 vBJEEQZFaKutjAIoWspW+T5jjdVqLM20um8v/FENJYx1VtZJILoM6zjMv6AJKXUfPxzdW
	 ObWOAFXfDXR+6ajQklckJK3VjE13YCJLaLVyG2IRFIVrxahcfgc5xSuDonVQ726SlIvaC
	 AaSTIWvMwLH3oBw12g2w3BGDC4uTkXid/hVjX2LRKm7p3q5Ner/uT3u4Yw50Dni7klg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxQGyPDf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE9B606A31A;
	Fri, 11 Dec 2026 21:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxQGyPDf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F4F51F01562;
	Fri, 11 Dec 2026 21:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023826;
	bh=XtqKdQ26z/lKWbFPQ8itgIJs70NKLZUf02UhHFtpyf4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=AxQGyPDfI0LWDrbZH6TNMuIKB8PjuI1CTKFblpRdRNc4SaR2/3uSS6c5Ij3Kkobji
	 F2ApJJOE9lvnlZeVH5I5O2I7a4B9eQRonLfJh4ASJDb4Ix0XR0bTXL/GoEnEwSRiRn
	 zczr3rLs3y5A2OuEqB4Cojf7SYA8MgjiqTnKLWA6OQ8h0YvYJXV23o6f+lcEbbMnXv
	 TRpqAIWJeEjt8ShJgujS6tVG1RrPZ9FNz1mX9PWgTN/Y8xK+qG+xg2qhxAZRygxwFE
	 G3VUiJKpNbFVDmLDOpnBC4bac3xdW5UTDVpjI8/dMUYjwFPL3geoDTRpr2V78yVtQJ
	 PSEpTidgZB1Vw==
From: Thomas Gleixner <tglx@kernel.org>
To: Alex Elder <elder@riscstar.com>, LKML <linux-kernel@vger.kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Gregory Clement
 <gregory.clement@bootlin.com>, Radu Rendec <radu@rendec.net>, Alexandre
 Mergnat <amergnat@baylibre.com>, Fil Dunsky <filipp.dunsky@gmail.com>,
 Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>, Mark Brown
 <broonie@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Talel
 Shenhar <talel@amazon.com>, Bjorn Helgaas <bhelgaas@google.com>, Herve
 Codina <herve.codina@bootlin.com>, Johan Hovold <johan@kernel.org>, Jiri
 Slaby <jirislaby@kernel.org>, linux-arch@vger.kernel.org, Jonathan Corbet
 <corbet@lwn.net>, linux-doc@vger.kernel.org
Subject: Re: [patch 3/5] genirq/irqdomain: Document serialization of
 map(),unmap(),alloc() and free() callbacks
In-Reply-To: <0bff7b97-27fb-468c-8940-1d5e47316394@riscstar.com>
References: <20261211162752.390735087@kernel.org>
 <20261211163655.872885687@kernel.org>
 <0bff7b97-27fb-468c-8940-1d5e47316394@riscstar.com>
Date: Fri, 11 Dec 2026 22:17:02 +0100
Message-ID: <87qzfnfrg1.ffs@fw13>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Fri, Dec 11 2026 at 12:41, Alex Elder wrote:
>> @@ -318,3 +324,9 @@ functions.
>>   
>>   .. kernel-doc:: kernel/irq/irqdomain.c
>>      :internal:
>
> I see ":export:" for the line above, so it seems I don't know
> what this based on.  (That's not a surprise, I don't typically
> work on the latest IRQ code.)

Bah, that part of the patch is bogus and it's removed in the next one. I
should have folded that back.

But that is kernel-doc magic to list exported functions (available to
modules) and internal functions which are documented.

See Documentation/doc-guide/kernel-doc.rst


