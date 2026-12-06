Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584049;
	b=y4uWPcZS03h04VEKT6oPuqeKrkNVR4C/zkycNJLCVjOQmSf0mHu2ab+Shqekgv7JgEuL
	 NL6o//QpN0ozUhGqrDzeag+r0gi7Wp6OAz+zKxx2jWJyhm6cgqzN/+M9OSccVI3KV3BUr
	 zDURbPLXFMne0HzdLqRukF7bKBcPC48T1XheeEtf0+/1fHCIJl1HSY0YhjLu4HKDps4+w
	 b+RGTKog/oc5f895op29aGtCSm7i8zPWiWmIBQZpE2XqUNxJ+lfpn5eXY8wuRnKo+Sdzx
	 BPNkmZd7i61xkGS+Z4KH5BUHej+dNPBKIte/WoQiLhyaCjjvGAvkheEpwb0BD2jLQXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584049;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FUuGUJS6+Yv/Sxn+R3FY6QNKvs/gkfLfYeztIyho+HM=;
	b=48jEbad4UO3XxCRscqcfAQbGDX8f0XgzTDFVs0UYW2gNV7nEhZS1mhCKBetDv8AYDUI4
	 uPdClzlsnmWEpHEMFwWvENPvWzhQgceXEl+NeyQnydEBmivIsKsEWj+M24HNuzTp3z+M3
	 8xZ5CJcGTOnQoFRZmSCpC+yLSMfEcf6nyBhDg9OAR32MFWT0C+xIqZ4atwU56csszO8ZK
	 r/WRVo7H4+5tg4VeE0omC11Q2Ye57LSxFykkFDO/jheCUvE/LmM3BWnGacsx1WPqvMLq6
	 1agTo0OjMjIcE1EgmPNajF6R77uzQgyk6PTAPFY2u0djURK3DIWw6xipF/+8vXlD0CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=br3yBluC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C572606A31F;
	Sun,  6 Dec 2026 19:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=br3yBluC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDC331F0092B;
	Sun,  6 Dec 2026 19:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796584049;
	bh=FUuGUJS6+Yv/Sxn+R3FY6QNKvs/gkfLfYeztIyho+HM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=br3yBluC7pyvgYrqy4xqi01EGITpLAxRs/9kpW/qr5j0m4dwBF8RnqRYQBAXKsa3q
	 fQHxOp56eEIN/ShaRCa+i5L4jLF4bdU+zz0uhnh6f6PH7x9jcCgcdYId+e3GSB80OB
	 besp4y01fCk7CJjBN/kHLN4XeCT8YKuMllCoMYu9X2FL9GSEUeqInyded2+V5gAs7d
	 +1cRzHArBawtdSiqweBtq9Va8GB8dhUxFwhp4xb1ZWk6Stg6/pSdSuvsF1TgcuaRDd
	 NW1Dz5GwN80gHT4lRsTSlhvWH65yfAD0/cy+uHaDrkv56ie2CqcBDcei+TROIQL/yB
	 M1xfpjh0uEQ7g==
Date: Sun, 6 Dec 2026 20:07:24 +0100
From: Thorsten Blum <blum@kernel.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-alpha@vger.kernel.org, linux-m68k@lists.linux-m68k.org,
	linux-arch@vger.kernel.org,
	Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
Message-ID: <axWybNdZNcgSnGhQ@kernel.org>
References: <20261205122309.104396-7-blum@kernel.org>
 <751392ca-2bbb-47e1-bf1b-39ab91af851b@app.fastmail.com>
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
In-Reply-To: <751392ca-2bbb-47e1-bf1b-39ab91af851b@app.fastmail.com>

Hi Geert,

On Sun, Dec 06, 2026 at 05:14:04PM +0100, Geert Uytterhoeven wrote:

> Any specific reason you left out arch/x86/include/asm/serial.h?

No technical reason. I'm holding off on tip-maintained files for now.

Cheers,
Thorsten
