Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796473429;
	b=Hh7DtCVeNJH+VK08rG1jndtesQLRvjMHvJ6pMX6BKj29DynkzIeAbEpyvQqTinASsnYw
	 7I8V2BzcqmOEk9pnEd/rwcUpUpCAtBbCAbvsKX7L5kkMVz4BA5hYkeHH+qb+HA0irTLPV
	 p9hvxbJm2Yhpd8UvTblAMDG+zmX+5yJdAVsPofSBm+zRmdhUK7vGQrfqz8AFO1nbpfC/C
	 BJkHvDtRkvJP+dMWMId82+K36ZytYmETRcqKpvlz5vSJGRPtqsD8RLLKdNUL7GJ8cNCag
	 +E9C6m0d4CT3530N5EEfJyPJoB9ib+2omQNbhjK2y67oyemStQ+M4jUn/+TrSdtEtuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796473429;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=bHEmOPiPv9UD9kZ23F+kmHGB4nUEcbdCzflChyWsUK4=;
	b=o2twEPz1HydeqDuEis3LE5bh6cJmmclGaRM0FN5u1gcT2kmaPef9WhIztbaQMv7bDYQa
	 5+QBS/eATuFJVtb7zpb47AbQhpnXc/XRPBR2QJiH4AK7xPVQyzSHt1/OXwIiTjuai6yl1
	 LgdxcCxJ9S2voVWcHEtaDvZFoMgNhNwAxsvw0hDxOSjIB6AN2Z46YXC8x21sc3/QNK3Ft
	 vCvWoSI0h6NOCnb29/IukyhOJf8yf7P6ASCkf1Q6ZiU+wuiY78XbwBmjWDjNmRs/PU7Tl
	 6QrX6JnKg98w6M3vxceF/mytyNL+hKGqVY7HaZm1YgbnEvXkXkkfRoXMgK2ElBs7jcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrAwu5Wt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBDA606A33A;
	Sat,  5 Dec 2026 12:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrAwu5Wt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41D341F00A10;
	Sat,  5 Dec 2026 12:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796473429;
	bh=bHEmOPiPv9UD9kZ23F+kmHGB4nUEcbdCzflChyWsUK4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TrAwu5WtkhbAulsjffh+LKW3BN6/0NvOKEZwbnN5ny9N50GaCC21j95jZRcbJf8iQ
	 Vfp+AvBEV42kitjaNV37D7v6kDZY0SFVF+IeuQ8WGcjCm4gxZidowYfu2KfHB+Z+Su
	 LNbb0r+L75qmZ1fE/CbbbDxvD12AxkKg8A0iUClDpaJmgtqxlmWOSvyhW5jnTxhh6l
	 lStr41wNeFJHI23BAJSyeYvsoS4bb+NFBwkQ7pigipnNlMU913vBUP990Lmblc7FqZ
	 SkD9slyaUcVfLkX2qrzNh8ewptHlkVbKBxHKzA8dr0+RLUJTHCQ9cEjgqB/oNTXaYn
	 yEgsUly5N6e6g==
From: Thorsten Blum <blum@kernel.org>
To: Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: linux-alpha@vger.kernel.org,
	linux-m68k@lists.linux-m68k.org,
	linux-arch@vger.kernel.org,
	Thorsten Blum <blum@kernel.org>
Subject: [PATCH 1/5] asm-generic: serial: Define legacy UART I/O port addresses
Date: Sat,  5 Dec 2026 13:23:11 +0100
Message-ID: <20261205122309.104396-8-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=722; i=blum@kernel.org; h=from:subject; bh=6IYlCfo50HC7lIp1erzDCmpY61cEBts9NemwJfUN2aA=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNkiTNaCARseCNvemH4pSfLOGsOtbVLWfgKuPy3jDrhEl K6RKZrYUcrCIMbFICumyPJg1o8ZvqU1lZtMInbCzGFlAhnCwMUpABNZF8LIsCahVy/oiFMaD2+s 5dZrs7aFCmUE6iW0Wyg0XP4wd3G0IsN/Zybb6J/FpjH+gbvfNiVwHrgW+j/c51TsEQ577a4dpQa cAA==
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Define PORT_TTYS0 through PORT_TTYS3 in <asm-generic/serial.h> so serial
port tables and serial drivers can use names for these hard-coded
addresses.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 include/asm-generic/serial.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/asm-generic/serial.h b/include/asm-generic/serial.h
index ca9f7b6be3f0..23a4a72f7493 100644
--- a/include/asm-generic/serial.h
+++ b/include/asm-generic/serial.h
@@ -11,4 +11,10 @@
 
 #define BASE_BAUD (1843200 / 16)
 
+/* Legacy UART I/O port addresses */
+#define PORT_TTYS0 0x3F8
+#define PORT_TTYS1 0x2F8
+#define PORT_TTYS2 0x3E8
+#define PORT_TTYS3 0x2E8
+
 #endif /* __ASM_GENERIC_SERIAL_H */
