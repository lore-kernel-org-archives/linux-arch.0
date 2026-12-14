Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258782;
	b=vDx+tttmJ28Ez0vtY3e1jExlNs18L3TPuUeOBNXtRnJrM3WxWaMdty/cCGHn33obr3Ov
	 9rLaqdOvEUpPGi0F+p0c1mmU8aIYNSu5WK2bipsXXRpBYXf4htQf8vdLDV0edgJ/9Xjpo
	 6uLWLmActHfBnoIlY9QnJv2/2yVOIs0fLQgcjF36D7WL0rWBo0s45ugzFI43xUsZJVd4L
	 EYFr9yEnDe6CqW4EDBF76dTQ80T4K23/DqBadlUofZlHlo2ioZUaXyuvnOdRNaRi3BkkW
	 A0R8ApvfPvwNPpViWZ1PrDyniMMnu75PZ6wKzMYQKuzKd5SlJpDP72Fu8ZUZYlUmOyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YJUBz1wsB1ISE7xZGR/TM8/TbT/W36j+7WrdNBq8ZDM=;
	b=2ZTUlSxQ1sYeyU/YJX9jUvxzhGUfgYJgelbQzDrhvFpeIsIn6EBGzm8ls8PZosn9EoNI
	 DxHYxqL933qlTE5MMQgBW/cq+HL6jDqXUvVBhaBKOqHE+29Th6G8f/4nO3fTkLhmkNlcq
	 zYu1ecj9RccqIQ4kP8RUqlT8ICOhGjsEkYeCrv+PM4ZttKWZkpiDcRWgkgt6s9gZClcTM
	 fsxqSKhWQKiPqiai0d/ZqvEkTmzB+Fw8sT8zj2OUUGp3EDMqEhgdpCYxNvVS1VIvLH65q
	 2Z3A7A/Y5Y2yB/6zGQ3qS5hecf+VJgD2lcBiVHqWJsYJlsfGvj6isJ97A0rpn4YuA4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuBP4K96;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C64EA606A327
	for <linux-arch@vger.kernel.org>; Mon, 14 Dec 2026 14:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C64EA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuBP4K96
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so1475533a91.3
        for <linux-arch@vger.kernel.org>; Mon, 14 Dec 2026 06:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797258781; x=1797863581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJUBz1wsB1ISE7xZGR/TM8/TbT/W36j+7WrdNBq8ZDM=;
        b=SuBP4K96YvdqQ/9LAoptOaCSO0vSSNOBwSPJceWfrEIAAQSGcuj856PvK/q9LcNB9I
         QVlmDufUh8076wfR7+MaH8KEXfgiLVbhbbAePwQDHjPjj4Wy55q+dGRoZNgEo3B6WxLJ
         WdeRiwYPfvb5J5wqq6Tjux0uMNqiHe/R+caNhVZXR3EEFwsNEbeC0VmKiM5Fp2DvJdH3
         Aw/uzjM9iBF734gK4x7P5QPg1xQDpEnUr0WDSAsfu7WKkoCVRaARDNdvOU9hDpFnABbT
         ryAceGHgSgW7frpR5i+07ISppidxP+S20qqbszxCjmxvuFogNCzuG5rhzs3zlErVG5Wq
         hfIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258781; x=1797863581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YJUBz1wsB1ISE7xZGR/TM8/TbT/W36j+7WrdNBq8ZDM=;
        b=NYores760GRqO59pFfT8E1bwFBupU7xuNHRYFUVK5zeeVXHCWfP8+6qX2wEZH8FSMt
         TuIPUVbm2C/kbizBnsK4dDdhF2qWtjjorwaNB0D9brKDK4MZ72b4hunc8WrpfWxxoFZr
         NjmIPa6uPBj68iiPvy0FsZHbLQ2bbRhwc6MgrDmN2bLrrPVS08obVrXHm4rMMmEKrNE7
         7vXsoY+PPrbHOAy7A/Fq7tc8hajJmfc1o9FxIgwV1tsJ5v/daj1vB2UsPClNeJPlmMZW
         M/oYWQcipMtQa/U+4ErgltYeMfHvBrU6zKT7mlNJkEDttAzWKimMaHY6elPOX2t+K0FY
         Xt9w==
