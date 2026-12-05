Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796473442;
	b=bfbMfKhDD6sunmBHhCR1cKbkHfxzfaGHk8aexVltxfaiIUg9wth0/VsAp3ZKUvCOMWnT
	 zaY21hDJNcvG18UzSDKD8L8y8IFbKl6f1PouMFPHaZcirZlJI5Ejt2/dLT5Wwb1k5oOu4
	 Jt3hjdW2TPIAmmzySKWsn3jwHCS2u11TjpfBV2jurHI7tVqts6rTOLEMFM1HpTqOJ8+hX
	 cBXpudEool6GalBH70rd3ZWFesuxe8WRIkoBMm6OnqUNBnPpLRqZVoUP2QBW154PZxbBX
	 Eea+wIn4L6FP+JImLI8UvX4cgIAvhz2gTSk4hC7s1o21mbcSoJbdkTHlgW06cXfy9Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796473442;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=tEL6YKil+OL5vWHraJ96sFICPNoqf+0jQN1bMKOZfFU=;
	b=Yg1kFt6jVvKwWsFekVpitVmZBRHjMQqHcMHRzt0ZzMrZe6yXBAjoyaUAefniQhtKuIz8
	 jGZFJd/pleLgv3xkzl1zOIGaOH1axfC3xPZuZ93oSMkbaSIeNX+pzuio6KAokWvqlXK6t
	 9l66qV9iPCkiHfUyutukR/Y8tGF8kO5VvcuXbJ50NXBWrwkwgaRk9uekydhm96Z4GAQMD
	 x8uOP/xeFd8lnLe+bqOqZYofo7ZCrVPAfPuT/SDafRbZCwuajUUsYW10kTBpuIYEhcGOb
	 0MkilCGjY7I6KMFOgetc31QayZi/Bs59+4T+Sz3zupDlXAkCXjuU4x1lSpg2IFnH4JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gV6rs0F1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F39E606A335;
	Sat,  5 Dec 2026 12:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gV6rs0F1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 524CC1F0092B;
	Sat,  5 Dec 2026 12:24:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796473442;
	bh=tEL6YKil+OL5vWHraJ96sFICPNoqf+0jQN1bMKOZfFU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gV6rs0F1BnBhE7035M8E4u1fIY8bhUzfEysC+RyVx4uVWEyXMyyeaVWm8DNbScnQY
	 npqNaIWzJJxCldKYiCVH4WS1eu2Tn8fU7oUUgC3r4P2+XiH0ImzfvB+oBqauTOlyA4
	 j6vUWPrqcxVx70y8mmPdiOzebeTQnrwCfVmouMO3NQ1rWjOfNj7KhCsYg9FPGNgkuT
	 jea5PkqfxSTx/KdnqUaLjZSpw2Hlae9vVMQqYCO+n7Rg1fhM0sdMERq5KkiXIMMjXd
	 pJ6yNS5YCE4Ew8BmZvnsQX8pVkUphAKsRT8kXKEQlyEkLUmF7mVOitqWlDb9R2vTq9
	 K03KhxUGXW5rw==
From: Thorsten Blum <blum@kernel.org>
To: Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Thorsten Blum <blum@kernel.org>
Cc: linux-alpha@vger.kernel.org,
	linux-m68k@lists.linux-m68k.org,
	linux-arch@vger.kernel.org
Subject: [PATCH 4/5] m68k/serial: Use shared legacy UART I/O port constants
Date: Sat,  5 Dec 2026 13:23:14 +0100
Message-ID: <20261205122309.104396-11-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205122309.104396-7-blum@kernel.org>
References: <20261205122309.104396-7-blum@kernel.org>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1189; i=blum@kernel.org; h=from:subject; bh=45sYk6jyKsxGrY9LYJMV5YEPtCz/sWl2tJSNnIPdPP4=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNkiTI7/dgfJek/8o//0ycHFEyY99j/U1b6Vn+vssurQc yaXii4e6ShlYRDjYpAVU2R5MOvHDN/SmspNJhE7YeawMoEMYeDiFICJ6Icw/E8J7ZXZsfPmL9nE qct/L5P58+7g+rX5k3osYjO6AmaH35RnZFi4Yunn1ZE/CkK5tGLWcP+b01z05l3ApOhw/uDlS0V ev+MCAA==
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Replace the hard-coded port addresses in SERIAL_PORT_DFNS with
PORT_TTYS*. Drop the redundant ttyS comments and align the columns.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/m68k/include/asm/serial.h | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/m68k/include/asm/serial.h b/arch/m68k/include/asm/serial.h
index 866ef25a74a2..8f9847eb0b9d 100644
--- a/arch/m68k/include/asm/serial.h
+++ b/arch/m68k/include/asm/serial.h
@@ -14,12 +14,12 @@
 #endif
 
 #ifdef CONFIG_ISA
-#define SERIAL_PORT_DFNS			\
-	/* UART CLK   PORT IRQ     FLAGS        */			\
-	{ 0, BASE_BAUD, 0x3F8, 4, STD_COM_FLAGS },	/* ttyS0 */	\
-	{ 0, BASE_BAUD, 0x2F8, 3, STD_COM_FLAGS },	/* ttyS1 */	\
-	{ 0, BASE_BAUD, 0x3E8, 4, STD_COM_FLAGS },	/* ttyS2 */	\
-	{ 0, BASE_BAUD, 0x2E8, 3, STD_COM4_FLAGS },	/* ttyS3 */
+#define SERIAL_PORT_DFNS							\
+	/* UART	CLK		PORT		IRQ	FLAGS		*/	\
+	{ 0,	BASE_BAUD,	PORT_TTYS0,	4,	STD_COM_FLAGS	},	\
+	{ 0,	BASE_BAUD,	PORT_TTYS1,	3,	STD_COM_FLAGS	},	\
+	{ 0,	BASE_BAUD,	PORT_TTYS2,	4,	STD_COM_FLAGS	},	\
+	{ 0,	BASE_BAUD,	PORT_TTYS3,	3,	STD_COM4_FLAGS	},
 #endif
 
 #endif /* _ASM_M68K_SERIAL_H */
