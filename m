Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310139;
	b=x//SQao7mtdMUOgKFEMAVeHOltqH+5Ki2IolYQ+CELpkqqEvh21Uts36J8RW+owSnFwf
	 Mc/GrxYalmj6ZYPDK9594tRrfBL+OORB8VW+Wqb5+TPPOaEetP0y3e2B6Z57AgTFHnILL
	 pzqNci/COjYpDmRVpzCjgqqa0tDQ62TdXKUZeIibXsOLVcDM+oqnET5C83kDXt+kKBByw
	 WCy+4BIt9kLbbeBoECL4+iOV630sJQwXi7Hl/gj356xCyuEtjrNK6s/TSfRwLgS2Bhhwk
	 RT02Xj/nffybhaXYUBhvoi+FB3AYiz/6Sq8l5nF7/0MT7FV0qaPruC10hCL0rwk1vzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310139;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FOvcVHXxcXmLhgFFgayxBfDcL4LJ7KQvnEPOQFjozXI=;
	b=5hRQSnIEcGBtCgTzvABG+eftfEF7xdZTk2SoQJZkVA5YtTwCLk3o+Pgu/cG2HZsVAA8B
	 iV6M5aEXTHn3kQqULKdu4l301T6LpUO2jxU9cEjR9DZ25cOVS3VmENYsXwHR7rPaajrok
	 bBis3bgJZxY9sRx1GIN30azAFgHgN1w3vDfLj8QeVQDttdZbtVEStoWqjCj2P/p1erCDN
	 GsoLI3nzcWSmA8KxEA9oltx0Nfkk3ezTSsfHAHgbWf0yKxhG4DDGjCG4V0OIzmtxMnF4A
	 zjkalPB0tTTbZffVY7FBpkIGlJp+GOy6cL6wvh8HiBT2tvHG7sWojwp5xnzhywET/RQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ec3riJq3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F41606A32E;
	Sat, 26 Dec 2026 18:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ec3riJq3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798310138;
	b=DoNwRVqYuj9GHp/kOT62s+Rx16pSw4OXaIwgyk5u1/Jrumiba8Adq+ANp7GLwTvRg2eI
	 Ssap7lt4Voi9hytd13YBixRhYD9bY2GnzYWgQ/JcYlE8rwrOH1ADzfqjCujSVb35YQ7JN
	 SvkNHJVqZ+8a9M76/+IJEXPaHTGCuIB+GMTxMx1Z4ZIrjjMBiweQpqBYgXG3Nq1AL08sq
	 TJDtr4k2dFgdF61F5bXRbkf8TBXPhnj7GpGYlJ1vkc8PSwCM8lnCMgjd9tut7sLz6P/gL
	 kxLtwxauFgRaWRu5zQu0C4eZI2UJ59Vqw5TeLQAkE2JILLEULLYNHi5l/D1bXcr9uLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798310138;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FOvcVHXxcXmLhgFFgayxBfDcL4LJ7KQvnEPOQFjozXI=;
	b=WrnJWx4IRNs/qesvtHQHfbO9OqEszvVjlgAl59f+bpE7IGGTRAas3rb4zf8jJm1jqT2z
	 0Eb95Lx6EY7R832DukMbzfSDMo9xcg94y5Y/6vGcFFSD1wyH+jmLa2K8GXb8n+M2elrYO
	 OVqBJ7OaDJcmwIz8LUP8wZQJJfrLr5QN/pPgXOAB0oAaVFOhsd1uRklbmpRv63IRlvFu2
	 Q3EevpNmNyvYDWvqbAbmkdRA+jeea/mCLUG+cenJ+UtNf2ViWxqa7T+XMGR5pvejz2D6x
	 AmA5yjnQunkd3hqZKlnAkoJeF+HnuXQ07QA5aVAJuaI+H4yUUGoAv/k86rMTYureW3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DB6C71F000DB;
	Sat, 26 Dec 2026 18:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310138;
	bh=FOvcVHXxcXmLhgFFgayxBfDcL4LJ7KQvnEPOQFjozXI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ec3riJq3TM7xkYTNIs5ds0vkcMWTVKYPeR9WfsgBqduFXfTV4yVGI3PyNJHFB7EiY
	 Y0KilrqZdmvGPx6bgK9qBUqEOrAJKQC0bT/JZyxYY0B1fYyatAze7J3pECxjzESEc9
	 kcXR0lu0ZHb5xRqGA3R3IKvhKR5G04kPj2ak/IlxDr8U3AEyCaP80X1H+WdxgcpIEI
	 2pNr4jREa04BWVayZSL2tzXKM7apH8j1xBmQvYiqpmuB3qOi7qOecoEfknF3qIPhcB
	 Q1gARiT74I0dXcgwwi/mZOw4PPOwsWn6Zpy5vJHtr9pKIqBPcsNUsvJ8T0rbQLVcqx
	 hMnT/QqsOON2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6BED957E08;
	Sat, 26 Dec 2026 18:35:37 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:35:16 -0700
