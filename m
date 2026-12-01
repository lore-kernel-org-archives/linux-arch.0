Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083516;
	b=JRSSlwqKz09hEJK5NsA6kCCb+o0s7nDKnFnc+xX+Yb2u7CLJ2hwZLRBNoUe7TuXqiqXv
	 wAXCRYD74LXZ8tkH7LlfkA6xPaoYqBmIE+ZSyh1Q2/j8b5NGo/uOJVk5PCIHz84GCMhQr
	 FZaAn1UTIEhby7nQhRmudp1cNCNzJkUa3DWP2mI5HswKgUHSAfTc/gd4qaNdV7K4O61hU
	 Owr9yFLHpYuorP1UaZTUTUkRbjKu5B/TPCwU7kEthn0raVSiCGqx0vir5vS9erIyZ8aus
	 h/NTLTUxV6Zp6vl7wVsXDEshu+pF027tyUolaIa9AOj5P5HqqCduo/Cv2JJlzXU+fow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083516;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zQ5Otyh6U2C+lHvF4WvNtrxgrYpCMtTM/YmK/Pa2RcI=;
	b=mDVQD6LS7+yR4sGVvPdbNq5IQ2FquSEkXSMqcw5mIwbGMfF2dccYFV36+GRRLQ4ytGCj
	 Rz36IUK/ZPSCY5vHUBby60zehQg9YYf3EeUScRxrZMMbhTGSMjT/x7jQTvppvKdE9BTSm
	 wDuwrvbCi2zqsWgoKFTTAptYeNgA1Fd0Uk7Drcllz9ZTCJHh+p/YNO9qgcajvQHvSWBQJ
	 sesX6Y34W73QPlLBTIz7qftBHlB47XgINjhN6PYIA1KDirnIntTxC5XhL6iskysvhSqzI
	 3fdbX5VFAw49sZLF83dbF191U/Tqtlp1ySK77WzEdAN7l/Arv1gy5ey7NfvUvT0Axug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uuyZhaz7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3039606A31A;
	Tue,  1 Dec 2026 00:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uuyZhaz7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0698F1F00893;
	Tue,  1 Dec 2026 00:05:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796083515;
	bh=zQ5Otyh6U2C+lHvF4WvNtrxgrYpCMtTM/YmK/Pa2RcI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=uuyZhaz7UK2PWyxpPfk/9n2yeuc8OeP4bznLYOmsFpFhaBDftlmRpXAwsk4eqPmom
	 VGT+B9jXbjQnJbcbMCKX9ujfMGxf96wqR/UxVtvYF0FIieeYrGyCbP7QAYgazJuJaf
	 2oXDKceG6XecAdt02XBGpKYGrbX5hO+joNSyuD4A=
Date: Mon, 30 Nov 2026 16:05:13 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Russell King <linux@armlinux.org.uk>, Huacai Chen
 <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, Thomas
 Bogendoerfer <tsbogend@alpha.franken.de>, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Arnd Bergmann
 <arnd@arndb.de>, Kairui Song <kasong@tencent.com>, Qi Zheng
 <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Barry Song
 <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie
 <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Johannes Weiner
 <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, Michal Hocko
 <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao
 <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>, Anup Patel
 <anup@brainfault.org>, Atish Patra <atish.patra@linux.dev>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen
 <dave.hansen@linux.intel.com>, Andy Lutomirski <luto@kernel.org>, Peter
 Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Suren
 Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Jonas
 Bonn <jonas@southpole.se>, Stefan Kristiansson
 <stefan.kristiansson@saunalahti.fi>, Stafford Horne <shorne@gmail.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 loongarch@lists.linux.dev, linux-mips@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org,
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org,
 linux-openrisc@vger.kernel.org, stable@vger.kernel.org, Sohil Mehta
 <sohil.mehta@intel.com>
Subject: Re: [PATCH v3 00/20] mm: change behavior of pXdp_get()/pXd_page()
 in compile-time folded pgtable
Message-Id: <20261130160513.b6c6fc2c27f764dc2dd96ee0@linux-foundation.org>
In-Reply-To: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 30 Nov 2026 17:18:33 +0000 Yeoreum Yun <yeoreum.yun@arm.com> wrote:

> Using ptep_get() and its counterparts in common code is suboptimal on
> kernel configurations with generic compile-time folded page tables.
> By default, ptep_get() and its friends expands to READ_ONCE(),
> forcing the compiler to emit a load even when the value is not used afterwards.
> 

lazy drive-by comment:

>  Documentation/mm/page_tables.rst            | 84 +++++++++++++++++++++++++----
>  arch/arm/include/asm/page-nommu.h           |  4 +-
>  arch/arm/include/asm/pgtable-2level-types.h | 20 +++++--
>  arch/arm/include/asm/pgtable.h              |  2 -
>  arch/arm64/include/asm/pgtable.h            | 23 --------
>  arch/loongarch/include/asm/pgtable.h        |  2 +
>  arch/loongarch/kvm/mmu.c                    | 20 ++++---
>  arch/mips/include/asm/pgtable.h             |  2 +
>  arch/openrisc/include/asm/pgtable.h         |  3 --
>  arch/riscv/kvm/mmu.c                        | 20 ++++---
>  arch/riscv/mm/fault.c                       | 52 +++++++++++-------
>  arch/x86/include/asm/pgtable.h              | 14 +++++
>  arch/x86/kernel/cpu/common.c                |  2 +-
>  arch/x86/kernel/machine_kexec_64.c          |  2 +-
>  arch/x86/mm/dump_pagetables.c               | 18 ++++---
>  arch/x86/mm/init.c                          |  2 +-
>  arch/x86/mm/pat/set_memory.c                |  6 +--
>  include/asm-generic/pgtable-nop4d.h         | 54 +++++++++++++++----
>  include/asm-generic/pgtable-nopmd.h         | 54 +++++++++++++++----
>  include/asm-generic/pgtable-nopud.h         | 56 +++++++++++++++----
>  include/linux/pgtable.h                     | 69 +++++++++++++++++-------
>  21 files changed, 369 insertions(+), 140 deletions(-)

afaict, this series is an unquantified speed/.text improvement?  That's
a lot of churn!  What actual benefit are we getting from it?
