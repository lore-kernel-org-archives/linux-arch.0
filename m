Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032183;
	b=ZlN9w1DjGoEEn3/6czdFkaumu3M7uPqE9w1xx2OL4QN0BR+UcoLXZOV74YnnTsSKgTkR
	 PlWvOd7P8FHVgEheHEv5vaHT9gI3Lt9SNJEDPv8Gkd6YTORafnX9V0b/EUuY/p2e3qVKh
	 3ueK9NUWBcolgviW/R7v2BOebW1+7tgp5RHb0D1Gx60kS0x+vQgCmrqlRTQtRVrLFEoO0
	 dyMAdZb6D1QStVE/4O9Lhu0kIjMAwW0wUnFbztJ9EWp5+TKsCAw5asH5bbaRQ/k/ZOL9L
	 WZD5duQl1m8hbQyE6HlKk7AgWEslK0O/blVIHnAm373ixtGXTDYqrHDGZeS+u5AIgwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032183;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=OlwJyUVXg8+canGSu1k9dL2l9qo/5oejJ9Bdtj4RgtM=;
	b=zwAv5hkrsJogVFDZm792N5QPygp4YEWF2jyyO6a8/9o+teIgraYFo3gS958DyIZeMwea
	 mHeguAJcKn86YTP1bkfrf82Y3s8coBIxjU8G9eW+GcONpEsup5ZlPom4+QztJ/pM/XcRZ
	 tiURbqbfjolNGWn9r5fJBlmS2TYyYTOalGCRfwVSs82m4OmtRgTuwOaSBDhUPWCDGu5Me
	 FKdZaHw0+qwbFWZpUxwwxKru79TNXCROJEXtipuvFSzk8e/NJA4lVletJE2pOMcwhFZ2T
	 Fy9zyaOoN0W0Cm9uFS1aQHSrdS39/qVpyYl8Ct/7cRjchOqVwB/n0azfeXIKhDmcr3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB95606A31A
	for <linux-arch@vger.kernel.org>; Wed, 23 Dec 2026 13:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f17c2d9918so2014811e0c.1
        for <linux-arch@vger.kernel.org>; Wed, 23 Dec 2026 05:23:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032182; x=1798636982;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OlwJyUVXg8+canGSu1k9dL2l9qo/5oejJ9Bdtj4RgtM=;
        b=X+fGtHz0oegNhGT+GGpzQQhwwxWwb2e2zxBQT8OFOMdGxgwV8pBqQS5ZBQx4DtaLpu
         1wACR/2bcr38CgeNpGPzGSGWle9RJ9vKqqYjhK1H9+Gzwk9T1xIFXpDdvf0g7QymduVC
         aydg+6zEr+7FSs/ndc0K7BhP1s4O85RcuatLWQhd99eXN8zSMUJuGdew/WosbbhodfWM
         pkfMr061tssDZ8F+h+l1jP+3GV22+B+ux6VeP7OtQIEGsqUAzxK/OwXvkbc4zj0f2EIf
         0cDj/XUAFaQeFMZJJFe2TWeci875LZX2zOHj5/5ZXcba2BCY06ZEYLoDn68qlYenpved
         b3ug==
X-Forwarded-Encrypted: i=1; AL+hErHOSIissKZ5+OjZ6x9JgGfGgSobZdudB/Q8Ge1hkiXzJYuC6w3Gj8sWQLDhqBhOYA9hOQISTioQXw0g@vger.kernel.org
X-Gm-Message-State: AB4q+uHu7BHiwfrEGwBWJSOLJVPYUJ34BiRYbFQyVip9iA+xkYEG/Bli
	WSjfWdNj9E+0AxIHY567JT0Fb8TZ9090TP9AKVQ2w2z+OinQmtBx8NGY3r1vB3ux
