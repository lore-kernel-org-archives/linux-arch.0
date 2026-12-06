Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592079;
	b=IMEFOSdFoZpojtGcCoyJjmqaTdtju/2YLgpG5/XuD/rYf3r/ax3UCNa+CvvXSokifj3V
	 tBigele8Z2cFROze2wHVIiYXYnqq6XGod09jcWNgG4AInmSnhcWYjy98VV/r7yEWnAYR5
	 RFVVWuB7PMtX3DAcZ3W5NvcOqULx34YodjW7Zl8swOVdp2HwUKZsuC72xmTNjuBPvJUBz
	 FgOH3GjyRhi0BXNkxmLJ36DG0LViaih9e2Lg8zDewQmhAVbNV+ObNRgJ2LE6lukEJ99pZ
	 KAJdhsP2DYlDmLC0jjyBmjS+ZW5c3coWzCc7fghAjpacwFooK1/WMqMuZ+HV1rSBlRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592079;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=21sDEcLJ0qHIafWgV3c816f0ZZ+qX0KxW26EwKfGWmI=;
	b=nmigWoscGjKc5GAhp78YxHUUsmSiX+MHK2IdcYWF997Tm5IK7L1SIC6Z1qx4KWzrvbUT
	 BAG1Xd+C+nBNi3Iztz/pfKpJStZ8dCPpZKcdIbl5GnY2h2vARouu+C0lAI2LP7TqIoQS9
	 yQW89QJvF1QtFYRpi3DXbJ9q9uTu6HHf8EduRIsIv65Te3Oy5xjiT7VAs2AIBRGy2KVO1
	 1MJPdsiSxZIRzJOo7AUEacQd2XFXozDLOTcrX9v10whD2y+Hui80WvkOe5cnelyoa9JVu
	 4atUbcPpPEYCeWO49dz3mNZzG4ot7LUVTMh2/3Nk+ovXj/mkY30NgcGJvBwSNT4zU9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=M6rChbiD;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JQOmFuT4;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57119606A322
	for <linux-arch@vger.kernel.org>; Sun,  6 Dec 2026 21:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57119606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=M6rChbiD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JQOmFuT4
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 6B1F01D00128
	for <linux-arch@vger.kernel.org>; Sun,  6 Dec 2026 16:21:18 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Sun, 06 Dec 2026 16:21:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796592073;
	 x=1796678473; bh=21sDEcLJ0qHIafWgV3c816f0ZZ+qX0KxW26EwKfGWmI=; b=
	M6rChbiDzkOgD4YLwwZLbVkHU73EblMwGcWbm/Zs0fifRM13hNGXTdr5pYNjHLgD
	esCavje6B093rrZB1z39BWQfu+g28/KgXiYbxm2PAVCCHzkOWGm8peDDKKO14qhY
	fF7nG839RTFg6+mMum4extyu9BByw/0GeKp/tsEM4c6Zc10K9TKzBVj93lWequ0v
	IQgfcehPgkFb4Fos5/I4exhWrZk9kfD1kwts9ExRVYspwwwy1rf38C04q/qqpi66
	dMKbszbJZOOlicw2IDzmAuCM8bJ06tZtoaLWSgzcwBpPcl/KfJ2s+ziiOxs+93Rx
	iRPKyG9cVyZ6YJfkQdZnTg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796592073; x=
	1796678473; bh=21sDEcLJ0qHIafWgV3c816f0ZZ+qX0KxW26EwKfGWmI=; b=J
	QOmFuT47V+cjxAmZVKacUBtau3PV2m7sufgwm9o2Q4lEh3t+GhxcCBiHpj4ytXPX
	SiUYiG9tSmUKG2HbiajyUiMCMlK7n8bGq0kVXSWSJo9HYCpmHHZfkxnIuXUSXRdg
	cxnFhXZoOyTyK9X/MSLWIVJJ2XvHyOc1ettunq1liLIrAgoiZ7mzshDVv7akITNZ
	yDWU/8U+lYT5kpwp5jLxpqbjLxJJwUq+W2RUgx5307qoVtDPrUXi3Nq3oRq5QDTL
	Fa8L8bhRSWohjq+7ozYGnR6B3ObVKzjibwhygOAGtmJ68u0S9V4EUUJB7zy+jWjm
	t+YTgZyIhqm+oCdt6OR8A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796592073; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFyY2hAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:F2fO4xo93hQrZJSpKMnjp3K59YdnkkpnmOWbfzflQx1gMQm
	hMuFlNF6i6uPcoqhMG28OxTXCLWozQnZp2FkArFk3xtJMcQie6xjulIrDKsMDzGY
	w5eiMtfczlx0+ICcXnmxu3iYB5ZIQl6e/CeiACT3EAvY549+shFnf+12CqBE0fUY
	9DsClPkvn4Tey0LtLiDVilI+mm7BFgnC8YhycJx5h12kYnx1lwn4/8g4U/1/jIFz
	g/5T/qO0Epm3CicqYnhf+gp2hrjkOTjbReVJd31GmjOl6cgpIhH4dPSEys8HawWn
	pI9HgGFJXB/UsPV7MrGuF7uJPr4mwCgVhFJNe7Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:OUDpzZjkUKlprTHqN35HJWdDqV6YQl92hz+F7mHvDqM=:Kvy6DpLbiqCVCvicTXHLr0J7MRI62mUUoYQXIP22SZ0=;
