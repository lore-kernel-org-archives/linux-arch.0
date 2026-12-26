Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310140;
	b=lZ/iSL42GsJhlMfLQYD8ZTTD46Oo9M/MQevCVgo+8yAWid74p12N5OiCgOPzB4BS3+R3
	 C4SR6Htv3kqhkv82kCVQgo2p7goHKAIs1fnDgYFmmQZGTFVGopugrALQCy/v6ouU5qHu8
	 3m+l44g2K9ZXp3KeUbWbhljrJBDhwhMFcKeSmFZswnC8VYtuKVaUJkKSlKWFxugQvM+80
	 Cl2qgSWlRgmP3fdtIjtnxbGYONvmWmm+dKktS5yjcGJXBs3rC2VKv1oyZ0O+xHl0URO4n
	 Yp3cP0UnrN51v7rfrUqTj2M2h5k8b0SstKsKhrjaTlJrPm1xcYwI9ktQkHpKntE9xuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310140;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OmqFxWrDCNtaqcQK+M6eyLX4zVIqKh3I7CrMDf4M1zY=;
	b=SQE8P+jXa/KrMMsn47ls88mpm28srer7nffS9ouU6AGkAFGza89oe7CpX/ZubbNrBXnQ
	 furOObN6BLxAiMZ6vKSX2Vc7g72ZF64UE9m5wbd4ZmjZmzvIe+FvMy5QMcfqD0xg72JZP
	 2C5kMArwH/ZnGFIZ2UmzCxE7IluJzHa81v9nhSfSKek+01YWqBDwvWjKIIhgi7rHqXjON
	 lNTvc4X9U2WyVAY6gYBR935pZd6svrH+k1D3wQwhpr0eKpqKFqTQZHnTNBnVMG2HCK6Gt
	 I4pSZ5JWgUpwaX6x7O5XMtEVLc+/RY5/wQxEzr8Yq5k4unp9HDG9n2nP5iXCxWZkDUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnBNGOad;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2CB606A689;
	Sat, 26 Dec 2026 18:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnBNGOad
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798310139;
	b=xIHe9QEQ47l0AYXQRcstjerS/9Mpm0AeNKMRlvQNh/e9S3Mxozz9qCkx41/ZccK+FIEk
	 qf7PCBnWbQScPSDU7UoBW7SsTro+z5A1MAc3Bidp+dzBGuAqVkCvOFsTx6q3gnvq5axGu
	 W3Wz9AAamHoMCh0YssHYRtSsHPhInG2LovWM3S/GUd307kY0BZlvcglIesC7bWjBz4JMK
	 CO8ElMqhUgOQfk49PeLBhI/7rkKfWNX84Q3u4R8GqFv0HchoUlVyYEWgeDCsNPbhie2kt
	 AzmfJLWDKgaQCSEQ/uC22al96Vdg3FDKeMKhWpf2L7H1obomTVRTzYAuQUA58J+323w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798310139;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OmqFxWrDCNtaqcQK+M6eyLX4zVIqKh3I7CrMDf4M1zY=;
	b=e/joN7fd0Jv8a3q2LBiLfc8wH6WIN3Nwh7OULv/NfzlUyl1d1q8b1WMWl6w1DqNd+dfK
	 3IW+5Qy5hev3+DI1yDz7keJF2DHeUkSDc7v6MjHak9r/vFHG5Ke20VAsLLb6zRIItuU2U
	 LhGuuIrdUS+R7tKn8+55S88ev3yu6U+tjZedowA36TE5c7K6bbb2liEf7yuxJbs7aqG/w
	 ZSZZCTDA2Ju82U17yI5Zgg2Dd8GYU+D0DGmOpO0kwYgrjTNQoDqf4utIwWOKkDQjn6fhP
	 fs27yA/qC0bdUNAmzxn9Uh4WTjTwhg2eeNfS6aKiwvtYmB/rbHAQROHHg3iAO51GebQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B41F31F000D9;
	Sat, 26 Dec 2026 18:35:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310139;
	bh=OmqFxWrDCNtaqcQK+M6eyLX4zVIqKh3I7CrMDf4M1zY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZnBNGOadB9aO4I4AHKBKCGxQuU6HUfRbJXZqV3xUYq6tG9Ng/Xj60cYyAZewFkbaR
	 YtPBVVPzEr8CNGtsJRuXYDDtxkpzi7SYfO/Q98E4ha3SkqfXYoiEACMMK8L3+4VnQR
	 RyEgmLZIjZxY11b4+3hN5f0RRT7EgfmtDvBuWpTD9xZMNhWVGw2C5WeYJTlPiQ1/zu
	 GSSGio6KQH+7qWW/s8A5veUSIiawoDX26FuvzFLmihZBdfOdYwzeBOwumhz6M2za7u
	 qGALB0j/KT0UQW9JkWdDW9NqvqSJPQPRlrvpnooc/UOKmS0jLDvtqc1HfZtYQwhmUK
	 /HZctJVsU2ijw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F34857E14;
	Sat, 26 Dec 2026 18:35:38 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:35:19 -0700
