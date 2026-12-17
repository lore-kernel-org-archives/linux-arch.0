Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486421;
	b=v9duPSsycy2CffUzenkABWdvOh3DknUxs2GJLC7UANn9ip5qbo96/1VHS8fcaEXP7Pw0
	 ZhTYIUuiGmPfus3jY+ANWTzDQKdppclXmY9rKH7pM+0YDsM3eILsWvfNvGN+XkWAPfh2V
	 XZLQ6d/mBTzetSxvHbO8z3TMr4BA+Ty9la0X0SyrdYwa+lmalKuzKogLmq0wOf3FuhlgN
	 6oyeunBMN+hKOkj0MwqSuv8hGhejxJRFRLv9M/NfJ2qPelCZEDF4j/tXcd1Pn1A3CWP3z
	 35Uk+qB+3WJXrXvlMHXhKiJelFobLBl21fL2SDI6+DZd2t8eKQeHH6P/VljMcNU8fRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HhIPgbLi3UYIYfDwsdpr8dfRvxdlPBBtilEOvc/w5Xk=;
	b=aC4DOyGs63o7M3nehfZRbybpb/I9fOja3wxwN8QqAOJmuOHVK8WkSbxCE3zxtzA5JBdY
	 T/v+McFDl2RBcoZhewofGC0+mbLVzG/s1lj30KhPCX232yTnAkRf8yrQgWA6W+Lg9DEtw
	 xEAqwk87k/jEbDnugEIhyvIVQ7fhiVPFD3Hz5uKzihuKuNhnuhK6BadqEgCtrKGzJ6HoL
	 n8hdzV1GZMiwFRTdmRVwuP+FzNlbddFEfBzRJ0x4EkWXLWJbdrhwwVTOSryvjOtPDb0on
	 wli/36dhpTxh7s92oXN2TLh4e1stH1uU7UjUF5t+NVt2//bHwvZeBGrIR9pe+THfoXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K3e6BDDh;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12104606A33A
	for <linux-arch@vger.kernel.org>; Thu, 17 Dec 2026 05:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12104606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K3e6BDDh
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f81059so287812c88.1
        for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 21:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486420; x=1798091220; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HhIPgbLi3UYIYfDwsdpr8dfRvxdlPBBtilEOvc/w5Xk=;
        b=K3e6BDDh3n8kck6qF66EQ63qDNT3Tz7to2zvvVc+DAWbv/hcmiTkqjs5lG9DR1/hyx
         ktp13znM7T/mA++55v/b5aKbtc2/R/O3ElPIXN7KQeeE3EuTWGGVf7VUPzgQtRNZqUOO
         4SNB0NW0hnZ9gXMN7iBPTCcC/c0ThC3osgEDpcXbZvAj4uubAWh80/TIyzZrwgUsesIg
         3F4mQ8YqHABk59zH3IcQmlareNpV1/SYuQWzu1WZJpFbydAxgN62YyQaXUQEcoWx8MLu
         5yDFWZhnieIHlcZ4g3Ra6Y89Oy/QtHsFglTLLV0/6FZHcu1cBCmQyAyfyQw6SmYQS4QG
         cPBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486420; x=1798091220;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HhIPgbLi3UYIYfDwsdpr8dfRvxdlPBBtilEOvc/w5Xk=;
        b=pcGqqBx7aPjG3ZqRBKc5wdSnF2AP/yMhr6h6QRBcUTRK+GOAiJ27P7CEgPw00qBZ2S
         Z+AFjuL4LPMaHTyk0FuSFMGKAhTyKF/To3bmYr3YTVjSldN06okZXGZKiPKe5Rivb4nq
         CIyfO+OOSzJ0qwmz+RMntE62NPdiTpfn4z9mDTBsh/pS1VSYLE6x52WPKfSGkeAxQGaN
         Uzzc1IBNpsdt0UzZqyODCwQ7ldqjeJEDMQI/E/PlFWpiQnjSxYOlt+Qoaxt42x5bKYTv
         83Rsxi0KJdIo1GueOtSjw1bnmgCS6IoZlT1fKkuDFi6cBNfshOyhjrUwcYVrU6mOC/OW
         AcQg==
X-Forwarded-Encrypted: i=1; AL+hErHFSjIegFd0kX4SqeDxnYSiHVbb9bAudc/Vuyw+H+6/QisZDM3oGd2tkMV+BE3XZIZ30VA1xpuBqnOS@vger.kernel.org
X-Gm-Message-State: AB4q+uECUeleeWTivq2dsf1dotMdRthWnPP83g0yNR8gKCFLjex0oru2
	0x6M+FjJJEvNV8W06/MGoroYZwxAuwTjWrQTGjcZ48tDwYeFWgJjD+pKjsXLbc2h6jwmqqJLG7V
	UaVbvTWUsTA==
