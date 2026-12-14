Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291435;
	b=vUk7Dc9FktEERCMA6+9NNYoA60d3mOoe6tLJCXVCfXPjAxpXbva7zmTl65t2GbYu1wNj
	 7sRIDsk7xuEHIi4j9MYEzTZZMndmcm9IEBTKqP+w+VERtRc/wjRN0ppmdSdWs1+zSTnpQ
	 RFUDekrbkQSXCDgZVp2MTXTC6d8IhhIcozRRSSnXmE3FFcKtqwt0aOGEmeC42Lxrqo9FC
	 lt9AziL2wMvV8DD5C6WF58JhC9Lfimj3RE4gPCMjWtT1b7iH0o5kjFU1ux5sVObIrxXtF
	 D0xluuXx9gpPyiNghzJQmGE8cn9rbdoQOauKKIUDfeIXUmlT8c5udYP+5n6d6U+ky6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QaZM27MAIjQEVQamGHsqmp1tfSzNd6tBL3xOB45B+jM=;
	b=gLvixocyW4QSGPC8xsSaljzJtaUaVanMyu2Jvg3LR6osYUvjF5zLu4KPFK8XGMJjQB+8
	 d58VjNlbjyBnYDTPEFlLPNiKxUVy7FxN9H48LZAece8P5MZWHV53/pLqbIQ1Z2V8Xady5
	 VKi+zfaG6bEePCjedyfE0gusQNU7cyiMuEzz89MRG4oCA/9XJ7L7c/ZodR9+YhteApxO2
	 j+yWZ9KiXCGOO4El3xMLUdSckJSx0yTaZpf2P6t5EqDx0wnime1IZDeGbF3fSZQSiuJLi
	 kr2UBS9auaTAAaYH10y61SDFgW6cmfonWH+KZyBCB7/EC0CpCdeNrBeC5kB1EEzNX8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MLZEfCMd;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363EE60A2626
	for <linux-arch@vger.kernel.org>; Mon, 14 Dec 2026 23:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 363EE60A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MLZEfCMd
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71bbae270c0so258953eaf.2
        for <linux-arch@vger.kernel.org>; Mon, 14 Dec 2026 15:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291434; x=1797896234; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QaZM27MAIjQEVQamGHsqmp1tfSzNd6tBL3xOB45B+jM=;
        b=MLZEfCMdB120rD84oDFuqojecymliDb36Xi8UzGBfqsiGTN9A+1WZYvFskY0tkSdJK
         QcsIm1fcKnZI89DRcyyunGfK9QAKU+HTKmyuRBsOoKYT2ZFD7EAxqTd2BQoAdRKyuUUe
         KnzMtAzcv8u8kdTJKZqtIGoDMW3uvcM3kgZXWqW5oJsMcU7fe9ibgWoyCKAdxIU85mnO
         08hx4QIKtzYsYoJZZimZvxkkABWlg54rOcTb6uzcOMPCTFf2quLwuukcEsEo6bgTbZ0c
         fgBByRL18hsx567kz+natOf549//fGEMRV6wFpF7Oy4VB+ipTD3PVoli4fJBePWTsv1m
         XTOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291434; x=1797896234;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QaZM27MAIjQEVQamGHsqmp1tfSzNd6tBL3xOB45B+jM=;
        b=1wO1BEXmzh0fPYRR+HEuXrzghIUszbjuwIJLqvYKF8URzzp/0DVsparw4l3eWNAT60
         HRqVKyJmszsM9PuZcDhOHY+CbQxyV4Ne5icNZzWJYob0esvNKQMbhtxqHrl6PrUTdkG7
         kb9R3vEcaVvAsPpO/HQloyYCKS/NfZE3Vh6Xm5HMWOIk2o1imrHDfGkWTNkdN/mRPTNY
         PQ9qsjNsi9Q4MgIgmz8b6G84dY24k4atdAjVCNil4J/mTMC8e4I02SREHg1eAmBgPj5M
         8Y4AdhX7KI633Rb3IkTb8+iE9xiUlIucNDX5MLjdf3z3ui/JIQR7Aw1SB6yEC9Qx0C6M
         YCRg==
X-Forwarded-Encrypted: i=1; AL+hErFExPletYSw9spK5Vd70Y+IH53K2R48E6mI4YViWnL921MOlKbeJAw5aKAP0J3KQLzsQsDPqm/vGlfT@vger.kernel.org
X-Gm-Message-State: APuU4Z+eIzE2gXLs5diDFIwxz+sQCMWxXQkNYfBqh5cr0HvKm849+HjZ
	VbaSBolyTXKU67mF317D8dj2Icgh2wqtd+/o7qIiwwIJBJ7g4hJBQF5e8IYTM7Awj8iNgGCfRxP
	Ph8FEz7XXjA==
X-Received: from oobbr21.prod.google.com ([2002:a05:6820:1a55:b0:702:d6d6:74d9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:1396:b0:71a:ec65:1cbf
 with SMTP id 006d021491bc7-71c623935cfmr7266644eaf.24.1797291433872; Mon, 14
 Dec 2026 15:37:13 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:26 -0800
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
Message-ID: <20261214233628.2800829-14-irogers@google.com>
Subject: [RFC PATCH v4 13/15] selftests/perf_events: Support s390 in
 unwind_user_cfi test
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

From: Jens Remus <jremus@linux.ibm.com>

Enable the Minimal DWARF CFI deferred user unwinding selftest on s390.
The s390 64-bit (s390x) ELF ABI only designates r11 as "preferred" frame
pointer, so clobber r11 in cfi_clobber_fp().

The JIT frame-pointer stub sub-test is not applicable, since it relies
on a standard frame-pointer record, which s390 does not have.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/testing/selftests/perf_events/unwind_user_cfi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/perf_events/unwind_user_cfi.c b/tools/testing/selftests/perf_events/unwind_user_cfi.c
index 0a6ccdf29683..d67eea2346de 100644
--- a/tools/testing/selftests/perf_events/unwind_user_cfi.c
+++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
@@ -457,6 +457,8 @@ static int cfi_clobber_fp(int x)
 	register long bad_fp asm("x29") = 0x13579bdfL + x;
 #elif defined(__riscv)
 	register long bad_fp asm("s0") = 0x13579bdfL + x;
+#elif defined(__s390x__)
+	register long bad_fp asm("r11") = 0x13579bdfL + x;
 #else
 	long bad_fp = 0x13579bdfL + x;
 #endif
@@ -510,7 +512,7 @@ int main(void)
 	ksft_print_header();
 
 #if !defined(__x86_64__) && !defined(__i386__) && !defined(__aarch64__) && \
-	!defined(__arm__) && !defined(__riscv)
+	!defined(__arm__) && !defined(__riscv) && !defined(__s390x__)
 	ksft_exit_skip("Architecture lacks Minimal DWARF CFI user unwind support\n");
 #endif
 
-- 
2.56.1.987.g2ec0ab4260-goog

