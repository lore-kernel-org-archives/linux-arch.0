Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796599664;
	b=2RBlmIwnDGuO1rxJA1J+etuDrrqahFzGwp7uVXy2Y9GElfMxTkLmR8KtF2K5Os95+m1u
	 nPi5Gwm+XZNnWX8wB9iS7pc5A4WNcAygd8KWbG/lTK4bjdewujNP7K6HkyLYyJAIvGhn/
	 WRMLjwvwQ0UiSlbCLGceCwyCwmh0s+KOgS0CAkjT52nNOaSlJV98VD6nCGGRawmI7v2ZL
	 xGwms4sb5XdduK2eUyUk2YddUE0ProKfQT/IEipwVSNZcB73R0PvJz3mdnaFArHCg1f+T
	 iM8y9r7kpA66+rn7SMpstn1zWhRDGXF6End7KmORKqjZl2QPl5FgpfpTZxZ+zxEBzRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QI75W9uhOdHS4Rp19+mNWYCAZZGA10XXPwjfDpcohfY=;
	b=BPh6OZot/hx0hPoYW2en6RI6WCiDHyqHZLgg7gJPncWxp8a1hH0N/JbozlLAitSmLNU1
	 rqlBFnIqJGWHQtV0pmc+KYqMWI1Kkk/yuKtcg4Noi8D3fKp+s2WtRU1eRTTZ6UJ958pzF
	 /QrzYCQ45idCEMc7dUEK7PuMHwqFZf8ki0GUvuyeW5wuZeLEV1omenlKRp/L4Xfxp1IYr
	 /srfGfBCisLjsP57nntE46uD29PXrO0rXPbItiVUM9BOvg0tbedSOuaOENSsvN6zJezHq
	 d5AHF7wpwGTntfbGsgo+G1cNrNeo/b3XU5ofKdGwFsCM4/QxRLhV66a/mYUuEEwc+Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVxlEtGl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B75EC606A321
	for <linux-arch@vger.kernel.org>; Sun,  6 Dec 2026 23:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B75EC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVxlEtGl
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c527383d51eso280638866b.0
        for <linux-arch@vger.kernel.org>; Sun, 06 Dec 2026 15:27:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796599662; cv=none;
        d=google.com; s=arc-20260327;
        b=kPGRXuBNvBuWhKdZ5K/Oz1gmVZiMaMLWvuqn+PS6UCzvp0sYM4hOLdCKI+Ed4mM8YU
         ziXsxt54kXBTSjZkiH0iltSTXbaUVAbNVijvfzoXFNU45Pb/lAkC9K0zccnauhp6LKBD
         daZL4CUhEI3vBiwcozN7Yvb2PemzDznkFVEEaedlixjNDC/xzy0pGoXUcPd6qndj8IVT
         /VYl5UEtBOZlRa1b0M48LymKfR6NOzq0YUQLjuBlOI/Ck/JTqacRG0efNQoz8MCLyqzk
         OlN036rGH4nrPDeq4bGWHXVi096a68RzAvoURF16CtBb1UbqllelI/F3oMDRx2hAyx9I
         BWIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QI75W9uhOdHS4Rp19+mNWYCAZZGA10XXPwjfDpcohfY=;
        fh=r62DKGjabiwvlqZEdPJp/p/Wb4rAlQjtiqH+uPonjpE=;
        b=k4g2ZPXuKfLrYgZhpV1wOZkaNN5J7Rvd1+S+q8HvGWecgjtYCnmKDPsR3dmv17zEEI
         4oDhic91UBv41nzKwOnWFRBIUQ8q26E7QriW+Mtqw4MjudCQbJY0CB6lzqFo4CvFT1+g
         ucw18ekOtBSxFalv8QrqYYlB48PTNDZbz+/et2qSD8Zjj3WTZnY/MqDTEDrfsqNseyFx
         s8+Ci1mBHXNh2ng0ktZ+hAObKFqbk0SG1wLprwSm/4m+ecgSQdnpgwjyXzdXO3e/e6hD
         dd9AhHwvGFajkKMwzxQ98gNawbYFsmjI1Ug5HogAMoySV15XX5V400Ors5DAT89/RGL7
         QrAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796599662; x=1797204462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QI75W9uhOdHS4Rp19+mNWYCAZZGA10XXPwjfDpcohfY=;
        b=nVxlEtGlgJm2bNnhgFM6w3htkkTH89Tl53qWRio4ljQ3cHGGXJwUottXVCvsMXZGjl
         +ar/ocpDnLMr4pHZ4WcHyxWqAqejjg7UGVFBniuyiAGodX057yzOWrSJkJDhxREB8+uT
         HaUEM70byC3W0x1c3tvBUqpzatrVHktcBRKWtW/qVr1WXb5Ny3kfQpUVFvE4Zoa0Mvgk
         KDMFOoeFC9qPv2VrzaOG9ZvH+K2VFdSon09gjm/1TfMIFX7Qnje2Pe8D+nL/KkrmjBQr
         SZyZZACipmDcmLDILkThhHtJdb8rLvUlcl8DBzjUWGs50mRM3AUj/Kf+UMbJS2noCNAy
         1dPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796599662; x=1797204462;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QI75W9uhOdHS4Rp19+mNWYCAZZGA10XXPwjfDpcohfY=;
        b=q0gRyOX1akKP0slcGJhT33Dj6gn4oTzbfPw1USmfOy/Ru+UcEBKFSXrJbUoE3TF+gL
         VFaSRfPPUgrE+N8mTGf501fEAng9XypKfeTKaihc5l/GYwUUlCQ4CFpIpPSX9xZGRxDS
         OzRYR1FYHErAUpjdGL9ckE2U1xjycOurJ0HrtQtZt52esv9BWdpEqFwdRS9gpc/TtBjI
         OAmm4YbNH6l1fFittzu/Oy1PtNCFm6rcGhheLrNIzmva0YUSCXt1bKOk1VaecMIbLQFJ
         cag+bie8j/55VnIL1rluhv3DlPHhF0xCUdxH4xkrqMb9c1duYzRdLGaK+7LqDIJFnzQz
         T2vA==
