Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310138;
	b=Q3nX7GpMKJd2CkijP2Tm6EO7+Mph0tntHHcofcasLqncEnCXk7YmlaoMC98E86FY/BCJ
	 nSfbrKr0nvVVJlqiAy00GrollEihfRJE1KCv6hDbdtk3rN4IQU8xKnDWnbs4lNY/I0XVQ
	 dM5YasIYmsYMsAXNBOq2dxA3MIlzPRlQY/Ya8lU7uxD0uJYbJSTRpDSjyMtnXIVWm1ApO
	 2cRzmVMx5sJuyNhLobwL/lW8AALz4cVfRddv+3P9x1HhiIlftqlKra9n1Xn5/Xh23D3Ww
	 6xgbjvMH14EfZ0So8CNi/HQ/cuofAFk42CIOIKb+roAkq5yS61FtHeUHKel12VvoJyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310138;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=mRnmfrGCwFwwp2GDEZNZt/KuysPFSB6MVEnePPxe7pA=;
	b=mZo889Fnz97eIU5M9UnuwfwaM/bV/cRQqvIo0NSxfWuGCRmeU+RSClhhgdge/S2o4553
	 cEmbBfrxDCJe2NgYypKXVBajevCQSgKM6AgB9u+W8a2M2O0IlPql+6e6Wv25lu1CuxbQh
	 iUyTctTjkTYttdUubflcoDIfqdmDasBN5J+De3Sypooqwed2fBlhknT0gNCkQNifN+a40
	 3qPYYpSw+uE5H0WaVSv7AEVO14elxi740GqaazII36txjzgTvoBwaVzEEdD1wpizOvywo
	 cnz0wJddfADrh4GIW15soAlVWFlEjav9UvlmLwZKyMHkHoC7qbbsclV3Xvopnk0iLGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJA6A0QU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0C5606A31A;
	Sat, 26 Dec 2026 18:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJA6A0QU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798310138;
	b=p2bOgkS/5vprKpRLh4PsXaitDJPGFmXCdLmYY2iyNCF9APmxoO6dB6/pT9txBTk8n8LX
	 YDkJjlNTX52ttnRwEiaBJop1H4sbcb1EbJjqtgZxhq+mGInqU9919Inr9Q4BYutz6BBBO
	 w/69CcDo5wvbGOFRleWcaeYnK3OZs3n2ncKDfH1AxEcaFoKaXqxt9Vn+/MTY6Gs2+S00U
	 6unmeSVmfXliV1BTEqUsAWfPzl1+xLsL5QSD9QO1o4dQJ7FcpRk+bdsorKGJfcSJkYT90
	 FTdA2eD7E+pduZZZJddsBtIb1dNZzLqYTkC04glXnnZvaJbOLO48Nt88JAEJzKRVWHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798310138;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=mRnmfrGCwFwwp2GDEZNZt/KuysPFSB6MVEnePPxe7pA=;
	b=b3iQ82SSKOfym+EfbJv5V7FFO4wcb7Ays3etArOFkj7bUhbws3Qe+weaewgKx/v5Cafm
	 yJKctM32KXue1u7BH0q3tjODJvE7wBOyFxWiI+xL0veYkpqPVDbJGJVjGP8Wh1JblZxui
	 n4qCdQInxEAeH+PMTHWXY/PmnJvynyHRy1FynQOdqYRzc8kYa5zp0R0WXrwZZEp87RkCA
	 o9a1nQqkHQGYhqJGQl/vXSkeDnq13Mn95WxOgYM/g810obXESOfHHW6SpCZt2jsEwwCnQ
	 Ebhpcg+4JGkug6YB05+9586ckNKcqxvLdJREPCAyISPxnmja+jpVfpKVE3ilPrmbRzw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 79BCC1F000D9;
	Sat, 26 Dec 2026 18:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310138;
	bh=mRnmfrGCwFwwp2GDEZNZt/KuysPFSB6MVEnePPxe7pA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=KJA6A0QUfUx1Savif5kBd0KpW+ryfkAA+LFeoIF+/RVGSNHn2tLP8bqF4Df7T3Mgf
	 5EiMxk5ciLGZaAiUpIhwXzWaTItG4QlUBCsGpDqSDGb2Tgi5vZMMeJWpCJN6bpK9Di
	 EKeG7I/e8b48wowP1HRVbsJAb0J2L2GpOI1ZhV7AuFKiBmWGaWtXzLuAaw9/ntI5FT
	 NZgPysSp+NnQCiH5MfWFIBgwiJ9pLJFBOPxXu7h8YSY53BgIbYg0NE3X1v8bXAQAKv
	 VCZ+GrLvVy94h90tVc2eOjSUOZqGqJqkQ6jL3P+4FswpLiIBeqVBqjgYiYcRka0zN7
	 IwJVB5+ib9DOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF2FB57E04;
	Sat, 26 Dec 2026 18:35:36 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Subject: [PATCH v3 0/6] dyndbg,vmlinux.lds.h: enforce i386 section
 alignment in BOUNDED_SECTION macros
Date: Sat, 26 Dec 2026 11:35:14 -0700
Message-Id: <20261226-vmlinux-lds-v3-0-245fba1c80de@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/23MTQqDMBBA4auEWTsliTGkrnqP0kWMiQ74U5I2W
 MS7F11Z6PbB+1ZIPpJPULMVos+UaJ6gZmXBwPV26jxSCzUDyaUWQgrM40DTe8GhTdhUVyW4UNq
 YCgoGz+gDLYd2fxQMekqvOX4OPIu9/neyQI7qaoQJZaic47dutDRc3DzC7mR5fsvfVyJHHTQ3t
 gmWK3l+t237AlbplNXiAAAA
