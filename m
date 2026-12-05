Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796473433;
	b=oAk2mkTSfo/gpb41a5ZJKRaBSB1ohWd1o4a+kkYnhsJ8tsJeyozx0cgNYg1WhOACPmMK
	 8o0nJ5YKvpLvjCcIMxbEvNw5e3uzR0aTsGqi10qSHaArkGZ+5gfwDhm9u3sVZ2qY/Biq2
	 auHX7GYCRkpJIdjeTGjv99bA11CSvFaqOx9KGeRSVEpEhJSmRYUHTY11ahNB9C0Sk5pVI
	 oJND0eqY1YX7WG1Nl5C4s34EB3JGRRfa+RvMY3Plc2LyFz18yy1OR40B8TU2raEmqqoyQ
	 +wdVBJPATcbttvJOaoAxowNcwo/1X+uwJFLFxWXjuUS6srSlmdgp6Ep8BwBvzsYJKYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796473433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=rIIQfUsVaQdL+vPeSNGAw6Q1QvccDwBnjeIBSVe/fos=;
	b=utwafFXQdTsCE0xNeRhwT82K1aGrA/QVH90HYnyeEzC7RhmAvBx30w1iJi3bLZmwvvCx
	 ctyuF9Dk1hajSeOyUFqIKl0HVGt+bw5gnjkr6SCB7GzC3GZ/+Gx5ntTQOYq8MkYz3oRzB
	 neHG1xlcgWoVUjMfO/t12AzkBB2bI+V84YyA42C9IC2giK52I7zD7OX7l7YP89vg9Nl3z
	 BttN2Khn8BX0DgPUAKH2eEqF79QbKIgK2G5RBLh8RbdlcWiE/4XpFA12f+7caC/iz3Nw9
	 mAg0trvMtBu+Ep9PDcG6TrXuz5T1+cWl14e57Mq/Hzx0nv7rtqFR/Tw4b8alIhpA1OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TXpm/w59";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7849F606A322;
	Sat,  5 Dec 2026 12:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXpm/w59
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7281F0092B;
	Sat,  5 Dec 2026 12:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796473433;
	bh=rIIQfUsVaQdL+vPeSNGAw6Q1QvccDwBnjeIBSVe/fos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TXpm/w59nMhBTMXmKyRJt/mOKCDQxQo4n+DYF0hFnisUMn6ca2m38SDhb6+MRQ/KO
	 I5IqxCZ9EvWhR4fYQ3sQg/96qxywgsOKKIwLJ7O7GFMOTjOyJgl97Zsh9V+19Pti9j
	 PJw5kNgUFz2KIGc49Y8zy5b4I24DPpHKqwxrUHCydx97/V5lBZVqzYEA0K53Em2RtG
	 T3AQ4BGEwbBYFnRTBoFUg4yTqjX0T1H3i39v/uuBhEsQonmDrZXFp1aC4x4xo+kBkn
	 ugG4kxS5jwc7zFt+V5t3AaYanCJigvO/KfpL+QOQ46DjUuQ5YqdvHh2iomL7mOeJ9y
	 RklXZF87iZnZw==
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
Subject: [PATCH 2/5] alpha/serial: Use shared legacy UART I/O port constants
Date: Sat,  5 Dec 2026 13:23:12 +0100
Message-ID: <20261205122309.104396-9-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1209; i=blum@kernel.org; h=from:subject; bh=GUyCLgVbLTtiElFLPRfOnv6ZnKmnFmdme3EQTFERflc=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNkiTLYSieesGuewaQYw3CvuODJx8+UPq89K3dp/KI317 9cHKsyHOkpZGMS4GGTFFFkezPoxw7e0pnKTScROmDmsTCBDGLg4BWAiNXkM/zQFYndukV393j6h ee3iSfdznOonHErZfi5lespTHut9d1UY/ldYTV6+yarVL8m32SPc1sgkt3OXu+evqJbAHsuCO99 2MQIA
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Replace the hard-coded port addresses in SERIAL_PORT_DFNS with
PORT_TTYS*. Drop the redundant ttyS comments and align the columns.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/alpha/include/asm/serial.h | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/alpha/include/asm/serial.h b/arch/alpha/include/asm/serial.h
index 7fa754cab5df..5e128cacca12 100644
--- a/arch/alpha/include/asm/serial.h
+++ b/arch/alpha/include/asm/serial.h
@@ -13,11 +13,11 @@
 #define STD_COM4_FLAGS UPF_BOOT_AUTOCONF
 #endif
 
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
 
 #endif /* _ASM_ALPHA_SERIAL_H */