X-Forwarded-Encrypted: i=1; AL+hErGFYI9NqeKHmpsANu/DSjOo9HQHgxqyfK/Gnu+clV/dJxBcnAiNIcfju8N0p7cI+RCUrU35W3TAlo/h@vger.kernel.org
X-Gm-Message-State: AB4q+uHrBkdtYCno2PbYIzZ0+dAq1ouchqVyIu8zcjtNmRjA6SodGEmt
	bQx/CY7q1CkQzVfxjvgVrOwbptwjBenite8wyz9r0g7CA0UKpAyy7YpC
X-Gm-Gg: AZFdTZcyHDoCTjDAs45Mk9sAKlCytnIAKWHYtJ547wE9Na2/hLwVW1doyWeyWN/j1d5
	jfAGxyzyXmCuFgkjX0lfMn5wRTyY/c3T1M9M/+Z2UVvbSeF0ABe5RsYJiEeNRah0uJzQQrUFktC
	bS303QFa2E5fzDliuKONN/Hruomw3Ti+pBB7J6hHYIOIRO+mUV2kK709aRI4XWpLun65e15RdEJ
	0NYlJIGQVUAZGy0ZE28GOcqYWtM5j2vft4YjiM8qc6f6KsRIkx7PEGg/si7SB/eWHHuB4lktRMC
	CsPYYaQ1kG8DqbUVN4cp3NiF8kslzysSm0Ss38PL1jt6EVwMOLwU3qquIFt3WBNHBNlPJLzEOnv
	5YqPD3ixnBtMu+iOvw7gzfv172wprpFikHzM72BPqL0+vLQyusfpbPA8h1RAI9hsPSXOVg8FvLZ
	nZ1T/azi1VezzvfzIwBTUPPdVMQ+J83pkHs+5Km/pmvyeEM1nd0Y8qEVkjHtIIztPgzJAKVqD8Z
	45CazL3GgkUwQRjRj4Jd34ZhN/naoi+FX4DSnyB9O+RicLBt3sOR89zLOjFcB7xj+hcXkjyPmS9
	pfNB1ss5yKEUd42xENoMq338a0aZ/pA4QA==
X-Received: by 2002:a17:90b:3c81:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3b8e05dffc8mr4961110a91.11.1797258780862;
        Mon, 14 Dec 2026 06:33:00 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc431b44sm10744654a91.4.2026.12.14.06.32.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:33:00 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Daniel Palmer <daniel@0x0f.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org,
	Finn Thain <fthain@linux-m68k.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	Greg Ungerer <gerg@linux-m68k.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] m68k: bitops: Use the builtin __fls() on 68020+
Date: Mon, 14 Dec 2026 22:32:45 +0800
Message-Id: <20261214143245.246601-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com>
References: <20261213072819.2694518-1-shingekinocore@gmail.com> <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 14 Dec 2026, Daniel Palmer wrote:
> I boot tested this on 68030/68040/68060 and it seems to work.
> It is a tiny bit slower (measured on 68060):
>
> Before:
>   [   66.040000] find_last_bit:               129455001 ns, 163993 iterations
>
> After:
>   [   65.960000] find_last_bit:               131886874 ns, 163324 iterations

Thank you for testing on real hardware. The slowdown may come from
the one extra instruction in _find_last_bit() from the notes, if you
built with GCC 10 to 14.

> Tested-by: Daniel Palmer <daniel@thingy.jp> # MVME147 (030), LC475
> (040), Amiga 4000 (060)

Thanks,
Tzu-Ching