Subject: [PATCH v3 5/6] dyndbg.lds.h: keep __dyndbg sections explicitly in
 module linker script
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
Message-Id: <20261226-vmlinux-lds-v3-5-245fba1c80de@gmail.com>
References: <20261226-vmlinux-lds-v3-0-245fba1c80de@gmail.com>
In-Reply-To: <20261226-vmlinux-lds-v3-0-245fba1c80de@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Jason Baron <jbaron@akamai.com>, 
 Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
 Aaron Tomlin <atomlin@atomlin.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
 linux-modules@vger.kernel.org, Andy Whitcroft <apw@canonical.com>, 
 Joe Perches <joe@perches.com>, Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798310136; l=5222;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=L1HMpRxC4JJbob+T0IS2tcoSqE4oBh6uiUSABBkrhnU=;
 b=y/73CpxPZWQEgj0eLO61DvcxP8yG2mbkVx/KHsqg5dgmlHgdRwBLtTZE1a5htebTRhst5iW36
 21zrh0Vvj3PBBxUlnMMdFiaB31mnojj5OlHxc1+wjl5Ru2MFF62XxLA
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

Isolate dynamic-debug's linker script sections into
include/asm-generic/dyndbg.lds.h with 2 macros:

- DYNDBG_SECTIONS(): move the 2 BOUNDED_SECTION_BY(__dyndbg*) calls
  out of vmlinux.lds.h DATA_DATA into dyndbg.lds.h, preserving their
  __dyndbg_classes then __dyndbg order.  vmlinux.lds.h now includes
  dyndbg.lds.h and calls DYNDBG_SECTIONS().  DYNDBG_SECTIONS() stays
  unguarded here to match existing vmlinux.lds.h behavior.

- MOD_DYNDBG_SECTIONS(): keeps the 2 sections by name with KEEP(),
  aligns them to 8 bytes, and sets the output section base address to
  0 for relocatable module linking.

dyndbg.lds.h includes bounded_sections.lds.h for BOUNDED_SECTION_BY().

scripts/module.lds.S now includes dyndbg.lds.h and calls
MOD_DYNDBG_SECTIONS() right before MOD_SEPARATE_CODETAG_SECTIONS()
(consistent with their placements in vmlinux.lds.h).

This isolates vmlinux.lds.h from further __dyndbg section additions.

Cc: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
v3:
- Restore __dyndbg_classes before __dyndbg order.
- Add blank line after #include.
- Tighten v2 description wording.
- Drop Reviewed-by: Petr Pavlu from v1 pending re-ack on the rewritten
  MOD_DYNDBG_SECTIONS().

v2: Address linker script review feedback for relocatable modules.

MOD_DYNDBG_SECTIONS() previously used BOUNDED_SECTION_BY(), which
proved problematic for kernel modules for two reasons:

1. Unwanted Empty Sections:
   BOUNDED_SECTION_BY() automatically generates `__start` and `__stop`
   symbols. When applied to `MOD_DYNDBG_SECTIONS()`, the linker assumes
   the sections are populated due to the symbol definitions, forcing
   empty `__dyndbg` and `__dyndbg_classes` output sections in every
   compiled module, even those without `__dyndbg*` input sections.
   Since the module loader uses `section_objs()` to locate data via
   ELF headers instead of relying on `__start`/`__stop` symbols, these
   assignments are completely unnecessary.

