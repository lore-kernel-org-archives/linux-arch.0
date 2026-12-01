Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123091;
	b=fC34mcTd0/gx2c7NPDWLIffGViOs8H8M4XlWyobrBruMo47CgCF+nLy3fNzuEYk4Ask+
	 NtQWrtgFb8ED7/94+KB6LW/SNBaOmWHU7gkhCCNsMvF0eK+rxlyMiud76kVbGcBiGiizb
	 t/oRuS4PnRV7Ap+uFFZSNG9XMiZTR8HmjILvlhhnKl3ZYiWYibXkOU9x7MyVwXLuQtzeZ
	 8OGkVFQCHkmf+bpY8y+wHyzag5WdfUgMO1g6xNhGNlZiNLmWshBCH5v0NMxdo9wmWUjKP
	 /qK72qBmTVsiYo2tAMkQheRsDMNMdrILWxnEWwlTurwEUkZsaksekT5oDk5CUFd1r1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
	b=xEgxa+I164Epupq4dKDQUnFDoQ59VdmF6pBkm4HssV4QwMBEjzwPW/EhxCV08T+FFPFd
	 islUU8Ep+RWddzTAU/16spjgm0TJSzojY/+yKY8Ti0uoZ0GusgD/b42S8Abw7g9XzjIQK
	 iwPCbpU1GEZIQWrSkWz2VBIMm7Rt68/8ICHCL3XKzfDXUZ5d7FtqmG6JPl/w7cW1sipRy
	 IhxiySA3Xeb9Ji/zjClfFzZ8Nq/rsLo3dyYasopNkbLa70p92P2cN2Oo/ShkGA5HMr6Wb
	 HmWhVC8KpitWbR3yVZx0SsVT/M89Iirr6gf+vQIE0hf+wTNSV/ug2lhD1LQLJuOvJOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYVgZp4c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 796A0606A325
	for <linux-arch@vger.kernel.org>; Tue,  1 Dec 2026 11:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 796A0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYVgZp4c
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c00c727a21so963175e87.1
        for <linux-arch@vger.kernel.org>; Tue, 01 Dec 2026 03:04:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796123090; cv=none;
        d=google.com; s=arc-20260327;
        b=KkdLv+Asf4OmUa2HRSknSTNlSKjNnmAZSAftJ9Hd2wqcFaMO01TRCrH/xZExD2GBvg
         7ng/HujZkCenj5CZkGttaBZAvd41lpU3upnf5pBfR30AZuIbmw0WlM/SThrx0HfQNSqz
         7Dfj2Dg2vDFNQzLEjLSfNezfAkyT4HBc1z33TU5w4Bczuo6yxwF5b73bZoPgrrk4g4JL
         X9KZPQ/dJKu3nO2OcaV8mEnR9kIVBlBvuEOmQxAw8z9oWQ5y2HFbESxBiZ3XN7dKRq6T
         8BdBShVmGD4uROgAEEToUdWcVjBRzrUqawU0SACINY0078T7NQt6r8kJz7G60W8PaScs
         jO8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        fh=uqQ/5aavnCHxYNu2uVceq3VTn12cx7fNAqJLBtwoe8Q=;
        b=H4D0oDlzUYh1lG24a3RO1Hkl/SfWmr2xKi2P61XX/gLYVaLRL5LrxFCjBYkA0yakJx
         ihRmLFJolwcWBU//+vgJTWJxe/RxE6HXpCyl5+V99t5ldL3294EesD3uff/3qPV9wOww
         XpjrCyf7jbcCdaoBkbIPFIZEP3DFKHUHyWtrbT/ge0w1Pos1M9fVdC6geGNuGKz4cew5
         TSr9KUymTndPRp/ax7Tt1lTVniMNBUZrqiZR+/v6IVH6XJ9pF1tbGkt6zexiu3S0D4Kb
         1WFaj4qfjvy6I0SKS2gG+ORVD+FZgkZFhJ5RtoimqYmEmrGNDCgmnmgY1U9YDigJaxyS
         HGPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123090; x=1796727890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        b=OYVgZp4cuJ4ig8Uo6+UxEM+q/kS5nxFKioaaFBIVtLJ+ne6hLYV9AULi6L0hZlQ8Bf
         3nPExeXQ1BXO14rCRPy4eiQuFrrvbjKvtBgw0Xwx5mbw4+9Mtygi/AXtV6s0ERs4upCH
         Gi9vwmM6AmMUk9Q49lGTXhUB/NH6X5eoUDoJLKopKOL0JRD/evA/XswJMk5cjOHvGeWR
         2DoD5TPVbxlBrY9T9KJNfwVTlaUHyp/cn4ewmndU7+++SchWJCe55lv33dh7We5BX8pg
         KT83/lMZV93TZwA3KerSC7s/IgYTyNdj1UJIj7fgxAT2F+POgcX8J3CzP+4zAjC4UkOV
         KTIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123090; x=1796727890;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        b=CSsd9GV7Aw32KPEanz9bYDXvnnuQ29f4Eca83WBjtPiV8l28OH82EbkAvqHS+gjJgV
         N5BiuUiKk4r4S8j2pf+B08HIxN4AruUZMXRwIeRXnWVfh8FrFylPY0erBCMpMA+rtL9K
         VPjr9tc/LRZcPdE9eYW5blZD5No9JnysYJymkqVZ1CZc6YDBxF/913Tsr9KyBBLRpDKc
         /uf2dJINdJyZPpaalbx9Yylvr6gS0NotoeiVxLQIlNd09dybU8f9X1noWSDt31aiozos
         POECi3bWs86Q9FdMIW7Gmfpkb24ylXNQW1KlfG1BbpWVSxpwcDHDyg1gFAOaJm27yG6E
         6nQg==
