Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528294;
	b=NZEtFfPAcN+nlUJSTuK1HfoE8iZUGHydRYroUKI10LMIkm1VmhoG88nYYtTtqzSjQl/1
	 u+UjADlYmnTjuF1kn8dC8u0cfPzR7L+hkYyR5JvLPzrZMdYGMOSVoHENF69a03SH8qVF+
	 dmWUAv7Zp+5yenWntLNqJO/A4zZA4dKTcTbWQwU+mob8Ady6aOyBE5Pxgg5mU+QpIV7xB
	 mwMCkm9hbb8P8HLZW+P3lsd4IxCs+3yxr7y+7PZXAl11AqzQmk7e0Peo26hJAiKQ0fslo
	 cl1qnxnEWL1m6URigT8qe/qbD0UQG30Y2Uq5gpEbGzohbTtTMQQa/zaX9Ua8hTiGoyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528294;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+wrIMcGayhcHLi4UK4nQFQqLBHZ6FfAOPrc2PEmUKj8=;
	b=SFHkkNqVxHR35mB0YyeRWWWdOorT8iEtcF7XC/F6ftpSRVhw8rJOGS91H1VzR1XUD7bE
	 ltSFr9m+qk2/wP5K9RvnHAQc/8M+uCqQXs5gYgUEvzcaqJNrn7hkCD5vc9gR6bayf50qS
	 d/maPf+6Ua0ELVCHn2OXgCPc/PzcidWWy85f2d8OkpkFS9V9GiA7Dvt5n2F1yEO54Bq6v
	 Eyxhb11/MvFrrTfLoLMUgYuKrhOsfkUUBegQM5RAHNDgDQSHefteffEq0Z2jGnjefZs3z
	 gIT7f2EcWjWYSJmc4xvSUPgvkzM/nwOP2s+rtx1tRwspcdiF0+wDk9Y6XcyJvgmoPPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=NkUmbSSk;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A45606A33D;
	Thu, 17 Dec 2026 17:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A45606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=NkUmbSSk
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id B3B8340E021D;
	Thu, 17 Dec 2026 17:24:49 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id mq1BbO3t10Fi; Thu, 17 Dec 2026 17:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797528286; bh=+wrIMcGayhcHLi4UK4nQFQqLBHZ6FfAOPrc2PEmUKj8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NkUmbSSkaIT7zZwRt51KJj/W9SZKKEfZzd7S/xU+98ho+ztNrTHgC4TQRdpWYs/bf
	 gjUnb8qsBWqDTv1xqgs4/KU5RShAIp6/yHADNkw8oinEAuwHgZHjGkYoU0I0UCIxhW
	 vRTDGWo4TaX3MC5Ejpihz9iLbNVouT/c2zCoLZnGPAnHQvRTwkDJ7f82Ct5yBcvR6E
	 Y2Kr2PqU1tiZIRTvUPGOigKxR6fqZpAlxxCLqvOKfFUO+OydbQ4Hk3s25TUYoIjRjV
	 2MgJsqXW+8tBS2vDhAxPTAP41v6Ei6jHYJkySkTZyPEfEPSqDGdZzM3hsCAAGVbygO
	 DZuqbGZ/LJ4c8ZmpLA4x70BmXviqWoR12SJKf0I3bTg2Wu0I0eOTv218j2Ks86437G
	 sbxXN70A+NhgeFpxvseWHeATczDWfI8pvPRmBQI6ZVE2pxaOQPPb3OaAl1QMvNZl3y
	 QRkX30OfEeqPn8T6XWfSxWY/Rc4atNJC2UQOdUgcggPN1wb7VfGSAK6fCd+Xx0D9XA
	 W7nT9lOvMI+1WxFmA0U2z0XOwkalgC/Ph8RR3gmQ0xyR8xdWxfx9DR/eXLGBY87sBI
	 BCs8U1WC3ogq9wCf7ExSD/Stk6EPy8nFZVdxdHHfvOA1Qi0qXLQIthjg3bgVEQuzir
	 CLQUcVnE9w9ZmrsDk3cjRcpU=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 1265640E0149;
	Thu, 17 Dec 2026 17:24:06 +0000 (UTC)
Date: Thu, 17 Dec 2026 09:24:03 -0800
From: Borislav Petkov <bp@alien8.de>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Ian Rogers <irogers@google.com>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	jremus@linux.ibm.com, jpoimboe@kernel.org, peterz@infradead.org,
	mingo@redhat.com, tglx@kernel.org, dave.hansen@linux.intel.com,
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com,
	will@kernel.org, linux-arm-kernel@lists.infradead.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, linux-riscv@lists.infradead.org, hca@linux.ibm.com,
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
Message-ID: <20261217172403.GAayQas_WzDvCvkfjs@fat_crate.local>
References: <20261217054630.1711222-1-irogers@google.com>
 <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
 <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
 <20261217085607.24ae69f8@gandalf.local.home>
 <20261217105937.13df4392@gandalf.local.home>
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
In-Reply-To: <20261217105937.13df4392@gandalf.local.home>

On Thu, Dec 17, 2026 at 10:59:37AM -0500, Steven Rostedt wrote:
> If you want, just send them to LKML and linux-trace-kernel@vger.kernel.org
> and leave off everyone else to not bother them. That way they will still get
> reviewed by sashiko and I'll have easy access to them via patchwork.

I wonder if we should do something like that more: CC only a mailing list and
people can b4 it from lore at their convenience. I actually do that when
reviewing stuff - I b4 into a separate mbox which doesn't move all the
time due to new crap arriving constantly.
 
> I'm surprised that the x86 mailing list doesn't have a patchwork component.
> Well, I'm not really surprised, as I know the x86 maintainers hate web
> interfaces ;-)

You can sell that new contraption to me next time we meet over beers. :-P
 
> But what is really nice about patchwork, is that it only displays the last
> version, so if someone does send 10 versions in one day, only the last one
> is displayed. Hence, I'm more immune to the multi-sends than others are. :-)

Yes, my little special snowflake. :-) :-) :-)

  [ I'm appending three smiles so that this does not get misunderstood by CoC
    watchdogs. ]

But yeah, I can paste our ML rules a gazillion times to people but it doesn't
really work. No one reads or cares about our documentation. It is time for
me to start enabling mailbox rules and filter out crap... no matter how much
I hate the idea.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
