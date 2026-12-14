Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291441;
	b=gSLEeczpqH7e/HLPwJx+eVcnqbXMyXwd9hgFb6rAMGmPl/snmF9SnR+j0U+iocGyBFaW
	 D/pPJlil82WBJeozyAv93Ku3DQ3i2l8EmpwjFuUFafX8TwC6rAQErWO8CCBP6TkF6Q3w2
	 zB2ckHB84M5MLBbCVDH6bL2J2dJJ+kEJYSaKmNhTeO2mH3nxdTZdW6zpTbnBkyiEyZOmD
	 WYgkf4x70EOOu+QnVH/vt8M3F+WbKuFfPVqBEnhTjPchRlFGApTwUyMB3R+2RvGBlwVea
	 LC+YNDuycTx2drl0FnO50UbS28IBOBPVgFuG/FA11B6GUTW7lrp9fNNkIrrfTtyQ5Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=132JN1FYOoJoxK0jQ0M2xLJBO66OLX50aDEw9OReIh4=;
	b=PiO5Y+024aYGIuf7eU1pAWwKcEQt5XvrlVEiuB+DikEahABdhKsl/TUbOnE1StMunjpF
	 o61ymqxpOiBKGmBu4CIy0er7cNXchtMM8DNaWaDdnzIGpnlyZGgkSgQZ3MC9IUB3XGkib
	 jYpDZXC0VbmCrkGr3Cnb2HR8cQwwjL17ZoCmXGEfdUrchoVpjs/o2QvblYEfgEdcbYBXq
	 vrjYAhNGjopmugAp21JE/4sc8PMSMiTa1wBhd+EAS/xULBmVbBPcI5hz5+LWHneyvqbYx
	 DPg2UjhwSJyv3fzwHWoIomHdw39aP0AMhlFILcs2RWhHYXGwEid6/TSRye6yYOHX4Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DV7OjZ2X;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B155160A2633
	for <linux-arch@vger.kernel.org>; Mon, 14 Dec 2026 23:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B155160A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DV7OjZ2X
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b56c696405so415102c88.1
        for <linux-arch@vger.kernel.org>; Mon, 14 Dec 2026 15:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291440; x=1797896240; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=132JN1FYOoJoxK0jQ0M2xLJBO66OLX50aDEw9OReIh4=;
        b=DV7OjZ2X13t92K1yqEdTNEvt589lk6oEZNdbu1cjPOIX0yjEwH9q494VQGgkgWCcjh
         zEiMBqaOwu3ipircdttQRyXVTz4LEOVJNhZxKskLjjem0Em4U/TP4PKS/hvJiObINiZ2
         Fh3dkHygp5JlVKCSqGDl4P0c5H57/EJSqup+ky5VY79q76CEqpntJFdffm0vO+mHQ8om
         5pPxUyIOHlbOrmQkJb7xyg1sMZ1VvTc3JCTmVhDm0rAF3fWAM66WmJv7KolvzePepa1q
         vzy+2FT84kcuwNMtNLuwd2XLU1JtFr4qo68NRqUGIlZI5rCHFNCcTuqD7PnfloP/AWKd
         Vsig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291440; x=1797896240;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=132JN1FYOoJoxK0jQ0M2xLJBO66OLX50aDEw9OReIh4=;
        b=by8V5kOShQZX0g377+HM7wiWV/Dk8wn1q9zEAv9QnuY1wnGJDaaWyGtPLrdEwYya/x
         hgIDS2TyZEgO3XNvlt+qEsXfW4OCG2/X1XJDjpFCceol026koIPoXjypRZTVyKdFmacS
         Ea+vXqkcuGWOyTNi+ABO1ibHO5nC0apDfLs4FI8skDbMzFkBvddAPICEPihS/IqITXCu
         Yf3yy2Lg6eQDb/3Ur9NhLVy/xSlAxDx6azV/zAd5k4fCROR3ZCPRPvqN+xsBR8FXLX4n
         g6T72OUfQ//IhGXZ7+5THCExTopvsqi0GSufVSXTvYVy4io5eZDio0TebQUBqneppfcU
         F4Pw==
X-Forwarded-Encrypted: i=1; AL+hErFXLJXH0JLyQOhAb5XNSOpBPNheT68FKI5UdjNlKa2EdMRUb9zGwjvnvtrL6j3t+S62T6G+T8zpQxrK@vger.kernel.org
X-Gm-Message-State: APuU4Z/Kd/EkB92mS7jR5maCuiPrYa5IdyYrYmy+zM7SLRGmoBeP211D
	iiFIDsxtsl8oZcp8p4Ir/me9hwfE0BYLS0S1qytkgHfAe9RZ2lLc/JdYco5kgh8aaBqINcJYnzX
	fcqG9/ubdrQ==
X-Received: from dlbbo35.prod.google.com ([2002:a05:7022:43a3:b0:1b5:b49b:ce13])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:8148:20b0:1b2:559b:67ed
 with SMTP id a92af1059eb24-1b783c1f6a3mr151441c88.26.1797291439444; Mon, 14
 Dec 2026 15:37:19 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:28 -0800
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233628.2800829-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-16-irogers@google.com>
Subject: [RFC PATCH v4 15/15] MAINTAINERS: Add Minimal DWARF CFI stack
 unwinding entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, acme@kernel.org, namhyung@kernel.org, 
	dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, wnliu@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a MAINTAINERS entry for Minimal DWARF CFI stack unwinding covering
the core .eh_frame / .eh_frame_hdr bytecode interpreter and KUnit tests,
the user-space PT_GNU_EH_FRAME VMA unwinder, and the deferred user-space
CFI kselftest.

Also add arch/*/include/asm/unwind_user*.h to USERSPACE STACK UNWINDING
so architectural unwind_user headers on x86, arm64, riscv, s390, and
future ports are routed to the user-space unwinding maintainers.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index aa5ea0090cb6..efab106fe510 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9487,6 +9487,16 @@ Q:	http://patchwork.linuxtv.org/project/linux-media/list/
 F:	drivers/media/usb/dvb-usb-v2/dvb_usb*
 F:	drivers/media/usb/dvb-usb-v2/usb_urb.c
 
+DWARF CFI STACK UNWINDING
+M:	Ian Rogers <irogers@google.com>
+L:	linux-trace-kernel@vger.kernel.org
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	include/linux/unwind_dwarf_cfi.h
+F:	kernel/unwind/dwarf_cfi*.c
+F:	kernel/unwind/user_cfi.c
+F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
 M:	Jim Cromie <jim.cromie@gmail.com>
@@ -29280,6 +29290,7 @@ USERSPACE STACK UNWINDING
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
 M:	Steven Rostedt <rostedt@goodmis.org>
 S:	Maintained
+F:	arch/*/include/asm/unwind_user*.h
 F:	include/asm-generic/unwind_user*.h
 F:	include/linux/unwind*.h
 F:	kernel/unwind/
-- 
2.56.1.987.g2ec0ab4260-goog

