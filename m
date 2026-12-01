Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143595;
	b=Nt8qciM7D0NcN61sbDm+uV55wX9rnP49We+aoCncJz8sW0W5VWhYsq35DNiUPq2kS6oW
	 WaT+cuUChS2qMlj0f86GQ+yfJpwqy3TUaJc+iNWFBjQo0mbGYSPvWYcx34Epmr5h+PiCh
	 XSSjzyKPPFN8OW/xch+kM07oO+QylEIOMKFbSMmfg341b1uqt4wcAm6LRir0LdxktLUns
	 jJbtJmp7LQ7qaZoIOahaNHIyjf3rJNacpwVZkDqJpObGUmajNlTS1Ptt8zukIY1ykOE69
	 EBQD1wxv/zF42hPKtuCBvn7AYb4VNp9chSylvkZw4mFgeCYgmsGqi0y6fZZOaj1wkLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143595;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=4pavwt86xqAYd72//FCZZP1KeoGd6FWNKtgMIpfXmpI=;
	b=EMukSJWUw0SLfu1UmtbMc2fFyeSyj19t2lika2nYgVIvYYp+W/kNMU/nUnInqZlt/Wgr
	 029Pov8Imx0q0/wrvf8owyq3GTpTcHI1ekkfa187VjeMvYzKXedsLfcwEC+B+yVO5je1x
	 84LAYadbEWkLCaGJiQl116VmVD/xzGIKVpIsR5+vYV+eGf1skfoW6BV6JY6kA9Ej4MDYL
	 +XFD1z+C00Gv1ofKIaa5JxC0nAzN9z9G3dVr4JioCkDDQm1e2oBFDV9VewtgTdnp0hO9S
	 pF/h+fI662h2Wr3hRp4ZOFS4G6cfQE3f3KMjHGcVSutcHjRDGWEhjKELmLA9++MFqXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kv1DkqnK;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3839606A32F;
	Tue,  1 Dec 2026 16:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3839606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kv1DkqnK
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 183F91575;
	Tue,  1 Dec 2026 08:46:31 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 829A63F86F;
	Tue,  1 Dec 2026 08:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796143593; bh=HBwOXgsyPVz/eYMt8zzMU1pslJ0XKapSYgWC/a9W8WY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=kv1DkqnKp/k+A+J7RRK3zAR4o1fuHXMfqM9psuE130G0sJ0sCA/iNAdeoxiP7mDyN
	 TSQYzroHHctRt0r01QrTE6TEgSVpa1n5WDbCkjpHYinYNJJ3neOdiKRCDAfLQyoVtK
	 pHtmVrdhBg5pvYbO0f0gSDMcg98lpwXKsTVn+vr8=
Date: Tue, 1 Dec 2026 16:46:24 +0000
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
Subject: Re: [PATCH v3 18/20] mm/pgtable: disallow calling
 (pgd|p4d|pud)_page, pgd_page_vaddr() and (p4d|pud)_pgtable with dummy
Message-ID: <aw754IB94ksFBfLE@e129823.arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130-dummy_ptxp3-v3-18-456081a8ed0e@arm.com>
 <5dc1169e-3d0f-4178-9934-7d6e4fbf6e2d@kernel.org>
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
In-Reply-To: <5dc1169e-3d0f-4178-9934-7d6e4fbf6e2d@kernel.org>

On Tue, Dec 01, 2026 at 01:17:35PM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 18:18, Yeoreum Yun wrote:
> > From: "David Hildenbrand (Arm)" <david@kernel.org>
> > 
> > These helpers silently fallback to the folded helpers. With e.g., pdgp_get()
> > returning dummy values, pgd_page_vaddr(pgdp_get(pgdp)) will now behave
> > differently than pgd_page_vaddr(*pgdp).
> > 
> > Disallow calling (pgd|p4d|pud)_page() entirely, and catch when passing a
> > dummy value to pgd_page_vaddr() and (p4d|pud)_pgtable.
> > This will catch most abuse of dummy pXdp value at compile time --
> > so far there were none, and it better stay that way.
> > 
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> > Co-developed-by: Yeoreum Yun <yeoreum.yun@arm.com>
> > Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> > ---
> >  include/asm-generic/pgtable-nop4d.h | 8 ++++++--
> >  include/asm-generic/pgtable-nopmd.h | 8 ++++++--
> >  include/asm-generic/pgtable-nopud.h | 8 ++++++--
> >  3 files changed, 18 insertions(+), 6 deletions(-)
> > 
> > diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
> > index 2d86325235da5..d2dccf7542da5 100644
> > --- a/include/asm-generic/pgtable-nop4d.h
> > +++ b/include/asm-generic/pgtable-nop4d.h
> > @@ -70,8 +70,12 @@ static __always_inline p4d_t *__p4d_offset_lockless(pgd_t *pgdp, pgd_t pgd,
> >  #define p4d_val(x)				(pgd_val((x).pgd))
> >  #define __p4d(x)				((p4d_t) { __pgd(x) })
> >  
> > -#define pgd_page(pgd)				(p4d_page((p4d_t){ pgd }))
> > -#define pgd_page_vaddr(pgd)			((unsigned long)(p4d_pgtable((p4d_t){ pgd })))
> > +#define pgd_page(pgd)				({ BUILD_BUG(); (struct page *)NULL; })
> > +#define pgd_page_vaddr(pgd)						\
> > +({ 									\
> 
> I think we have spaces before tabs here.

Good catch. I'll drop it.

Thanks!

-- 
Sincerely,
Yeoreum Yun
