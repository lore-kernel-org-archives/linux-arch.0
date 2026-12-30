Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645941;
	b=29SrRERr4S3dNLsNru+Cp+qkxiRPKC+3dOJnihsP+r2cBtLoAOXtd1ynYnuA/HbbvTtt
	 Ek3VaT1XylsCMv0b/7l9k3erAT91g3pzm5EXOGRizZUf4WPPlV7vt3dKR+T7y9IDPFqEH
	 osqS7ev3qTUOOVc+RCA1t9heCBC8LBW/xcCvt7YLHun0MvJtwuAye83QgCV9mGCavFBFy
	 igKnNhzMgWp13qpjlM8u5U/pxPsVQFrcPhzMIynK6y42Rs0ulKexI+iuTgDj6ffCil5zj
	 hzdLJ0vS0nRm28Ow+GbPUqZnuxUp4BC98sre6NmGF6GEsYfzov5NpviErmuhT81DFHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645941;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/BxAscgpkjKDwnuz5zrLQ2CdUsU/aAsR9OUN1uEVjas=;
	b=yr5ea/omPZ90IxnkAhs2BKfLLolYE/3QWBIj2I4zlfWcrFM3rtkQvp1IgXYLHc7h9Iz/
	 jvt/1rkEfSQcBFRNNjubtDcs5Vshg38/8F4KGGGOMSRf8thEASztDvDgyTieVPk8VLGqr
	 tzfWdLf5ePIOMEUoUekhxsgIcg/FWma6N90T3q17tIJ7ktySo5POGMTGp0dOrIh7SdXE8
	 Ix0zddtTImKYt8Gv3V3cEEhh61UA51Rj0Xs5cQRJwO8y8ZMwnbbC2+3ROw9BfLsq0rP75
	 STyA8PxQG6+jIaowcelPQlgknCV4c8iz5xrw7GCkS244FrQjPdMIElrlHOHeeXSLV7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=b91MHHAs;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CCC6606A31F;
	Wed, 30 Dec 2026 15:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CCC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=b91MHHAs
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8EF55497;
	Wed, 30 Dec 2026 07:52:16 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6800E3F673;
	Wed, 30 Dec 2026 07:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798645939; bh=avCp38z1ypgZ/r4TQ1DrePHOXzs+KQRllaVqmbZYesE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=b91MHHAsuAGZcq/Wmmswe8Gr4jW9Q8UYod50R4YL4Ob0W6/WZjQbAe33d29cB/+sR
	 nv1gbWy6t8uAefKqg6sNGuTFOQDZoB6lTYFRt2WyPcZsTE7N0PYyxqeFfG4toYINdK
	 Yqo5Fi/ZCCKTz4sT9fzmr06xtHSicwosTnWCGLb4=
Date: Wed, 30 Dec 2026 15:52:12 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Linu Cherian <linu.cherian@arm.com>
Cc: Will Deacon <will@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	David Hildenbrand <david@kernel.org>, Dev Jain <dev.jain@arm.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH 1/2] mm: Clarify size/leaf level assumptions for
 flush_tlb_page
Message-ID: <azUorM4zp9D7Sefb@arm.com>
References: <20261222044404.275475-1-linu.cherian@arm.com>
 <20261222044404.275475-2-linu.cherian@arm.com>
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
In-Reply-To: <20261222044404.275475-2-linu.cherian@arm.com>

On Tue, Dec 22, 2026 at 10:14:03AM +0530, Linu Cherian wrote:
> The existing wording describes a PAGE_SIZE-sized translation,
> although the cached translation covering the requested page may
> be larger.
> 
> Clarify that the flush_tlb_page API name does not imply
> size or page table leaf level of the cached translation
> on the TLB.
> 
> Signed-off-by: Linu Cherian <linu.cherian@arm.com>

I would add a bit more information here on which cases flush_tlb_page()
needs to go beyond PAGE_SIZE. Otherwise I'm fine with the patch.

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>

(a bit more below)

> diff --git a/Documentation/core-api/cachetlb.rst b/Documentation/core-api/cachetlb.rst
> index 889fc84ccd1b..835f596e1da0 100644
> --- a/Documentation/core-api/cachetlb.rst
> +++ b/Documentation/core-api/cachetlb.rst
> @@ -72,13 +72,16 @@ changes occur:
>  
>  4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
>  
> -	This time we need to remove the PAGE_SIZE sized translation
> -	from the TLB.  The 'vma' is the backing structure used by
> +	This time we need to remove the cached translation from the
> +	TLB covering [start, start + PAGE_SIZE - 1] where start is the
> +	page aligned 'addr'. The 'vma' is the backing structure used by
>  	Linux to keep track of mmap'd regions for a process, the
>  	address space is available via vma->vm_mm.  Also, one may
>  	test (vma->vm_flags & VM_EXEC) to see if this region is
>  	executable (and thus could be in the 'instruction TLB' in
> -	split-tlb type setups).
> +	split-tlb type setups). Implementations should not make assumptions
> +	about the size or page table leaf level of the cached translation
> +	that covers the requested range.

I passed it by Claude and it spotted an SVA conflict.

With 7ee96fdb091f ("iommu/arm-smmu-v3: Change how the tlbi describes the
invalidation") in 7.5, the SMMUv3 SVA notifier infers
PTE-only from the one-page range. arm_smmu_compute_range_ttl() then
returns 3. A range-capable SMMU emits TTL=3/Leaf=0 which is not
required to invalidate a stale level-2 PMD block in its IOTLB.

Of course, it's not a bug introduced by your patch but given the CoW/zap
case and the cachetlb.txt clarification, we should fix the SMMU code as
well to invalidate all leaf levels.

(adding Jason)

-- 
Catalin