X-Forwarded-Encrypted: i=1; AL+hErENmNXyBk6OMINbKGYGAE6gTIVP/+1fnkcpgve3GOPnmKf8BJ67ejYVW3+HFnvdFPNfDcNr/iTPak4g@vger.kernel.org
X-Gm-Message-State: APuU4Z+9ZHN6AjZfLA5HftfJAHhEnSr6UcGOgNpe7qALj+sedHhHDr6H
	j5NfeJjQrdV0CFrf6Y2LGxddC+a7Jm6uCfPnAN3cQK/XzhO6BcLlLU/IOaazHdf2urHdKFSfgXs
	xraXxvNxxNyUvRPRqaNXjpLBDfPWuXI9nu7FH
X-Gm-Gg: AZFdTZeMpijgjkGoi3dQL3Cm9lT5mwOdyeaOuwtkaby17kOiNOek1WP1f5XrQhpJ1+S
	JE7vs7tWN8cmnSD+CpdLfKb7rr5LWAusx7gdif8MO1JYjXx+EJtnT6q7hlQr5Gvmt0geFlpRSPY
	3PZgdAdlICXFwR2baMp7IQvAEDNbiczIFTN4wyPiGk4pcDplMAvr2t6LsiALJ2hfq/Nye3QzJgc
	FnDE36bcoKZx14ILYg8NJuhnTerx2QdUGh3tbJZRr8XyOemFq5pIp0R6DjpBDARs0Moqv8TaR2e
	O2D6HVc8qV5UUHpyWcILNja3HvBsKqVWoFzIp7wAXMhvSzRuP7HT0s7PhUwXFHAOiCzrkyLgdyW
	HpcjWMOfpIsHhLFL+uktSdba3sPQ43gvO70qainKFWj9WqLWtDZ72m+Lum/KNi4GiEJH8TA5cys
	KBN7kihI6+xWwD6kDBXRLUhTW+iE69pX5Yw8ViuiKcn8xt
