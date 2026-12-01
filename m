Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143960;
	b=epMLI0HB35VIdfCUbQoDM5dKUgUDnOqkoHCMb2ZugAiWzDOpnERNY2eb6s3y4BlEt1Xr
	 IITyiHbUZSJLuhdgOqaVpxJx98DPWnegEIEmKVlCtpsLJo+tkuHmiHxpaHWkt+VQku4hP
	 Fv9mTtmYoW15v/F3DUmXZK40Typ1drYImOiKsncXDKEIN/gdy3MKdW9tYTzAmyI4TyCNE
	 Y5d2vVWgxfYfxruWT7gynhnmgGGtmdQ/TmD6iIn0fVL5/BExvub0oECFOeYTXI0P/gVts
	 F0CH2WQi0Jn6bbtCQwX9aNQ5pILtWgNSJMvagVxowjOSM0PcRCSKJx04h93Aqyj/Iqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143960;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6zbzMn6tEP9uH5mqIa+UrPeiZ3PPtUBC4Jy76iOANow=;
	b=j8/uYLBw9AipeGLprry9GD/KMP2IMJnbVu35HQA1VrP824JT9NpIsEbTMHx2lJu1C3Xf
	 y70mmdzdytQUZ7ifay/eI2sKnW9hPWSpi1fvQ+By40lR13uMnxPOYTbYAS/Mb2rv4gxL8
	 uZhw4GLwLaZcObU5EW0eWXddO25waUhnmmT9Ox/uWwA1KcfmD8i+vv/Lgbu8rQxc852Xv
	 xnmj9A44FY1KpGG6IryxQOtBLq1mjsb1Dp7z4jqh5zwi9F30miYwMrb0pCuEkLUPBBnak
	 pUsi4x2mr67/Lv0Ccbb1oghDgqB+Dvhj41vRyiS1z8Tu+/LaQPN5NQ/z2pqvFHklnyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Op7d6MUB;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68774606A322;
	Tue,  1 Dec 2026 16:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68774606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Op7d6MUB
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B2EAB497;
	Tue,  1 Dec 2026 08:52:35 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1CCB83F86F;
	Tue,  1 Dec 2026 08:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796143948; bh=ZQ8CMaf7E2WUVrxmKgyTZSri60VWUJpdhpYZwB6abeE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Op7d6MUBQoYn6YDSPy2EXeHtYf07WjCAdraoGuXsu3xI/i4SD7LRe/6+HTjGcb4x5
	 vr9uH0gKIz+Ysxsptj33d/Uf/m0WUZYY0HwfuWyK/a3HUjO7IYx0zS6CjoSt5epit7
	 tQ+5eo4+2Xsh2imczA5I2CHmDjLDOr4/sa07KjLU=
Date: Tue, 1 Dec 2026 16:52:19 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, Russell King <linux@armlinux.org.uk>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Stafford Horne <shorne@gmail.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev, linux-mips@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org,
	linux-openrisc@vger.kernel.org
Subject: Re: [PATCH v3 07/20] mm/pgtable: define (pgd|p4d|pud)_leaf() for
 folded page tables
Message-ID: <aw77Q1xg8YYTs33J@e129823.arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130-dummy_ptxp3-v3-7-456081a8ed0e@arm.com>
 <5466bb7e-d6d0-4a87-8b3e-e5532117a983@kernel.org>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5466bb7e-d6d0-4a87-8b3e-e5532117a983@kernel.org>

On Tue, Dec 01, 2026 at 01:03:49PM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 18:18, Yeoreum Yun wrote:
> > From: "David Hildenbrand (Arm)" <david@kernel.org>
> > 
> > Define (pgd|p4d|pud)_leaf(), hard-coding it to "false". Note
> > that it's missed to define pud_leaf() before, allowing architectures to
> > unknowingly overwrite it.
> > 
> > Still use static inline functions (type checking), and while at it, just
> > use "bool" as a return value.
> > 
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> > ---
> >  include/asm-generic/pgtable-nop4d.h | 3 +++
> >  include/asm-generic/pgtable-nopmd.h | 3 ++-
> >  include/asm-generic/pgtable-nopud.h | 3 +++
> >  3 files changed, 8 insertions(+), 1 deletion(-)
> > 
> > diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
> > index 9a912545a7b92..019c3f074b771 100644
> > --- a/include/asm-generic/pgtable-nop4d.h
> > +++ b/include/asm-generic/pgtable-nop4d.h
> > @@ -22,6 +22,9 @@ static inline int pgd_none(pgd_t pgd)		{ return 0; }
> >  static inline int pgd_bad(pgd_t pgd)		{ return 0; }
> >  static inline int pgd_present(pgd_t pgd)	{ return 1; }
> >  static inline void pgd_clear(pgd_t *pgd)	{ }
> > +static inline bool pgd_leaf(pgd_t pgd)		{ return false; }
> > +#define pgd_leaf pgd_leaf
> > +#define p4d_ERROR(p4d)				(pgd_ERROR((p4d).pgd))
> 
> I think p4d_ERROR etc is gone now, so we should drop all of them in this patch.

Thanks. I'll drop them.

-- 
Sincerely,
Yeoreum Yun
