Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089970;
	b=YQM8wqThp02vMjCJdfal3jwQc+y8SdCxEsha+DsZE4dVc1pKFjw04PYmXA7CHUgmRRNm
	 Au8mfRaxlFLsK4A9gk7szF1xuhSwPrOQUrx/s+VP2TF/+pDfkdsU0azTWWVYiGwLNkROy
	 syELeNKbah5nuNWvNerAjYxDoz2k7pc0Jt/H7CfZDavyPUnz6b2qVdwSsanYi8TZg/2aX
	 Nc+y0WtKeDsehFiL8hMa9cbE+o2JZlmkxvBxk5Mt9p5hybl5A1hyyU06OB0rEjsdvv28H
	 Voaripqcl+xL1QW8YJdDlklSQhOASGkOwmpKZQWOyCMCtEoSlrzVdJAuPePIoWazzgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5ioGfBK54xBAj7Vv4y+RvkMO+OM2JYQg34I2E7sMDLQ=;
	b=w8YjxG6YoNxHpeIFGR5Wm87WHhOCApIxsCu3KYNKJ6EhKYMyavaLIzP2LfKbw3h1xjg4
	 /VpGGKQDnIQr5wDkND3SPt7PyJF4WI1/ABivnQ9dzEyv+wiH/0nvZDjfsHADvWxONdEIM
	 jrjDgrJIam4lYVgHwsQeWRD/BsqVdRVVnNfjWXlBb3+6RlwQtX4Uocz0/tstGOYFED/KR
	 6nTZV9qMOhWtYV8A8r5d5/FIz9t5xe00TScsD8t9N+LO/R7OP8qDs+ugWrFKVylmc/Lde
	 GinupHjhd6mFLBg8lB9KMQkmNJ2HJmSkR2Kz+dHsUVa3nE6Y7jJRh7n1fJF3JfaaTqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3iG7O0u;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C488A606A32F
	for <linux-arch@vger.kernel.org>; Tue,  1 Dec 2026 01:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C488A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3iG7O0u
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so95082875e9.0
        for <linux-arch@vger.kernel.org>; Mon, 30 Nov 2026 17:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089968; x=1796694768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ioGfBK54xBAj7Vv4y+RvkMO+OM2JYQg34I2E7sMDLQ=;
        b=s3iG7O0uk60/nIUEFWeO9LnVRIFe9LG4JQ6dYwV62Dltd/LBuYaVJ6EHOdHg2gvYYa
         EmU6YIZN4Jh0Q3Ku3Oi+TlNQuQ+7CLeS46FFVkehqBWSJVuESvlIRN1TGRYv1EpCutGj
         DjzE9GKA+neXGzelx5vmrTVffBq8glfeHYO+BGWO5nXFLuax9nkkM/auiR63KYkL7qQK
         65mhBjtxsv/4fv1Aiq55DXe3PC5tJha8NGtQzqusPjVQd4wXkGzXIVxl2WUIAzsSn4x4
         BePbw48JBZ5rLob9s0UMdGaqImr7STEWX627kk29abG6xGa4J1Y3p7wvJenT0/WTlm9K
         ZB5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089968; x=1796694768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ioGfBK54xBAj7Vv4y+RvkMO+OM2JYQg34I2E7sMDLQ=;
        b=nUOLetU0FD1x7jWMT/Tt/2cCCC2zwKzlAyAAWwQUc7Y1/2cBNN33pcK/uHUt6bUOaC
         AHOP7uEH5ip8oih3GhY1Uk1zjXCxge9ewGmyywlDXI2NzaJn6+nJ8VODrb8hU2KxvBs/
         RJ+SmROjbT2NiMCIws+PVERCtVs1nAfBQs46Ail1vdqWpxo1yuOkgzxPumzfEoHWSzVT
         VuiuYufDbGn/FUt2nVJWgq6/k8F8AddJkF1l0a3eWCur8J03xWeiiXLLQAxlWcoVW1lW
         gLCJHEICTFOzQ34Jry2Hbe4o8jFXA5V4yPFJJrGL/Ofy+3y4MaJxFAtmcmTxOawoHJFZ
         NjKA==
X-Forwarded-Encrypted: i=1; AL+hErE3q6NMRhezG/Wk6VlxkBrG9tYhM3I6OR2n+CMOxjL/9dmhyGCUQhWhQFZKtEwEMPnYE3CQHazj1HGK@vger.kernel.org
X-Gm-Message-State: APuU4Z/CmI5yYMlvjwLbYhEqEyqutQ3LF/9E1KEOxA8VBwSxk0JdeoVn
	gdJxNdc/sbrp2Wo5al3HQE7JtCpunCl/3joyurSfJZsCWxQR+cZdH9fO