X-Received: by 2002:a17:907:3f10:b0:c55:5121:cc31 with SMTP id
 a640c23a62f3a-c555121d5a2mr142165666b.13.1796599661835; Sun, 06 Dec 2026
 15:27:41 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205122309.104396-7-blum@kernel.org> <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
In-Reply-To: <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Mon, 7 Dec 2026 00:27:30 +0100
X-Gm-Features: Aa3M54r6b7EL1WRAQ_F5NfZgIgvb9FUeFdsns05eG2fx43zRrsCnzZC69082FhQ
Message-ID: <CA+=Fv5RN-LnnAbR74dHLc+htqiM37RnhV6Qsfp8cZW08Cb4YsQ@mail.gmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
To: Arnd Bergmann <arnd@arndb.de>
Cc: Thorsten Blum <blum@kernel.org>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Geert Uytterhoeven <geert@linux-m68k.org>, linux-alpha@vger.kernel.org, 
	linux-m68k@lists.linux-m68k.org, Linux-Arch <linux-arch@vger.kernel.org>, 
	linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Arnd,

On Sun, Dec 6, 2026 at 10:21=E2=80=AFPM Arnd Bergmann <arnd@arndb.de> wrote=
:
>
> On Sat, Dec 5, 2026, at 13:23, Thorsten Blum wrote:
> > The legacy UART I/O port addresses are hard-coded in many places,
> > including architecture code and serial drivers.
> >
> > Define PORT_TTYS0 through PORT_TTYS3 in <asm-generic/serial.h> and star=
t
> > by using them in Alpha and m68k code.
> >
> > No functional change.
> >
> > Thorsten Blum (5):
> >   asm-generic: serial: Define legacy UART I/O port addresses
> >   alpha/serial: Use shared legacy UART I/O port constants
> >   alpha: Use shared legacy UART I/O port constants
> >   m68k/serial: Use shared legacy UART I/O port constants
> >   m68k: q40: Use shared legacy UART I/O port constants
>
> I have looked at this a while ago and I think we should remove the
> macro entirely. Here is my old patch, please have a look to see
> if this one makes sense to you. This may need to be refreshed
> to account for other changes in the 8250 driver.
>
>     Arnd
>
> From 41e8b4759a2c5dc47eb241532d97d67c713eb165 Mon Sep 17 00:00:00 2001
> From: Arnd Bergmann <arnd@arndb.de>
> Date: Tue, 26 Nov 2024 16:48:58 +0100
> Subject: [PATCH] 8250: move SERIAL_PORT_DFNS into 8250_platform.c
>
> There are currently three definitions of SERIAL_PORT_DFNS, and they
> are all identical, aside from whitespace changes. The only user is
> in drivers/tty/serial/8250/8250_platform.c.
>
> Simplify this a little by moving the definitions into the place
> where they are used, and use a Kconfig dependency to enable that
> in place of the complex macros.
>
> As Maciej Rozycki points out, the same code would be useful on any
> ISA based machine, so instead of enabling this for 'M68K && ISA',
> using all ISA machines is more complete, as this also includes
> EISA based parisc and mips machines.
>
> CONFIG_SERIAL_8250_DETECT_IRQ has no effect with that option and
> can be hidden from users when SERIAL_8250_LEGACY is disabled or
> unavailable.
>
> Cc: "Maciej W. Rozycki" <macro@orcam.me.uk>
> Signed-off-by: Arnd Bergmann <arnd@arndb.de>
>
> diff --git a/arch/alpha/include/asm/serial.h b/arch/alpha/include/asm/ser=
ial.h
> deleted file mode 100644
> index 7fa754cab5df..000000000000
> --- a/arch/alpha/include/asm/serial.h
> +++ /dev/null
> @@ -1,23 +0,0 @@
> -/* SPDX-License-Identifier: GPL-2.0 */
> -#ifndef _ASM_ALPHA_SERIAL_H
> -#define _ASM_ALPHA_SERIAL_H
> -
> -#include <asm-generic/serial.h>
> -
> -/* Standard COM flags (except for COM4, because of the 8514 problem) */
> -#ifdef CONFIG_SERIAL_8250_DETECT_IRQ
> -#define STD_COM_FLAGS (UPF_BOOT_AUTOCONF | UPF_SKIP_TEST | UPF_AUTO_IRQ)
> -#define STD_COM4_FLAGS (UPF_BOOT_AUTOCONF | UPF_AUTO_IRQ)
> -#else
> -#define STD_COM_FLAGS (UPF_BOOT_AUTOCONF | UPF_SKIP_TEST)
> -#define STD_COM4_FLAGS UPF_BOOT_AUTOCONF
> -#endif
> -
> -#define SERIAL_PORT_DFNS                       \
> -       /* UART CLK   PORT IRQ     FLAGS        */                      \
> -       { 0, BASE_BAUD, 0x3F8, 4, STD_COM_FLAGS },      /* ttyS0 */     \
> -       { 0, BASE_BAUD, 0x2F8, 3, STD_COM_FLAGS },      /* ttyS1 */     \
> -       { 0, BASE_BAUD, 0x3E8, 4, STD_COM_FLAGS },      /* ttyS2 */     \
> -       { 0, BASE_BAUD, 0x2E8, 3, STD_COM4_FLAGS },     /* ttyS3 */
> -
> -#endif /* _ASM_ALPHA_SERIAL_H */
> diff --git a/arch/m68k/include/asm/serial.h b/arch/m68k/include/asm/seria=
l.h
> deleted file mode 100644
> index 866ef25a74a2..000000000000
> --- a/arch/m68k/include/asm/serial.h
> +++ /dev/null
> @@ -1,25 +0,0 @@
> -/* SPDX-License-Identifier: GPL-2.0 */
> -#ifndef _ASM_M68K_SERIAL_H
> -#define _ASM_M68K_SERIAL_H
> -
> -#include <asm-generic/serial.h>
> -
> -/* Standard COM flags (except for COM4, because of the 8514 problem) */
> -#ifdef CONFIG_SERIAL_8250_DETECT_IRQ
> -#define STD_COM_FLAGS (UPF_BOOT_AUTOCONF | UPF_SKIP_TEST | UPF_AUTO_IRQ)
> -#define STD_COM4_FLAGS (UPF_BOOT_AUTOCONF | UPF_AUTO_IRQ)
> -#else
> -#define STD_COM_FLAGS (UPF_BOOT_AUTOCONF | UPF_SKIP_TEST)
> -#define STD_COM4_FLAGS UPF_BOOT_AUTOCONF
> -#endif
> -
> -#ifdef CONFIG_ISA
> -#define SERIAL_PORT_DFNS                       \
> -       /* UART CLK   PORT IRQ     FLAGS        */                      \
> -       { 0, BASE_BAUD, 0x3F8, 4, STD_COM_FLAGS },      /* ttyS0 */     \
> -       { 0, BASE_BAUD, 0x2F8, 3, STD_COM_FLAGS },      /* ttyS1 */     \
> -       { 0, BASE_BAUD, 0x3E8, 4, STD_COM_FLAGS },      /* ttyS2 */     \
> -       { 0, BASE_BAUD, 0x2E8, 3, STD_COM4_FLAGS },     /* ttyS3 */
> -#endif
> -
> -#endif /* _ASM_M68K_SERIAL_H */
> diff --git a/arch/x86/include/asm/serial.h b/arch/x86/include/asm/serial.=
h
> deleted file mode 100644
> index ece8299d2695..000000000000
> --- a/arch/x86/include/asm/serial.h
> +++ /dev/null
> @@ -1,30 +0,0 @@
> -/* SPDX-License-Identifier: GPL-2.0 */
> -#ifndef _ASM_X86_SERIAL_H
> -#define _ASM_X86_SERIAL_H
> -
> -/*
> - * This assumes you have a 1.8432 MHz clock for your UART.
> - *
> - * It'd be nice if someone built a serial card with a 24.576 MHz
> - * clock, since the 16550A is capable of handling a top speed of 1.5
> - * megabits/second; but this requires a faster clock.
> - */
> -#define BASE_BAUD (1843200/16)
> -
> -/* Standard COM flags (except for COM4, because of the 8514 problem) */
> -#ifdef CONFIG_SERIAL_8250_DETECT_IRQ
> -# define STD_COMX_FLAGS        (UPF_BOOT_AUTOCONF |    UPF_SKIP_TEST   |=
 UPF_AUTO_IRQ)
