Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310139;
	b=IMlzHAV/bajMpl3LkQqSbjweqcKBtqzlra60wx9e5ed7kb1QrJIQogJ1RbWUxni2+CFq
	 mWMj4Es46+UJ4lVxPsl/GRz2bnWDAHa6/7iNHGjMfKRORTHS8c1NIhghtoeQh6xcctdWI
	 TxPFDTAIX9ndO4BUiDYxStysdYnQ8V9gOrSkIg56fUrRZ1kPoKOmnQpDwawco6cMQIV2t
	 ZO7EM9rjx/irLB5EHom7cZf0595Y5Ur99xJ3QBE1BnhGZtAowGED5mM8tWt5zYcY8SZQG
	 xUcP6x3Dz70+hQrU48C1vLo4v3PhKHjnelgffbItc6CUUPwVg/1OP1Oy13T4EHffU2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310139;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BuUAqq9EBXAaA+Uxrsf3KnqGZBxIr6/VaoRboVaP6X0=;
	b=YZ1whUHvO3qIxrrzxy1nJdScf0tbb00x8Be2kYmXGogc3sjzfX94aglHEl0BA0V+IqVL
	 Ad9xRy3UBPO5DmqJuUFKB/ifDI+uGL/6Sew1Ns9cuxqTiQ4X1x6ii6I1WGA0myHvam1Sx
	 zSfhQmwFev26L+LpW18UmeKe6LmgFRB0frCltfnNEaDOlqjvw45a8T0yv8bnA1heIInbq
	 GvRu/FrO64Jp79aerR+Wt2zZseUsj5gsv7Zp22WVFI2rKzvS59Tr7EVREG1ocCqYgMFhH
	 Pm/350jWnVi0ZaFa5iVnV8f8fh7x1dZBbzgmg03qqHRT5SE1T15OS/Z75CpoLzIpKig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6wixBfH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C3E9606A33A;
	Sat, 26 Dec 2026 18:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6wixBfH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798310139;
	b=FJy3GUzENHh0F5uh8W7EA5SckhrcBxEoPr4eFhXHs2qO8NS3JFnuG3tfM6TXB2m8/YLi
	 acrx+qrlnkSx+qG/vm9BRRALnZ5Kcsf1wZ6+s5pw+Yd8alcp1pCuxrrRfE19Dp+/bNwU1
	 RHz0zPgpwNfMbRgBtvIJRdNNDHDtqkVdGV+d+khCRloHEWdbY5GaP52G3MbUHEQW4bDIb
	 j7Ax/h6B20d8Vcka18Bo1pB5GW05lS8nn1qv/JlMjdZGVG4Btr2hPmPNSVHmPm522O4kF
	 AnVWJmjQkpO0Nxm3ugP0K+z5hYLymq2NwiUjPwbJmk08XKl96nJoyTscN75WzDG7c6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798310139;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BuUAqq9EBXAaA+Uxrsf3KnqGZBxIr6/VaoRboVaP6X0=;
	b=Yo5X1tKzVu12WWtfeQp9c5SjLrmKFgs/EFvyDm+s6uhdHU0Adf96maa+tbVrq9T9E8EB
	 1flgezJVGY7drjdNWyFpwvVSIzEXJ5ChfNNGfqPGi5nSvaoJFocGkCacKSe4NVa6rX7fl
	 yQuiLGz8FfI/EhIBksRTS30nYg/9h/5S+crnEntfZSvLtnaeEbVVouG4V+P1HpYmJvT1H
	 ZHh8Gi95GiaLF7PgocTDXlYW0aTaKUa+/KogK+VOCdtqTXKC2C0IZl2oEjGEc83Ilsi+J
	 4HzBx6vz/z9ErG9jW2wCortzNDC2Wggj3F53au2GIxWxMYVlDH0dqxtHycnMxPQl9dw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 577091F000DD;
	Sat, 26 Dec 2026 18:35:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310139;
	bh=BuUAqq9EBXAaA+Uxrsf3KnqGZBxIr6/VaoRboVaP6X0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=B6wixBfH9KS6N0tcJErPtL+rsgDy9XlXdV9gMVfqK5iQe+aiCejiBSzjh5wyGRRBs
	 kN6L5mPui2TAf62yRivTvzYO3XfVIVCdrAi1TUTwZDwkaZq0CM7DSbuwF3RYZS96D0
	 KchUF2klsAosOWM6cP/gjtmXKcRW6cqyTj9YxRPjbNPOEviqf4X48ZbwZpOTHpWmTV
	 nU6ox3XHP3bgr/C3IIkq/j6zewaa89zzvWdOYf+1NwaNrDUFh5NT4E7p464vBjf8e8
	 KUURGos3SBCrt2GOZmt5liXDT3exeDtC3wrCJ56OvY4uGAafx8cinTQXGWtiq70HgH
	 YqU4aPld02GBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DAE4157E10;
	Sat, 26 Dec 2026 18:35:37 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:35:18 -0700
Subject: [PATCH v3 4/6] vmlinux.lds.h: remove redundant ALIGN(8) directives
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
Message-Id: <20261226-vmlinux-lds-v3-4-245fba1c80de@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798310136; l=3994;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=F5F+SvchjlbhmcjQbomC4vtCUFHypataf2kyCOT0Ysk=;
 b=kdDQpUmtzsfw1Hn3lIVYVkVz9GU4huh1Mbo+r/5kjb71EZWTY+04TTzDq2/BNdW9SwjjK1wM8
 YOGVB/xtCpOAuMRSAJ4MqDK425wJ2GQhSEevrp6rlm+MAZNiQMdGnTS
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