X-Gm-Gg: AZFdTZfWhcbRVWgbWF7G2X7Rj8SYBFxD9e/FTOCQW5/x+esxA3vnvG+GZln6qQXlS31
	Eic+bs57Sq28Rg9PmIULN+miYFSRCxs7S0MZx5e9fSaITMfyLegsjHG/hw+zpDFt7D0yv9cuZi+
	3B1tEZV59j4+P7qRZUD1b5UX1FTzq1E043mzFMuRvxNCoTogjTW/Uga7K9F02bF1BK/K4vU6j5/
	jIovrVguPr+uRqotf8NFr+1TsoDuVRbnDF2IuOjdHk1HZe5jR3DtJZeT0ga3OWM2uOE0zi/ZRlR
	A2K4h5ieUZv1kqzlio2OxHU5bhdym1TOa6e2k7sq3g9a18oZDmFnciHXwu510rRbKiFDOK+OHs4
	xSeTOX0OQJw/bpgZ0LFUklJmDRXxnoZoa6cGOTW8olaAWRIb3Jd7Y1mxlzB7ow7HIUroynar7jH
	MauKn44OAfDquYgO/1CnBNzAmuMx6zZwj68panyCU/vStkOTwQtkX07RYXS7hL7pe5UKvZ5PQ+F
	nKSik7lgsH8PU0h8Qy/DfdvgbsDXtBiiZTx2eY+DOWz/R9hYYH1JE2yjMufFRowS39/bfawPP7j
	4oVkLc0Puy/10470MEUJVxzVTOZ04/V2eFW3NQ==
X-Received: by 2002:a05:600c:1911:b0:4ba:38a9:85e3 with SMTP id 5b1f17b1804b1-4bb8880eecbmr743857985e9.12.1796089968076;
        Mon, 30 Nov 2026 17:52:48 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:52:47 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 02/43] vmlinux.lds: Align page-aligned sections to PAGE_SIZE_MAX
Date: Tue,  1 Dec 2026 01:51:34 +0000
Message-ID: <20261201015240.1017259-3-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Ryan Roberts <ryan.roberts@arm.com>

Data that must be page aligned is laid out at build time, so it cannot
be aligned to a PAGE_SIZE that is only known at boot.

Use PAGE_SIZE_MAX for the alignment in vmlinux.lds.h (init text, rodata,
nosave, BTF, bss, percpu and the other page-aligned sections), in
__page_aligned_data and __page_aligned_bss, and in
DECLARE/DEFINE_PER_CPU_PAGE_ALIGNED(). This keeps the data aligned for
whichever page size is selected at boot.

PAGE_SIZE_MAX equals PAGE_SIZE when the page size is fixed, so there is
no change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit bb504904abc5ead0ce74f9e9c7d868f4f13c3815)
---
 include/asm-generic/vmlinux.lds.h | 38 +++++++++++++++----------------
 include/linux/linkage.h           |  4 ++--
 include/linux/percpu-defs.h       |  4 ++--
 3 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/include/asm-generic/vmlinux.lds.h b/include/asm-generic/vmlinux.lds.h
index 3eb732942d69..2a86599cb620 100644
--- a/include/asm-generic/vmlinux.lds.h
+++ b/include/asm-generic/vmlinux.lds.h
@@ -13,7 +13,7 @@
  *	. = START;
  *	__init_begin = .;
  *	HEAD_TEXT_SECTION
- *	INIT_TEXT_SECTION(PAGE_SIZE)
+ *	INIT_TEXT_SECTION(PAGE_SIZE_MAX)
  *	INIT_DATA_SECTION(...)
  *	PERCPU_SECTION(CACHELINE_SIZE)
  *	__init_end = .;
@@ -23,7 +23,7 @@
  *	_etext = .;
  *
  *      _sdata = .;
- *	RO_DATA(PAGE_SIZE)
+ *	RO_DATA(PAGE_SIZE_MAX)
  *	RW_DATA(...)
  *	_edata = .;
  *
@@ -397,10 +397,10 @@
  * Data section helpers
  */
 #define NOSAVE_DATA							\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	__nosave_begin = .;						\
 	*(.data..nosave)						\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	__nosave_end = .;
 
 #define CACHE_HOT_DATA(align)						\
@@ -603,7 +603,7 @@
 		*(.text.unknown .text.unknown.*)			\
 		TEXT_SPLIT						\
 		TEXT_UNLIKELY						\
-		. = ALIGN(PAGE_SIZE);					\
+		. = ALIGN(PAGE_SIZE_MAX);				\
 		TEXT_HOT						\
 		*(TEXT_MAIN .text.fixup)				\
 		NOINSTR_TEXT						\
@@ -677,7 +677,7 @@
  */
 #ifdef CONFIG_DEBUG_INFO_BTF_INLINE
 #define BTF_INLINE							\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.BTF.inline : AT(ADDR(.BTF.inline) - LOAD_OFFSET) {		\
 		BOUNDED_SECTION_BY(.BTF.inline, _BTF_inline)		\
 	}
@@ -693,7 +693,7 @@
 #define BTF_LINK_SIZE	(64 - 4 + 32 + 4)
 #endif
 #define BTF_INLINE_LINK						\
