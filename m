Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310144;
	b=xLPk8fIyA85iPQlKQ+3fGOgCbGmS4IFOF7GZvDf9lTIpug0ZFtWSRoqiAs8OO0JUtdrR
	 B+aFzGf9KJeEBEyfX6iyvWQs+ST/CDirsY/ICA7b+p2i/YElm/pAVESZKF/pYlZPts1P8
	 5Ph20IhNTNE5rkAsx+S1aZoVuEv9ujUmHAkn+NLh27sLE8jvWS3rN72tDGdUcSZGimxkb
	 BGiU3g0cNf68scL5isUCKBF+9J6Eq4Q0WG7C05U/KSdBW/1Qnx0Rz4U7sLE99vnT7u5lM
	 amDOKQ78lCLazDIlGC+Zzd0HRblVwn2sJWARqrzVbNyfHsJRA+7WO5J0LkISgR8Rokw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310144;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bqKK4Gtkm6V6jfcLpsNRFyckOWDmigfTvSct6o8/6eM=;
	b=RQQhfzys9uz0IUvtdXCBv5v49+FyLUXrKf1X1rs3F+oiRVTNkZQHM3BiZ0jBeGlNLhw3
	 0XrvHpNT7/h3MOF3hjtQ5rrg8bXdABEKamOjxi4ZYr8rz7jJ2w95Okl1q80YeJgJm+EU9
	 SYpI3aSI0P2oHI74WTiUDKU2CrgXSkTa1f3fs5dEnVvSYge7zxp+97zGdHOfyS8/YURIg
	 qDKUYaDVf+j5ppgXkOUbQNALQcnFY1oSKgKZLCCzjaHtUfxTQneWRl1aei+KYzOqJGBX+
	 jJ2K3xAyhPTJBm47JSEH4MGpKVelqRTypdOCts09KipTd5UtjU3kWlgQWW3yV2YAcDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSc5Pllc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B7C606A322;
	Sat, 26 Dec 2026 18:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSc5Pllc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798310143;
	b=DBppgDPE5kRvk8wcaAFv7L/zd8vi10x8Au0/aqI63RsbLeDXdxbUXLlKE5IN0VUpkwiw
	 HRdKx9+F065gG2zeSW9CnFMpR+eVhc8FCebMBuueUIchT18ivTX4z9nk1bNtQgeOSA35v
	 UNq45uNQnvTHLrEpbvqnYpktsn2/5VyIRIFKlPgIvKiMrEhmG2i3EHna6PtJby2Zw3VHN
	 FjuIZC02mjl6+hBhxyKbNcNzcZPSHN7vv4c7HtZtOJWIr0rXUXGVq9y52sUf9/aR1k2aJ
	 nXpPlCutWyMo0uwkKhTLIXh/IljDI5bU35lot1FPAq6FjQqvasI8wEtytMmHTKtuxFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798310143;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bqKK4Gtkm6V6jfcLpsNRFyckOWDmigfTvSct6o8/6eM=;
	b=WHb7kaARBjmwTn+AqN85aGBYTNBIC9A6z1ii/+3zf9tLQ0wvUSRtAbfy0sO2z6EZc1Ht
	 zjR+T9s5CMt3OcxYDxONUhrtO/Wd+dv1mcp++HX5BEzpIw7D+xqsgEin3PkFZQMdhJiLZ
	 +xBGQCqF6WxPyQDAY1Nf6KyFPhptRICWVm6oCbYDja8T81SeaJ7TSJOeGS/9/3k2u8kRX
	 sh1T7lhW03srio6LijFsNzjNpVvms27IbC+ZUbqiTWdY5uXJyp6klW4czoHYFvduwGWKN
	 vqZRPm0a1+D9VrW4u+EkY+AUhANVhy2gGPrBt29PGQjAHTSZBz1TUtatOzAq3P964Tw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 202C61F000DC;
	Sat, 26 Dec 2026 18:35:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310143;
	bh=bqKK4Gtkm6V6jfcLpsNRFyckOWDmigfTvSct6o8/6eM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mSc5PllcW0VMrTU9szeZjBZgKIRL8CLtWaJ4r9y23De+IY9sZRKW5Q//biYW/zDEx
	 0Z+6+7kYQZsqNi/O5Cu+YLM5csuOaIExV8T/SosselRwekyNWpkweJNuWuvfAnnROI
	 IaJzhrTYus7UnaLNmgPxqyyg9ukqrK1nQ+HFSngp3i7Jtc9eaNHiKwH87gUnlWbSh4
	 tujMq5eKXou3P6nbtcX4zp4X9GlRRbxzhPV6Sc6BqXxOgHMCaEguUzmDblWFvLVR/J
	 SwxKSExEb3RGaEOGbxhczKXppV+sYyjimZb3JnkVznfcTCeE/h6mPW5MD11HVI0bay
	 gA20tcl3WmvbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A2F7957E0C;
	Sat, 26 Dec 2026 18:35:37 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:35:17 -0700