X-Received: from dlea8-n1.prod.google.com ([2002:a05:701b:4208:10b0:1b7:7751:f9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc50:20b0:1b7:743c:39bc
 with SMTP id a92af1059eb24-1bc0aeb4d64mr704538c88.14.1797486419858; Wed, 16
 Dec 2026 21:46:59 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:20 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-6-irogers@google.com>
Subject: [RFC PATCH v6 05/15] unwind_user: Support CFA based on any register
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Jens Remus <jremus@linux.ibm.com>

The minimal DWARF CFI interpreter maps a CFA based on any register
other than SP and FP to DWARF_CFI_CFA_REGISTER with the DWARF register
number in cfa_reg.  On s390, GCC may emit such a CFA in the stack clash
protector, using a scratch register as temporary frame pointer: for
frames larger than a few probe intervals it probes the stack in a loop
in which SP changes by the probe interval on every iteration.

In unwind_user_next_common(), handle UNWIND_USER_CFA_REGISTER by
resolving the base register via unwind_user_get_reg() when
state->regs_valid is set, and adding frame->cfa_off.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
[irogers: rebased onto v4: add UNWIND_USER_CFA_REGISTER and cfa_reg to
 struct unwind_user_frame, translate them in kernel/unwind/user_cfi.c,
 and use add_user_off() for overflow/compat-width checking]
Signed-off-by: Ian Rogers <irogers@google.com>
---
 include/linux/unwind_user_types.h | 4 ++++
 kernel/unwind/user.c              | 9 +++++++++
 kernel/unwind/user_cfi.c          | 6 ++++--
 3 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/include/linux/unwind_user_types.h b/include/linux/unwind_user_types.h
index 9d8b705b41b0..b4915b20cebc 100644
--- a/include/linux/unwind_user_types.h
+++ b/include/linux/unwind_user_types.h
@@ -57,6 +57,7 @@ struct unwind_stacktrace {
  *                              (DRAP or stack-realigned frame).
  * @UNWIND_USER_CFA_SP_INDIRECT: CFA = *(SP + @cfa_off) + @cfa_deref_off
  *                              (sigframe or stack-realigned frame).
+ * @UNWIND_USER_CFA_REGISTER: CFA = reg(@cfa_reg) + @cfa_off.
  */
 enum unwind_user_cfa_rule {
 	UNWIND_USER_CFA_UNDEFINED = 0,
@@ -64,6 +65,7 @@ enum unwind_user_cfa_rule {
 	UNWIND_USER_CFA_FP,
 	UNWIND_USER_CFA_FP_INDIRECT,
 	UNWIND_USER_CFA_SP_INDIRECT,
+	UNWIND_USER_CFA_REGISTER,
 };
 
 /**
@@ -99,6 +101,7 @@ enum unwind_user_reg_rule {
  * @fp_off: Byte offset used to load saved FP when @fp_rule is an offset rule.
  * @ra_off: Byte offset used to load saved RA when @ra_rule is an offset rule.
  * @cfa_rule: CFA computation mode (&enum unwind_user_cfa_rule).
+ * @cfa_reg: DWARF register number when @cfa_rule is %UNWIND_USER_CFA_REGISTER.
  * @sp_rule: Recovery rule for SP (&enum unwind_user_reg_rule).
  * @sp_reg: DWARF register number holding saved SP when @sp_rule is
  *          %UNWIND_USER_REG_REGISTER.
@@ -117,6 +120,7 @@ struct unwind_user_frame {
 	s32 fp_off;
 	s32 ra_off;
 	u8 cfa_rule;
+	u8 cfa_reg;
 	u8 sp_rule;
 	u8 sp_reg;
 	u8 fp_rule;
diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
index 096e7935291a..2af3737648e5 100644
--- a/kernel/unwind/user.c
+++ b/kernel/unwind/user.c
@@ -170,6 +170,15 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 		    !add_user_off(cfa, frame->cfa_deref_off, state->ws, &cfa))
 			return -EINVAL;
 		break;
+	case UNWIND_USER_CFA_REGISTER: {
+		unsigned long reg;
+
+		if (!state->regs_valid ||
+		    unwind_user_get_reg(state, &reg, frame->cfa_reg) ||
+		    !add_user_off(reg, frame->cfa_off, state->ws, &cfa))
+			return -EINVAL;
+		break;
+	}
 	default:
 		return -EINVAL;
 	}
diff --git a/kernel/unwind/user_cfi.c b/kernel/unwind/user_cfi.c
index 5a6cb1a7076b..40aabf6456dc 100644
--- a/kernel/unwind/user_cfi.c
+++ b/kernel/unwind/user_cfi.c
@@ -493,6 +493,8 @@ static enum unwind_user_cfa_rule cfi_to_user_cfa_rule(u8 cfa_rule)
 		return UNWIND_USER_CFA_FP_INDIRECT;
 	case DWARF_CFI_CFA_SP_INDIRECT:
 		return UNWIND_USER_CFA_SP_INDIRECT;
+	case DWARF_CFI_CFA_REGISTER:
+		return UNWIND_USER_CFA_REGISTER;
 	default:
 		return UNWIND_USER_CFA_UNDEFINED;
 	}
@@ -598,13 +600,12 @@ int unwind_user_next_cfi(struct unwind_user_state *state,
 
 	/*
 	 * Reject unsupported CFA, SP, and RA rules so callers may fall back to
-	 * FP. Register rules for SP, FP, and RA are forwarded to
+	 * FP. Register-based CFA and SP/FP/RA register rules are forwarded to
 	 * unwind_user_next_common(), which resolves them via
 	 * unwind_user_get_reg() when state->regs_valid is set (and degrades
 	 * unresolvable FP register rules to fp = 0).
 	 */
 	if (row.cfa_rule == DWARF_CFI_CFA_UNDEFINED ||
-	    row.cfa_rule == DWARF_CFI_CFA_REGISTER ||
 	    row.sp_rule == DWARF_CFI_RULE_UNDEFINED ||
 	    row.ra_rule == DWARF_CFI_RULE_VAL_OFFSET)
 		return -EINVAL;
@@ -616,6 +617,7 @@ int unwind_user_next_cfi(struct unwind_user_state *state,
 		.fp_off		= row.fp_off,
 		.ra_off		= row.ra_off,
 		.cfa_rule	= cfi_to_user_cfa_rule(row.cfa_rule),
+		.cfa_reg	= row.cfa_reg,
 		.sp_rule	= cfi_to_user_reg_rule(row.sp_rule),
 		.sp_reg		= row.sp_reg,
 		.fp_rule	= cfi_to_user_reg_rule(row.fp_rule),
-- 
2.98.0.rc1.299.g237ac43ce3-goog

