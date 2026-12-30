Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617775;
	b=H5nFqtf9egamjpWCPssQj7GvI5ExQXtjW+ECT2DeMl15ocFzZprbvge5FruzRwoRyhBG
	 tnpAXoAtL1XaGASd4YKYvWRt7NT/UAmCKCuGh4Y7ApH1s5ihZkYuFtb9ck7c4puZp7Efo
	 xRnRHQmEGEHHDHYqbtB89CftSz6XD3/8sKa6sTQEzEHyvRg3DyNwFvvKX0aXYxOlwL+jN
	 /b8WIjDe2A877jMSkcfit7qUAefWdxelv8imvu3IPixFlPd3anJ2bteA5S4HeVwrQpUMQ
	 IvVCw4Skm8UZBsXDXNMyxcVy9XzrhFEQSNYbtW2Z2YUvreENzfeEHjvzbK9+b8CglBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617775;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=DbimlGfl7cjT4eSqjtzIj4Kuov4dmz4Q9Fev4J5WADg=;
	b=g1IoY4zvZcm7MVbNzak0bBAR72Tb9OrRvPeW+Azn+0Wqhba1GlIIft4H5v4/lK/yb52x
	 DF5UD8dvD0rliUoFrPhbJSvIwfns9nXHyPVNhHAnzrBK4qwmKpA3oMO/Lf0UD+L6uN/a1
	 bwUebQPm9F6XNVQcUTWkd9YwFv/oz4xrY9gzQfwPf35cKnUKwSIFxNswAC4h8My8JrcYL
	 +UY6ijT5Rsnic3cXqLX8jNXOpdg5g+VFp7GwjaLgZBzX++uHcKbK8QwsfIIyKCxQmL7p1
	 nnFMkCRMwePtb+BrEQIs3ZNcrczqy7yY/xTLLPCaMo1MllHfFwbbL2xYGtUaPJwH49Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnlJMStS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12E6606A31F;
	Wed, 30 Dec 2026 08:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnlJMStS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B38431F000D9;
	Wed, 30 Dec 2026 08:02:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617774;
	bh=DbimlGfl7cjT4eSqjtzIj4Kuov4dmz4Q9Fev4J5WADg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=UnlJMStS1IWkKMvf1vZLgU2uZV/k6gqeV4qG0BT794lmCnhuq5aaL1YlGLhBmokll
	 kjF+OIDECT2xLEcQdxoHLBpFuOKw1A9jumo8qLmNYqW1XaAkJBvwAk6l1Ln9/fFP5i
	 8LgTSsd4If0xhKkYYVVSTwBn0frTA1BPRV/MgRsQRfhyOOiHRQHRbGFCvvXkCANfpc
	 Sd0RQwVpHFwKey5NxX1A7U+Khfa9LXGnCqXcSJDtTu9gA39+Z9gytPYtyULffveW+V
	 kOt2HQBbzMQ3Hhq/ZloVBHyR/q4OCatjdSrVGuZXdDSFWjPqh40c/VsaGt0MxbsTCs
	 LBtDW4E5sO35w==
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
In-Reply-To: <20261224202839.438231-3-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-3-tatashin@kernel.org>
Date: Wed, 30 Dec 2026 10:02:40 +0200
Message-Id: <179861776034.2345675.12900014454240923729.b4-review@b4>
X-Mailer: b4 0.16.1-dev

Hi Pasha,

> Restoring a vmalloc area bypasses the allocator that charges
> NR_VMALLOC. VmallocUsed therefore omits the restored pages. When
> vfree() eventually subtracts them, the counter stays too low even after
> the area is gone.
> 
> Charge the pages after the mapping succeeds and before publishing the
> vm_struct. This leaves the failure paths with no charge to undo.
> 
> Fixes: a667300bd53f ("kho: add support for preserving vmalloc allocations")
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  kernel/liveupdate/kho_core.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index f185cf24f7d98..282821eab7291 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -27,9 +27,11 @@
>  #include <linux/list.h>
>  #include <linux/memblock.h>
>  #include <linux/page-isolation.h>
> +#include <linux/sched.h>
>  #include <linux/sort.h>
>  #include <linux/unaligned.h>
>  #include <linux/vmalloc.h>
> +#include <linux/vmstat.h>
>  
>  #include <asm/early_ioremap.h>
>  
> @@ -1561,6 +1563,12 @@ void *kho_restore_vmalloc(const struct kho_vmalloc *preservation)
>  	if (err)
>  		goto err_free_vm_area;
>  
> +	/* Balance vm_area_free_pages() when the restored mapping is freed. */
> +	for (unsigned long i = 0; i < total_pages; i++) {
> +		mod_lruvec_page_state(pages[i], NR_VMALLOC, 1);
> +		cond_resched();
> +	}

If we charge only the first page in contiguous chunks like vmalloc does,
this loop will be faster and we might drop cond_resched() here too.

-- 
Sincerely yours,
Mike.

