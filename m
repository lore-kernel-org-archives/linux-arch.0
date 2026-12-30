Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642294;
	b=S6/rJIAfqP2u4c/lUjIWFIq2X3y/RkSikX3g6WBoBkPjDWuDorCdbvoyHCkWPRZToCoo
	 x+bLQK3UtAi3hX//T5ePxcpieXLm075u0P/Jh1xGr7mKsLrXr6VXMwFQiK1y9kgsPmi0M
	 aft33CXpEmkjm75JKyWKFkKghRYfKccnL8A1s6GIDHS6UMwPHSjHwh41TCjjrVObOt9W3
	 s++TxbUifYpGhkjz3rF7HdzivYNIRtt9pUguaatCmEDnReQuT2f4ha2dEd0VrA/zHczlY
	 StITR62ybau8UHXPByYdEmqwgab0eMLURihGnvXhf1oyGa4TKYWVF8MEJIzMXDm5Pwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642294;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aKgmp/LsOsLgnXkDx9WoxNNd2zmwCrjpDXEzgQDRnQk=;
	b=iAjKw3/7rL+1kFv3qmwQf2VeGzWgWueiLuN4tQ4bLiy/+PGfbqlRdvpL6grD6IxDgWbe
	 AbSWFLde+tDIWWxloRZyJIBQP+lxMDWnfL5HOI21SvVCx5cFHA+WYj9/W9vw6CEuk9+xm
	 kyduKszPVADx+HcOHRP5qB6RkY4hw8BB/oejv1/Nja2+MnQW4SAPqrjIJYmhoOUyjmW5Y
	 B2O9tZ8ykUTREFBdYI6hFAad3M7AVx83fcdzDP12XrEI5GzuKzebQsGTkyW2Tjqk8vZax
	 nbYjpJEMwW4s3XXytETMD0k4LQ6yYB5BcRKkfFPT2CAgelsAmK49tOGjLnweYWydGfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJkMxDSg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E6A606A31F;
	Wed, 30 Dec 2026 14:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJkMxDSg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46D1A1F000DB;
	Wed, 30 Dec 2026 14:51:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798642293;
	bh=aKgmp/LsOsLgnXkDx9WoxNNd2zmwCrjpDXEzgQDRnQk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ZJkMxDSgD6LR4XftNDaJ7wNK/Fwjhzf1zC9YZYGF9cJmTh2Y75fhqhIC1DPnqVjpE
	 tL3sXQ00xM6oqq7+BFSGvsvsCZphRTpD1ToQp7NQxWbgm+seTMBu6vP+ENqyIBdrk4
	 eznIiMTJ6Vuzth8oHL428curK4MQCvN5zPuqytfi5Yw7XQK28TmPxGZwwkXq6ZVs3g
	 L2a2LI2T6jwKVbt/duZ/LpLvs40HHRY5SVQfujzkMsX7p2YcfR+MXpfd2npGHHtZkk
	 KGU0+pHxs4UVWGVqkCO0jcHEx08SR1TMDgjFinA8zHNFezZGDWkt6Uyc1IE+llpz2w
	 IzPeIsKxB1Mfg==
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
Subject: Re: [PATCH v1 1/7] kho: free restored vmalloc pages on failure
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
In-Reply-To: <179861776034.2345675.9804063641727108753.b4-review@b4>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-2-tatashin@kernel.org>
 <179861776034.2345675.9804063641727108753.b4-review@b4>