> -# define STD_COM4_FLAGS        (UPF_BOOT_AUTOCONF |    0               |=
 UPF_AUTO_IRQ)
> -#else
> -# define STD_COMX_FLAGS        (UPF_BOOT_AUTOCONF |    UPF_SKIP_TEST   |=
 0             )
> -# define STD_COM4_FLAGS        (UPF_BOOT_AUTOCONF |    0               |=
 0             )
> -#endif
> -
> -#define SERIAL_PORT_DFNS                                                =
               \
> -       /* UART         CLK             PORT    IRQ     FLAGS            =
           */  \
> -       { .uart =3D 0,    BASE_BAUD,      0x3F8,  4,      STD_COMX_FLAGS =
 }, /* ttyS0 */  \
> -       { .uart =3D 0,    BASE_BAUD,      0x2F8,  3,      STD_COMX_FLAGS =
 }, /* ttyS1 */  \
> -       { .uart =3D 0,    BASE_BAUD,      0x3E8,  4,      STD_COMX_FLAGS =
 }, /* ttyS2 */  \
> -       { .uart =3D 0,    BASE_BAUD,      0x2E8,  3,      STD_COM4_FLAGS =
 }, /* ttyS3 */
> -
> -#endif /* _ASM_X86_SERIAL_H */
> diff --git a/arch/x86/kernel/jailhouse.c b/arch/x86/kernel/jailhouse.c
> index f58ce9220e0f..bc93d69cb1fd 100644
> --- a/arch/x86/kernel/jailhouse.c
> +++ b/arch/x86/kernel/jailhouse.c
> @@ -149,7 +149,7 @@ static int __init jailhouse_pci_arch_init(void)
>         return 0;
>  }
>
> -#ifdef CONFIG_SERIAL_8250
> +#ifdef CONFIG_SERIAL_8250_ISA
>  static inline bool jailhouse_uart_enabled(unsigned int uart_nr)
>  {
>         return setup_data.v2.flags & BIT(uart_nr);
> @@ -190,11 +190,11 @@ static void __init jailhouse_serial_workaround(void=
)
>         if (setup_data.hdr.version > 1)
>                 serial8250_set_isa_configurator(jailhouse_serial_fixup);
>  }
> -#else /* !CONFIG_SERIAL_8250 */
> +#else /* !CONFIG_SERIAL_8250_ISA*/
>  static inline void jailhouse_serial_workaround(void)
>  {
>  }
> -#endif /* CONFIG_SERIAL_8250 */
> +#endif /* CONFIG_SERIAL_8250_ISA */
>
>  static void __init jailhouse_init_platform(void)
>  {
> diff --git a/drivers/tty/serial/8250/8250_platform.c b/drivers/tty/serial=
/8250/8250_platform.c
> index 76d821e3acf4..ed20a2e6da13 100644
> --- a/drivers/tty/serial/8250/8250_platform.c
> +++ b/drivers/tty/serial/8250/8250_platform.c
> @@ -36,16 +36,28 @@ static bool share_irqs =3D IS_ENABLED(CONFIG_SERIAL_8=
250_SHARE_IRQ);
>  #include <asm/serial.h>
>
>  /*
> - * SERIAL_PORT_DFNS tells us about built-in ports that have no
> + * old_serial_port tells us about built-in ports that have no
>   * standard enumeration mechanism. Platforms that can find all
>   * serial ports via mechanisms like ACPI or PCI need not supply it.
>   */
> -#ifndef SERIAL_PORT_DFNS
> -#define SERIAL_PORT_DFNS
> +
> +/* Standard COM flags (except for COM4, because of the 8514 problem) */
> +#ifdef CONFIG_SERIAL_8250_DETECT_IRQ
> +#define STD_COMX_FLAGS (UPF_BOOT_AUTOCONF |    UPF_SKIP_TEST   | UPF_AUT=
O_IRQ)
> +#define STD_COM4_FLAGS (UPF_BOOT_AUTOCONF |    0               | UPF_AUT=
O_IRQ)
> +#else
> +#define STD_COMX_FLAGS (UPF_BOOT_AUTOCONF |    UPF_SKIP_TEST   | 0      =
       )
