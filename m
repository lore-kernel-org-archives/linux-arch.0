Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486461;
	b=uiRF27Z9yip6vS7jpfllHZMtoO9PcStc4QVlXCho7SCspzrYPkQvmHLXVUu4BNP3N9RN
	 HSV94xdMrd97T/Ea1v3qjBYdgWUSMoWgXq9dddBIxR2XWKR2V4cZLD6bItnB7sg2NGr7v
	 dBacbahsx+18Ud8EAyv/eWOMVOPsh2HabOIwI+IXjKKJLqmmjQ8v8IX0XJmy/Pt5AZwW6
	 rBqcVYGicv/ugAi1+lPB1Z4ypsMLSeKQXk2wnGSn0Y799gCPU1nN3Ivgcc87aI44AWtJZ
	 nZek7lpSxR4iQMZ8+/zN+DCLKMYmC4GKRgSO3UXocrqqPB5FksADS0C69GS06ygzr7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gBttM/fW1SC/E1UM6WGadSQPq9rh6JBQHXUvJL80hUA=;
	b=Dkupjs0oILLxpq7HP1bmsp8q3GpADTlFV9mpjlZP0q7/xDgqbY8iXG7N18vnnTLyQ1nB
	 T4bChg2CPFEwyLsgqsoj/aQMwHMXMd145gV5XASWH7b1Dw5T199fhEpK93YG7Mw0hQS8a
	 MrRKVRMs83WFah0BOXF86iEYl7YbDQ4ayLqePiKUYdzyM1GhCrtKTcJC+/ck3Gj9RUijx
	 ulJwlLvHCh0fe16fNrJZrImpy4xkoktXF2WAnub/UcIrehjjFcy+KBbd63rueRw9m2wRj
	 E0BHGeipzmWu+n34ezJWbwYJAJjS59IIA9tiDP9je31kYjr+FfrjtVUikM/5K7nbTnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mydi1NSK;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6689F606A684
	for <linux-arch@vger.kernel.org>; Thu, 17 Dec 2026 05:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6689F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mydi1NSK
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so340357eec.0
        for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 21:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486461; x=1798091261; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBttM/fW1SC/E1UM6WGadSQPq9rh6JBQHXUvJL80hUA=;
        b=mydi1NSK+qcaKwIWPKFDCVLHOEYic2a5PKo24DfrEgNbu+jlASrbIs8gju+xiDJwX1
         ACu/pRIk2ufR/FOUt5uhLP6bGU79AGJM8MbXwsYevy86rnNbueib45l/l5aZS2zLNRvo
         fJzHuo6i3FfSAdYWuF3dKUuQIHa0FJtfhvGcUzrrmMWx3E5ckE3y7Y5cATD63XyybgJj
         q9NKQyoTzPySajuLZAsBaOq2qNQeIaAsKAAy5PdJIDWvo1LdXjZPy2Yp0UgefR8ev22f
         yUIJz24ZNwq1FUNl/Hhbqn4d9k+5FtbyMwj+CDAemuofYFLyROseRGmPokceISmIvTFb
         BwOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486461; x=1798091261;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gBttM/fW1SC/E1UM6WGadSQPq9rh6JBQHXUvJL80hUA=;
        b=XUmFM4XaQaCBsUXE2BRK4gp9s8bE9Su/CwRn3EySIHHLvoUBltQzp7uEcfBoL5z4EO
         CzXcFPxhGKXNbZGixzkAAkaKdI7hyPEj9gWejb4ZtINYa2xsrK+iq0AWvwNRdRXxgGOf
         M46oxecqpbPsnFMLLI1cS00Lq3/QfT0kM/7SbB4HXKOKGI5uVgHIS0w/NC3c/sOCvpAq
         627k3LNiUAYMJ21+papp7SYLRNuv8nwGt6ouzXPNAQYO2zsh4Arx4JtJRjAz+DUNVm4A
         FJM6Q5DSKsoVI+V+7hvliqKCjKetw5flCdWHyvlRjAFj0ihSPRiIalhjhOvAdTTa6Q06
         YiUg==
X-Forwarded-Encrypted: i=1; AL+hErF11QTUqvcjRyiGp9qNCXAhnP4twKXWxCHLmmEYYwrMHJZFWaWUNLzbrWKIa4Ifj6aN0qP6HuKgAq6V@vger.kernel.org
X-Gm-Message-State: AB4q+uECLIZoOWeCsNDWYlf17X08NP0og5tGS8fC9WMBnkblH103qMvq
	mDnXhsv2UFs3nGfaY8IVCCkDFRbumax0FtS5MhrYcV10JO/txei/tQ2G/l3YD9BTlopMx7sjecZ
	zFJLEMqLwNg==
X-Received: from dyckg3.prod.google.com ([2002:a05:7301:d183:b0:386:c6ca:4211])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:188b:b0:385:5ea7:73f
 with SMTP id 5a478bee46e88-38a725d1fffmr991223eec.7.1797486459989; Wed, 16
 Dec 2026 21:47:39 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:30 -0800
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
Message-ID: <20261217054630.1711222-16-irogers@google.com>
Subject: [RFC PATCH v6 15/15] MAINTAINERS: Add Minimal DWARF CFI stack
 unwinding entry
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
2.98.0.rc1.299.g237ac43ce3-goog

