Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930930;
	b=I/gCJ5ZjJ6ETxkVqQzw6o+b9i6D7LtVXRLF3vnE5A+UUYErP9NhcQZcB0fyLIihPfYFN
	 6PlV76S0hkRXAwFrVeJPxDNbjV0ErXZ/PtFiWcfNwHtTi5WAH19/UiCHvbk+dylNFFzVq
	 YvHiDoPZPTfXQvYLhQH5sv9CY3WujyIqfDtiuh/KRBYXlonymt4KZ9beXtJ/kgQHstMB5
	 SVEc5QHaOXlkdvTRsrJJ6Ct5KByHKzU32JAUiLwXpB99lU6U48Ib92Ua4qC3YskwELU7K
	 ix0yshauMahLrcCc/0HBbjC5pc7QBg97oXxk5EiNIJJGhQON38an6Rx9cG976bEgAFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
	b=b80U05QJft7uYXznQZSdfJaD+kHaHaFtF8Xyq6fqHCrqJsdZ/u4k03P0lVIwmpED8CFd
	 teT20Gm2FD54wwA8B5sD/hZeQgsLPhHzxDyy8kT1o8uud0kSp7XqXKYN5JIC0XNE1Z58d
	 cszqxwCWuSJwGxLd1/0DERTepveEGDnQsf+uj8t3X+8sV3U6E9VTSt/t4lNmEv3bF9xpk
	 T9k6ZZf2rTOJkHlbjQ2fqIiKlIiNvkcGTbc3MQZEockJJPe61vqPMWRjKKrqc71au3XSu
	 +nihbCDQZrMFD2JMiOaz7ei5q+yWc9lr8Oa0IKKGs2Y1+MycNZWPct0exU7bdMonL3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9898B60A262B
	for <linux-arch@vger.kernel.org>; Thu, 10 Dec 2026 19:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9898B60A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4d02cee5554so4203fac.3
        for <linux-arch@vger.kernel.org>; Thu, 10 Dec 2026 11:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930928; x=1797535728; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=FZ7Uj2w9vmUgtccmJLR2fbZTH8apZi4PY+zpzE1IMTpcrvTfxeqC4C9lls/0Y4j+M5
         Dsml+UpXiMnxnAzX3ZBUuciQaXjAwYLhY+sUa7KRVnMN+L9jR3Tp7R8VbPgv0/hCO2dw
         TLiNCKVTYjoK658Owm1pZqKXi96hlVi0lHBwKFDX2R+MnLuIDvWb2M2hnAUYwN2s0c8X
         9IB0nptrrUIafYjeVUIL82S47hrqYUVavticXz5FzwcnmnocK6vnagvn0U8knJdPe/F2
         hcmZVIBvsIbJivMkC2BXozeaDIqyTu9EQftYzWxMKQjWjunalE9idLFMOxTm2X8u8ISc
         KA8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930928; x=1797535728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=Cu1O0tkuckfKQofmnyW3I677AKig/lFoAG87s2hM6ueJ+nsBpHaxKM0+Jl1CiSN5aI
         mcR1z4lxd56TXZqymKsIakz+ixgl9CLoY6ICftk/EZoySvNXMsY1ZGXLB0pWhtTQaf7T
         4yr9UIS65yrwcsFBRLBnLLS9F+BdegZf+o70K7OfYcOA5XRJwO0WZ3NQRDHwz3ew03QH
         /vVl0ftywmK7zpONlNnd7dfplZ+hH5V0hjQqVjiSgJwEmygMQXeZgKwwW4e2DoSi61NH
         y7LGlidqBfg+quI+eXcIgQ5Yvh9M+sFyawxyzbtx/dRfukmLYKTMt84qIHI8s5MVTSAx
         8IHw==
X-Forwarded-Encrypted: i=1; AL+hErFwS3GBB/dJ+DVGmNEUUkp74HldhTH/2lhy6+w5WpMSqLsfdm30xnjJoSQyVrZ5u+rMPaGr3a2ydmFL@vger.kernel.org
X-Gm-Message-State: APuU4Z/4wwlTqUpcAwcqQpo6gnYQQDi3xEjF5KPY40eAchB0qXI267QU
	xJAyxx8nCSUNXVYKOLuy2faq35U1Qyddluwd3UyKdy5/TJAjoFwZ0SPQ
X-Gm-Gg: AZFdTZeJOCnz1R8zjf5sVo4hVl4bqJVs6yL4w5ZZcoptKk+03U5hTKZf9TIPN0ZIFhL
	ONW8T4VbF8QleADgyuWjldMEZIbyePhchQfZLH9EoWhAScqV2wEMGd82xnQRZXsxPPLR87LTv3x
	jeS/Z2R3M2pI5vW1GxGD1YVQCR+OKY+kGYb2uNBt87fvbrDFwM4eApZPLzRSyazeYD3mEuKwOd6
	ZWH2/3sNS6mf3V9zW5K6bxugz0xsp017C2PdcbxdOg0PEsJw1F+FNuchgQeUeCDpNlBbMNPSgot
	caJborJwMvhrn/xEAr5IQMhCvfKTooWyeAaSiP0fUO3LLxMOzeExWHEYxpH+PnBIxlSBVo0logF
	MhxXNnWoOdMGC/TxfIwA00YWUDUUhcddHWupnSCeQ4egi8c+LdlKrGqi0nH2vbktG3Nui48cD/R
	ZBMtCedLIyBm1SGGQ10UmXSodprshSVWFiCWjINYoZ1lEmp3orlcU2kuy90LuudosvltIRB1nzN
	edg5aw/drnuRzcBcSLhgP6iv81lCnlwedZx6YRjaMKv8sZaQT1sDKFdOSq6gkDCFQQfZ/k6uvad
	5TdkipZ291yry93Q9cTBAB6sCCpxvtqt4TlPMEhxk0+eLqiNAznCKZ/tZm3pol1Ar96yIrRuwK3
	An5f39sx10+eFGzQOTMBsFSU90X5YtSi21ANPEW5Dx2AWeDkhGZaB3cLYIRs9yEfOn6OxDoTRx0
	eXb2LzoW4nr5Z6W0WY7v3pJNxzsTmfJ0Obu7U7f8gmlASYJxKhuXLJLcxYmxVW2F5sh+ALur+be
	1K6JQ==
X-Received: by 2002:a05:6870:2248:b0:4ad:5b29:c628 with SMTP id 586e51a60fabf-4fac396fbfdmr104630fac.23.1796930928467;
        Thu, 10 Dec 2026 11:28:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:34 -0700
Subject: [PATCH v2 4/8] serial: 8250_dw: enable framed transmit on standard
 ports
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-4-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Opt standard DesignWare UARTs into framed transmission when the FIFO
depth is known from firmware or the component parameter register.
Bound PIO prefill to 256 bytes. After autoconfiguration, also limit it
to the active FIFO depth and TX load size.

Leave ports with integration quirks or skipped hardware setup out of
the opt-in.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..79c4cbe264ff 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -54,6 +54,8 @@
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
 #define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
 
+#define DW_UART_FRAMED_TX_MAX		256U
+
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
  * storm prevention code.
@@ -765,8 +767,11 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
+	if (!data->skip_autocfg) {
 		dw8250_setup_port(p);
+		if (!data->pdata || !data->pdata->quirks)
+			p->framed_tx_max = min(p->fifosize, DW_UART_FRAMED_TX_MAX);
+	}
 
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {

-- 
2.53.0

