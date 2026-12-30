Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645327;
	b=meVIx/uNx/EPvvr2ni+XLqq9Yol8TDBgzyaygy3qFADFe2HXYaE2BBScL7NEFZWNziXu
	 Z9zwTzQs9PPBqrBRH8li0WnGy7QhkBwWNiO6+7PfOvLM/MO035Lse6Xc3GFFmDNPh8WuQ
	 HAR1XR10B02N21KQk1Pk+n0kSZuCZPDG1+KuBrREFvx62B7USKptdSWRT1y6hiDac3l0/
	 HQ/jkH0jf/KG+BG89Rt3xU43CjPeiaoNjGkFqEHUALqg7xTBP6HrjaW1FFSS+2/1CMPk+
	 ele7zOFSDQnnQDJE8aAGlGKcdXFjOtAmChfpZTJqQcM9yCfHDSuazxiyyzmctBX2TjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645327;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+DEAf8k+cIHL2sk4E+abMWsyH77ZhyAfn0vROKWyilU=;
	b=WXoaBm2zUWr6qUD/cvC4MpRWQseqHDAwUpP3CUBhL3+gfGrkgD9uC6MpXTGXdvda5yF6
	 I5lxBhtjnH4Q/AOICYDotUtExr18mcbKAlLt69tjDr4orZImw44g3VdTXlEa0yPtUU6jQ
	 h3CwofLF35/6occuSwW7FztemJJ9jiufHuUVQSHTPBqYol4TssBT1k6bkxvSY+YGi40E5
	 nmS7tNRuCozW+w6pTZsOdzkI5aBCs7dp/qyvskrsK6dY9T1UqV7HLoN8Tqw7mOiJkCRq4
	 oUhnnshtNqtSVJBzxdLt9OY1Xlz7KbIioc+Pb3yvQIDyYGwpgq5RR4bOuK+W/25dcPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIz3Je6r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A31B606A31F;
	Wed, 30 Dec 2026 15:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIz3Je6r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CC1D1F000D9;
	Wed, 30 Dec 2026 15:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645327;
	bh=+DEAf8k+cIHL2sk4E+abMWsyH77ZhyAfn0vROKWyilU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=MIz3Je6rLfWjogxg/+NiTGL3qA/txLInjAaaC0ETJ0LPqSV13AHyTb4NSASjW6+CE
	 gJC7fL+Cfzqk/vMeggWZ236DY6aVpNLQmg4o7h+VSyb+Dvjkq4sTIxY+8kW4WhNUWR
	 TQEsky21kOZMXVqSZqpeFDbpTPrXF4E4x+mIDJnx3M5VPRuk31hAS4r0CGlz7iilXP
	 FuVEUh2KRPLagOd/QTYbYWWBZq7T4G7nzqzaLNE3EHvr9e2vIAfAxdwi03w7u9Eql1
	 LcqwVmvjmvOtUX8LAUH7uX+C6EuVWI6WJAjsE0RheyT6/bLgREKwo+90b2O31fMask
	 jueVt/jzOukGQ==
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 2/7] kho: account restored vmalloc pages in
 NR_VMALLOC
From: Pasha Tatashin <tatashin@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org, 
 arnd@arndb.de, bp@alien8.de, dave.hansen@linux.intel.com, david@kernel.org, 
 mingo@redhat.com, pratyush@kernel.org, tglx@kernel.org, x86@kernel.org, 
 baoquan.he@linux.dev, catalin.marinas@arm.com, graf@amazon.com, 
 hpa@zytor.com, liam@infradead.org, linux-arch@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev, mhocko@suse.com, msalter@redhat.com, 
 nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <179861776034.2345675.12900014454240923729.b4-review@b4>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-3-tatashin@kernel.org>
 <179861776034.2345675.12900014454240923729.b4-review@b4>