Subject: [PATCH v3 3/6] vmlinux.lds.h: enforce ALIGN(8) in
 BOUNDED_SECTION_* macros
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
Message-Id: <20261226-vmlinux-lds-v3-3-245fba1c80de@gmail.com>
References: <20261226-vmlinux-lds-v3-0-245fba1c80de@gmail.com>
In-Reply-To: <20261226-vmlinux-lds-v3-0-245fba1c80de@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Jason Baron <jbaron@akamai.com>, 
 Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
 Aaron Tomlin <atomlin@atomlin.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
 linux-modules@vger.kernel.org, Andy Whitcroft <apw@canonical.com>, 
 Joe Perches <joe@perches.com>, Jim Cromie <jim.cromie@gmail.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798310136; l=6890;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=amjUGz3de5WG02qWFjBlUkuyvP/G1UyJItc/FSLkTjA=;
 b=9qF93y6KxyJk3WAFx2hOQj/BvgZFRyD8AY9ONufNsKEGnDicpUABD+TBWcLRhTQJ4FiFM8EQQ
 vXz9LlyE6f8D5OVbLj+sHci/NCUToynwBKQRPYq8zFfXVCGNKXyGNpb
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

Almost all uses of the BOUNDED_SECTION_* macros expect 8-byte
alignment, either explicitly or by following an 8-byte-aligned section
containing 8-byte-multiple objects.  However, the macros themselves do
not emit `. = ALIGN(8);` before setting the start symbol.

On i386, struct ddebug_class_map is 32 bytes today and explicitly
__aligned(8), so mainline is safe.  In follow-up classmap patches that
shrink struct ddebug_class_map without __aligned(8), __start___dyndbg
inherits the 4-byte-aligned location counter `.` left by
__dyndbg_classes, causing ld to pad between __start___dyndbg and
element 0 and triggering a NULL pointer deref in dynamic_debug_init().

Fix this by emitting `. = ALIGN(_ALIGNED_);` inside
BOUNDED_SECTION_PRE_LABEL_ALIGNED and
BOUNDED_SECTION_POST_LABEL_ALIGNED, defaulting to 8 in the existing
macros.  Add _ALIGNED variants (suggested by Louis Chauvet) for
sections with explicit non-8-byte alignment.

Update BOUNDED_SECTION uses inside explicit `. = ALIGN(x)` stanzas to
use _ALIGNED variants: EXCEPTION_TABLE, BTF, BTF_INLINE,
ORC_UNWIND_TABLE, TRACEDATA, INIT_SETUP, and NOTES.  Keep the outer
ALIGNs so symbols between them are not re-aligned.  (4-byte sections
such as __kcfi_traps are bumped to 8-byte alignment, which is safe as
8 is a multiple of 4.)

At the top of ORC_UNWIND_TABLE, add `. = ALIGN(4);` to match the
__aligned(4) static const u8 orc_header[] added in commit b9f174c811e3
("x86/unwind/orc: Add ELF section with ORC version identifier").

