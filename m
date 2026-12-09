Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796858081;
	b=oNVp0vJTd6uj9C4KmKGvHwt5CLhQLk5iHIyirkb1ZPdZJTZm39mI0BxzhydJ25nG1NBQ
	 0mCX43MTCCGplTm/SyjgKcP6Si0DSlzu5wfLEu78i+pjvJLNz9Z4lm9p4PX8Z3Yi+i+Tc
	 SJz1jx+zBUHh45cbXDR7mWLeBqtvz4VbK5zh77ENfEm8PTa/nCpFFW4A6KNJlbxXiMt0Z
	 RwDb+HVvpmMc84uT31VFGPtTRbKWXiUuN4ucIQnveaKPZOqiSQo0k7yG4AGkd2dQvdhFT
	 5I8DmwX+d06wOTlsGSF+VgEMIJ31jFziIexL9cGbvG1iaoQwqCG4Om89+eviRypk92g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
	b=V/VL53AzkDZ/g56zUw50eie5L+vNZ5dO0CDR0oVfvh5xah1h6Xis6L6w32EMZ8kJaNb9
	 Xbw+4M2pBA6vNF4LmLoJgD9mfjFI9akz3/sust0LonMPzRnAP3eJ2J+jiv4FojJWde1pp
	 RiybF48nC6pVtes5pvhGWclF0sKerQtV3Ajopfv95Ix3nCjOV92HAyENga5Hqb7MTMFnK
	 i2ZqNdoklAwvFdwtm4Fcl2+Eiy217TVNsvCWMp49Xxx4vaflbmjdVyKBgJbJVuJBFSzrD
	 YACs47ObbQ6ax8unAOVryUiY6ydqGD6NIogRTvGcL7/0Ts9QrqOCR1Tcj+MdsO0At7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsQnFh4f;
	arc=fail smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A69606A325
	for <linux-arch@vger.kernel.org>; Wed,  9 Dec 2026 23:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A69606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsQnFh4f
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so27298f8f.0
        for <linux-arch@vger.kernel.org>; Wed, 09 Dec 2026 15:14:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796858079; cv=none;
        d=google.com; s=arc-20260327;
        b=Skl6b3cTHF08PZHuq/Yv2vqRYUKcOT02HsFdu1Ci0RM6lIQntlqK7ZfldUls2FMyYd
         B+C76nS7/2e8elxpTN3kemUOIzhUFIzRGC0FfL6TfFz2Uji52XHK1abdkSlgniFkjYva
         6zUADEv35oizFYhtf5t4dEvqEZ2XFo1902DesWM9zo/D2V/hqndP16t02iv/ElVXhlkD
         mAZ8BrGrWW2d3DrHT1VmgFaVt1Jd1qqqT9Vzbcy8oQBeQyW32EbbZFYMS4zqF0E4HMQj
         KQk3L913tSbwD2fgw09QESIoH4xqbI7/05tUstruOibSkra1jXsAE2A6Jtb5UMqCIFDt
         5jJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        fh=Ze0b4fiDaOpRP8IFa19gyfMoc+9U1Vk2OdjUKR0rABA=;
        b=gpRRwsK4cg8TxZ4kSLk9MbV7LujWdVIDKiqNNPBd/EsZnJMFWAB5EYW3KpXLxvSFrC
         Xq+FXEIGf53WDoFtzqyOWVEcq+h8tzt2L8nHcYNELPVnn3TkppGxOP4C6BSrGEWbskiB
         4iv/uWYTHRCh+eRgFPZE1MJX/EtvhWWMdVLQ9oHAznS1+/xJoAmgJQBm5gZNOVLELVzQ
         57/zwIDNVJHsmkNqkbybeJqrUNFKYGVE7j/NHZvkpuYeF0AxK1ZKk6dewoiSt5LvCn/O
         rVZehSmMrwUP/SNfUjLyXxeJzmF92IGrfJLTqZdwhJ8orf3vVdYcln7GcgmzZKSas8d/
         6kCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796858079; x=1797462879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        b=IsQnFh4fgYmw4GEqzbBlDtgPuDQnP4gSCh/7PUYeLapjTX1XSESN/dBXBD3cqe7KK3
         EHjCw0B94IDr0aOCPc2aesNGouoeTgdt9WIs1e2JeS+BHOqpnWnmoogG6EcW3pr3gDxw
         AO01I2HJ10o2oBTHgbaQNADRUZBehFNuADLYLX8tEkjlPDE2UBx00l65pX4HzWYkIVj+
         49rPmHHWnC+Jg4ookbu4selYOjzgUMcMPuirUaKHLJ/RRaXyyyEIM/303u7rNh8Q9Czz
         jS2NQKkUHobY1kvPe+HF9O4ldRxKkyhJzbfoIiTNfXCpNOwlrJJF9IgsyV+C2CPQiL/l
         tGDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858079; x=1797462879;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        b=XZWDmNtfSzEQ0b4JdYtZt3NbrZ/UK+yRn7WFwWR6DzGHOpRzHmGOj5CJmYOPAMWPSK
         E110rBeLGXZVdg17LSAu8BLFZ7Hx/OZpJTuPYwQKQLJRy+h+ycIc7KDn2/hroFOgQOzM
         tODkLm/4i6aWl9BE/6r/Sa9CQF8GAinBDHm8U+XNFW8y73m87aR3F9i0WDnRCzRtR86y
         Da2HPYsyVuIiEgyR/yAx6lqSzcT/NawTxvHyope3ENITDuXaOw/RSRaAKQbUlUZ7LAXD
         uYWFuj+UAljnRT/dq9M/M6sVYNhzJOk4uKKBzzoNAfVJper0QzfYHesQpJuaZfwo1XZT
         Cngw==
