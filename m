Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796473446;
	b=R1EXnqmDBuA2O3TthaTWyVBgw8uIc4IzRFgykfI4BEkb4vT41xqT4yVxZiahGYl6GeAx
	 LDVkem/SqmyGl2rISri489g7E8Jsz7h19PufUdD2OKsn8LNYm7EfLqjuFIjBBhq6Gsoxj
	 x+T9heqrpa7+TrswBcFY6lxgIpPDE3+JFwxl3z8Gvx7r/O4M69/gIFBwCOAduRT7BJOLc
	 /yQyD4NFz4KiT+/0RaOXAsXeGpDWRKj0dBKijX6lCH0WhTW4jhjw2O1ed9mD4H9sZ2mN8
	 HhcIS8nKjT6kTq92Xymc7crQWos5rNu6J+r7BW/DnM8JY2YP1s1TcOKarKLsBJyWs3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796473446;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=ngMXCddus9LmDWtBsq+pgLPXq14mPsULCkOalC2Jo5Y=;
	b=nnlXtka+M26DlKYcXtZBgmeiVx0i3XY+OINnpXkfAKLl0VWuEKQ9Dn7vmYNS4njm4UlM
	 p+rORVSM8G5qJNhvLKHQZmlviIKwK2OklRfalwMWXty9txvaVzfmr2MSEF0UTECaLHiTc
	 /N6c1g35UA2qrz7ZDCdpWJjEjgQHzxO6sCkTMlLa9Ngk/Cj6MJfpOpdBkLV9fMdjiWlur
	 GTHobbR0lIaG19fwzpD6283hmtbEavpCBH/92sPYIm71DO4d+3snWOEleNrqqdJY8vjux
	 ngo+esoZHAf662QPEsBrZQujZMMikLqDIFRJ86ahJDZV5TrbjBI9jfEgYzjpWtTmmbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlfEutJl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA69606A322;
	Sat,  5 Dec 2026 12:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlfEutJl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D29F1F00A11;
	Sat,  5 Dec 2026 12:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796473446;
	bh=ngMXCddus9LmDWtBsq+pgLPXq14mPsULCkOalC2Jo5Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JlfEutJlfQ/JB7JzYRp6KS1xSUfZgF0t5Q/o6fgoD8r+2/KgNm6e/FKv07EDDND05
	 Tul2L4mmDC0P/mQYJ7Z+VwMLs7hkR24mNIAzL075E+cWPeQ2MeFcb5ZZKezFNSYm3r
	 TVNMgWEcTwZaawhQQtRU7H714AXfXchBkZ4Mbp0WfbWkfTc4LnCFhLLU03rzYdP5Al
	 WcL5Dpu1GT2nYOsWM/wUVPVwHozbwlYWDP4lbzmRg1skHoGVbp+Fom9ZmApdJP3IT+
	 4CXSB5P1ZXddEwR2cPf9TZYykJAmwjODwIxynqZg5cB5sGcJKpRXFUdEx3wtpA8+NK
	 M30mfYGiVr4Aw==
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
Subject: [PATCH 5/5] m68k: q40: Use shared legacy UART I/O port constants
Date: Sat,  5 Dec 2026 13:23:15 +0100
Message-ID: <20261205122309.104396-12-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=855; i=blum@kernel.org; h=from:subject; bh=w4+DE166q/e9DDV3br3XsXpZl6oalr+hxSbbUKceGvo=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNkiTE6+rB8fGnCpNy5b6dKdHVp/ifGctGiosvwv626/Q y336jZ1lLIwiHExyIopsjyY9WOGb2lN5SaTiJ0wc1iZQIYwcHEKwET8chgZuqq8Xqm/L34ifd5+ 0ZUP4Urhh/WCmzLlE48v3CA5M8CzmeF/VnWPzUfTw3fO9EaecvLIbCrZ1yk1Z3uX/p5d8uIvfr9 nAgA=
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Replace the hard-coded port addresses with PORT_TTYS*.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/m68k/q40/config.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/m68k/q40/config.c b/arch/m68k/q40/config.c
index ed59a742baae..934f7a63d75e 100644
--- a/arch/m68k/q40/config.c
+++ b/arch/m68k/q40/config.c
@@ -24,6 +24,7 @@
 
 #include <asm/io.h>
 #include <asm/bootinfo.h>
+#include <asm/serial.h>
 #include <asm/setup.h>
 #include <asm/irq.h>
 #include <asm/traps.h>
@@ -124,9 +125,12 @@ static void q40_get_model(char *model)
 	sprintf(model, "Q40");
 }
 
-static unsigned int serports[] =
-{
-	0x3f8,0x2f8,0x3e8,0x2e8,0
+static unsigned int serports[] = {
+	PORT_TTYS0,
+	PORT_TTYS1,
+	PORT_TTYS2,
+	PORT_TTYS3,
+	0,
 };
 
 static void __init q40_disable_irqs(void)
