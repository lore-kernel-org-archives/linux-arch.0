Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796301456;
	b=JvyinC/79kM2K/LtyHq81COJifwpLqv3i4Sh7YCChgNPm7rFv0rOa6jt+QrM7S/Vvdy1
	 hnNm0Jo8nd8iK1RBs7NK2TKC74wmh60xD56u1ZkF2DzC+LLjVI90E+1n4q44VOW8pw4HY
	 6PDs0BbYtZQdCoMuSwFEqV5DPPWlku2ZxxBvrehm2nC8uWwq/nubonLi469afeukXcOHk
	 oQCoqL8OaPqTO5puA7D1UU51B+TNm+R2ZpW4/WtGXhTLP3PkNwZvSnUt8dB3yyVYUOawa
	 pwm3ynMpKxSXcbyRqU+RgAmEr2HHIxsI/YtvqwAG4d6XhC8v2Vl1UoyqeOna/SVrdZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
	b=2G+z/nOoSc0QeH848gXM+4d4360RQ3NwBjwMQEAv69Lc7Qm1ZA4u3hczcf/xycyciLrL
	 uLXobienE8smBp7oSiiAyG12CZz1d3ag7kY5OVrG+8mdS8tvCuetJ6eSpge+U7Q7adDZ2
	 oSCsSxuUNW0JTz56WxFSOQ6xyggWY3ONlZCm0iL6SPnTxRmP5GXDFt2gzwpXuEHC6LkVk
	 7qBYZStHXczx/t3tfB3klmxsybWKx8FHfuJcrSDsKy7terfBLq5ok4aOqnc3oxFZ4gzFb
	 QajjSyeA7p6PoNWapD5t/YmTcGlVPmjPQdN4uOVeAQNgW9MmLts9OVl9uUNIxFOh2Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Erudtu1E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7F7606A336
	for <linux-arch@vger.kernel.org>; Thu,  3 Dec 2026 12:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E7F7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Erudtu1E
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8629ef48703so7641540a34.3
        for <linux-arch@vger.kernel.org>; Thu, 03 Dec 2026 04:37:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796301455; cv=none;
        d=google.com; s=arc-20260327;
        b=YxDCQf6EXIhzDsBQKRGaQ6EbRXyCzuZYilGADmEGSNKJhTM8wFOTdX2Om0tgFxHN+V
         uSRl1HNMM3dbvioyqq1yZ/PKc9XKfaVvcYcUxnA/6YCq0b2LlU+8fLGAwocXfgNY4j5F
         og2uOtNlu5OMFreuyvjrVBCCW54hJVZlW311gRYusH+Y55gPhNM7Tqg95W/ulIS8chns
         yOCf8eKWpsbJoKv0+8mIdyHj1KMZhjqMhtXLR26U2bGqWiZJRgcYPiblb2CAMDIrVbt6
         fzgMJDxhMfau2pGDhl8npBWA2/ks28rhBmCcKRe3AAkqxX5k0f7E7HwHJsq66GeADygJ
         LWIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
        fh=MaarKqriXJa2hTyjA6ZzZKpI0tym+VvHtYy5u67jZE0=;
        b=a0+87tym3xpvJ6i5rO/uWygEUDSuF8rE/Dr1/DujM8vIeFaNj2JhrLAZEB/oMeFrNZ
         Q0hYm0BTQB6ETP3fCOL+6UutLVFpXBldWa20375azalyo41OJ9B+jdzSrmVNiNFNqnzH
         RrIcYk1dLwCbwxdr6wxFJ0ChJd/3LHVLRZw1jvwNXty1ryd3B0HIj4GEBlJQMpYa0LAt
         08/9vSKynCTCtqcHvMnCzM7WkXDcV3Khz/o+SA76y0pLPZV/8GLUGAMSnV+j2m8EJldw
         tymYmpTcjxmuyiHDGDWitCsp0hps5u5nXhTVPBrcDH+FQr9KdlEVauUy98GTOzuI3gqa
         BKlg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301455; x=1796906255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
        b=Erudtu1EMx6ehAaAi3Mst2vww2YSBfl9DOiG8E0a6YQMMXsQ/kiq25MhzJqijvzc6/
         iiYe8gkVf1enN7N5yazdRuEZAsM+9xsACb3Cs8qcnLohEF4qdIXwBEDaD0A2xhGsfxnD
         Xjym2PrH+/cSpt+DPnOVhdxEX+ziQt50FUKAcwp/sCZgv5N2K98hTNMyu8m1LiHWs91L
         12nRyiZHbI9993+YeAuqiJef5kwJUsIlJ3jWcyQ/ivHEA49pmyZcnODQqnpdzhVVJlQU
         b8SMWyxBfGRnWNSesILlyIBaj4GbGAEBa56AVWII5GbIIuigVjfbH+kjfsVdBMQ6XJm4
         e2Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301455; x=1796906255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
        b=vOdZhfI2Kq5t5yy87lPHm2Oa2fvLftonwekG4E/1QwMhM8C7qV+YRtJmgmi0wjgcGP
         kHMVZxU4zfWxWHoIs4d//o0WWieSATZ/TO3AjNCKIoZTdObwjbAsPW3nJge66tRFGikx
         V+tRXmRSQJfft6/S+15xxTqgj1TnM8U6x49r2sVNZA8jFFH1Ls8WvnBj2pll6T0RlzvO
         rHXb507roA2cejR7OtgGfhDOENFOvqbq1xnS1d8sOkyEsxj1vQbST2vaZTZMizeCXaGZ
         fVhigdb1SsWt/jYs2pW8w09xblk6hQq4g/qrpIebmFfrch5HK2Ci3osFKSEsPKi1TKj8
         4CKA==
