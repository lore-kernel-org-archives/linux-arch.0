Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399178;
	b=JY2uZO2joGZzQAXYiVgxZ7PlJ/HUGj2L22p+7OOOt4EixUWBXdWojGNzXL/Av7shPH8Q
	 ZYECbAZ8N1v9VNOMw+sLl4v4pYWSOFkpBaR4FqXDLMl5L7llYMWmaldCe3GS1PetY0TsR
	 qIq9mF0f4LfBmOM85CHk4Fs8M4D9lngzAny/R8XoQodTZwLlvBABS6u2RVB59p+nOyVha
	 PLU8X0W7XURYFoxhTO5yaaULhJIhWfr6YsfVi/1Ewg2OdQDPqyXN9NxiIzueNt8LkK7pA
	 dyA5mxcvNtoHFbZiGIy96+XmK4AWB6Ub0o6nYzhvNFFCZOvoCbHmdE62ybN7mpI1piQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=m2WAGlguMENC1SC/bVEGK54h618zmQ2REJ2ueUgV2AQ=;
	b=x5y7XQdLQnsgXPV4U2XBBqG6VfPPdXcpLSSB0gsDzA2GA03sHRS3+EpEkZsdz0tUUun8
	 2U4HXClFWFAFndmMPWE4P+6j3pXaoi45F3AU7K8WhYuZCfLoa8fYNkaoF9WfCJZapQctw
	 tjSUMbkkQvjlK51inEeBUJmakkemXg66ayYYmiWFWwZs+sz2jBDSw0OKCobK7KrCW5SwR
	 hxhCsWavnx2tA6S/nrK18qdzqXXDzxkbvzqrokKv5WlSaMPORBKKhu++Gb/iJiSySvO/+
	 3d7D7Dirldwa/NL5yFmF6RS3NSpaK0KkBR037dO/tqb4ZvKtOIvK/yDKxK6nywM+UGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jszXWvD3;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F99606A327
	for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 05:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10F99606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jszXWvD3
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so2310251eec.0
        for <linux-arch@vger.kernel.org>; Tue, 15 Dec 2026 21:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399177; x=1798003977; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m2WAGlguMENC1SC/bVEGK54h618zmQ2REJ2ueUgV2AQ=;
        b=jszXWvD3Zb+BSsZWrn3L7wZCGF+ULiQx6E/werm5XvLUx4uB/kXQO7AGJ1mlJjm3dh
         s4M/ypSu3Dy2Gji5jCoxzdBEbCAQ8Zc3PC/5hDJ3Gd8puU6ZlNccMPvH2UshtmjQiiIy
         k7SSs7z+JiTPbTM3F22k8p5EsOJGiNRTRVuAwVV9zToEbxhiBjoSs8hK5dSn9IEW6esd
         5DDC1r4iilRVoK0k3P8pugoXPzJDiOKOKOKaQQkylrTouGcSloMbA3ga2eiymyhj0XQq
         XiSAXiFEvvbstENZlRUIWRkuFMtERqJBaFYbpP3MpNvpV8p7zE/mLLoVluY2Tce5hl0W
         Mpow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399177; x=1798003977;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m2WAGlguMENC1SC/bVEGK54h618zmQ2REJ2ueUgV2AQ=;
        b=thJ+jSHCAZ7wBDi8NZte0Yv6/TLSnhqY2oesP07c3RqxPOx0sMXK/FNq1Bw9ih9uYK
         xzyydfu0WH3t0CUzfvq1lRVbHUO3xrPQaG9UuqYfvNe2tabqm7XdS7RPtCjaYhvdfHXR
         K5Rxnx5s14lMXAAu9+9e9L7vuxjIm0DrfaFQREcgY5sebH9VsXSWxEpWwqdMXWoEOpQo
         tjsU39KPKSYoJs/5cRMCIOlpob4XMKgUQcmIfpYx8gHTcwQ6I6b7fmV44AlI+7NTHvaJ
         E8JHnYp7wdhtzeAZYtMKJ1C5du0q15cuGxuREWd4OwUd98u1YGEdKEiAlac0N6l5V4t5
         Bk4w==
X-Forwarded-Encrypted: i=1; AL+hErHMtqKcsxs7xkZmwx7YOIQor4JScdXbXP4EMnZIMUERIePMWdgiBjTvu5nK433lXuZR1pkG7/nRUwRB@vger.kernel.org
X-Gm-Message-State: AB4q+uHAMQEWqoLrVhuwbbrFrT+Vns57ta7gr1aA77n8PGXBVdopSswb
	hpivWp+CRjw83+7TetdI9gYglxWKRC/FzG6h0c1w+v+8csug0STSFHHQR4LrjU1eU8+FG68VmD1
	qhFl6Cz6+BQ==
X-Received: from dybdr15.prod.google.com ([2002:a05:7300:b28f:b0:386:9d73:d06d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:220b:b0:386:959c:11ac
 with SMTP id 5a478bee46e88-38a54377462mr2504471eec.6.1797399176926; Tue, 15
 Dec 2026 21:32:56 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:22 -0800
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
Message-ID: <20261216053228.145757-11-irogers@google.com>
Subject: [RFC PATCH v5 10/16] s390/vdso: Keep function symbols in vDSO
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

From: Jens Remus <jremus@linux.ibm.com>

Keep all function symbols in the vDSO .symtab for stack trace purposes.
This enables a stack tracer, such as perf, to lookup these function
symbols in addition to those already exported in vDSO .dynsym.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/s390/kernel/vdso/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/vdso/Makefile b/arch/s390/kernel/vdso/Makefile
index 54bcf2984ca1..c8a1760d662a 100644
--- a/arch/s390/kernel/vdso/Makefile
+++ b/arch/s390/kernel/vdso/Makefile
@@ -52,7 +52,7 @@ $(obj)/vdso.so.dbg: $(obj)/vdso.lds $(obj-vdso) $(obj-cvdso) FORCE
 	$(call if_changed,vdso_and_check)
 
 # strip rule for the .so file
-$(obj)/%.so: OBJCOPYFLAGS := -S
+$(obj)/%.so: OBJCOPYFLAGS := -g
 $(obj)/%.so: $(obj)/%.so.dbg FORCE
 	$(call if_changed,objcopy)
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

