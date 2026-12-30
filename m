Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617769;
	b=LARJ/TM9w0D0pZn5TZMn7mBrSmjNUxj6dmeUczYfdCJZ3RZzGNi+gKAx2Wxbl+7GOe0R
	 4QWn5mmletHd11HblbiyEcqPre0g65g5lC/tpRR6lOmdxwW3LNuee+C9UKkjBybLIrixv
	 TMCiKlkYoPtm6B5BE+7QxeTNyYaxc4K9Lh2f9k9Z3nYupZUidSiJH2ozxplCweu5/rOPx
	 Pi5BKvgnU3kKsqw8n4tgWZOzY3Lx4nV16wvfOybAjrmzEM7dLRMrEbNJvWbDJfL881Gp6
	 cmzOZVKGOmVisgi5ud6VpTLthTF1xHn3Ms0wrsyho/3J+81R5fOVy0V2R1QBWfHSJWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617769;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=W/Q6c/B0Yle7Ip5MMDk+0Xhv0ZEd+c2iHcuGRaowptU=;
	b=OPgMJ/swig+JijRqHbRf/oiT6vbOFWut2Dj6MPcO7SjA3xcUsiAGaIYGWvk+a6Iz4I5O
	 ikmqBhg7W7MN7QWJJg1+HfZXjMAsfApqNh2v5E1ro9fi3cE262QO8SF5cghO+IvR74/+x
	 dD7WwbZ5uLCFfFriPDkh1i3cKf6qlV5DoYOvqzEH21RdE72J41Wnj5W08rhatA0ertiXH
	 di9t6cspvm4bFy4gYmmLSBnv79Zh07EOa2fu18gLV9kjMFXT3cwQvH3If8V7Rx8So2Nwn
	 cYQCPbV35zW+HZqkjJZRrUjM6HwTcBjOlMN5aROf7I6nW4zqPaqPeN0g/XA1IYYx98g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2pex4tR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0835606A683;
	Wed, 30 Dec 2026 08:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2pex4tR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EC3E1F000DA;
	Wed, 30 Dec 2026 08:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617769;
	bh=W/Q6c/B0Yle7Ip5MMDk+0Xhv0ZEd+c2iHcuGRaowptU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=L2pex4tRRZlzFFhFfFMQ27IuqmD92FpX0pry7QFy9MaZfJ2dAoy737IYPNdHW7EIu
	 4IWEvAoc0jwQVQeCSpkAqzCRM7DTNt0wWdTVIwOPx/dHCBQImCbO8P8xJbbMHXNsH8
	 e7/ID/6IM+UHQ5CcprtLPB5Y1LMIcbIVA/e65wYEhBvsWCUbpqzoGTYNwq11H4338h
	 P2OQxZo2OROSFUj3St2FgJezP9LaQ0zwHyrb48mJX8qp30ua23IA4KSIUc6KWFEtWN
	 8EdCv5g//jbcLhqeXxxokGmwYogAZ0eHQbuXreVvskNJp6wGjKLrw6GLpitik9lVu6
	 3Few2+D3nt9mQ==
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
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, arnd@arndb.de, bp@alien8.de, 
 dave.hansen@linux.intel.com, david@kernel.org, mingo@redhat.com, 
 pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org, x86@kernel.org, 
 baoquan.he@linux.dev, catalin.marinas@arm.com, graf@amazon.com, 
 hpa@zytor.com, liam@infradead.org, linux-arch@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev, mhocko@suse.com, msalter@redhat.com, 
 nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <20261224202839.438231-2-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-2-tatashin@kernel.org>
Date: Wed, 30 Dec 2026 10:02:40 +0200
Message-Id: <179861776034.2345675.9804063641727108753.b4-review@b4>
X-Mailer: b4 0.16.1-dev

Hi Pasha,

> kho_restore_vmalloc() can permanently leak the physical pages backing
> an entire vmalloc allocation even when the handover metadata is valid.

How metadata validity is relevant here? ;-) 

> It restores all the pages before reserving the virtual address range
> with __get_vm_area_node() and populating the page tables with
> vmap_pages_range(). Either step can fail under memory pressure.

If we have memory pressure at restore time we are fscked anyway, so I
doubt the importance of backporting this.

> Restoring a run clears its kho marker and sets each page's reference

A run where? ;-)

> count to one. The error path frees the array of page pointers but
> never drops those references. The caller gets NULL and has no mapping
> to pass to vfree(). Retrying the restore cannot recover the pages
> because the kho marker is gone.
> 
> Call free_pages_bulk() before freeing the array. Release only the idx
> pages recorded so far, since a later chunk can fail before the array
> is full.
> 
> Fixes: a667300bd53f ("kho: add support for preserving vmalloc allocations")
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  kernel/liveupdate/kho_core.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 055e0fa3e6048..f185cf24f7d98 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -15,6 +15,7 @@
>  #include <linux/crash_dump.h>
>  #include <linux/kmemleak.h>
>  #include <linux/count_zeros.h>
> +#include <linux/gfp.h>
>  #include <linux/kasan.h>
>  #include <linux/kexec.h>
>  #include <linux/kexec_handover.h>
> @@ -1575,6 +1576,7 @@ void *kho_restore_vmalloc(const struct kho_vmalloc *preservation)
>  err_free_vm_area:
>  	free_vm_area(area);
>  err_free_pages_array:
> +	free_pages_bulk(pages, idx);

Does it work if we jump to err_free_pages_array from the middle of the
loop that restores pages?
Even if it does, it feels fragile to me as we rely on free_pages_bulk()
being able to actually free KHO pages.

-- 
Sincerely yours,
Mike.