Subject: [PATCH v3 2/6] vmlinux.lds.h: refactor BOUNDED_SECTION_* macros
 into bounded_sections.lds.h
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
Message-Id: <20261226-vmlinux-lds-v3-2-245fba1c80de@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798310136; l=2991;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=MjGHSetJtZXMR6cHaYwETLHmbPmSm9tA0YYehCNXx5k=;
 b=FLQy4vM0sgX8QoejmZMQVjNrz8irAdJb65VFMBrF9eK/pLtOTibwpwGcMtcCPku0Sw8yndQmi
 bwL7mU6JprRBTmE8j+RScoxSDJwkd5/MY5ECXp+JSFPvXfVP809xmPq
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

Move BOUNDED_SECTION_* macros to a new helper header,
include/asm-generic/bounded_sections.lds.h, and include it back into
vmlinux.lds.h.  This lets dyndbg.lds.h pull in BOUNDED_SECTION_BY()
without including all of vmlinux.lds.h from scripts/module.lds.S.

Cc: Arnd Bergmann <arnd@arndb.de>
Cc: linux-arch@vger.kernel.org
Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
v3:
- Align SPDX-License-Identifier to GPL-2.0-only.
- Rename include guard to __ASM_GENERIC_BOUNDED_SECTIONS_LDS_H.
- Clarify split rationale (dyndbg.lds.h reuse without pulling all of
  vmlinux.lds.h into scripts/module.lds.S).

This patch ignores a checkpatch warning, because the new file is
covered by "GENERIC INCLUDE/ASM HEADER FILES" in MAINTAINERS.
---
 include/asm-generic/bounded_sections.lds.h | 20 ++++++++++++++++++++
 include/asm-generic/vmlinux.lds.h          | 16 +---------------
 2 files changed, 21 insertions(+), 15 deletions(-)

diff --git a/include/asm-generic/bounded_sections.lds.h b/include/asm-generic/bounded_sections.lds.h
new file mode 100644
index 000000000000..3c89f914b0f3
--- /dev/null
+++ b/include/asm-generic/bounded_sections.lds.h
@@ -0,0 +1,20 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __ASM_GENERIC_BOUNDED_SECTIONS_LDS_H
+#define __ASM_GENERIC_BOUNDED_SECTIONS_LDS_H
+
+#define BOUNDED_SECTION_PRE_LABEL(_sec_, _label_, _BEGIN_, _END_)	\
+	_BEGIN_##_label_ = .;						\
+	KEEP(*(_sec_))							\
+	_END_##_label_ = .;
+
+#define BOUNDED_SECTION_POST_LABEL(_sec_, _label_, _BEGIN_, _END_)	\
+	_label_##_BEGIN_ = .;						\
+	KEEP(*(_sec_))							\
+	_label_##_END_ = .;
+
+#define BOUNDED_SECTION_BY(_sec_, _label_)				\
+	BOUNDED_SECTION_PRE_LABEL(_sec_, _label_, __start, __stop)
+
+#define BOUNDED_SECTION(_sec)	 BOUNDED_SECTION_BY(_sec, _sec)
+
+#endif /* __ASM_GENERIC_BOUNDED_SECTIONS_LDS_H */
diff --git a/include/asm-generic/vmlinux.lds.h b/include/asm-generic/vmlinux.lds.h
index 40b465195d56..4b9de2ca01d0 100644
--- a/include/asm-generic/vmlinux.lds.h
+++ b/include/asm-generic/vmlinux.lds.h
@@ -50,6 +50,7 @@
  *               [__nosave_begin, __nosave_end] for the nosave data
  */
 
+#include <asm-generic/bounded_sections.lds.h>
 #include <asm-generic/codetag.lds.h>
 
 #ifndef LOAD_OFFSET
@@ -211,21 +212,6 @@
 # endif
 #endif
 
-#define BOUNDED_SECTION_PRE_LABEL(_sec_, _label_, _BEGIN_, _END_)	\
-	_BEGIN_##_label_ = .;						\
-	KEEP(*(_sec_))							\
-	_END_##_label_ = .;
-
-#define BOUNDED_SECTION_POST_LABEL(_sec_, _label_, _BEGIN_, _END_)	\
-	_label_##_BEGIN_ = .;						\
-	KEEP(*(_sec_))							\
-	_label_##_END_ = .;
-
-#define BOUNDED_SECTION_BY(_sec_, _label_)				\
-	BOUNDED_SECTION_PRE_LABEL(_sec_, _label_, __start, __stop)
-
-#define BOUNDED_SECTION(_sec)	 BOUNDED_SECTION_BY(_sec, _sec)
-
 #ifdef CONFIG_TRACE_BRANCH_PROFILING
 #define LIKELY_PROFILE()						\
 	BOUNDED_SECTION_BY(_ftrace_annotated_branch, _annotated_branch_profile)

-- 
2.56.1


