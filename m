Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116749;
	b=igQmVxSHb/MrftGZ2tZ3/g5OA0EgYIocdZ0akaKo4h4vA/w6/Up6YXfLOWIc5AI5xu7d
	 a6KzHqhmoOaYQpsRZOx9rSMaXyM83cXiHQTmUTpCiyr4/eMxnC1Zhx+Dx9AOfa9o3qcLp
	 K3NoWTLZSfJdGHpnquyJzDwC2TtsfO+ok5b5Vahj2tqED6/z3YBpcZ5lhyt3p4j0A1UWF
	 ughz5Rn5Sl+Y4y4NgoHLcqencqhFzHAxA+LapiKpOVN4JxapWPrWtpqCPx0tZzptTLROh
	 qTDajaIle3jmHDCIWellB5hDXurSgzvJvw5tcUUjKcndcd0gzKpg1qbIzcGTVGkdLAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PuqGdUebGjaauxV9S4jk6QrHUxD+tSEJrXrLzLHOSRQ=;
	b=glCxbNcgvepvsgwnAkKjM45p0dOySDrekl4k7rUCFW1LjH6X35157flvqP0qmJkdeJGL
	 OHKp7C0br/wpNruXDTvfhiw5LJlMth//E1WMrR7iAbd8Ex0LPBQaWT35nfwfhnGl70yQR
	 wrbXCnLxGm2cd5oOZeN4WNBw81I/1d5qFHBSlOhzggalEaCy1a768vhDIU4FBhWF51MwD
	 emp32YoIpcGEXB0tT3pC337tUocYoQJSFKNHMqb8mnX8n2mCyq57Tnk2YEyfSG6p7L591
	 WFT9yQTvqgIhxMch4Y4KKymrsnesxC+6e6c/WvELc+R/Gmwl2Bl4V3109YAoLd4Uf8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0aihB+pN;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DE5606A320
	for <linux-arch@vger.kernel.org>; Tue,  1 Dec 2026 09:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99DE5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0aihB+pN
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so4923613a12.1
        for <linux-arch@vger.kernel.org>; Tue, 01 Dec 2026 01:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116748; x=1796721548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PuqGdUebGjaauxV9S4jk6QrHUxD+tSEJrXrLzLHOSRQ=;
        b=0aihB+pNAI/f9ull5pkGCtp+1HtvDOLuteP9IpJyz+LinbG47tiHqrtp5WAvI5MxJT
         bihBOtPzyCIVaX5GwCNAYaOleXzmhyR8scw8w3LAY1Jy90C/1VjNUhOwbH+4tJEepE/x
         /82fYgPfxKBHLcDvK4VPt+uPx+ygZyQ17DjKonekDmLc/siiY4ZtCX2QtsInPuzhxh+v
         8hlsx/QAoSVjyNCpjl8e4fj58L5ibqeAbo7qS4ne2850LRkz1WxpTpgSRnH/dwAvhd1Z
         40FrwvPbA8BUcnCBgvrEU2bGOFAaCdifD+YH7QKcLocnL/NAQdpNWuF+PDpW4DbHwFxR
         nMCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116748; x=1796721548;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PuqGdUebGjaauxV9S4jk6QrHUxD+tSEJrXrLzLHOSRQ=;
        b=nuLbL9J+6+8TCDpWiBdsZ0KnDZAa7ej79BZiFIoRVWuDWda5LieoQWC7KeF3fK8TUq
         bPX8GxWDt+9pI38PowzqkOjSsZjV1jsbXiLwFaRWDTE/NjRLSWijUxvQ8NI1zIjEgvxh
         AYiZxUxpVsVKinMKKcQJsmPcxgA1S8CwYfUPRa87DVwGQU+qZ8b4EVYFGoxk4zazdHJt
         E/uinp8WsaXPSKSGr3tEOpHB09Dv2qR2n9RllDc7wLFXCauoVS16AkQaysGD+bqevo/k
         idfbZQTAHrcypBDYJykn3q4O+kekWdDb6jbvYaRHKiNrY9nEAuaJOmOeNb0sFmEgdm6w
         wECg==
X-Forwarded-Encrypted: i=1; AL+hErH1fmE3FGZSH16n9Sd34ngly45IYkf77ukwp1NlmkJO4TB2D6YKHmDWLfnzwItXt6sB+h8Z8PBs1IUz@vger.kernel.org
X-Gm-Message-State: APuU4Z9vVws9qaklvcOMViSTAbQln/fv4WKht0rWy771+sRiiyKavjJb
	ZG6+WAR0E7K+FY3XvWl5UfsrHT74/IIL5lLxdJHKLREbsP1dtKy2032n
