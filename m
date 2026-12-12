Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053264;
	b=s6/fk22peV5N5nWSyTuq3GeSb8i7Rif1gRw5NmQBzWVHLDmP8ajBrYAPmn1DG32sDQzU
	 um8AxSk/tPIkqA2gWO0JAEyxe2B4k8hzSlpTz2P3eUtp+AoXvKLz8XoQhPGXqif5podcw
	 YHO9NNLFujBH5odK963aHOKETnA1kue80o3ReyINqh0/6KoSm8+I0svMTCci5m/hVpuEv
	 thg64qeFC2byDAJE6lOp2LhoHuMK87yVDkOIMAz+xPKCac9mast/vIoIQwZlhQiUt6iCO
	 k8/yiKt2LtA326+nnNaLIus1CaKO+UF8VLhyOU4c898EhwSCfyL00f9+ndrmSEvk5Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
	b=NUF/8lUaKyT0eYx/GbKKEhkyLnyZw9QjTQKf4QYSjVJom8cRImID8J3ZBM77ncVq1zR5
	 ngiMAMKlyVZ8jorOGiPcQVqPdfnDmfTNhD7xT67v52xNekJTJv72Tz6kW6j3z1J6Ztjzh
	 A6F6bH9Z7DvEMI3kR2FV06XrfvX0r6P/b+k6ax/aGn6W51E+1+PtAjNedtkuGtZrQkqnv
	 rA5UruISF9+1XGM1RThoBlmZbS5Zw8xCzEOwmTPD5o6+iMXBmoOPvBux3u5XgDBJkGw28
	 gKEAUQ/ZaqY29L5WssskVsamsu4BTM8sMCJQYpdDVqagj7+3y5IckMVK38Sd5d1m+JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bb9oEZCz;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3421D606A327
	for <linux-arch@vger.kernel.org>; Sat, 12 Dec 2026 05:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3421D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bb9oEZCz
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso1073848241.3
        for <linux-arch@vger.kernel.org>; Fri, 11 Dec 2026 21:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797053263; x=1797658063; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
        b=Bb9oEZCzCeeGW4clIevc/mUBb+0HgnQDzj9t3EwtLqM73vpohP2LJcetCp91n+1BXi
         7hMhXzCy4TKmhW38YzIHGUMmfXRO70HBbe/clHA8Dt7bKD3upay9oNO9NVvJbA2ikwX6
         OLv1N3inJS8bE02c1GUihBfJhjnEuaNuJXR8nrZ2KPzRIbK/kUuEhpqxA+mOZNZrTYpJ
         Kei2V0hGq5rujpsdSZOj82JrpBtOAfofy5zmFXLoVPTEpykDGCxUKjc1xmyBB8mmuPX/
         UcfhG2mZZQcssiKCg0pW1foV9RkKxCsuhMcw0XoeFfLiMze1javIsl0pXI4ThLUlEnIc
         w1tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053263; x=1797658063;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
        b=Ci6ESdU6UYW51MJyCvVvhJN5YMqAkUeTnOhfqPul7nZZzoIRgGiuXS3V00UBRhkFcV
         ScbKTXSLbhBJZYeepBkmv6ksv32GnLgFE1xjXVrWLPAMPby+O05qWId+8gcmT0xUBxaz
         JDaRyXp6SAO2w0YvL6dY305yLluWHo4kRRHkPPV5gbw5Ha+p5viLcBZWSnWQLW/7sbJ1
         E5Hwqv2izEGsW+vmF0JKmMFPdiSu+weTZr+NntJQLwOqnl7fZyYyL84Hj+XHdv9IkMyF
         N0dUhj0UB/qxawSKCOVwXsAK+swW7qZbjA48IT/z2kiiqpiQzMDKZ91kX3HGRHRKNY5t
         EA7A==
X-Forwarded-Encrypted: i=1; AL+hErE07AoPeJGHJ5Y83ONklwrTcF520A7gkRf1XP67KiyJkPWFtYi9aAlkWs2Jy/6WFkkGB5YATdqRroGw@vger.kernel.org
X-Gm-Message-State: AB4q+uEIcj/riYZ7VkuH2qfn0lolqwFe1egSonx3bDuvCQQw9oJAJ8x4
	wkWA/H/lG3i2Z4z6vTcRup38lSQdpkrSOHd9SdT8g9kBtdnVMGFuhox5
X-Gm-Gg: AZFdTZfK/lyKB3E1kpcW5xca+pDR4yq7T/Etr1Y//TfxJZ4nqWhzmlntAC8gwpIZVrQ
	XlcuMgfVknyaAOWTxv+i2TKvQ8LtktGkpBUKORjnUAtkDsx30XI1EUnd2zOgrYo6bI3xNBQhUbC
	5t4A893JHpG6uofPJhmscgFwwGNe27qLHnHNcuEeeCNi90qEqhjDTO0rnr1MnE2PROW4+gqOFkI
	W4MtrKUkALAQ2QKBBJ4IL2jjwk+DeUA8cheN7VdOhLX0X7ZOkavI3Qf/LPF7tfYMkKkoZpcn1js
	Wbq18K52UjmclwPXgS0v2Xwf+K7CKhUGGwsJp6YdIRJMsNtbbnMqCffnjmFlZfVtN/VsuXwpp3x
	OMzOO/rFP4WJeLmfXkzvkY4ZEW7w+isNHXdDWtaoHjed8Is1zLl9jMXJjLmPDVnQWLZ24V9vFI8
	d4eDtGBXkIBDPHfIgoFlYyETVyecLFF5o1+AUELWRXNWJ1FqS8WhR9O9PaJ2yNa/Jc9agXtoXHD
	xIsxwAvZrAh92kFJmTGFFgDwRVP/1Yv/bn7pFvmuQEX3Wn/y1kDZHB3rTVNoeqffrKjdqUnruK4
	gFi5OYomqd3lCRXCBjR6RK2qmdVd9TD1VrK9fHOAiJKZVw3dG/C7p0IGqiJI9Rq7ZxEI5EaQQ/V
	aBc0laKx1/7B//7QtBNgBRC1QI9K0Tj6IEw==
X-Received: by 2002:a05:6102:c13:b0:7cc:2712:caf2 with SMTP id ada2fe7eead31-7db8e17bc10mr88975137.23.1797053262967;
        Fri, 11 Dec 2026 21:27:42 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72d5b1adsm1837449137.4.2026.12.11.21.27.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:27:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 21:27:39 -0800
Message-Id: <DNII7QHCS1SP.3BDHHU8GJL9WX@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-arch@vger.kernel.org>,
 <linux-debuggers@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-kbuild@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-modules@vger.kernel.org>, "Aaron
 Tomlin" <atomlin@atomlin.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Daniel Gomez"
 <da.gomez@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen" <samitolvanen@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>,
 "Song Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>,
 "Tony Ambardar" <tony.ambardar@gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, "Andrii Nakryiko"
 <andrii.nakryiko@gmail.com>
In-Reply-To: <875wwz4oxu.fsf@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com> <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com> <875wwz4oxu.fsf@oracle.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 11:06 AM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> This was my approach last year. At the time, the concensus[1]
> seemed to be that adding global variables to the core BTF would
> be too large for some consumers, and the extra ".ko" approach was
> brought up to solve that.

> If the concensus has shifted, and we think it belongs in core (with the
> option for embedded use cases, e.g. Openwrt, to disable), then I'm even
> happier with that. (Ccing Tony from that discussion since he had chimed
> in regarding Openwrt).

I'd go with base btf.
keep the kconfig default n. Then nothing changes for Openwrt.
