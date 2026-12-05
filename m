Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796473438;
	b=e7z+YKqKSBKFgn0UAWEGLqiQxM7QRU2FkNqtzHPo8uqahJUkloxv+q1P/6zDCBymCuno
	 sDA4A7c0A8ilYSD8m2JkDMy5e36jReCZqEj4EO2gYzUJpC0c9sYzoOSSc0PqcdokCTSJb
	 rGDQoB13kXkDIgfL+7uTHBZE3evQmkTkFhKJ0CsoVsc2pN2+1RPSmCKG12AkkYUeb9Tgu
	 Ly0BOi7Z4z4+COyvzJkViH5+ipbij6M968aNqXMx+tQuB0+kqZuFyJpRwaY92IB5fXH+B
	 /zgVeJliEy4FWrkWyoqu/ICACrrQCqWxLhTm/Rv1+MaJmAApArWexegEwBfBRN9TDJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796473438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=9LSvY+wkMG/ZS2oB9N9JzwSqGxNKjGylOGQhvgWDwtI=;
	b=YzzzV03J/aH17dpsnbUYiqTKXSZGCYaZWxVP+9VLySd9D2XFhXyr+fFe/tvy1YrQl+qt
	 86OucLjieAmw1EUuW4bL6pdCBkwwEFa4Q1zFIdErFCm/40CV31uogwW/vL510SaBpEhS3
	 t3+uPJM15LjPX7IIOt3dkP+kxhCAsC6CpuvR5JVPUPQPsZLklKKHmiMVp4huWK8u++XBB
	 uxidwixqgajNGcIQ1q0QzVI7JUUpdz8KaRKYRRlLV2DRkTkMuh3FFqAX0ZNha2LfMZMtP
	 RbQmgEqZAVAGpYY44+tpy2d0g3Vh0q6zOhBfOSPxiBjvJHHyUzh85i6umNT9WdhHavQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZgi6VB6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5D8606A330;
	Sat,  5 Dec 2026 12:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZgi6VB6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E1331F00936;
	Sat,  5 Dec 2026 12:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796473438;
	bh=9LSvY+wkMG/ZS2oB9N9JzwSqGxNKjGylOGQhvgWDwtI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VZgi6VB6FLfDoljubq/HkIrRoinpY6eblIOjnTXfBZktsupy2lPmNg1FZe+rI4tqq
	 33eaWuEYS5gu0xlP4rexgvYuF+qv6G25pNRdtIx7mFKjjI90sksJFxAhNeqLpxbWgm
	 XmIMOiSicuBhdZqT/CaAuYWjCq7bhY6XpjyabUVhUceCnFDTRU4aKgW9liT2BjzvNl
	 PesFKykFPkfV1MgX4ISLYNiI4MS2crfloqeeoR1dcf5+ffflcl10tp2GDnTpJPCYFx
	 oXH/2JVo4phTxbB3wNAYlDFFq0LmgA6rRGN7YlL6XUpxXiW4cOrpz98wgnAB8QBzzH
	 Cs9gEHtLcb/bA==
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
Subject: [PATCH 3/5] alpha: Use shared legacy UART I/O port constants
Date: Sat,  5 Dec 2026 13:23:13 +0100
Message-ID: <20261205122309.104396-10-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1542; i=blum@kernel.org; h=from:subject; bh=d7ZFyz/IC3bYzj1sqBTxHUoiFZAOQuYl1+tt1rs9z9E=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNkiTPaPPu/Z4FTbnl2fUHvcvq6ooNH1RMX0OauuCTKfk /NjNO/vKGVhEONikBVTZHkw68cM39Kayk0mETth5rAygQxh4OIUgIlUxzD8z+/SmMJ+XlL10svW vKiyelHjfgvNZzEO7Fev7fv+J7skg+GfRtBttjMOZWrlTnbWKyvXPny811Vw/WbpxZGxB8wU/n/ iBwA=
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

In smc37c669 and smc37c93x, replace the hard-coded COM1 and COM2 port
addresses with PORT_TTYS0 and PORT_TTYS1.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/alpha/kernel/smc37c669.c | 5 +++--
 arch/alpha/kernel/smc37c93x.c | 5 +++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/arch/alpha/kernel/smc37c669.c b/arch/alpha/kernel/smc37c669.c
index a5a6ed97a6ce..720d6c6deecc 100644
--- a/arch/alpha/kernel/smc37c669.c
+++ b/arch/alpha/kernel/smc37c669.c
@@ -10,6 +10,7 @@
 
 #include <asm/hwrpb.h>
 #include <asm/io.h>
+#include <asm/serial.h>
 
 #include "proto.h"
 
@@ -106,9 +107,9 @@
 /*
 ** Default Device Function Mappings
 */
-#define COM1_BASE	0x3F8
+#define COM1_BASE	PORT_TTYS0
 #define COM1_IRQ	4
-#define COM2_BASE	0x2F8
+#define COM2_BASE	PORT_TTYS1
 #define COM2_IRQ	3
 #define PARP_BASE	0x3BC
 #define PARP_IRQ	7
diff --git a/arch/alpha/kernel/smc37c93x.c b/arch/alpha/kernel/smc37c93x.c
index 8028273f0d16..0a22efe784d7 100644
--- a/arch/alpha/kernel/smc37c93x.c
+++ b/arch/alpha/kernel/smc37c93x.c
@@ -11,6 +11,7 @@
 
 #include <asm/hwrpb.h>
 #include <asm/io.h>
+#include <asm/serial.h>
 
 #include "proto.h"
 
@@ -71,9 +72,9 @@
 /* default device addresses */
 #define KYBD_INTERRUPT		1
 #define MOUS_INTERRUPT		12
-#define COM2_BASE		0x2f8
+#define COM2_BASE		PORT_TTYS1
 #define COM2_INTERRUPT		3
-#define COM1_BASE		0x3f8
+#define COM1_BASE		PORT_TTYS0
 #define COM1_INTERRUPT		4
 #define PARP_BASE		0x3bc
 #define PARP_INTERRUPT		7