Suggested-by: Louis Chauvet <louis.chauvet@bootlin.com>
Link: https://lore.kernel.org/lkml/177402491426.6181.12855763650074831089.b4-review@b4/
Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
v3:
- Convert BTF_INLINE to BOUNDED_SECTION_BY_ALIGNED(..., PAGE_SIZE).
- Wrap INIT_SETUP to <=100 cols; add space before `\` on
  .orc_unwind_ip; tab-align BOUNDED_SECTION(_sec).
- Correct struct ddebug_class_map (32 bytes on i386, latent with
  follow-up classmap patches) and orc_header[] array notes.

Note: ELF notes (Elf32_Nhdr / Elf64_Nhdr) are natively 4-byte aligned;
.BTF_ids does not use BOUNDED_SECTION* since start/end symbols are not
needed.
---
 include/asm-generic/bounded_sections.lds.h | 17 ++++++++++++++---
 include/asm-generic/vmlinux.lds.h          | 21 ++++++++++++---------
 2 files changed, 26 insertions(+), 12 deletions(-)

diff --git a/include/asm-generic/bounded_sections.lds.h b/include/asm-generic/bounded_sections.lds.h
index 3c89f914b0f3..fff1a6ac1959 100644
--- a/include/asm-generic/bounded_sections.lds.h
+++ b/include/asm-generic/bounded_sections.lds.h
@@ -2,19 +2,30 @@
 #ifndef __ASM_GENERIC_BOUNDED_SECTIONS_LDS_H
 #define __ASM_GENERIC_BOUNDED_SECTIONS_LDS_H
 
-#define BOUNDED_SECTION_PRE_LABEL(_sec_, _label_, _BEGIN_, _END_)	\
+#define BOUNDED_SECTION_PRE_LABEL_ALIGNED(_sec_, _label_, _BEGIN_, _END_, _ALIGNED_) \
+	. = ALIGN(_ALIGNED_);						\
 	_BEGIN_##_label_ = .;						\
 	KEEP(*(_sec_))							\
 	_END_##_label_ = .;
 
-#define BOUNDED_SECTION_POST_LABEL(_sec_, _label_, _BEGIN_, _END_)	\
+#define BOUNDED_SECTION_PRE_LABEL(_sec_, _label_, _BEGIN_, _END_)	\
+	BOUNDED_SECTION_PRE_LABEL_ALIGNED(_sec_, _label_, _BEGIN_, _END_, 8)
+
+#define BOUNDED_SECTION_POST_LABEL_ALIGNED(_sec_, _label_, _BEGIN_, _END_, _ALIGNED_) \
+	. = ALIGN(_ALIGNED_);						\
 	_label_##_BEGIN_ = .;						\
 	KEEP(*(_sec_))							\
 	_label_##_END_ = .;
 
+#define BOUNDED_SECTION_POST_LABEL(_sec_, _label_, _BEGIN_, _END_)	\
+	BOUNDED_SECTION_POST_LABEL_ALIGNED(_sec_, _label_, _BEGIN_, _END_, 8)
+
 #define BOUNDED_SECTION_BY(_sec_, _label_)				\
 	BOUNDED_SECTION_PRE_LABEL(_sec_, _label_, __start, __stop)
 
-#define BOUNDED_SECTION(_sec)	 BOUNDED_SECTION_BY(_sec, _sec)
+#define BOUNDED_SECTION_BY_ALIGNED(_sec_, _label_, _ALIGNED_)		\
+	BOUNDED_SECTION_PRE_LABEL_ALIGNED(_sec_, _label_, __start, __stop, _ALIGNED_)
+
+#define BOUNDED_SECTION(_sec)	BOUNDED_SECTION_BY(_sec, _sec)
 
 #endif /* __ASM_GENERIC_BOUNDED_SECTIONS_LDS_H */
diff --git a/include/asm-generic/vmlinux.lds.h b/include/asm-generic/vmlinux.lds.h
index 4b9de2ca01d0..8db449a31b29 100644
--- a/include/asm-generic/vmlinux.lds.h
+++ b/include/asm-generic/vmlinux.lds.h
@@ -644,7 +644,7 @@
 #define EXCEPTION_TABLE(align)						\
 	. = ALIGN(align);						\
 	__ex_table : AT(ADDR(__ex_table) - LOAD_OFFSET) {		\
-		BOUNDED_SECTION_BY(__ex_table, ___ex_table)		\
+		BOUNDED_SECTION_BY_ALIGNED(__ex_table, ___ex_table, align) \
 	}
 
 /*
@@ -654,7 +654,7 @@
 #define BTF_INLINE							\
 	. = ALIGN(PAGE_SIZE);						\
 	.BTF.inline : AT(ADDR(.BTF.inline) - LOAD_OFFSET) {		\
-		BOUNDED_SECTION_BY(.BTF.inline, _BTF_inline)		\
+		BOUNDED_SECTION_BY_ALIGNED(.BTF.inline, _BTF_inline, PAGE_SIZE) \
 	}
 #else
 #define BTF_INLINE
@@ -683,7 +683,7 @@
 #define BTF								\
 	. = ALIGN(PAGE_SIZE);						\
 	.BTF : AT(ADDR(.BTF) - LOAD_OFFSET) {				\
-		BOUNDED_SECTION_BY(.BTF, _BTF)				\
+		BOUNDED_SECTION_BY_ALIGNED(.BTF, _BTF, PAGE_SIZE)	\
 	}								\
 	BTF_INLINE							\
 	BTF_INLINE_LINK						\
@@ -875,16 +875,17 @@
 
 #ifdef CONFIG_UNWINDER_ORC
 #define ORC_UNWIND_TABLE						\
+	. = ALIGN(4);							\
 	.orc_header : AT(ADDR(.orc_header) - LOAD_OFFSET) {		\
-		BOUNDED_SECTION_BY(.orc_header, _orc_header)		\
+		BOUNDED_SECTION_BY_ALIGNED(.orc_header, _orc_header, 4)	\
 	}								\
 	. = ALIGN(4);							\
 	.orc_unwind_ip : AT(ADDR(.orc_unwind_ip) - LOAD_OFFSET) {	\
-		BOUNDED_SECTION_BY(.orc_unwind_ip, _orc_unwind_ip)	\
+		BOUNDED_SECTION_BY_ALIGNED(.orc_unwind_ip, _orc_unwind_ip, 4) \
 	}								\
 	. = ALIGN(2);							\
 	.orc_unwind : AT(ADDR(.orc_unwind) - LOAD_OFFSET) {		\
-		BOUNDED_SECTION_BY(.orc_unwind, _orc_unwind)		\
+		BOUNDED_SECTION_BY_ALIGNED(.orc_unwind, _orc_unwind, 2)	\
 	}								\
 	text_size = _etext - _stext;					\
 	. = ALIGN(4);							\
@@ -912,7 +913,7 @@
 #define TRACEDATA							\
 	. = ALIGN(4);							\
 	.tracedata : AT(ADDR(.tracedata) - LOAD_OFFSET) {		\
-		BOUNDED_SECTION_POST_LABEL(.tracedata, __tracedata, _start, _end) \
+		BOUNDED_SECTION_POST_LABEL_ALIGNED(.tracedata, __tracedata, _start, _end, 4) \
 	}
 #else
 #define TRACEDATA
@@ -941,13 +942,15 @@
 		*(.note.gnu.property)					\
 	}								\
 	.notes : AT(ADDR(.notes) - LOAD_OFFSET) {			\
-		BOUNDED_SECTION_BY(.note.*, _notes)			\
+		/* *(.note.*) are natively 4-byte aligned */		\
+		BOUNDED_SECTION_BY_ALIGNED(.note.*, _notes, 4)		\
 	} NOTES_HEADERS							\
 	NOTES_HEADERS_RESTORE
 
 #define INIT_SETUP(initsetup_align)					\
 		. = ALIGN(initsetup_align);				\
-		BOUNDED_SECTION_POST_LABEL(.init.setup, __setup, _start, _end)
+		BOUNDED_SECTION_POST_LABEL_ALIGNED(.init.setup, __setup,	\
+						   _start, _end, initsetup_align)
 
 #define INIT_CALLS_LEVEL(level)						\
 		__initcall##level##_start = .;				\

-- 
2.56.1


