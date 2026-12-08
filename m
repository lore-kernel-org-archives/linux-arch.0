Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752585;
	b=rsOURkMcg+qPp1YK9TDtsr9NZeFLMg7AkvI5eNvtJIOlttfwhx2E/TVSpyJuVvF+JYQx
	 hr8YZ66iuN2nLx11jf3I9mHhgVJEYkih45tdyBKCMfmgZMiJ3DKqWrJHwarUYOQ005JtH
	 TLzlKAwjbpIYhfNP2mCcenfX3DNkeml1oWtu0ulf3epLnRA5pJXc1woS+c55iqce3/vL1
	 CzxxSWp1kAm+Xtu1JMdakaYVCfp2ks8264kM4993G/qQUOO2koRzFQky4apNuvhD43iI1
	 9u/j156I/fC1WiXy4++iE7XltGitE3DiLDatDYWskyM4tfXa5tp6UnbNats7Cbb0PuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=v8NczgAX2r2aaqiK9K94VwDrXtm9kFnNh0rziFZyv0U=;
	b=yZiFKSbFmeuOeGt0KSJO45/zsu4TyIrxsvvgXYlv14ypy8vq2T6DNEfq6HuqeIa/xLsp
	 cuLae/S2Swd0dCGxVyFnN5ICZkN+KAoU5twx/by3cxTjtM/zr9E2kEaGxMkj7xzKn07X4
	 0XAlyAJeXUtDAIiecj4IgMLGWOLfRepnPmfUH6pe7OiC7yGWBgSAYBAL0pMPLQdzCRUtv
	 VYi05Rg+20zDPM1NIU2X2DnoHh8uVA6rICImCNok/njfDK8k6KYvsksdy095Ca892vkU7
	 cvTJjNHmkMzPdhUcxsxo44fQkPhHBlfk9WoGru/Ed0JRC/aLFg2g23NJxQuIIWahXyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h904UESc;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACA0606A6B2
	for <linux-arch@vger.kernel.org>; Tue,  8 Dec 2026 17:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ACA0606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h904UESc
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-6e560e00a86so2012eaf.1
        for <linux-arch@vger.kernel.org>; Tue, 08 Dec 2026 09:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752584; x=1797357384; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8NczgAX2r2aaqiK9K94VwDrXtm9kFnNh0rziFZyv0U=;
        b=h904UEScOZQSPBWVGoEx48WcSNlNeICiBKgGFsTtNqiaO6MJXRDEu6ZTYoRxd34AhX
         uogkfQedDyBpnIu+7jSosJ3aXRLDj3BU8Z/sf7VClrjnrCgDdsMzT00OZgThAVV6e7lR
         9I/lfuuYayLwguRhgrb5jyehrMGuMDg+cvdzFC3yJUpotbQZiDY+kZo8989Vso/73Hq9
         GYGrBb10PezuNJXioX9ShCAGrR4f2jRGTMgtBARyHQXKbTNYjRyYfM8a6j4DyVUiio+a
         Pf5MMoH9vlo0I8Sm1qmAPxVQi3LcFt0O82JWIP3+PaLt6D3v51BM/fwaT4F8a4EKllBZ
         q9qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752584; x=1797357384;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8NczgAX2r2aaqiK9K94VwDrXtm9kFnNh0rziFZyv0U=;
        b=CH4baBcO9joBCRuZmlinVoKXaM27fTsbEVEmxxNQxTieZeapzvvgBwh9jrDJ+mNbFO
         N8HxHQhGH/tnT8BQDRexLMz5mbnYXw6ZJlCDWnCI6RP1C70lckMEZ2K0Yff9AxTOFhVp
         7z2bkM+NlKt7RMqL+KmR/q2HIU0SO+2fnxkIhcZM+qyHkwQnVsJzNa5nbFF18ftNmGsP
         Q5vo4vhX/Rg17j5U4ZA5bWPdxwX/612Q+94Lxe7Usy/Q2bzl2aAS0+YedvrCO8vjere5
         Wxj4dAEtR5DoLuLO6qPhO3BWrVtqMirGd7jjtuDqFibk6wQ8Lyx85puFU9Cg0etOMB1r
         8Pjg==
