Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179178;
	b=NdiKpjpMv51bcC8BlhCHFmhD4AAUY9IYnOIpyZ30DAn7h6ZX5WHXPvQ9x3q93dMTOAfb
	 gie3Ku9Yz3Fm2GrHw0tKNpCoSWIA/UKt9cIbCuvIjrrOi9S09CQ3hnJrPfHqWss/Eo8Ww
	 4VXetakkDiag/FxmN7jHVRslBaFO7N7ehaHNu6/wTcKlFjrIEL4xphdtvjOqtVHuau/rc
	 UbiWuRgZ0MKEhnfRM9Rz1y+pnOnLXTip3dKUhAjFyODrdcTv0Fh+F9s625az3QEwQyZu3
	 ex19+xBshThdGSZlLK0QRvZ2vC/R+Hm6/C8zhh2Lpx4DXHFnRRo8PYkgtXziJKUgiDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=E442JYo85y3qiFHINqVIiTjIuoKvNijr60QcWJGv6Ro=;
	b=uQ+1xCqdTVBdzZzW31UGpKP3MfoQfZU28mZtUtLbBiFOQIQHtDZM7YQRxy8yFloUV6ux
	 VcM396FMRJCVsA2tofQjqaX11LxwZ11D3lMQo/I+iIeHfTNGm3x+ELK5Y9M+0rELuy1sv
	 /g4Kqz878REAhG0W8QjGVffZNg1wCYm1atqWdfYtpkwlp6CAa8EiszxwB99iFs9TN07sF
	 FHRB5LRHeUhHs5r4aOcXDWejZ30kPlUwdGvuqDsR0otApJneq8IKlzgeDTgHRS274inj1
	 u20Ug1KxN7BqGR1elPdGJjhGbZa3RfPOXbipC3htT0jmCaY3tpyQjE37QK9pn8JHApQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nCjwJi67;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27247606B7D6
	for <linux-arch@vger.kernel.org>; Wed,  2 Dec 2026 02:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27247606B7D6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nCjwJi67
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso3251914b3a.3
        for <linux-arch@vger.kernel.org>; Tue, 01 Dec 2026 18:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179177; x=1796783977; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E442JYo85y3qiFHINqVIiTjIuoKvNijr60QcWJGv6Ro=;
        b=nCjwJi67URp+9dF+ejR/Wcb1+pfx2DDmH5XmWwwFNUK4E+XIFJsMVsDz4cJ4NM73ke
         eG/4ELaBAHeRfH4E6E6V4ioqCtgkJjZe3SowvcvuegTU0W4n+B1fkf8qv0iDEdI2H616
         PRmBK6i7Dm6ZeR7JNjPhyC3qep2aWgwkEPjHFRzPrQUwf/BJ6T50yzl7hQ8xCWKC2aQY
         he9Q7DEyLJvjgWR4eEZY91RwfDifIOuhaQFLNOG60kSukDFSE+wc0Lfn1104Pna1QjUz
         AhGmd1cLKTpuXzTHIfeEQpxx5U+zbCuOdoSmdgySkH6eutpr8/W6Pr+4YwPt12jOq2Bq
         x/Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179177; x=1796783977;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E442JYo85y3qiFHINqVIiTjIuoKvNijr60QcWJGv6Ro=;
        b=k7QzC6jT6Wh0h4C1Kgfl9FvX2jWXTesrECwiSKJOiOoTFT08U3zADfBicaYMMWHmQD
         wbKPjvghDweLXtkOE1kw1RIIA3ykiocks6UFdXbOePGbltv0Lryq8EBAHTbTxarYFIQm
         /Obg4Ta0KxpnzFm7h/OM562zlRtG5cZwovNuelurP4k0LtHgGSuDwAtW8PXOXGgjwbfg
         aogxsFGyJaeT2lggXn/M1yHOrCgovRzhquz79MbboRR5/b/7VOeexoK9DsP2c82jGG6Q
         HKDuuvrIXQ8CV6Hy1P4n2au/6+g8I2O7O0Msz53v8/ClOfxGD0cpiEkynOy6eWEVutm6
         16mw==
X-Forwarded-Encrypted: i=1; AL+hErGL9BRexTG2yqxuM+eiC5PwXnua4i7qZ5DJyZmPDathVh3k0sk6KMFHnFNUfOyzo/GMeS9Nxpi61Bx6@vger.kernel.org
X-Gm-Message-State: APuU4Z860BYgdMhM28b+tWZCOOjfWWL/sDZZzuR+FQGhJvDKkyPioDeZ
	Xbq0KieBTVKU9TJBoVMVOG06rbaqHV2eV52i1m+d4gkqXbLa4F0ECtYnKV2nsm4EM9+iVcKP1Nj
	D52T07LPmcKXFMyHITTquyg==
X-Received: from pfbld1.prod.google.com ([2002:a05:6a00:4f81:b0:88f:f68e:660b])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:4407:b0:89e:cfbb:e8a2 with SMTP id d2e1a72fcca58-8c8793b7dd6mr36946682b3a.4.1796179177082;
 Tue, 01 Dec 2026 18:39:37 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:15 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-9-jthoughton@google.com>
Subject: [PATCH v2 08/12] powerpc/perf: Don't read user memory without an mm
 in BHRB decoding
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"

power_pmu_bhrb_to() reads the branch instruction at a user address to
compute the branch target of a BHRB entry. It runs from the PMU
interrupt.

The BHRB is cleared when a task is scheduled in, but not when a task
exits, so between exit_mm() and its final schedule, an exiting task can
still have its own user branches in the BHRB. On ISA v3.1, which only
records user branches, they stay there for the rest of the exit; on
older processors, the kernel's own branches push them out after a
while. If a CPU-wide event with a branch stack samples the task in that
window, e.g. during exit_files() or exit_task_work(), power_pmu_bhrb_to()
reads one of those user addresses with current->mm == NULL. (The task's
own events are already gone, as perf_event_exit_task() runs before
exit_mm().)

This doesn't read another task's memory: the mm that is still loaded is
the exiting task's own, so the read either faults, if exit_mmap() has
already torn it down, or returns the right instruction, if another
thread still uses the mm. But a later patch in this series makes the
uaccess helpers warn when current->mm is NULL, and this path can be
reached by anyone allowed to open CPU-wide events (CAP_PERFMON, or a
low enough perf_event_paranoid), so it must not get there.

Check for a NULL current->mm first, and treat it like a failed read.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/powerpc/perf/core-book3s.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/powerpc/perf/core-book3s.c b/arch/powerpc/perf/core-book3s.c
index 10ded865583c..88425e40854c 100644
--- a/arch/powerpc/perf/core-book3s.c
+++ b/arch/powerpc/perf/core-book3s.c
@@ -471,6 +471,13 @@ static __u64 power_pmu_bhrb_to(u64 addr)
 		return branch_target(&instr);
 	}
 
+	/*
+	 * The PMU interrupt may hit a task without an mm, e.g. a kernel
+	 * thread, which has no user memory to read.
+	 */
+	if (!current->mm)
+		return 0;
+
 	/* Userspace: need copy instruction here then translate it */
 	if (copy_from_user_nofault(&instr, (unsigned int __user *)addr,
 			sizeof(instr)))
-- 
2.56.1.911.g883d8bcb20-goog

