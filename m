Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116771;
	b=gxHxowcH4+JAxoBMhLAVK5NUqphTmAtCWBFaRu/UzpP46+hbMGLkTfgHwtbfZ5cjfkbk
	 73sgHHSKeTRiGQ5J4V3x44/xdN0wUOi19do92H6SaYdRrYs/6dGpr8bHpgi815Py5V7Ai
	 p7dHZ1pD+UfGYamnIyAFHSMJzZWFLdh/3n5WaU8fyW1q2f4HSAIXn/m7CeNDYPZ4UOzN5
	 YcTqL8jOWRGJ/omT0Bof8UMX3UJT1b9EbABFBctHnxi0Gzp1JseyNnZ/50VbbSRhCgaPl
	 ce+S7uD4wU3xo2v9x7cxT0ncjkCZkccBlqdfpEVOBzs5zcnWTeMOSLDQ/LK8KcVBdvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W73QzWzSo6w5hYykV/5V2+7Zi18qlMjn21tkwetUF5w=;
	b=BTvm2ori3+Y/dFMmKQot/3sN+0PgDnLxH9Ayvj+UOuY4s9GboHqV3RFbEwfZEW3/ZO+d
	 eDxSAI5RCi+nUuh/MAmZPDIGcP/Rk+JWJ5iC9p6K/e8hSahVisughgQfvxCnX/2WZbk95
	 WMtB4bt/umOiy3rVhZP+9SNrdY/YnIO1sOnmBQu/NyL4lQ/DlBbJHGwkhkl9h0WIgPirt
	 m9Qqw6XYIWuyFA+AYwATW7L6JkCqr9Qj3N9DMcfxjm/DSXWjfjBMkxMLcw86HnyMM90/D
	 13gfQpMZq1p/a5A08PwyoiJ8TuYeMbreFt+nhEFv2k/Pxrik/A+KIZxbduVrUF/KktQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R/InI/Te";
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4E5606A31A
	for <linux-arch@vger.kernel.org>; Tue,  1 Dec 2026 09:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E4E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R/InI/Te
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc758830601so8304146a12.2
        for <linux-arch@vger.kernel.org>; Tue, 01 Dec 2026 01:19:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116769; x=1796721569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W73QzWzSo6w5hYykV/5V2+7Zi18qlMjn21tkwetUF5w=;
        b=R/InI/TeiEsIO72qk0MF9Y3DU94GcZXCgf0WG/ojy6Ay8+2rm1a1aWAh+sZ6mJyi+j
         a+x2hcUMAv453fwpgC0ZYJXRsHPxnaQV9l4/w3jUrctEqGPYf4l1EGMZKI3Pc2CQtWr5
         MuvZrtz5jFtz37JtDmXCeQCmqsPBZLcQEgX5cf+jTncnz/omNaELuNVz/tecxL3ngZLC
         1i8eflmTb63qq12XOArNNuq+pVOwhxYrRX/vfdbDiQ/un4aXxBs7TPg6k0GjfW/BlekQ
         15TH8ofaPzmjfDh0QZrxX9w3Jc8+Gj21RJ2vd7ahYI98x3ID1T/Zio5q9ZaYjuPSlmE5
         4MAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116769; x=1796721569;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W73QzWzSo6w5hYykV/5V2+7Zi18qlMjn21tkwetUF5w=;
        b=KCVx6M7SSgak7FXrgFB6c10uqI2Dl8CLYMfLGouJ0rcprd8OY/kWEn2CqGEqKv3ajN
         WJTt71ZjxESE1VD1DpGBWWaKVDKlR7YWDl1rcIeN4mCOooQElEbr1vFNb4UBh+iZHB47
         OvEZpeBO5krNKUPfK0Z8rN0WbxjD6yhw3Q0MJnVVYKhRoblTbmeV2vrPmru04FwS4I1c
         WiDv0QWySIHoZyTvTQwoiD8cvhUawq6gZ2oYkyc2tNBt23GEn1wb3ra+gpJiou6+auXF
         U/CGk+tGmZaHyp7ETfAPuQfnlIqOzJet/SZzULjRcw/h+7ql2d0Ga9BhlWSgAv7cBxcE
         S+DQ==
X-Forwarded-Encrypted: i=1; AL+hErEQDCaNs2xFvDO30m6nGJXyYqARsnSA6k7XdnXn1m6SK9NzY6xRk5q91J2LoAByeNpX4bGx1oNEF8YE@vger.kernel.org
X-Gm-Message-State: APuU4Z/0sZ4lkU1HzbCprV8vjNhww1w7EDGby1uePcTLbTVaIzuqtiYI
	2zNFro0QGpvz1lqB/M6K3gkob8hZmJOprCfjphuiK3Q3eO8KoqHDUZCB