X-Forwarded-Encrypted: i=1; AL+hErGbwx6NwaLM/wdGzV1+3U+Z2HxYZ3OzVxo9DOpUvoAMxvWmsHU6SO8f2c231oIZ8+Wo5kK4jow9s2kU@vger.kernel.org
X-Gm-Message-State: APuU4Z8fRb/2zk9w8qbgRtCtC1xnsvWT82h73x30GaojcudFZzTC1BsZ
	IgPYNVEiT7HtE+rABPF2Mk7+FWsnz4+ytK11e3iPbSimXls0wGcztqhn
X-Gm-Gg: AZFdTZd9h71qFQKKxoEL7fTpIHOpmZROoz55hVRYctO8Cu82+/FBP7XlX/kGYWdjYId
	D0uXMaywDSvx09V/PsXh8Fh6PlbDb41yrTQ94XzCd67WEqLS0PwTm1C1pfkJGctlTjgAGM+ettp
	z5IYuP3Vc45n59n95yd9vwylfud+ri+zVUrjPq8NhML+nUJzIjj1whWxR5aHI28ENjbfgNsAebP
	+AHvY/aGD+t/X+z1p8dOSGJW7x/hTTon/YGGmoZarYDxQCMe5/62VGJYl39WVI9mGiWdonUZiyM
	mnfVP4LyFVcwxU20s9Vvd0Xlj9YEruCWuwO6o79Y8aQN79mhcHUXCK0m4UkNfrDO5qSq18XReXI
	6yuFKrgvVnPfLA7QubD9tpMYW6InPUONw4F24YVd0+X2MyOENNdPlSOZ+cie1rRVagvsUHK9r4y
	xqhov+kzsLP2LW49+DHOUz31V3j7vcdT7mskmH9SyS7w8f8SItycxZJ0NUvtn46k4NSaxUQrCm+
	4S6uU+Ms3RhtmFM4Ru8XXsaoPs5qq9Wj6+EzsjKBQWwfYBInik/dq8KNhsD4ZKEUbYAs8s3AvG/
	tIId1G6lfYluamcZBMxWEaw0fZUEFRRLuYXwvxlOMOSM/rAkzYez2hCesusmnktDwgvQREiBD6h
	W2f5Lf5dkVOF0q6Q0rn2RdsJXVu/Fs8OdtP7geeqyepwUcJ69+dVa6AI/+gG+cv6j2qUO7oaF2B
	pqYgEO1Hv8UG6AMm1++L82+UlOIMVELaj3pmdyMuKGnbTbFC8jWBTrloU=
X-Received: by 2002:a05:6820:a788:b0:709:fa95:9929 with SMTP id 006d021491bc7-71c29b6c493mr224091eaf.62.1796752584530;
        Tue, 08 Dec 2026 09:56:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm13974647a34.25.2026.12.08.09.56.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:56:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 10:56:10 -0700
Subject: [PATCH 4/7] serial: 8250_dw: enable framed transmit on standard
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
Message-Id: <20261208-submit-serial-framed-tx-v1-v1-4-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
In-Reply-To: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Standard, unquirked DesignWare APB UARTs use normal 8250 THRE/TEMT status
and have a known transmit FIFO depth, discovered through the component
parameter register or supplied by firmware.

Advertise framed transmit for those ports. Limit the FIFO/PIO path to the
smaller of the FIFO depth, transmit load size, and 256 bytes, keeping the
interrupt-disabled load bounded. Generic 8250 DMA may raise the runtime
frame limit after DMA starts successfully.

At this point 8250 registration has not yet initialized an unset
transmit load size from the FIFO depth. Use that depth as the default
while retaining an explicit smaller load limit. CPR-only ports can then
opt in independently of firmware properties.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..a98654392837 100644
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
@@ -637,6 +639,7 @@ static int dw8250_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct dw8250_data *data;
 	struct resource *regs;
+	unsigned int tx_loadsz;
 	int err;
 
 	regs = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -767,6 +770,14 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	if (!data->skip_autocfg)
 		dw8250_setup_port(p);
+	tx_loadsz = up->tx_loadsz ?: p->fifosize;
+	if (data->pdata && !data->pdata->quirks &&
+	    up->capabilities & UART_CAP_FIFO &&
+	    !(up->capabilities & (UART_CAP_HFIFO | UART_CAP_MINI |
+				  UART_CAP_RPM)) &&
+	    !(up->bugs & UART_BUG_TXRACE) && p->fifosize && tx_loadsz)
+		p->framed_tx_max = min3(p->fifosize, tx_loadsz,
+					DW_UART_FRAMED_TX_MAX);
 
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {

-- 
2.53.0