X-Forwarded-Encrypted: i=1; AL+hErF0Sil/1vbotiaIFHNVYzHslcAbl+MXsIZJvZ4uE6ZR6BAqXp9PJIO+QHx0YLIbENhLpgfhFhx/F67T@vger.kernel.org
X-Gm-Message-State: APuU4Z9YctS5ws5Le5IibBgCYHedKMG2WVny4OaSMAHymGRw6dnynlIC
	G1e1zsti4ydQ6ZS7KftCl/SVVXcfq6ozrTNoVvHZhjOUJV53tbHjdYnHur7ZTkzS8p8GJzjupQ7
	K+lS35w5nowAODVlY43GEpxCvIWk7bqXfUTYUhS711g==
X-Gm-Gg: AZFdTZeKRrSvEBUQSYowvLJh1wfuc3V8tjsX6cZ/hLBZQhuFMUjFusDyKJdKN6oA54Y
	2Ce+aiCXTtu7cpeGmEoA9xcrN40dxeEEDBHIEFPCbiHlgG51+co7G3zeZXcgqo+RjJsxNHILrrD
	vdpnuEw8ttdBRcJi353uV7l2fmekGkjtoqEZ5UINfxVAFptvMj/vFTM00peMD+ci76QlrSHmhrr
	S+ibT+209OIia1WvzVx+7FLiV4l7uhtS2uJ4G/wAcQwD32vNLod4j3rFGau3Mb7lU3dXsUmKdnj
	bohhi5DXEN5bod+rFC5zYcWpsZV59Pkou1DUKv0lAmuQUwdN9jgwf2rkpNB8+u1SADIy3bY4dXv
	nxjbo7vej6E6cwsBg0YMD8Ah7mPCOpaDoAD2+QItOEgdO
X-Received: by 2002:a05:6820:a510:10b0:6f7:b0e0:63c3 with SMTP id
 006d021491bc7-71b3963c8fcmr25482186eaf.86.1796301454887; Thu, 03 Dec 2026
 04:37:34 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112104149.38589-1-cuiyunhui@bytedance.com>
 <20261112104149.38589-3-cuiyunhui@bytedance.com> <20261112120248.5c8265e2@pumpkin>
In-Reply-To: <20261112120248.5c8265e2@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 20:37:19 +0800
X-Gm-Features: Aa3M54qbBZk71V83Jj3YVDOw8hblWK5Kf0VurdnZnLULpdPhuRXCkt7qI3V89hI
Message-ID: <CAEEQ3wkJijB8uV-i92ek6vaZZ4TTfpbUYJbSqx-=m-NPaNTeHg@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v10 2/9] riscv: add infrastructure for
 preemptible this_cpu operations
To: David Laight <david.laight.linux@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, 
	thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, 
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, 
	debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, 
	menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, 
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, 
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com, 
	justinstitt@google.com, qingfang.deng@siflower.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

On Thu, Nov 12, 2026 at 8:03=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Thu, 12 Nov 2026 18:41:42 +0800
> Yunhui Cui <cuiyunhui@bytedance.com> wrote:
>
> > +/*
> > + * Mark a region where the per-CPU offset and address registers may ne=
ed to
> > + * be rewritten by exception return after migration.  The three regist=
ers
> > + * must remain distinct for the whole region.
> > + */
> > +#define __PCPU_GPRS_BEGIN                                            \
> > +     __DEFINE_ASM_GPR_NUMS                                           \
> > +     __PCPU_GPRS_ASSERT_DISTINCT                                     \
> > +     "li %[off], " __PCPU_GPRS_VALUE "\n"                            \
> > +     "sh %[off], %[gprs]\n"                                          \
> > +     REG_L " %[off], %[pcpu_offset]\n"                               \
> > +     "add %[addr], %[pcp], %[off]\n"
> > +
> > +#define __PCPU_GPRS_END                                               =
       \
> > +     "sh zero, %[gprs]\n"
>
> Those are quite nasty with all the hidden variable names.
> It wouldn't do any harm to pass the names though.

Thanks for the suggestion, David. I'll update this in the next revision.

Thanks,
Yunhui

>
> David