X-Forwarded-Encrypted: i=1; AL+hErEZ3FyVj9OmmaeMhUNhW+VEAh/xMAkQSal2zx+7RQ7RfVVItuD4sDtrQJ3f6P3BgO1uHD9vnKuyqW0F@vger.kernel.org
X-Gm-Message-State: AB4q+uH/1dLpCLeUjjsaozkCuQ1KIAwMJ6qUyqLKu7KcJnec5b7vUEbf
	Rhl+sR7kRjUgRx79+nFlye/hSxqsg9ec4gtI0d5/QnBB0z1F5xmSlO5Ff12/Y40Mfmfdho7xoDJ
	MIW/J0T+Wks5oZBti5hHHkcEM3OKkaUA=
X-Gm-Gg: AZFdTZeM7za5akOMmT9U6Zzj6P/6QTRjFOfZuUg/gv3uW+9rfpd6YFJ3xtixIIwNN+y
	rwyzBXIqwDnP1nrTrE9pnHtu5zFfHX10ic+2nogIehO1Qj71VhvvnfRubmQyqc6h0CVRdXRYAFA
	j2a9YXcEYTd6VGeY8uPZrr8Jo7375e42DYd4L0xj6k4H3mXzub8ijlJc5eZ5BCWzb3UZgndbtC3
	/j861bxLQQzrgPBeoUxVreRRfRpKOxVDhH3vEF6UZRgpx5QQKL6lbUlmjV3asCT8T1HLFmt35nw
	DIRGH9Z03cGvhJpa96Zu88roxuwJauKAenNpnBz2nElWMMhCId/gpgc9ZA2UXlR9QIvLkV+nwBd
	lqE5X9vOog94jIpUrebeCiBxMqWigBdcsYwSuwe2d5r3bM7d+uhB9ROmOYdDdlnuROSAN6TD+Lk
	6A7btLURX4NVOiskpqcoZP9Fxb+rZhyz8Qu5e6Tys=
X-Received: by 2002:a05:6000:3106:b0:4a6:a5f0:be41 with SMTP id
 ffacd0b85a97d-4e04a82cc13mr6640890f8f.54.1796858078930; Wed, 09 Dec 2026
 15:14:38 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
In-Reply-To: <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 15:14:27 -0800
X-Gm-Features: Aa3M54pYp2FMtLyGNC2mWNdFX6kh5z4cPmZmedsrUlsJKQxy6A8NHh7vt2ds3y8
Message-ID: <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-modules@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:17=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@oracl=
e.com> wrote:
> > Since this extra BTF data is not expected to be frequently used, we nee=
d
> > a way to have it enabled without costing much system memory. We use the
> > same tristate approach as was introduced for BTF inline call site info:
> > a new "vmlinux.global" sysfs file is created. The data itself can be
> > built-in, or built as a module which is loaded on demand.
>
> Let's put the VARs into .BTF.inline instead.

two different data sets for two different use cases, is it really a
good idea to lump them together? I'm trying to understand what's the
really disadvantage to separate vmlinux.global set of BTFs, and I
don't see much. why not?

> vmlinux.inline is loaded on demand already.
> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
> The kernel code doesn't change, and the next kind of debug info can go
> there too.
>
> Also drop DATASECs. kallsyms has the addresses.
> Without the offsets there is nothing to dedup, nothing overlaps, and
> kallsyms can stay where it is.
>

for static globals name is not unique, so having offset/address would
allow to disambiguate them, no?

> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
> The name .inline doesn't fit then. It's new in 7.4, so it can still be
> renamed. The diff doesn't do that.
>
> It replaces the whole series:
>

[...]