X-Forwarded-Encrypted: i=1; AL+hErGYDU/UhMFA7TipgQlBn4qhaW2sR7DQokKFJDTd6WIOoZvYrIgEqmh/FWSeZAkn53A7LOvDRvg3+I+Y@vger.kernel.org
X-Gm-Message-State: APuU4Z+4eZwD46ELvFQA2ZDcFmZVQju/4ZUNRqAQes1kWb3qs+RhCA6t
	zLLpqSe+q3ENfPaavROvN2Bw5p1jvIlvmGDfXIsRR9hn6XpWRmkSPh25x7nM+nwAo9/q6va3Sgb
	xhp7bIyHv62XY0cVr8q5TAAUXwGSDfhs=
X-Gm-Gg: AZFdTZf+IAx1GRMo0RVedBCGF0Rii8Rr9ErlxQV1n4sScBI6/eOyFmuLPFetq/AQJXQ
	JCm8/EuLrz0ZXwzPQzGBvcSmDzHXQGwCFp1FQgtOQdbH5Xtaf59KGZjsVhy69t9zIcNweNHaSwC
	1rfgZCGQP9vuP56hRc41cHK48ku9CorbbamLWpiKAWQRe1yTi+mejXevxKvHmmK6nRr3XLx/4ZY
	kJiNJg1J4WhMLewoqvhkLTSiQPoJv6hqD7vY8T1xNNORjz2AxpfHnRwL2RpwCNw3xXZpgQPX5pT
	k+ZP2qG6sduOTjpfoW0TyFO6JTMKdpF66lXiXsBGoaC1usY5JHud0Tvi4dRO2VTYmw9O6aw8H+W
	b4WqGDqU41flMBtCI56O6y95qO1JMDScb7kUAjXaDh4tW1CDJMotDH4xNRjp2rhtjB2rUmfH3FG
	nC9TvRzFuvLVaF9BuqSG5uMnoIJ9jONOESPU+/0E4YL/tTk0AihahKs8y2Q2fkMVsSUA0qkZDKq
	ZaAkZ12wKuEOe2uoruUr+6UbMyP/1s9oPHxO61tzrNzNHmnLl5aujIpasp87Pwo0t5tQZny
X-Received: by 2002:a05:6512:318d:b0:5bf:d00a:b6c0 with SMTP id
 2adb3069b0e04-5c1bc78eb99mr14314954e87.3.1796123089349; Tue, 01 Dec 2026
 03:04:49 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <20261201042201.3199928-23-song@kernel.org>
In-Reply-To: <20261201042201.3199928-23-song@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 12:04:38 +0100
X-Gm-Features: Aa3M54p7tteeQlmj0a3cSz_K8javV2rt3HujXKL8GOv6GvzWiTCBXxm-Y2L0tzg
Message-ID: <CANiq72=aHwWOMrve4AOH4Xef_fRbozuSxr+i6cpukX32ia7ahw@mail.gmail.com>
Subject: Re: [PATCH v3 22/22] compiler_types: Move notrace from inline to __always_inline
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:29=E2=80=AFAM Song Liu <song@kernel.org> wrote:
>
> -#define __always_inline                 inline __attribute__((__always_i=
nline__))
> +#define __always_inline                 inline __attribute__((__always_i=
nline__)) notrace

The LLMs point out that this would break, and yeah: this header is
supposed to stand on its own (please see the comment at the top of the
file), so if this would need to do something else (like moving
`__always_inline` out of the file, like `__preserve_most` which also
uses `notrace`).

Thanks!

Cheers,
Miguel