X-ME-Sender: <xms:xtEVayGkGIrm4SS7JKat28vsz6RQN9-Wtwjy9n1D1CYNre7HNaswTw>
    <xme:xtEVa-Jb7rcrn_kFDrhIs8RBdZEvEDaagNCqIguShuYc6Qn-4po0E0bUIijH5GcWP
    UBdt9S3jUIx8TAwRn5h95msoXd0KULFhzkkwmLBXKhBBLkA7LJe0Bg>
X-ME-Proxy-Cause: dmFkZTE7o5KR7VqpBGhVSNt/m/rYKuTCEfnCD/oQcolZzPj+35NTAlKAU/JP4INx490ELb
    ZwBRP6HNGJhRZq2m4qRf6yycUeJpJ3mPpumIFgyXScDW/f9fTPmUhIIB/1NGA0u33E/Vm4
    HtEqa76hUsfjLR1BQd6QFgeorw6uPsliUX/x6AeYiAwtf/Y9GVxS7dW2g+HQuscr3ZWCoG
    bIG+ef3wG7xGqT5DeW5ZzSpOrZNjrivH4vEVAC19Jps3snJFBb71dChtJSFG0kLFTsA10r
    dPQKDuqQ579ZokBDtjcY8NJg7cb4w2ZbBdpgBPxfo1/XSFzSx8ECV4h+m+fui8+0Bkyqrd
    hELk3hXthQFJraSwf6Gmb+Hnv+uASx3s1Xqa093vCg72gmoaTzTacICZJTph6GkCugFF6B
    8K9vIaqO7tmFPNq/FmCQEBYuRpmE6MkdcAM0RGAIA6GmwW/PRiohBxUxLS2K3Qf5A33sUR
    5iS9kn3A3TBmQnZRoZ+Jo1JKw1DS9mIyDreChsStCrTM+JBsyDvpfT/BLYMuhAWpCUWzPy
    TkSgWCwQDUB9UIJWXVF8WeoV0yHhsYSVFFBanXZD7Rugt+y4eRY4AhO4hDaIZLHZzDymI5
    jFdla0GFCaM8umh5z1+wsvTqsIgIH7mUjAqOxJqxxbvfnafALRYQ+LpntLOA
X-ME-Proxy: <xmx:x9EVa9lQDp-PZi_Ol7M0bNwm-Znrzqglxd3RRld-mSNnXu5auD1UMg>
    <xmx:x9EVa75jPHz_bloq1er-5fF_s_m_N9BFdUrWjeYhvo7DABY0-zAIHA>
    <xmx:x9EVa-QDmTr6Mcsb8ZXDm4yjVeju3r_3DMqDfkDlQeU_nsfHwbULpg>
    <xmx:x9EVa5z315O2sVb_9bvCdsrhy236ugnt9wYWh6VtNs6scHQ0bSK-Wg>
    <xmx:ydEVa9o1fqJpwqoEFX8YSzE7PJdDB0k7r-Dmt9DnvTZBOJRKexeQdi9Q>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id F0F5132A0099; Sun,  6 Dec 2026 16:21:09 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AaQ6nIyYvnaw
Date: Sun, 06 Dec 2026 22:19:52 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Thorsten Blum" <blum@kernel.org>,
 "Richard Henderson" <richard.henderson@linaro.org>,
 "Matt Turner" <mattst88@gmail.com>, "Magnus Lindholm" <linmag7@gmail.com>,
 "Geert Uytterhoeven" <geert@linux-m68k.org>
