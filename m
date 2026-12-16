Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399195;
	b=JI11VBaagC7OORrpZZcQvT3gHFelRDATDPVD0h2TAIRhGpDD3Bxk8ZglqJEg668z3Qdi
	 lg+Zb/68+QSqcL2exb/7s6UPuLqARQ4Zgy6/cjGqLiJMJfxLVKx/DKvzzsiiPIplrBR81
	 4np4q0Iv+Fth/Q3jin6g1EIJgD2jE0UlExxue2SBlI8ybv8BtvdBgyeY6ndqu6BwlBoMA
	 ZLI1B2GKJkCqtzImP3zEVelWp6PnzLbLWOPpqxu+kjNwOeGKAWbezYOzSezabNKXiifzy
	 eYmJSMJF34kkxU6I6iWzGO0uy+Gyz4hIwtKeG9NUnzXidtGXveUs73WCh9yprKsE5vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4bUehEpli28AHvHCIacfb9fCr2diu5oHJaEtZwYQxiQ=;
	b=TwubQPl7k2Ca+2Xkx+tO7ivf4/OoBO5qyP6M8tGODNnGU/M1Tcooxp/XrQBBMLUlgngp
	 ZtCmRLQDeY2nTzXTJPi7yVH8jgnZpdAtdjpt5jQGKsT5daD4Mt9mlXksoB51yA/kuDWXh
	 STBkNdy3W9krYuK1WqCOeSZOTUawEWTVJgSdtEKxDOTAXNkMR3bjcwv5+lezHZWoQyjZq
	 npILHJLYs4krs7LR0HY/Ek3PSgHoMbvqze7VvY0nd+P5rQZ2yoFoQOVJC8tDOjGzH0BCk
	 MrQGYk38yfTbSpBZuTd/gd8E+hFazkLU0cyvjQ1dczPPgi7EQ/vdB5Eis27Peuc5F8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e4FckVc2;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA7EB606A334
	for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 05:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA7EB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e4FckVc2
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so1632260eec.0
        for <linux-arch@vger.kernel.org>; Tue, 15 Dec 2026 21:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399194; x=1798003994; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4bUehEpli28AHvHCIacfb9fCr2diu5oHJaEtZwYQxiQ=;
        b=e4FckVc2B69Vofw8JmPSpX7sWHW4f43fFvH/jZgijTrjh3WDOg2MFpXEy6LxsLerTX
         ikjl5I+EiZlHt1CyyCCtZYSSS7bYDmDN01PeDz/IOqMxtagQomtXGL7DdNh3Ez4X029F
         7Gy/QneHO6NXnLpTcCJOQn7EOKljcxwA8LKyvm7kh2o2OvpEWnL7IrVqVnphJpW31CNO
         9cHEMrB/J24VYlkHod5X/PHWdaPLRxpFqOQVeri5k+USDCztws2rSTK16pHKxbkvSJnM
         7qWooxMincxO6uBRJYPMsSqRNKxrIW1a6qhOrPUgC8ab3RQcrKfycfINgF2S8+J0pZkw
         2ebQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399194; x=1798003994;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4bUehEpli28AHvHCIacfb9fCr2diu5oHJaEtZwYQxiQ=;
        b=tjwR3IlDzHWOF1nU4l6aORWwyYgSSsNfIr42zogfURGv6rOvNLZ8BYR4b3egaRNaIE
         PdNu0uUPtIxJ2KBlTnua87iYaGId6OnfjIFRBZMK9TzqGkYFPpDTudOkic4D2WydfVWN
         mJ0FlzU6J1g9KCevpZnl1v+E+WMPRSItiqwde+fJyexJRxZTNaL/KrwjV63XhXgRyw8b
         i5diFOpGulU3lIS7HILv/klnQJe4da/o0PM6SkOaaCVDQ4VmrJKgg54eoNt8YmG9MQ5c
         c+NZwZr/iLCIjN9COTkiw1ti0P8tuuKJU1vyv1iOR2LwdP/kCy9/XKD6O64WqUSETN3t
         WwgQ==
X-Forwarded-Encrypted: i=1; AL+hErGkXpSiWZoU+nfA90K6NNSs4chbfw0zTHk8Du45Odv7rNefEgMgSUIV4ZdYlbbEhderlGRUmTF+7sVz@vger.kernel.org
X-Gm-Message-State: AB4q+uE/B3bfD0rsZ/MNEUj4loqiJt0C1p6FSBV+cerP6jz/MogyWGd8
	AaXufTlaz45TNDK3E+JgQj9JOgCFO1I7uJbQGaAA7nGZokJDv7BHVezOJee8ZZfxyrn1lv2luh6
	muzx4ITKnmw==
X-Received: from dycoz6.prod.google.com ([2002:a05:7301:fc86:b0:385:d2b9:379d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f691:b0:38a:474c:f835
 with SMTP id 5a478bee46e88-38a577f772cmr1304252eec.31.1797399193790; Tue, 15
 Dec 2026 21:33:13 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:28 -0800
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216053228.145757-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-17-irogers@google.com>
Subject: [RFC PATCH v5 16/16] MAINTAINERS: Add Minimal DWARF CFI stack
 unwinding entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com, 
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org, arnd@arndb.de, 
	linux-arch@vger.kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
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
2.98.0.rc1.278.g4ba0cf19fe-goog

