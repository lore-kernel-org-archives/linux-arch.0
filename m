Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399192;
	b=Ze+qL13c805FBnif6diEa4XEPyWT/Wv7eisu0Zc9c7fK32IsptdWh7ctrP8l13HMQkKd
	 sOgYCK1EfytaMl7MM8xxcZGyea05L/S8m8Qk+3pRqfeZeShq60XkiSRBHfFliwBjG5pFb
	 usdlZi4412Ydts7bJu+S+WAqILzd2G6AAVfsoh8m8gKxqsKiItz0M7CKDR93thy/EGFUt
	 K8OZJK64rX75HzO+hIMUkByXFI8PKUPFGkc/Hd3w2xm5hBP7HlB4TcbLrZLYxRRJbDzd4
	 GqUjZmZ+5+/ByqRv/d0/kYsYijVZSQP+SdxDRMtEu5a03kAtObKHqsDhbBV6xP1P24A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HwLRvj2D1VE6GxfrE0QUQFQUPgdstVVMn+UNdxgX+C0=;
	b=otpGuEsM3a5oHdWL/Z6OijyF31bhNgFKsp7DWWrD769pvJiYnoKCIXhW+F2ODKtLSuwC
	 iH5RkwToUR27H1ln828fmD3CKvMdE487XjYPOGq4zkLxqjwjVi1Qx4wKvfUiPjwGnHUjA
	 kXgcyRRrCiTFoliSAJ50yVOvFqpNhnH5B8fRgyqL2uetjK593PGghE88khfqOsDDmAaTT
	 ANu/1HXUlIP6/Ig8KdyOXG1OIQerNVx3FYWWcePe7xBW3C5liU7fEI2CdJZdc717Z248t
	 UlHrnqesc1dv1KRSQlGt7k6ZdKWl0ekm7yo9QJ4qirxWi2ldbFh6tykzRc08umsHIeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lfF5akm7;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 996E9606A31D
	for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 05:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 996E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lfF5akm7
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso2201030eec.0
        for <linux-arch@vger.kernel.org>; Tue, 15 Dec 2026 21:33:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399191; x=1798003991; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HwLRvj2D1VE6GxfrE0QUQFQUPgdstVVMn+UNdxgX+C0=;
        b=lfF5akm7qIGgrRUU64cQkiDMhq8XbQsvBsQRTDIJrvFAXgbeHrc41uQAbT/38ZdzMe
         4urk2IG/lzi1g2Lm2dFtMZ8fBmC9eEhVzahiXiVix6ys+96QTWfRU/xs0+EKIR0mJ8GP
         oeT2KsjSnpdmdZcavy/S4/khjevR2uN8Y1vahxCTsTFDxiZeeLFsQTnppFEye8/vye+A
         BWVsz8xYNf0sg5kZQ8+VbRVt0tIIxEX5aybpTMLoL8PDG9A06NbT8DvEuPYbrDZRojRs
         81kW9MvpCntvBOrN0CKlDz4x28A8XhmFTXBXtyI91yvyg3BrkRBIg7qTUZwA2U7YgAU2
         LUqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399191; x=1798003991;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HwLRvj2D1VE6GxfrE0QUQFQUPgdstVVMn+UNdxgX+C0=;
        b=olLEoWGpV10Hx8LWW7mePoHMEDG34Bw9LKpOE+xRBK17gOJrwUBzIhtgFy7TGgfuFM
         Ag9Qhb97A5mvQnwFgWb4QSumILpCn2QXb6KA2KHVbF2DB1vXjlpLkUtnsNnRhlqOZduq
         AqCS1EWXfqS/+YjhB4L0hupROuaFsv3p5ZfBBIXjhR9jyYlZ7/ICkLnqhg50uYTwafOL
         6une7dsmFYbh64S5pyKEesUTuZf1XnV/xx1nG1Scb0z+D9xzU6HXwF+QWo7kQGAU1IMy
         2Lv5ChprM3nUf2hGEIVbXpkkpXFlrKWp1x+jB6aByoTKOqaaxx9Pfam4Y6O55wG6OJ5D
         LNSQ==
X-Forwarded-Encrypted: i=1; AL+hErF2aL/PL+GLFgfLMU/lP8qSv2Oi8CVZqgHLM3iGMxeL2epvKl3ZNJi92EnckMHRY5hV2DGX7uONYf6M@vger.kernel.org
X-Gm-Message-State: AB4q+uEu+LLgby7CreyYzSlOqadSR7fbQ4l6xbM3PDir1ePSZ0rkhMO+
	hH/M/fHtQhwSrMPBEH1eQLKpvoybzhsFjrSJkascebEH4sOsVLZNFxCPiAIVU62s+yNZCsz1PNS
	aoM0SDcD15Q==
X-Received: from dybmi43.prod.google.com ([2002:a05:7301:fab:b0:387:48d8:26c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:9c87:b0:387:58bf:9f57
 with SMTP id 5a478bee46e88-38a540d579fmr2510453eec.17.1797399190268; Tue, 15
 Dec 2026 21:33:10 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:26 -0800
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
Message-ID: <20261216053228.145757-15-irogers@google.com>
Subject: [RFC PATCH v5 14/16] selftests/perf_events: Support s390 in
 unwind_user_cfi test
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
index 8d2da9ae06dc..cc9bc8c732aa 100644
--- a/tools/testing/selftests/perf_events/unwind_user_cfi.c
+++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
@@ -687,6 +687,8 @@ static int cfi_clobber_fp(int x)
 	register long bad_fp asm("x29") = 0x13579bdfL + x;
 #elif defined(__riscv)
 	register long bad_fp asm("s0") = 0x13579bdfL + x;
+#elif defined(__s390x__)
+	register long bad_fp asm("r11") = 0x13579bdfL + x;
 #else
 	long bad_fp = 0x13579bdfL + x;
 #endif
@@ -742,7 +744,7 @@ int main(void)
 	ksft_print_header();
 
 #if !defined(__x86_64__) && !defined(__i386__) && !defined(__aarch64__) && \
-	!defined(__arm__) && !defined(__riscv)
+	!defined(__arm__) && !defined(__riscv) && !defined(__s390x__)
 	ksft_exit_skip("Architecture lacks Minimal DWARF CFI user unwind support\n");
 #endif
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

