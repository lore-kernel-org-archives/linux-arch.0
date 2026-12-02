Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215765;
	b=f1aWKLvrhdLnbBKZeUXmDf2Rrpc4Uhy+mr1TfsDXXuY51tESfzMNG1FOHX+hN7pLaZbS
	 LfsX7T7g8fSyf/pwMRVx6hqqmSGOazbM0UMQ88Xo7zaqEL/GDY9nxX3+uX5ZDRD8Sqtiv
	 ixuHCSbKcwbO21OYDoHUnggWg5SS4oNgEiPNgIDHRrVUaS140HCVYu82HWr5tPr0qEV3b
	 2piRJ99e8XuKCAcGpKZv0Qag5XsHW3sKin0mnLPeauAyfhrZ4g9fXAVkhw6OFpR/VXu3X
	 Axrv0+O2tPDX12tJ12OsYZu12wWELiWiFu4MOQt9thQr6MjUShzgje4Yrfr1HcNM8sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215765;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=CVhVKfhNc3ItyKcdcNH0fvbVfk+xfsK/4tmWcOFKqrg=;
	b=cFUVFD/CN2Gur4X8J/7DkLZEXaTTZFYeHncGBrQ+2KBDZBAXBdiHF798SvxIXbnLJM9x
	 TPb4KquyBeUbTxif+9oC/ekiBVCCvmLqJR7CC1jOZ86vi9sfb8+bnmDqA3IL3U2wrrnuo
	 aIOPS334NWk+53mCd//W+wTpf6h/nFYF4/2sXZx2vqQDnFTs2EuZ8pqoKA9bfmrHtGwki
	 NvwqW82pNnUsVEkw2Z+uFCLJrbY3p2C0Z5jXDUB85STmyIt658co2WrYP/DCLOi5WkLou
	 AOv/JZB56DekTrkJLLmn8R5vrbuARDJ1Fbl6mO2m1m3NoHYp+DKFZkZyOKSYuUpH8Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=RRlf2JiG;
	arc=none smtp.remote-ip=115.124.28.193
Received: from out28-193.mail.aliyun.com (out28-193.mail.aliyun.com [115.124.28.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF61606A322;
	Wed,  2 Dec 2026 12:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF61606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=RRlf2JiG
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796215754; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=CVhVKfhNc3ItyKcdcNH0fvbVfk+xfsK/4tmWcOFKqrg=;
	b=RRlf2JiG6pr13S9YMKiZImTB1VBIe280wrnN+coQXB9VTTHXw1iHM9dFs+fqL8W3G+ffcaa7EUn6DTfO4gCTZ46LhtFj8M7mIVYiczwboBOzA/nUzodZXmdgxxaY03GmiuThFh+tr8nY5TzKQwdEzwmkDj+UHX6J8aHhK/1J6Ec=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.05745894|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.230421-0.00306398-0.766515;FP=13822528812231646992|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033071069091;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=19;RT=19;SR=0;TI=SMTPD_---.kF..r0t_1796215751;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kF..r0t_1796215751 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 20:49:12 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: =?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Andy Lutomirski <luto@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	x86@kernel.org,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-arch@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 1/5] vdso: Provide a sanitized subset of UAPI types
Date: Wed,  2 Dec 2026 20:49:10 +0800
Message-ID: <20261202124910.63701-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <19a9e94d-0ff4-4461-b3e9-e5b40ef03ceb@message-id.t-8ch.de>
References: <20261201102410.44071-1-fangxy@xiaopeng.com> <19a9e94d-0ff4-4461-b3e9-e5b40ef03ceb@message-id.t-8ch.de>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2026-12-01 12:28:27+0100, Thomas Weißschuh wrote:
> I am really not a fan of all the duplication.

Fair enough, consider the series withdrawn.

> It would be much nicer if we can avoid pulling in the non-UAPI headers
> when building the vDSO. (And have a compile-time check enforcing this)

Agreed, that is where I want to take this too.

> Maybe you could start by chipping away on the header dependency chains
> pulling in kernel headers from the vDSO builds. These will need to go
> away in any case. And when they are gone the problem will have become
> simpler and easier to discuss.

That is where I am starting. A first pass over the x86 build suggests
that the vDSO sources include only a handful of kernel headers
directly; most of the rest arrives before the first source line is
parsed, from the three -include files and -D__KERNEL__ in the vDSO
cflags. The uapi/ prefix avoids include/linux/ but not the asm
headers. I will report back once the x86 side is clearer.

> So this type is broken on x32 now? I am aware that we don't really build the
> x32 anyways and x32 is on its way out. But this is a very brittle pattern.

Nothing is broken today: the x32 vDSO objects are objcopy'd from the
-m64 ones, so __kernel_long_t resolves to a 64-bit long on both sides.
You are right about the pattern, though. If the type is ever taken from
the UAPI header instead of a local copy, the guard should go with it.