X-Change-ID: 20261121-vmlinux-lds-b59410146885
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798310136; l=3979;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=mADY4Y4649EBVwl6zpyKhfec7rkdCPMM4PX0dNSjRsU=;
 b=xvlSTziXhXksS1MCJzzIMstpqMHoOhle95FYnt2HoKw1mcZqjy7k7C5h2d9UG5uvUKvZw5tkb
 XFORmcPK9RzBHNXtvw6WgoTN356slc3JS1L0IPDRQ9M9Ic+kv2aN/aD
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com

This series hardens the BOUNDED_SECTION_* linker script macros with
explicit alignment directives so sections following an unaligned or
non-8-byte-multiple table cannot inherit a smaller alignment on i386.
On i386, struct ddebug_class_map is 32 bytes today (with __aligned(8)),
so mainline is safe for now; however, follow-up classmap patches shrink
it without __aligned(8), which lets __start___dyndbg inherit the
4-byte-aligned location counter `.` unless BOUNDED_SECTION_* enforces
ALIGN(8) itself.

1. Drop the unused HEADERED_SECTION* macros from vmlinux.lds.h.

2. Move BOUNDED_SECTION_* macros from vmlinux.lds.h into
   include/asm-generic/bounded_sections.lds.h so dyndbg.lds.h can pull
   in BOUNDED_SECTION_BY() without including all of vmlinux.lds.h from
   scripts/module.lds.S.

3. Add explicit ALIGN(8) defaults to BOUNDED_SECTION_* (with _ALIGNED
   variants for non-8-byte tables including EXCEPTION_TABLE, BTF,
   BTF_INLINE, ORC_UNWIND_TABLE, TRACEDATA, INIT_SETUP, and NOTES).

4. Remove now-redundant outer `. = ALIGN(8);` directives preceding
   BOUNDED_SECTION* uses in vmlinux.lds.h (including the one added by
   cb44c7cea16f in FTRACE_EVENTS()).

5. Add include/asm-generic/dyndbg.lds.h with DYNDBG_SECTIONS() for
   vmlinux.lds.h and MOD_DYNDBG_SECTIONS() (`0 : ALIGN(8)` + `KEEP`) for
   scripts/module.lds.S, preserving __dyndbg_classes before __dyndbg.

6. Generalize checkpatch linker script macro exceptions to match any
   *.lds.h via a single `$is_linker_file` regex across all 4 checks.

NB: most of this patchset was split out of a larger series fixing
dyndbg-classmaps.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
Changes in v3:
- Rebased onto a79543c10b20 (origin/master).
- Patch 2: align SPDX to GPL-2.0-only, rename include guard to
  __ASM_GENERIC_BOUNDED_SECTIONS_LDS_H, and clarify why the header is
  split out.
- Patch 3: correct struct ddebug_class_map (32 bytes on i386; latent
  issue with follow-up classmap patches) and orc_header[] array notes;
  convert BTF_INLINE to _ALIGNED and wrap INIT_SETUP to <=100 cols.
- Patch 4: also drop the `. = ALIGN(8);` added by cb44c7cea16f before
  BOUNDED_SECTION_BY(_ftrace_eval_map, _ftrace_eval_maps).
- Patch 5: preserve __dyndbg_classes before __dyndbg order, add blank
  line after #include, fix v2 description, and drop Reviewed-by: from
  v1 pending re-ack on the rewritten MOD_DYNDBG_SECTIONS().
- Link to v2: https://lore.kernel.org/r/20261123-vmlinux-lds-v2-0-6f608abfa042@gmail.com

Changes in v2:
- Drop unused HEADERED_SECTION* macros from vmlinux.lds.h before
  moving BOUNDED_SECTION_* to bounded_sections.lds.h.
- Fix broken `/\.lds\.h$` regexes in checkpatch.pl (remove leading `/`).
- Introduce single `$is_linker_file = '\.lds\.h$'` in checkpatch.pl
  for all 4 `.lds.h` checks (Joe Perches).
- Link to v1: https://lore.kernel.org/r/20261121-vmlinux-lds-v1-0-49818f3f5cc0@gmail.com

---
Jim Cromie (6):
      vmlinux.lds.h: drop unused HEADERED_SECTION* macros
      vmlinux.lds.h: refactor BOUNDED_SECTION_* macros into bounded_sections.lds.h
      vmlinux.lds.h: enforce ALIGN(8) in BOUNDED_SECTION_* macros
      vmlinux.lds.h: remove redundant ALIGN(8) directives
      dyndbg.lds.h: keep __dyndbg sections explicitly in module linker script
      checkpatch: generalize linker script exceptions to *.lds.h

 MAINTAINERS                                |  1 +
 include/asm-generic/bounded_sections.lds.h | 31 +++++++++++++
 include/asm-generic/dyndbg.lds.h           | 19 ++++++++
 include/asm-generic/vmlinux.lds.h          | 72 +++++++-----------------------
 scripts/checkpatch.pl                      | 11 ++---
 scripts/module.lds.S                       |  2 +
 6 files changed, 74 insertions(+), 62 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261121-vmlinux-lds-b59410146885

Best regards,
-- 
Jim Cromie <jim.cromie@gmail.com>


