Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486743;
	b=sbUjGtMjC4M72AwdSSfH/FTcQZNVWAsZ++vUJnIn6MvkC9kQASphe24pK7dle5ZKiIWl
	 JFLTyUs9NyKLU0kgTonXsDmhA2dwqdDjcCpwcaBrrR4sd7OQraIpc1NhCMtrnW1aGaeVe
	 h72jWhJLU+YLhFvGgyoeRjiy+3OADBX/SHsFTIB38kNwyDCRQ+bc3WIeUA1MNuokhMQyA
	 qiwZgJA80FNGCzX2+JlxQFPWWE8QzWOzgEb8XtPklQ2ehv/gHemFFntHbB8Yn8XNzo/D3
	 zu9aGGHvge8DxhvhfLZP8iiMF2Zi0Ofr18k4FnL/u54XTePZ3dUHavbBzayNKqwFC0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486743;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=cdx4rdOzTkPEv+mWblpTgo+i1cqde0EmoJc2SZ6iNUo=;
	b=OdtujvCgn+rc1mROKmOgjnyy3MXhW1C6NKbNHYWbsFBVVMVdnxP48IcHmWkxZFrix+iH
	 XCp/Nrr54sYC2iYaQ3KlDUSftaraxvYSZQ76r9uzumgHsDMZWPB/qQ0lJcB1jfba+WzLs
	 6vQDR6EjGUgqw157ItEPOizViSL545K2eJYLP7KJb24Y0HbR+gHH9grb6rERLYfOaV46z
	 k/PQK8UiLzZKIKeJ0hzgqd7Xcm9zGvEEjt9OqzOxkveaTjtstAeimpQnRJarFgy19WQ8K
	 yIbm0N5aPKrH/6FUmYIB2MwLwEjNVr2CyaxLG0EZTvAS2iONywFBB8G21DzNtnevBjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=hau9Covi;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621F1606A31D;
	Thu, 17 Dec 2026 05:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 621F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=hau9Covi
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id B565D40E00C2;
	Thu, 17 Dec 2026 05:52:19 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id kg5eABapL_Mp; Thu, 17 Dec 2026 05:52:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797486736; bh=cdx4rdOzTkPEv+mWblpTgo+i1cqde0EmoJc2SZ6iNUo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=hau9CoviBpCxaJ3XWGDptfKR9UeDj0zjUSuK4/NlIGTlsEy5ZYtvUH7nsv0WBBRBw
	 T0uCVQ1bqjxJD+bjWOYIBBCNOluRwn4cR71HlrnlrmtFFc7Vu56MpKGVH+stnA/OHb
	 M2/2vza5EA2/4SN1X5dBdejJHmc7Xs5tSvSLBtNygPm7nxt3tyGlN2Ij9S+XKyacVa
	 vNMWRi1Tm10ZTwf2QGqAfTFZi5xNepZBEfT8L1Qqcn4zkdVJlqXQaRLiSQK22XZT6A
	 WQ0LBSeDVAW8kjLU5P4FixP7rdowJzK7dsUwTzMaHa42zLzN8juDMo6S8pTlMHY5Mv
	 NTXTy3WV1fZ6uf7g8vhA9otPz9jzxV2CIPp7lkq2Hs12EBCK/zr/jqhUWeFFoXcJld
	 m/QvcYgU86bfKg9/GDDxrySPxIo442Qohy/tqLtIsqzSHHa16abzJGMjAktssTAloz
	 sOhgr8V7iZMPzxxRXx8G3DEUe9YtN9rqVYa9wMhJJvQLzA3nozGpzhy0KnwS7xWtuS
	 dvPGOJ9uSkmnLjsP0gdawjtiKAZZ2pA/BhTUYm7+FuiMmXJqJVOJAO0HsI2+IvFrZ4
	 VaiYij8949yiR3PoWpSt9bhMoPOtGEO1Fdolv/AP4q7qwP5A7uLoRFGNYdjHKtjir/
	 vp1X4jzm/hxnR8LgiTkYRt9g=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 7D37F40E01B4;
	Thu, 17 Dec 2026 05:51:36 +0000 (UTC)
Date: Wed, 16 Dec 2026 21:51:33 -0800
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
Message-ID: <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
References: <20261217054630.1711222-1-irogers@google.com>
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
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>

On Wed, Dec 16, 2026 at 09:46:15PM -0800, Ian Rogers wrote:
> Overview
> ========

C Dec 14 Ian Rogers [RFC PATCH v4 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
C Dec 15 Ian Rogers [RFC PATCH v5 00/16] unwind_user: Minimal DWARF CFI user-space unwinding
C Dec 16 Ian Rogers [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding

Stop spamming!

You're sending a new version every day!

From: Documentation/process/submitting-patches.rst

Don't get discouraged - or impatient
------------------------------------

After you have submitted your change, be patient and wait.  Reviewers are
busy people and may not get to your patch right away.

Once upon a time, patches used to disappear into the void without comment,
but the development process works more smoothly than that now.  You should
receive comments within a week or so; if that does not happen, make sure
that you have sent your patches to the right place.  Wait for a minimum of
						     ^^^^^^^^^^^^^^^^^^^^^

one week before resubmitting or pinging reviewers - possibly longer during
^^^^^^^^

busy times like merge windows.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