X-Gm-Gg: AZFdTZf4uao1di9xs3k/HojmL3aUq331O5rBJ8AjG+zm+nAQlzQbBjevqxCEVGcKg8Q
	OTicYm7PRkLeZbQYRXMfxOpRBanQ1J3CY8X4tUEUrT/ercMttTv1+BAG63VxZQzBhMbrLPsMUys
	Vdt+SD3xcMEqiRTZaC4gsKLsVtVmFZqMn+H/fo8/CBa50TbGIn4XsVWEshNEaeACgprps3BG3Xx
	/ZCksCXZM7iMG6vXZIEvzxPnpwqAahAg8aJeUH/EvL0LygT1ewNLTV7csGKY9ortfzaztZt2fMQ
	9HgeKxF0VT5zZhwELtcXI0GxBLbSqs5j2k6+87mTIa3Cn/5msIbYQid+VR6/m5BJ9RjzrLiUiHF
	0yVw1mue04CoPOflr01nMigjbNxJVvSiFKlino05Z4ccjM3kdFZK4NltIktgMKVmDJg8+kZx+gj
	XzILZ1f3c3iL2LB1mdr9FZ4tj5krwnnUGPi6p5yqTLZ7jqbSzVCwihOjVwIy49Le+86AbD5Qv/H
	RtmJeLIupvJWkrTCzl9K8UQlA18ZdDlghW2HZTkE/M7/q5Ocr4a5H6qttz8IIoutO/+gepIuAT+
	RHupryvRUtXdLeIIQB5jnqsfg7DA4m2N4qua2WqmT9JpZmuJz4ugIGUlvKGlLaJ++PI1JXJ72EQ
	TvnJFtJrkaL8NoQ==
X-Received: by 2002:a05:6122:6b83:10b0:5f0:42ff:d84f with SMTP id 71dfb90a1353d-5f1f2416476mr1160810e0c.5.1798032182103;
        Wed, 23 Dec 2026 05:23:02 -0800 (PST)
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com. [209.85.222.53])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8e6543esm4192763e0c.0.2026.12.23.05.23.01
        for <linux-arch@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 05:23:01 -0800 (PST)
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-9a369d4d61dso1229843241.0
        for <linux-arch@vger.kernel.org>; Wed, 23 Dec 2026 05:23:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE2nUX9Ki7P5gBmUKVyWBEOvi0vvKdiV09ujshQqqsj1+o01Wy06gCA1/2ztqs/eeS983K8qom0yk1V@vger.kernel.org
X-Received: by 2002:a05:6102:2914:b0:7b1:3ecd:3d8d with SMTP id
 ada2fe7eead31-7ddbc09a726mr1553632137.7.1798032181136; Wed, 23 Dec 2026
 05:23:01 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260818231646.804507-1-wfelipe@google.com> <20260818231646.804507-2-wfelipe@google.com>
In-Reply-To: <20260818231646.804507-2-wfelipe@google.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 23 Dec 2026 14:22:50 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVTqmXLZ-Qa=2Tt0kOgf=M1QO+MLfCgzTEf9esZoO8vOQ@mail.gmail.com>
X-Gm-Features: Aa3M54qW2PKIq8X1gOX_bMMwu8uH8L3GvzEJLg8Kf0z8UDOK2nk44wanzzIIVJE
Message-ID: <CAMuHMdVTqmXLZ-Qa=2Tt0kOgf=M1QO+MLfCgzTEf9esZoO8vOQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] init, arch: make CONFIG_COMMAND_LINE_SIZE globally configurable
To: Wilson Felipe Pereira <wfelipe@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	=?UTF-8?Q?Maciej_=C5=BBenczykowski?= <maze@google.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, linux-arch@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Wilson,

On Wed, 19 Aug 2026 at 01:17, Wilson Felipe Pereira <wfelipe@google.com> wrote:
> Currently, s390 has the ability to configure the maximum kernel command
> line size via Kconfig (CONFIG_COMMAND_LINE_SIZE). Other architectures
> define a hardcoded COMMAND_LINE_SIZE macro in their setup.h headers.
>
> In some use cases, such as netboot kernels, rootfs configurations, or
> larger initramfs setups, a larger command line size is required. While
> for embedded workloads, it can be reduced to save memory.
>
> Move CONFIG_COMMAND_LINE_SIZE out of arch/s390/Kconfig and into
> init/Kconfig under General setup, and update every architecture's setup.h
> header to define COMMAND_LINE_SIZE as CONFIG_COMMAND_LINE_SIZE.

Thanks for your patch, which is now commit 1187dd34054e6815 ("init,
arch: make CONFIG_COMMAND_LINE_SIZE globally configurable")
upstream.

> For user-space API (uapi) headers, wrap the definition in an
> `#ifdef __KERNEL__` guard and retain the historical hardcoded default in
> the `#else` block. When user-space headers are installed via
> `make headers_install`, unifdef strips out the kernel section, ensuring
> the same value as before for user-space applications including
> `<asm/setup.h>`.

Just wondering[1], what happened to "[PATCH v5 00/26] Remove
COMMAND_LINE_SIZE from uapi"[2]?  It seems all parties involved in
that series were CCed here, too, but no one spoke up?

Thanks!

[1] I still have an earlier version of [2] in my local tree, so I saw conflicts
[2] https://lore.kernel.org/20230306100508.1171812-1-alexghiti@rivosinc.com/

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