2. Non-zero Output Addresses:
   During relocatable linking (e.g., `ld.bfd -r`), omitting an explicit
   base address causes the section to inherit the current location
   counter. This results in non-zero sh_addr values in `.ko` files,
   which is confusing, degrades compressibility, and can cause issues
   with external tools parsing the ELF.

Fix both issues by dropping `BOUNDED_SECTION_BY()` in favor of a simple
`KEEP(*(...))` constraint and explicitly defining the sections with a `0`
base address: `__dyndbg_classes 0 : ALIGN(8) { ... }`.
---
 MAINTAINERS                       |  1 +
 include/asm-generic/dyndbg.lds.h  | 19 +++++++++++++++++++
 include/asm-generic/vmlinux.lds.h |  6 ++----
 scripts/module.lds.S              |  2 ++
 4 files changed, 24 insertions(+), 4 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index f5e41ccacbdb..6ea8a28a76e0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9575,6 +9575,7 @@ DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
 M:	Jim Cromie <jim.cromie@gmail.com>
 S:	Maintained
+F:	include/asm-generic/dyndbg.lds.h
 F:	include/linux/dynamic_debug.h
 F:	lib/dynamic_debug.c
 F:	lib/test_dynamic_debug.c
diff --git a/include/asm-generic/dyndbg.lds.h b/include/asm-generic/dyndbg.lds.h
new file mode 100644
index 000000000000..065d9dd0ee8e
--- /dev/null
+++ b/include/asm-generic/dyndbg.lds.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __ASM_GENERIC_DYNDBG_LDS_H
+#define __ASM_GENERIC_DYNDBG_LDS_H
+
+#include <asm-generic/bounded_sections.lds.h>
+
+#define DYNDBG_SECTIONS()						\
+	BOUNDED_SECTION_BY(__dyndbg_classes, ___dyndbg_classes)		\
+	BOUNDED_SECTION_BY(__dyndbg, ___dyndbg)
+
+#define MOD_DYNDBG_SECTIONS()						\
+	__dyndbg_classes 0 : ALIGN(8) {					\
+		KEEP(*(__dyndbg_classes))				\
+	}								\
+	__dyndbg 0 : ALIGN(8) {						\
+		KEEP(*(__dyndbg))					\
+	}
+
+#endif /* __ASM_GENERIC_DYNDBG_LDS_H */
diff --git a/include/asm-generic/vmlinux.lds.h b/include/asm-generic/vmlinux.lds.h
index aff2a57daede..a85789a4493d 100644
--- a/include/asm-generic/vmlinux.lds.h
+++ b/include/asm-generic/vmlinux.lds.h
@@ -52,6 +52,7 @@
 
 #include <asm-generic/bounded_sections.lds.h>
 #include <asm-generic/codetag.lds.h>
+#include <asm-generic/dyndbg.lds.h>
 
 #ifndef LOAD_OFFSET
 #define LOAD_OFFSET 0
@@ -346,10 +347,7 @@
 	*(.data..do_once)						\
 	STRUCT_ALIGN();							\
 	*(__tracepoints)						\
-	/* implement dynamic printk debug */				\
-	. = ALIGN(8);							\
-	BOUNDED_SECTION_BY(__dyndbg_classes, ___dyndbg_classes)		\
-	BOUNDED_SECTION_BY(__dyndbg, ___dyndbg)				\
+	DYNDBG_SECTIONS()						\
 	CODETAG_SECTIONS()						\
 	LIKELY_PROFILE()		       				\
 	BRANCH_PROFILE()						\
diff --git a/scripts/module.lds.S b/scripts/module.lds.S
index d0f200428957..5950ff8edc31 100644
--- a/scripts/module.lds.S
+++ b/scripts/module.lds.S
@@ -5,6 +5,7 @@
  */
 
 #include <asm-generic/codetag.lds.h>
+#include <asm-generic/dyndbg.lds.h>
 
 SECTIONS {
 	/DISCARD/ : {
@@ -56,6 +57,7 @@ SECTIONS {
 		*(.rodata..L*)
 	}
 
+	MOD_DYNDBG_SECTIONS()
 	MOD_SEPARATE_CODETAG_SECTIONS()
 }
 

-- 
2.56.1