Cc: linux-alpha@vger.kernel.org, linux-m68k@lists.linux-m68k.org,
 Linux-Arch <linux-arch@vger.kernel.org>, linux-serial@vger.kernel.org
Message-Id: <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
In-Reply-To: <20261205122309.104396-7-blum@kernel.org>
References: <20261205122309.104396-7-blum@kernel.org>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sat, Dec 5, 2026, at 13:23, Thorsten Blum wrote:
> The legacy UART I/O port addresses are hard-coded in many places,
> including architecture code and serial drivers.
>
> Define PORT_TTYS0 through PORT_TTYS3 in <asm-generic/serial.h> and start
> by using them in Alpha and m68k code.
>
> No functional change.
>
> Thorsten Blum (5):
>   asm-generic: serial: Define legacy UART I/O port addresses
>   alpha/serial: Use shared legacy UART I/O port constants
>   alpha: Use shared legacy UART I/O port constants
>   m68k/serial: Use shared legacy UART I/O port constants
>   m68k: q40: Use shared legacy UART I/O port constants

I have looked at this a while ago and I think we should remove the
macro entirely. Here is my old patch, please have a look to see
if this one makes sense to you. This may need to be refreshed
to account for other changes in the 8250 driver.

    Arnd

From 41e8b4759a2c5dc47eb241532d97d67c713eb165 Mon Sep 17 00:00:00 2001
From: Arnd Bergmann <arnd@arndb.de>
Date: Tue, 26 Nov 2024 16:48:58 +0100
Subject: [PATCH] 8250: move SERIAL_PORT_DFNS into 8250_platform.c

There are currently three definitions of SERIAL_PORT_DFNS, and they
are all identical, aside from whitespace changes. The only user is
in drivers/tty/serial/8250/8250_platform.c.

Simplify this a little by moving the definitions into the place
where they are used, and use a Kconfig dependency to enable that
in place of the complex macros.

As Maciej Rozycki points out, the same code would be useful on any
ISA based machine, so instead of enabling this for 'M68K && ISA',
using all ISA machines is more complete, as this also includes
EISA based parisc and mips machines.

CONFIG_SERIAL_8250_DETECT_IRQ has no effect with that option and
can be hidden from users when SERIAL_8250_LEGACY is disabled or
unavailable.

Cc: "Maciej W. Rozycki" <macro@orcam.me.uk>
Signed-off-by: Arnd Bergmann <arnd@arndb.de>