Date: Wed, 30 Dec 2026 09:51:30 -0500
Message-Id: <179864229088.942462.2040799177993497621.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3543; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=wYfYhIY4soTJVQCNHrHkjSWMvo3sPkF/BztApjNKCQA=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrNRpzs231Gj3ME8/h7KjPxW3DdmFBIGrU69QJp
 mpWyt5kv86JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazUacwAKCRC7dyhM23N6
 3kaQD/wLOfX2kIKptPt5dpdOK1+LwBUGU4oN4IGjQ/aZjS0O7hd63bNyydu3bTc2n/LStyBsdvf
 C0LLfTIAFUSquAtzbrnQMxZF1IKva+5QIAvsMEbCD0k421qoQ2Pod2BIFJSExin4RtfQUXoYLzs
 Qt4eOW8V4zA6eU0vbw+9F0916cuiKqey3HSglvx0ot4Am1X6rGHiOa/GFp0J2mXUaDWnKTIPt7T
 5o7EzrmQiiKduLp3lIVnklLtpENegITJ0xwlU8ddOQjmrf8T70M4/Iv6gDwrmwZaCO/NgJ+2cXV
 NMtGmO/zbXuwy0iiPzLoxrwoF+QNR5r88S5/GvJhPfI1Wbu+bSWSEu3qdhG2q2D6vYX6nUeaYKU
 FIvLti6T2P13qgeAuQkXIjbCg5d+Dvyj6HBErHe+xHzG7J9z3FcayzxU8mS8j4NtUmaAM6V+zm9
 0qMtQ5YCMMkAJfktS0vq62WhKImVs6VQhPpOIoWATY0saLRwGxqk7qP/dhmA5WSfb1W8QgTcD90
 mR26V06MzlKt4+53M6eBAkAOW+KDBRfIcZ6J1aRytcYQryPEWYVRLnaYkM5ntZAch+CRodgx1BD
 MihMg+oZKgv3zk/uSvxdcKREwduMhorK0FN93+0z/usr8EeoxOCvdIBhA91M4xLCCBMvBy7txF5
 WOH0DnWgRm+Hpgw==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On 2026-12-30 10:02:40+02:00, Mike Rapoport wrote:
> Hi Pasha,
> 
> > kho_restore_vmalloc() can permanently leak the physical pages backing
> > an entire vmalloc allocation even when the handover metadata is valid.
> 
> How metadata validity is relevant here? ;-)

I wanted to emphasize that this is not about malformed-metadata failure
paths.

I'll drop this clause in v2 and just say kho_restore_vmalloc() leaks
restored pages when a later step fails.

> 
> > It restores all the pages before reserving the virtual address range
> > with __get_vm_area_node() and populating the page tables with
> > vmap_pages_range(). Either step can fail under memory pressure.
> 
> If we have memory pressure at restore time we are fscked anyway, so I
> doubt the importance of backporting this.

Agreed, I'll drop the Fixes: tag in v2.

> 
> > Restoring a run clears its kho marker and sets each page's reference
> 
> A run where? ;-)

I'll reword this to say "Each kho_restore_pages() call clears..."

> 
> > count to one. The error path frees the array of page pointers but
> > never drops those references. The caller gets NULL and has no mapping
> > to pass to vfree(). Retrying the restore cannot recover the pages
> > because the kho marker is gone.
> > 
> > Call free_pages_bulk() before freeing the array. Release only the idx
> > pages recorded so far, since a later chunk can fail before the array
> > is full.
> > 
> > Fixes: a667300bd53f ("kho: add support for preserving vmalloc allocations")
> > Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> > ---
> >  kernel/liveupdate/kho_core.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> > index 055e0fa3e6048..f185cf24f7d98 100644
> > --- a/kernel/liveupdate/kho_core.c
> > +++ b/kernel/liveupdate/kho_core.c
> > @@ -15,6 +15,7 @@
> >  #include <linux/crash_dump.h>
> >  #include <linux/kmemleak.h>
> >  #include <linux/count_zeros.h>
> > +#include <linux/gfp.h>
> >  #include <linux/kasan.h>
> >  #include <linux/kexec.h>
> >  #include <linux/kexec_handover.h>
> > @@ -1575,6 +1576,7 @@ void *kho_restore_vmalloc(const struct kho_vmalloc *preservation)
> >  err_free_vm_area:
> >  	free_vm_area(area);
> >  err_free_pages_array:
> > +	free_pages_bulk(pages, idx);
> 
> Does it work if we jump to err_free_pages_array from the middle of the
> loop that restores pages?
> Even if it does, it feels fragile to me as we rely on free_pages_bulk()
> being able to actually free KHO pages.

Yes, it is safe. idx is initialized to 0 before the loop, incremented
only after kho_restore_pages() succeeds, and already relied on after the
loop (the idx != total_pages check). So whenever we jump to
err_free_pages_array, pages[0..idx - 1] contains only restored pages,
and free_pages_bulk() only touches those idx entries (and is a no-op
when idx is 0).

Once kho_restore_pages() returns, these are regular order-0 pages rather
than kho pages, and vfree() -> vm_area_free_pages() already frees them
with free_pages_bulk(). So I think the current approach is the cleanest,
since it reuses both the existing idx tracking and vfree()'s freeing
path in one line.

I considered alternatives and do not like them: the pages array is
uninitialized at allocation and I want to keep it that way, so we can't
rely on NULL checking during freeing, and adding extra variables to
track the error case would just make the code worse.

-- 
Pasha