> +#define STD_COM4_FLAGS (UPF_BOOT_AUTOCONF |    0               | 0      =
       )
>  #endif
>
>  static const struct old_serial_port old_serial_port[] =3D {
> -       SERIAL_PORT_DFNS /* defined in asm/serial.h */
> +#ifdef CONFIG_SERIAL_8250_ISA
> +       /* UART         CLK             PORT    IRQ     FLAGS            =
           */
> +       { .uart =3D 0,    BASE_BAUD,      0x3F8,  4,      STD_COMX_FLAGS =
 }, /* ttyS0 */
> +       { .uart =3D 0,    BASE_BAUD,      0x2F8,  3,      STD_COMX_FLAGS =
 }, /* ttyS1 */
> +       { .uart =3D 0,    BASE_BAUD,      0x3E8,  4,      STD_COMX_FLAGS =
 }, /* ttyS2 */
> +       { .uart =3D 0,    BASE_BAUD,      0x2E8,  3,      STD_COM4_FLAGS =
 }, /* ttyS3 */
> +#endif
>  };
>
>  serial8250_isa_config_fn serial8250_isa_config;
> diff --git a/drivers/tty/serial/8250/Kconfig b/drivers/tty/serial/8250/Kc=
onfig
> index 384ce5435651..ac1234bebdf4 100644
> --- a/drivers/tty/serial/8250/Kconfig
> +++ b/drivers/tty/serial/8250/Kconfig
> @@ -34,6 +34,17 @@ config SERIAL_8250
>           Most people will say Y or M here, so that they can use serial m=
ice,
>           modems and similar devices connecting to the standard serial po=
rts.
>
> +config SERIAL_8250_ISA
> +       bool "Probe PC-style ISA 8250 ports at 0x2f8/0x3f8/0x2e8/0x3e8" i=
f EXPERT
> +       default (ALPHA || X86_32 || Q40 || !SERIAL_8250_PNP)
> +       depends on X86 || ISA
> +       help
> +         Old PC style serial ports are not discoverable other than pokin=
g
> +         at well-known I/O ports. Generally these are now discovered thr=
ough
> +         one of the plug-and-play mechanisms (ACPI, ISAPNP, PNPBIOS), bu=
t
> +         machines that support none of those can still get the four
> +         default ports by enabling this.
> +
>  config SERIAL_8250_PNP
>         bool "8250/16550 PNP device support" if EXPERT
>         depends on SERIAL_8250 && PNP
> @@ -216,6 +227,7 @@ config SERIAL_8250_SHARE_IRQ
>  config SERIAL_8250_DETECT_IRQ
>         bool "Autodetect IRQ on standard ports (unsafe)"
>         depends on SERIAL_8250_EXTENDED
> +       depends on SERIAL_8250_LEGACY
>         help
>           Say Y here if you want the kernel to try to guess which IRQ
>           to use for your serial port.

Your patch applied cleanly to my Alpha for-next. The Alpha defconfig
build produced vmlinuz and all 54 modules. The compiled table for
ttyS0 through ttyS3 was byte-for-byte identical to my previous build.

I found two things to fix:

- SERIAL_8250_DETECT_IRQ depends on SERIAL_8250_LEGACY, but the new
  symbol is SERIAL_8250_ISA. After correcting that, I also built the
  full Alpha kernel and modules with IRQ autodetection enabled.
- I'd make SERIAL_8250_ISA depend on SERIAL_8250 and keep the existing
  #ifdef CONFIG_SERIAL_8250 in jailhouse.c. With the posted patch,
  built-in jailhouse.o references serial8250_set_isa_configurator()
  even when the 8250 driver is modular or disabled.

On x86_64_defconfig with SERIAL_8250_PNP=3Dy, the four legacy ports are
no longer probed by default. Is that change intentional?

Regards,
Magnus