diff --git a/arch/alpha/include/asm/serial.h b/arch/alpha/include/asm/serial.h
deleted file mode 100644
index 7fa754cab5df..000000000000
--- a/arch/alpha/include/asm/serial.h
+++ /dev/null
@@ -1,23 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_ALPHA_SERIAL_H
-#define _ASM_ALPHA_SERIAL_H
-
-#include <asm-generic/serial.h>
-
-/* Standard COM flags (except for COM4, because of the 8514 problem) */
-#ifdef CONFIG_SERIAL_8250_DETECT_IRQ
-#define STD_COM_FLAGS (UPF_BOOT_AUTOCONF | UPF_SKIP_TEST | UPF_AUTO_IRQ)
-#define STD_COM4_FLAGS (UPF_BOOT_AUTOCONF | UPF_AUTO_IRQ)
-#else
-#define STD_COM_FLAGS (UPF_BOOT_AUTOCONF | UPF_SKIP_TEST)
-#define STD_COM4_FLAGS UPF_BOOT_AUTOCONF
-#endif
-
-#define SERIAL_PORT_DFNS			\
-	/* UART CLK   PORT IRQ     FLAGS        */			\
-	{ 0, BASE_BAUD, 0x3F8, 4, STD_COM_FLAGS },	/* ttyS0 */	\
-	{ 0, BASE_BAUD, 0x2F8, 3, STD_COM_FLAGS },	/* ttyS1 */	\
-	{ 0, BASE_BAUD, 0x3E8, 4, STD_COM_FLAGS },	/* ttyS2 */	\
-	{ 0, BASE_BAUD, 0x2E8, 3, STD_COM4_FLAGS },	/* ttyS3 */
-
-#endif /* _ASM_ALPHA_SERIAL_H */
diff --git a/arch/m68k/include/asm/serial.h b/arch/m68k/include/asm/serial.h
deleted file mode 100644
index 866ef25a74a2..000000000000
--- a/arch/m68k/include/asm/serial.h
+++ /dev/null
@@ -1,25 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_M68K_SERIAL_H
-#define _ASM_M68K_SERIAL_H
-
-#include <asm-generic/serial.h>
-
-/* Standard COM flags (except for COM4, because of the 8514 problem) */
-#ifdef CONFIG_SERIAL_8250_DETECT_IRQ
-#define STD_COM_FLAGS (UPF_BOOT_AUTOCONF | UPF_SKIP_TEST | UPF_AUTO_IRQ)
-#define STD_COM4_FLAGS (UPF_BOOT_AUTOCONF | UPF_AUTO_IRQ)
-#else
-#define STD_COM_FLAGS (UPF_BOOT_AUTOCONF | UPF_SKIP_TEST)
-#define STD_COM4_FLAGS UPF_BOOT_AUTOCONF
-#endif
-
-#ifdef CONFIG_ISA
-#define SERIAL_PORT_DFNS			\
-	/* UART CLK   PORT IRQ     FLAGS        */			\
-	{ 0, BASE_BAUD, 0x3F8, 4, STD_COM_FLAGS },	/* ttyS0 */	\
-	{ 0, BASE_BAUD, 0x2F8, 3, STD_COM_FLAGS },	/* ttyS1 */	\
-	{ 0, BASE_BAUD, 0x3E8, 4, STD_COM_FLAGS },	/* ttyS2 */	\
-	{ 0, BASE_BAUD, 0x2E8, 3, STD_COM4_FLAGS },	/* ttyS3 */
-#endif
-
-#endif /* _ASM_M68K_SERIAL_H */
diff --git a/arch/x86/include/asm/serial.h b/arch/x86/include/asm/serial.h
deleted file mode 100644
index ece8299d2695..000000000000
--- a/arch/x86/include/asm/serial.h
+++ /dev/null
@@ -1,30 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_X86_SERIAL_H
-#define _ASM_X86_SERIAL_H
-
-/*
- * This assumes you have a 1.8432 MHz clock for your UART.
- *
- * It'd be nice if someone built a serial card with a 24.576 MHz
- * clock, since the 16550A is capable of handling a top speed of 1.5
- * megabits/second; but this requires a faster clock.
- */
-#define BASE_BAUD (1843200/16)
-
-/* Standard COM flags (except for COM4, because of the 8514 problem) */
-#ifdef CONFIG_SERIAL_8250_DETECT_IRQ
-# define STD_COMX_FLAGS	(UPF_BOOT_AUTOCONF |	UPF_SKIP_TEST	| UPF_AUTO_IRQ)
-# define STD_COM4_FLAGS	(UPF_BOOT_AUTOCONF |	0		| UPF_AUTO_IRQ)
-#else
-# define STD_COMX_FLAGS	(UPF_BOOT_AUTOCONF |	UPF_SKIP_TEST	| 0		)
-# define STD_COM4_FLAGS	(UPF_BOOT_AUTOCONF |	0		| 0		)
-#endif
-
-#define SERIAL_PORT_DFNS								\
-	/* UART		CLK		PORT	IRQ	FLAGS			    */	\
-	{ .uart = 0,	BASE_BAUD,	0x3F8,	4,	STD_COMX_FLAGS	}, /* ttyS0 */	\
-	{ .uart = 0,	BASE_BAUD,	0x2F8,	3,	STD_COMX_FLAGS	}, /* ttyS1 */	\
-	{ .uart = 0,	BASE_BAUD,	0x3E8,	4,	STD_COMX_FLAGS	}, /* ttyS2 */	\
-	{ .uart = 0,	BASE_BAUD,	0x2E8,	3,	STD_COM4_FLAGS	}, /* ttyS3 */
-
-#endif /* _ASM_X86_SERIAL_H */
diff --git a/arch/x86/kernel/jailhouse.c b/arch/x86/kernel/jailhouse.c
index f58ce9220e0f..bc93d69cb1fd 100644
--- a/arch/x86/kernel/jailhouse.c
+++ b/arch/x86/kernel/jailhouse.c
@@ -149,7 +149,7 @@ static int __init jailhouse_pci_arch_init(void)
 	return 0;
 }
 
-#ifdef CONFIG_SERIAL_8250
+#ifdef CONFIG_SERIAL_8250_ISA
 static inline bool jailhouse_uart_enabled(unsigned int uart_nr)
 {
 	return setup_data.v2.flags & BIT(uart_nr);
@@ -190,11 +190,11 @@ static void __init jailhouse_serial_workaround(void)
 	if (setup_data.hdr.version > 1)
 		serial8250_set_isa_configurator(jailhouse_serial_fixup);
 }
