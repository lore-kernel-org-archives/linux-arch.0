Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488912;
	b=IdvLY+8WQaYKf5SR1SmJjIMcYG9iyTGIZGhRlKuTVEmaGTWm4ycrifW1wClzTmajK6w5
	 pmDJgavVe1I/+naX5bTi4+kVO2kQu7EcpWVKI5fwkn6bhgdkErZCVtWar/QO5CJNc+rMU
	 VNjAzACu5uTz9/Mw8LXROu3HS2bq1Ywo69LeiEl52y0A59M18anKM3IelqkHGT/NF0YZr
	 92XfjkHlZT1HIqq1RcKgSTzNLUKF6fIPKHoclTNfvJbdKCxnT6/eR7MPPNaEgEKpxxGHp
	 dXa10Wm6kXniOduv0a6+AuPPhFbb8ErjPUPu5QOW9WwVUaL4UMyXc7/O6L/GQUKhIBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488912;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=pWumDRE7ODl4kEJKPDgf+7zO4Utio6PMhZrxm9LU4xY=;
	b=1yv2+S7QSn4EDPQ7h62xrT8LKWa5X8iuTjlENd4OBCdt91/VDg5X0tFPhB/VH1fprVQn
	 ZRHxnT+h96S6YCUk3MZ0XlMIBhucusy62a3YfEvyK790KQnY4nhfkoMP7UvNMhCx9ZLI6
	 Mnr/gyeS7ONdRPOHM9o0HiF1ZnE7OP4D8NNozRuVeIjLkYT3oUEhVHMTbJHMGRdd8u26V
	 Db91Es+EngUJeV5EcxDGtsWsu5dQuIWaliJBtGVLolHE7hSVLumFsFFmf3cAqvwZPekfW
	 nhbMSbOY1tv7F4cjNAEeXq4pKYTsPXLib4c/FKXeAXTbvYHO36IRJ3UZpb1O3Kw0n2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=V9nuHNjQ;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D685E606A31D;
	Thu, 17 Dec 2026 06:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D685E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=V9nuHNjQ
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 3853A40E023A;
	Thu, 17 Dec 2026 06:28:29 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id pqsztuo29WZk; Thu, 17 Dec 2026 06:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797488905; bh=pWumDRE7ODl4kEJKPDgf+7zO4Utio6PMhZrxm9LU4xY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=V9nuHNjQ/jCXt6Apj1irMnLjCsE/iK5TXWXiUzw2bCiPTWLhSBufgBb+Gb5/k5blQ
	 dCM4rIthKOneoOfXVtylhbl8BFTFt+0ZQxYdPvZzP2aQvRwPvaDW8mLApybQj0AMkv
	 rp4ZyNPc9C0skHUKHn+TisSYDaWB8kfPcWTdT6o1yxKb7mSFJrRyNnYWME4sTSPdW2
	 grS3JSQzrLpYkj8Od1ZxRWxQDqR6MIl+UXKga40M4YmeDU1C3vQrvTRGD3f4nJnQKv
	 JNolQICNuCCUbQK/xYFrr2mJQiyX4WdJo4HOTjXkJr9DlkApkH1R2K3DIQrE+Ugi1E
	 m/TNQ3Dnr9lnWolZcQSKerBFW65A8AaDkzQ4eNwdDu9aiSmwt6iPyuP3Fwix2l8BSO
	 M3Zz0v+IkGPyVoKQwv0WaVbSYvyXZVypeOZOpz6Ve4Yo9S2Ny/JVFcKXsea41FOiqE
	 jxGxyJcTU7Z3N9ucB2mOzmo8VdPzraWVOeFRGWujP0A9/XoWR4wgkDaE1fCAkI8S0l
	 rgCy7hbFrRZkoG8TjA9UR8v6DGLveDWijlzXk81dxBlP4CjimK48MEvAe7ZFO/i4Nb
	 TzMVnw8NuwgVqgga3kW2aog6YP4Q2jhyCTsW7qu11dKANrEwztz/x/G/YCDIvMUdPg
	 f+KxSo3jCjlAbrV9SW4s1xsA=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 1217140E01B4;
	Thu, 17 Dec 2026 06:27:45 +0000 (UTC)
Date: Wed, 16 Dec 2026 22:27:41 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ian Rogers <irogers@google.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	jremus@linux.ibm.com, rostedt@goodmis.org, jpoimboe@kernel.org,
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org,
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org,
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
	linux-riscv@lists.infradead.org, hca@linux.ibm.com,
	gor@linux.ibm.com, agordeev@linux.ibm.com,
	borntraeger@linux.ibm.com, svens@linux.ibm.com,
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com,
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org,
	arnd@arndb.de, linux-arch@vger.kernel.org, shuah@kernel.org,
	linux-kselftest@vger.kernel.org, acme@kernel.org,
	namhyung@kernel.org, linux-perf-users@vger.kernel.org,
	wnliu@google.com, dylanbhatch@google.com
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space
 unwinding
Message-ID: <20261217062741.GFayOA3aCpz4LdI0Jl@fat_crate.local>
References: <20261217054630.1711222-1-irogers@google.com>
 <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>

On Wed, Dec 16, 2026 at 09:59:52PM -0800, Ian Rogers wrote:
> This follows up on today's SFrame meeting and was requested by those
> attending. I'm happy to drop you from future emails.

Yes, please.

> You are quoting guidance on resubmitting the same series or pinging
> reviewers about the same series. This isn't the same series as made
> clear in the cover letter. Indeed, your quote above shows a differing
> number of patches. Anyway, don't let the content of a series of
> changes get in the way of wanting to shout at somebody on LKML. You
> may want to watch the youtube talks from LPC on AI code review where
> the expectation of slower feedback was called out as being
> unreasonable.

Oh, ofc you would come up with some bullsh*t arguments how the community rules
do not apply to you. Well, IDGF what you think - rules are rules and we all
- including you - get to adhere to them.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