X-Gm-Gg: AZFdTZcWw5EINnmKcmGO9z61BEXJp6WsQc5nwxxug31kjXG6ZJM/eyBDNs2PlRgXrJq
	6G+vOc0GOcDKtwRjJNr2aNQMIjZU0y217iDL8VB4//Niqw1xeMoEEP/xUHR1PR5hMHRlQfLKvdo
	h2GHm5C9HYjLyhP9WLzNPXE+GPzNr/1JLIncRx8E8OBO3oj45wOQSXcOYhxDC2pWy7ct0PVSnfn
	Dj7MRk23R8jCbxYsyBHkJCYefd+kMwMbYQEWWFfhEnBmdWLSnFjT+CEmvFN7IG5D2ylGDIztUNR
	zhoIisNIOuCwP8UQt3RHEKfGwc99x4IFX0+r7FTrZ2H1Mb5j6SnZNmCr+/N0zt0mvqxgk8u77cn
	FvxcZxw8M4nNu2hozBG5f8QGuS6xHcS2dlB1rW8I+8gIigCqebHGnHL2nm/yW1pBehOpu/ixr2r
	yVgixOjP3Jw9KDG/Ae+N8FfdcCaKGplVOEWErVg/TazXiwOAiGQsm2hpBlPpxqbGvv/KxRKpAIE
	zR4d2LSl1seGG4AXCfmk338rZo9Oymow9DbhODkbfj265c34hQbDZovpB6YEvN96LUPJ/TSeoKd
	wfIJiceyGIhHkByUT0juwuiI2Wf/TDG4KUp492KpaWgb4DHCi4n5pbamMsvZKrSSJk+zQuAh+NC
	PRi5EhqtiSgqJqFV209l+
X-Received: by 2002:a17:90b:4a48:b0:3ac:97bc:4c7b with SMTP id 98e67ed59e1d1-3b41c8fe3bbmr38560679a91.14.1796116769262;
        Tue, 01 Dec 2026 01:19:29 -0800 (PST)
Received: from eric-hp.. (36-225-94-109.dynamic-ip.hinet.net. [36.225.94.109])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm63580544a91.8.2026.12.01.01.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:19:28 -0800 (PST)
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>
Cc: Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	"H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	chengyang.chou@mediatek.com,
	Cheng-Yang Chou <yphbchou0911@gmail.com>
Subject: [PATCH v2 mm and sched_ext/for-7.5 2/2] sched_ext/idle: Skip nodes without CPUs
Date: Tue,  1 Dec 2026 17:18:03 +0800
Message-ID: <20261201091829.16311-3-yphbchou0911@gmail.com>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261201091829.16311-1-yphbchou0911@gmail.com>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With SCX_OPS_BUILTIN_IDLE_PER_NODE, a CPU is tracked in the idle
cpumask of cpu_to_node(cpu). When the starting node has no idle CPU,
pick_idle_cpu_from_online_nodes() walks the other online nodes in
distance order. Nodes without CPUs, such as memory-only nodes, can't
have an idle one, but the walk still visits them.

Walk only the nodes that have CPUs.

On a Raspberry Pi 5, whose firmware adds numa=fake=8, the previous
patch leaves CPUs only in node 0. Five hackbench -p -g 10 -l 10000
runs under scx_simple, without and with both patches, gave these
means (ops.select_cpu() time per call, run time):

                  global idle cpumask   per-node idle cpumasks
  before          135ns, 7.39s          484ns, 7.49s
  after           139ns, 7.36s          141ns, 7.37s

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
---
 kernel/sched/ext/idle.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/ext/idle.c b/kernel/sched/ext/idle.c
index 922fbc3065cc..1e7b26869e8d 100644
--- a/kernel/sched/ext/idle.c
+++ b/kernel/sched/ext/idle.c
@@ -168,10 +168,10 @@ static s32 pick_idle_cpu_from_online_nodes(const struct cpumask *cpus_allowed, i
 	unvisited = this_cpu_ptr(&per_cpu_unvisited);
 
 	/*
-	 * Restrict the search to the online nodes (excluding the current
+	 * Restrict the search to the nodes with CPUs (excluding the current
 	 * node that has been visited already).
 	 */
-	nodes_copy(*unvisited, node_states[N_ONLINE]);
+	nodes_copy(*unvisited, node_states[N_CPU]);
 	node_clear(node, *unvisited);
 
 	/*
-- 
2.56.0