Date: Wed, 30 Dec 2026 10:42:04 -0500
Message-Id: <179864532431.942462.380426446574941121.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1814; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=7Mk5E8sqhgmMbnMGllyJNTALFFY3hXPBn43VI+qfPy4=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrNSZMzCGN2IbR0EcmSydhZZY0uG43UtjyB0jji
 bWiugM0ObaJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazUmTAAKCRC7dyhM23N6
 3n6dD/9BuR0gca1+S7oelUXJ7cA8aO/iqMwl5VVzxe/gWd8+HZK9xijmv/2Rbi4VVHMCDIt9utL
 D+HltRIpyKGEJIPLGDjhaeWGfAQi7PlSpIBMKlQ3tnGX88Fhw5X/x1zOGNn3wUKbabLmx8r1G5t
 ptGBQlZVNqCyIf8GHNbmoBW8gF+QY/S2TxsknoEH2QeYWJr7WZX/eXaPxQyTCV/PaGpCzQpBPGA
 vxfAUoT8gna/8ybVN8PAra4usmLmqj1gOFNM2w31pR5yGR8gclDEbjkIar/0dUPR1Hz/hiCLh5t
 9hafnZf2wD4Sx0j6sx/ItL4/qBTriMyEpPdaeCXaZ5KH51PjI3Ep3Kf5vUeB+nTjpWnuqCTxZ9q
 qz9Q540AZtrUW+DHv3qd29TpGZyuXOMHxoriS4QqzVXtoGbYzxwL2+8u6bQB8DcK5F5OTLvFelH
 v6Y49R2uPwWUm74HMj8IQHLOK3JqN3jopKf6O8p+CUwELdvTWvzGjEJYcWAgBgFAwHU8VRblsQD
 oDfsUEqJqrknLR+qEwfXodCBx8Hz+sB6MWwbdb4agk4Flv3XfXXi2PWNUVAZiDRVSnE+S1V5EgY
 XVqVqeI+crZhXsG0PeLC2wxNmOYqOfdDVJ8kfJ0ZEx4C5yfotASMc1UwXlmWb2BvslikaL6GmsJ
 UfIU2mxzEfA+4zA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On 2026-12-30 10:02:40+02:00, Mike Rapoport wrote:
> Hi Pasha,
> 
> > Restoring a vmalloc area bypasses the allocator that charges
> > NR_VMALLOC. VmallocUsed therefore omits the restored pages. When
> > vfree() eventually subtracts them, the counter stays too low even after
> > the area is gone.
> > 
> > Charge the pages after the mapping succeeds and before publishing the
> > vm_struct. This leaves the failure paths with no charge to undo.
> > 
> > Fixes: a667300bd53f ("kho: add support for preserving vmalloc allocations")
> > Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> > ---
> >  kernel/liveupdate/kho_core.c | 8 ++++++++
> >  1 file changed, 8 insertions(+)
> >
> > diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> > index f185cf24f7d98..282821eab7291 100644
> > --- a/kernel/liveupdate/kho_core.c
> > +++ b/kernel/liveupdate/kho_core.c
> > @@ -27,9 +27,11 @@
> >  #include <linux/list.h>
> >  #include <linux/memblock.h>
> >  #include <linux/page-isolation.h>
> > +#include <linux/sched.h>
> >  #include <linux/sort.h>
> >  #include <linux/unaligned.h>
> >  #include <linux/vmalloc.h>
> > +#include <linux/vmstat.h>
> >  
> >  #include <asm/early_ioremap.h>
> >  
> > @@ -1561,6 +1563,12 @@ void *kho_restore_vmalloc(const struct kho_vmalloc *preservation)
> >  	if (err)
> >  		goto err_free_vm_area;
> >  
> > +	/* Balance vm_area_free_pages() when the restored mapping is freed. */
> > +	for (unsigned long i = 0; i < total_pages; i++) {
> > +		mod_lruvec_page_state(pages[i], NR_VMALLOC, 1);
> > +		cond_resched();
> > +	}
> 
> If we charge only the first page in contiguous chunks like vmalloc does,
> this loop will be faster and we might drop cond_resched() here too.

Good idea, I will update it.

-- 
Pasha