-#else /* !CONFIG_SERIAL_8250 */
+#else /* !CONFIG_SERIAL_8250_ISA*/
 static inline void jailhouse_serial_workaround(void)
 {
 }
-#endif /* CONFIG_SERIAL_8250 */
+#endif /* CONFIG_SERIAL_8250_ISA */
 
 static void __init jailhouse_init_platform(void)
 {
diff --git a/drivers/tty/serial/8250/8250_platform.c b/drivers/tty/serial/8250/8250_platform.c
index 76d821e3acf4..ed20a2e6da13 100644
--- a/drivers/tty/serial/8250/8250_platform.c
+++ b/drivers/tty/serial/8250/8250_platform.c
@@ -36,16 +36,28 @@ static bool share_irqs = IS_ENABLED(CONFIG_SERIAL_8250_SHARE_IRQ);
 #include <asm/serial.h>
 
 /*
- * SERIAL_PORT_DFNS tells us about built-in ports that have no
+ * old_serial_port tells us about built-in ports that have no
  * standard enumeration mechanism. Platforms that can find all
  * serial ports via mechanisms like ACPI or PCI need not supply it.
  */
-#ifndef SERIAL_PORT_DFNS
-#define SERIAL_PORT_DFNS
+
+/* Standard COM flags (except for COM4, because of the 8514 problem) */
+#ifdef CONFIG_SERIAL_8250_DETECT_IRQ
+#define STD_COMX_FLAGS (UPF_BOOT_AUTOCONF |	UPF_SKIP_TEST	| UPF_AUTO_IRQ)
+#define STD_COM4_FLAGS (UPF_BOOT_AUTOCONF |	0		| UPF_AUTO_IRQ)
+#else
+#define STD_COMX_FLAGS (UPF_BOOT_AUTOCONF |	UPF_SKIP_TEST	| 0		)
+#define STD_COM4_FLAGS (UPF_BOOT_AUTOCONF |	0		| 0		)
 #endif
 
 static const struct old_serial_port old_serial_port[] = {
-	SERIAL_PORT_DFNS /* defined in asm/serial.h */
+#ifdef CONFIG_SERIAL_8250_ISA
+	/* UART		CLK		PORT	IRQ	FLAGS			    */
+	{ .uart = 0,	BASE_BAUD,	0x3F8,	4,	STD_COMX_FLAGS	}, /* ttyS0 */
+	{ .uart = 0,	BASE_BAUD,	0x2F8,	3,	STD_COMX_FLAGS	}, /* ttyS1 */
+	{ .uart = 0,	BASE_BAUD,	0x3E8,	4,	STD_COMX_FLAGS	}, /* ttyS2 */
+	{ .uart = 0,	BASE_BAUD,	0x2E8,	3,	STD_COM4_FLAGS	}, /* ttyS3 */
+#endif
 };
 
 serial8250_isa_config_fn serial8250_isa_config;
diff --git a/drivers/tty/serial/8250/Kconfig b/drivers/tty/serial/8250/Kconfig
index 384ce5435651..ac1234bebdf4 100644
--- a/drivers/tty/serial/8250/Kconfig
+++ b/drivers/tty/serial/8250/Kconfig
@@ -34,6 +34,17 @@ config SERIAL_8250
 	  Most people will say Y or M here, so that they can use serial mice,
 	  modems and similar devices connecting to the standard serial ports.
 
+config SERIAL_8250_ISA
+	bool "Probe PC-style ISA 8250 ports at 0x2f8/0x3f8/0x2e8/0x3e8" if EXPERT
+	default (ALPHA || X86_32 || Q40 || !SERIAL_8250_PNP)
+	depends on X86 || ISA
+	help
+	  Old PC style serial ports are not discoverable other than poking
+	  at well-known I/O ports. Generally these are now discovered through
+	  one of the plug-and-play mechanisms (ACPI, ISAPNP, PNPBIOS), but
+	  machines that support none of those can still get the four
+	  default ports by enabling this.
+
 config SERIAL_8250_PNP
 	bool "8250/16550 PNP device support" if EXPERT
 	depends on SERIAL_8250 && PNP
@@ -216,6 +227,7 @@ config SERIAL_8250_SHARE_IRQ
 config SERIAL_8250_DETECT_IRQ
 	bool "Autodetect IRQ on standard ports (unsafe)"
 	depends on SERIAL_8250_EXTENDED
+	depends on SERIAL_8250_LEGACY
 	help
 	  Say Y here if you want the kernel to try to guess which IRQ
 	  to use for your serial port.