X-Gm-Gg: AZFdTZf6CwCKE3/83hmSJukov3RI+6vK1EnLlzgi0XF1iOxivxKk3go74s9/i2H8Mru
	VzjmkZhxadYvjCwLCd4WDytzWDWEG1zOaTukgU1Yq1ncMiD4IbhK8mYuFLBhHaEgAyeXehcKrSB
	qIKc6+jTj9UVVt8qGyE/q4zZ5mh/ten7lJnnQZrBu67xoKEEbiHVsbDzAlSZexBbMh+opn7HMBK
	1xpBGbky9hp3Bz+vOWAy8vJuO4gLvGtzRPJ1xRg1UMUyKqMqKfWOGb13WwvAtQAlmSLbTVTbAuB
	ZP0co1waB3hnwcOr3pq8WQL1N+8dP5gQH0IQ5au8tMH1CCVylIgKJJwz3EHBLvZdr2Bz04y+m5c
	Xs6bT9BKC/gn46K4TRWtmlXRaik9W5388k6TPoW7V+jC0bKdVXp0FYsPMTTMQuDIvAgoLGyZDXR
	pHWaCYqhkW34oQ0aVnE2uei41kDU3OiqiEGPBGIrUnHBm4eC+KKv8JPAQP7K1Z/0jDlmOHu1G1o
	5s87M8yDJZ4e2piuFL/LL/bqypmkB9XjFo9aMdbrqoPu9y1tV0aLmvHn8ZdEvwrocnG9wEpqLSC
	9Z1OYirsw99j6kPOGhZ79YiWLJzDEcTuhhhNbhErsY80KxAfrDmlREMZjsxYXMyc/4E3no+BYv2
	EotfQUP4udk0Vdu8JkoEM
X-Received: by 2002:a17:90b:5109:b0:3b4:e3e:650 with SMTP id 98e67ed59e1d1-3b41c9c40a1mr37023654a91.67.1796116747662;
        Tue, 01 Dec 2026 01:19:07 -0800 (PST)
Received: from eric-hp.. (36-225-94-109.dynamic-ip.hinet.net. [36.225.94.109])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm63580544a91.8.2026.12.01.01.19.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:19:07 -0800 (PST)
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
Subject: [PATCH v2 mm and sched_ext/for-7.5 0/2] Skip nodes without CPUs in the sched_ext idle walk
Date: Tue,  1 Dec 2026 17:18:01 +0800
Message-ID: <20261201091829.16311-1-yphbchou0911@gmail.com>
X-Mailer: git-send-email 2.48.1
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

With numa=fake, NUMA emulation sets a CPU in cpumask_of_node() of every
emulated node on its physical node, while cpu_to_node() returns only
one of them. On a Raspberry Pi 5, whose firmware adds numa=fake=8, all
eight nodes list CPUs 0-3 and have N_CPU set, but cpu_to_node() is 0
for every CPU. sched_ext's per-node idle walk then visits seven nodes
that can't have an idle CPU.

As Tejun suggested [1], patch 1 makes NUMA emulation set a CPU only in
the cpumask of its own node, and patch 2 makes sched_ext walk
node_states[N_CPU] instead of N_ONLINE.

On the rpi5 under hackbench, the per-node ops.select_cpu() time goes
from 484ns to 141ns, against 139ns with the global idle cpumask.

This series is based on sched_ext/for-7.5. Patch 1 also applies cleanly
to memblock/for-next.

[1] https://lore.kernel.org/all/e89bc79ed200cc40699ad62bb3d762b7@kernel.org/

Changes in v2:
- Fix NUMA emulation and walk N_CPU instead of keeping a separate node
  mask in sched_ext. (Tejun)
- Link to v1:
  https://lore.kernel.org/all/20261129163536.15478-1-yphbchou0911@gmail.com/

Cheng-Yang Chou (2):
  mm/fake-numa: map each CPU only to its own node
  sched_ext/idle: Skip nodes without CPUs

 arch/x86/mm/numa.c         |  4 ---
 include/asm-generic/numa.h |  4 ---
 kernel/sched/ext/idle.c    |  4 +--
 mm/arch_numa.c             | 26 ---------------
 mm/numa_emulation.c        | 67 ++------------------------------------
 5 files changed, 5 insertions(+), 100 deletions(-)


base-commit: 95a4df9944cd5d57a92662269114ba99cb972394
-- 
2.56.0