-	. = ALIGN(PAGE_SIZE);					\
+	. = ALIGN(PAGE_SIZE_MAX);				\
 	.BTF.inline.link : AT(ADDR(.BTF.inline.link) - LOAD_OFFSET) { \
 		__start_BTF_inline_link = .;				\
 		BYTE(0)						\
@@ -706,13 +706,13 @@
 
 #ifdef CONFIG_DEBUG_INFO_BTF
 #define BTF								\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.BTF : AT(ADDR(.BTF) - LOAD_OFFSET) {				\
 		BOUNDED_SECTION_BY(.BTF, _BTF)				\
 	}								\
 	BTF_INLINE							\
 	BTF_INLINE_LINK						\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.BTF_ids : AT(ADDR(.BTF_ids) - LOAD_OFFSET) {			\
 		*(.BTF_ids)						\
 	}
@@ -807,9 +807,9 @@
 	. = ALIGN(bss_align);						\
 	.bss : AT(ADDR(.bss) - LOAD_OFFSET) {				\
 		BSS_FIRST_SECTIONS					\
-		. = ALIGN(PAGE_SIZE);					\
+		. = ALIGN(PAGE_SIZE_MAX);				\
 		*(.bss..page_aligned)					\
-		. = ALIGN(PAGE_SIZE);					\
+		. = ALIGN(PAGE_SIZE_MAX);				\
 		*(.dynbss)						\
 		*(BSS_MAIN)						\
 		*(COMMON)						\
@@ -1046,9 +1046,9 @@
  */
 #ifdef CONFIG_AMD_MEM_ENCRYPT
 #define PERCPU_DECRYPTED_SECTION					\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	*(.data..percpu..decrypted)					\
-	. = ALIGN(PAGE_SIZE);
+	. = ALIGN(PAGE_SIZE_MAX);
 #else
 #define PERCPU_DECRYPTED_SECTION
 #endif
@@ -1132,7 +1132,7 @@
  */
 #define PERCPU_INPUT(cacheline)						\
 	__per_cpu_start = .;						\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	*(.data..percpu..page_aligned)					\
 	. = ALIGN(cacheline);						\
 	__per_cpu_hot_start = .;					\
@@ -1156,7 +1156,7 @@
  * sharing between subsections for different purposes.
  */
 #define PERCPU_SECTION(cacheline)					\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.data..percpu	: AT(ADDR(.data..percpu) - LOAD_OFFSET) {	\
 		PERCPU_INPUT(cacheline)					\
 	}
@@ -1173,15 +1173,15 @@
  * All sections are combined in a single .data section.
  * The sections following CONSTRUCTORS are arranged so their
  * typical alignment matches.
- * A cacheline is typical/always less than a PAGE_SIZE so
+ * A cacheline is typical/always less than a PAGE_SIZE_MAX so
  * the sections that has this restriction (or similar)
- * is located before the ones requiring PAGE_SIZE alignment.
- * NOSAVE_DATA starts and ends with a PAGE_SIZE alignment which
+ * is located before the ones requiring PAGE_SIZE_MAX alignment.
+ * NOSAVE_DATA starts and ends with a PAGE_SIZE_MAX alignment which
  * matches the requirement of PAGE_ALIGNED_DATA.
  *
  * use 0 as page_align if page_aligned data is not used */
 #define RW_DATA(cacheline, pagealigned, inittask)			\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.data : AT(ADDR(.data) - LOAD_OFFSET) {				\
 		INIT_TASK_DATA(inittask)				\
 		NOSAVE_DATA						\
diff --git a/include/linux/linkage.h b/include/linux/linkage.h
index 53fe1f48fd28..3673440789c3 100644
--- a/include/linux/linkage.h
+++ b/include/linux/linkage.h
@@ -36,8 +36,8 @@
 		  __stringify(name))
 #endif
 
-#define __page_aligned_data	__section(".data..page_aligned") __aligned(PAGE_SIZE)
-#define __page_aligned_bss	__section(".bss..page_aligned") __aligned(PAGE_SIZE)
+#define __page_aligned_data	__section(".data..page_aligned") __aligned(PAGE_SIZE_MAX)
+#define __page_aligned_bss	__section(".bss..page_aligned") __aligned(PAGE_SIZE_MAX)
 
 #ifndef __bss_pgtbl
 #define __bss_pgtbl		__page_aligned_bss
diff --git a/include/linux/percpu-defs.h b/include/linux/percpu-defs.h
index dbe3267a0a13..9e15c10ca6a5 100644
--- a/include/linux/percpu-defs.h
+++ b/include/linux/percpu-defs.h
@@ -153,11 +153,11 @@
  */
 #define DECLARE_PER_CPU_PAGE_ALIGNED(type, name)			\
 	DECLARE_PER_CPU_SECTION(type, name, "..page_aligned")		\
-	__aligned(PAGE_SIZE)
+	__aligned(PAGE_SIZE_MAX)
 
 #define DEFINE_PER_CPU_PAGE_ALIGNED(type, name)				\
 	DEFINE_PER_CPU_SECTION(type, name, "..page_aligned")		\
-	__aligned(PAGE_SIZE)
+	__aligned(PAGE_SIZE_MAX)
 
 /*
  * Declaration/definition used for per-CPU variables that must be read mostly.
