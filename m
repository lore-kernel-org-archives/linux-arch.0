Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023533;
	b=29fun8pmeHdrrhaJdR5PBgR3HRsMT97GoA2nWNfYguTSpNQwfr1EPtySSWkpbQxRX2+p
	 mSXNR0AEFWl1zNSCVwbQnOjXjFyqyzv+2d2UqNP6SYh7+9fiIJu3VR2Tqa7uY51t54Czh
	 WPXhQJSwXBp5Dsvv/2gtWtcFSSW6sEkGO/8ZdJO6/4/nZctv0wG+Ut8bGbz14687rP010
	 DtTqSakdWoXnb3KHaTvUnL9Pb+KPZ/Qx78qcoGFtuPxJ2krQEGXSYmy8Oy+CO9StblAJp
	 4bG8GdElXkVKXEBVaD1IVJtjRp6oODG/1deEVIrrM0PoZlTdVOrRQHlPiNwnzO3GEOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=71TCLUxrBHDK+XgJHACUzBYcqrFQynX1M46+K9iE9SM=;
	b=thGD+Ot6ZFxou/++BCgNcuatRukdnu9uaCjcnVlv9f9LKTiBXeSePZvr1AL8LQiqZ9Te
	 5HVssblEJ9OspElDbBqnPdjfxvtnWYwJHmJTIueKW+gpiFo81xXPcvZ6bTgtfEwYTi/AS
	 UYPjPK2BmKDNKBBd/e9gItUkgsYwTEnYuuRvtoM2E2qSSt/U+dXrXbZjxi+vVplSnRmK+
	 lvIdnorcEjeHuv2ZGZMCXxZynnmc2Y+5ua7LXrX8ORgR8jqsQ+xO0Ndqwhq2OMeDnRe2p
	 4JIN38wLP/jeBvxLowsLHO27f9wCE+5equY+H9v76GybE1nv9PAJvqNdwsMjikbvLbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmuUWnyM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A926606A31A;
	Fri, 11 Dec 2026 21:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmuUWnyM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EA541F01562;
	Fri, 11 Dec 2026 21:12:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023533;
	bh=71TCLUxrBHDK+XgJHACUzBYcqrFQynX1M46+K9iE9SM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=fmuUWnyMhIcxvtqj5skcL7vF3jC9VMN9hWH3YMV9IoZu44NxbI8jCCk/UmRWtYETq
	 U5N9yJGxjy96JtK9IyAyIPawQjpexggFet1cMjuvC06HZDRJoRRi4OiJxTdQRSndcO
	 4QzkM1zPZcXayIsi+fgufvfZ+ti80Znoy/0fOXdz4HJjlrYOI4p1zcnbeiRjZtfozY
	 e7GfRF5FUDZGf+cwr0s6iIl9TZKZ6BeWEZdPCQ4WZTkOekpCXniU6l6ckEfgm7TzkP
	 vF5zsGtuPTMTFfvp09lK45uqb3Y6GounK/dh2ls7SgHr/ee1t4FZdiEwm2JLANzPvU
	 +jZUMDQKroJaQ==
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
Subject: Re: [patch 1/5] genirq: Prevent chained handler installation on
 redirect interrupts
In-Reply-To: <c7875df7-7dfb-44d0-aa2d-dd04d13d7a72@riscstar.com>
References: <20261211162752.390735087@kernel.org>
 <20261211163655.790324886@kernel.org>
 <c7875df7-7dfb-44d0-aa2d-dd04d13d7a72@riscstar.com>
Date: Fri, 11 Dec 2026 22:12:09 +0100
Message-ID: <87y09vfro6.ffs@fw13>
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

> On 12/11/26 10:38 AM, Thomas Gleixner wrote:
>> Demultiplexed interrupts with affinity (redirect) support are executed
>> asynchronously and therefore can run into a situation where the first event
>> executes the handler on CPU A and in case of a new event (edge allows that)
>> a second instance is redirected to CPU B due to an affinity change. That
>> causes concurrent execution because chained handler lack re-entrancy
>> protection.
>> 
>> Regular interrupts do not have that issue because the flow handlers are
>> re-entrancy protected.
>
> You don't say what the patch is actually doing, but what I see is:

Indeed. I stopped writing because I got distracted and then didn't
follow up :)
>> +	/* At least one valid chip must be available independent of @is_chained. */
>
> s/ independent of @is_chained//

Yup.