The BOUNDED_SECTION_PRE_LABEL and BOUNDED_SECTION_POST_LABEL macros
now enforce 8-byte alignment directly.  This makes the explicit
'. = ALIGN(8);' statements preceding naked macro calls in
vmlinux.lds.h redundant (including the one added before
BOUNDED_SECTION_BY(_ftrace_eval_map, _ftrace_eval_maps) in
commit cb44c7cea16f ("tracing: Add __print_sym() to replace
__print_symbolic()")).

Remove these redundant alignment directives to clean up the file and
clarify that the macros handle their own alignment padding.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
v3:
- Rebased onto a79543c10b20 (origin/master); also drop the
  `. = ALIGN(8);` added by cb44c7cea16f before
  BOUNDED_SECTION_BY(_ftrace_eval_map, _ftrace_eval_maps).
---
 include/asm-generic/vmlinux.lds.h | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/include/asm-generic/vmlinux.lds.h b/include/asm-generic/vmlinux.lds.h
index 8db449a31b29..aff2a57daede 100644
--- a/include/asm-generic/vmlinux.lds.h
+++ b/include/asm-generic/vmlinux.lds.h
@@ -228,7 +228,6 @@
 
 #ifdef CONFIG_KPROBES
 #define KPROBE_BLACKLIST()				\
-	. = ALIGN(8);					\
 	BOUNDED_SECTION(_kprobe_blacklist)
 #else
 #define KPROBE_BLACKLIST()
@@ -244,9 +243,7 @@
 
 #ifdef CONFIG_EVENT_TRACING
 #define FTRACE_EVENTS()							\
-	. = ALIGN(8);							\
 	BOUNDED_SECTION(_ftrace_events)					\
-	. = ALIGN(8);							\
 	BOUNDED_SECTION_BY(_ftrace_eval_map, _ftrace_eval_maps)
 #define FTRACE_SYM_DEFS()	BOUNDED_SECTION(_ftrace_sym_defs)
 #else
@@ -264,7 +261,6 @@
 
 #ifdef CONFIG_FTRACE_SYSCALLS
 #define TRACE_SYSCALLS()			\
-	. = ALIGN(8);				\
 	BOUNDED_SECTION_BY(__syscalls_metadata, _syscalls_metadata)
 #else
 #define TRACE_SYSCALLS()
@@ -279,7 +275,6 @@
 
 #ifdef CONFIG_SERIAL_EARLYCON
 #define EARLYCON_TABLE()						\
-	. = ALIGN(8);							\
 	BOUNDED_SECTION_POST_LABEL(__earlycon_table, __earlycon_table, , _end)
 #else
 #define EARLYCON_TABLE()
@@ -287,11 +282,9 @@
 
 #ifdef CONFIG_SECURITY
 #define LSM_TABLE()					\
-	. = ALIGN(8);					\
 	BOUNDED_SECTION_PRE_LABEL(.lsm_info.init, _lsm_info, __start, __end)
 
 #define EARLY_LSM_TABLE()						\
-	. = ALIGN(8);							\
 	BOUNDED_SECTION_PRE_LABEL(.early_lsm_info.init, _early_lsm_info, __start, __end)
 #else
 #define LSM_TABLE()
@@ -317,7 +310,6 @@
 
 #ifdef CONFIG_ACPI
 #define ACPI_PROBE_TABLE(name)						\
-	. = ALIGN(8);							\
 	BOUNDED_SECTION_POST_LABEL(__##name##_acpi_probe_table,		\
 				   __##name##_acpi_probe_table,, _end)
 #else
@@ -326,7 +318,6 @@
 
 #ifdef CONFIG_THERMAL
 #define THERMAL_TABLE(name)						\
-	. = ALIGN(8);							\
 	BOUNDED_SECTION_POST_LABEL(__##name##_thermal_table,		\
 				   __##name##_thermal_table,, _end)
 #else
@@ -407,12 +398,10 @@
 	__end_init_stack = .;
 
 #define JUMP_TABLE_DATA							\
-	. = ALIGN(8);							\
 	BOUNDED_SECTION_BY(__jump_table, ___jump_table)
 
 #ifdef CONFIG_HAVE_STATIC_CALL_INLINE
 #define STATIC_CALL_DATA						\
-	. = ALIGN(8);							\
 	BOUNDED_SECTION_BY(.static_call_sites, _static_call_sites)	\
 	BOUNDED_SECTION_BY(.static_call_tramp_key, _static_call_tramp_key)
 #else
@@ -457,7 +446,6 @@
 		*(.rodata) *(.rodata.*) *(.data.rel.ro*)		\
 		SCHED_DATA						\
 		RO_AFTER_INIT_DATA	/* Read only after init */	\
-		. = ALIGN(8);						\
 		BOUNDED_SECTION_BY(__tracepoints_ptrs, ___tracepoints_ptrs) \
 		*(__tracepoints_strings)/* Tracepoints: strings */	\
 	}								\
@@ -994,12 +982,10 @@
 
 /* Alignment must be consistent with (kunit_suite *) in include/kunit/test.h */
 #define KUNIT_TABLE()							\
-		. = ALIGN(8);						\
 		BOUNDED_SECTION_POST_LABEL(.kunit_test_suites, __kunit_suites, _start, _end)
 
 /* Alignment must be consistent with (kunit_suite *) in include/kunit/test.h */
 #define KUNIT_INIT_TABLE()						\
-		. = ALIGN(8);						\
 		BOUNDED_SECTION_POST_LABEL(.kunit_init_test_suites, \
 				__kunit_init_suites, _start, _end)
 

-- 
2.56.1


