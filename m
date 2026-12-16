Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432628;
	b=Gg2yrb5/vH+My2jM79xzwGI4Hp2on9a3BDtKcZBRIJHCTDi+jl0R9bOL8kjtBambsdEs
	 tMSEFGHfnh9hbaGt+emfAu3kQfEyKFXGHWmkUsze/rgs4q0Bq4i/foWRaq5Y6uoxLKXYJ
	 Ldtl9Wdp0vZ8XzP7D0H19T9c2+R6ncZObWAuORELKiz5vDZ9dd2WKEMjJlS8KhWRLi6+Z
	 7iigtBDRf0OsLzRwrf5S+HVvBgkt0cD+S1TKrZ/YDL7iiGd7m406X/rHN81l8nGXV81ou
	 bQxKrJbiF7kgjM8bI4Uu9kRSNW6IPAnpGO0fUV/jQb0SuPNYfoIzMZxsgwoXMuCzh6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432628;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Cedh1BFswGTbnqD7pg3kzX+ibzoXWBbPtv4zoaoRiRQ=;
	b=Kx2shcjg8amVMZa7hdnjKAdD7u3JH8JIaSgZa8WyTm4dun8md2oSiDClsYDRIfD8rX4h
	 vF/VfxXYqbKU3ZX5GS++gCZXMmDzBzqqysr1agdWDR4J2e2JSnMEvye44DbJvw2WjWkZd
	 J9uMaGTEXZAZJ+hgnE2U12wecPbM08fFTKEmulBXYxInje4unc0tMiPRofCZj+K37jqif
	 WtZBZrQ36cM8fzE6kK5EsdI5FwGGmm02Cw2MivCq1iKwZkS9sl1Ix79A/jGc+o2KZje2i
	 MDKNIZK8dMGe8+fAb2zm2fUx4xWSjouejFwbetQyRXdsXg+GABZFdCFtL9TaYgRDXiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FotnC249;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75FD6606A31D;
	Wed, 16 Dec 2026 14:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75FD6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FotnC249
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AE9D6143D;
	Wed, 16 Dec 2026 06:50:23 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DCD9B3F628;
	Wed, 16 Dec 2026 06:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797432626; bh=g+v+suWDQ3hTkVEctfxxaVx/DozCgoF0CeNhfwPpKJ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=FotnC249o31iSTmIZFBPuGN5XwvI5VOHCHXhoicNnYosRHf+Dq69VsX+Y3WdT3iwL
	 6J/zWqTCq7mM3tBg0XkV9+4jOtKjxnjzstBdtsi6R1/38czllB16zLNvg8rPGEPfqK
	 lbpZXHbo314IZdjxxszS/kVjj1rORBcVKUADbVm8=
Date: Wed, 16 Dec 2026 14:50:21 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Zi Yan <ziy@nvidia.com>, Alexander Gordeev <agordeev@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Samuel Holland <samuel.holland@sifive.com>,
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org,
	linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] mm: distinguish HW PTE pointers from SW PTE value
 pointers
Message-ID: <ayKlLfTTNqEuKocJ@arm.com>
References: <20260922-pte0-v3-0-5670b8cb9059@arm.com>
 <avtAQCkvRr1xkxMF@arm.com>
 <959a843d-f579-4aa7-8299-c6e9c5d03812@arm.com>
 <awB57BlYzicAJzqr@arm.com>
 <a979ee95-5cbb-44f9-b6c2-b86a0a350abb@arm.com>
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
In-Reply-To: <a979ee95-5cbb-44f9-b6c2-b86a0a350abb@arm.com>

On Mon, Dec 07, 2026 at 02:43:44PM +0000, Muhammad Usama Anjum wrote:
> On 20/11/2026 4:48 pm, Catalin Marinas wrote:
> > On Wed, Nov 18, 2026 at 09:41:41PM +0000, Muhammad Usama Anjum wrote:
> >> hw_pte_t * makes accidental violations compilation errors in every build.
> >> Deliberately declaring hw_pte_t on the stack remains possible, but is explicit
> >> and reviewable. (RFC of this series has info on why we aren't using opaque
> >> objects.)
> > 
> > I'm not sure what the conclusion was on opaque hw_pte_t. IIRC Lorenzo
> > also proposed a non-opaque type that Ryan agreed to some time ago. IIUC,
> > if we take that route, we'd need to go again through all type changes in
> > this series. On arm64, some of the functions proposed like hw_pte_val(),
> > __pte_from_hw() would need converting again.
> 
> I'm forgetting about the exact history. I'd started from the following
> opaque type: 
> 
> // ptep_t: new opaque type that can't be dereferenced.
> struct __ptep_t;
> typedef struct __ptep_t *ptep_t;
> 
> But people didn't like that this type would hide a pointer inside a
> non-pointer looking variable. Also some reviewers thought that it'll
> be too much to convert all usages of APIs and even the pte++ at the
> same time.
> 
> So me and reviewers (including David) had decided that we'll convert
> the types first to following (in this series):
> 
> typedef struct __hw_pte_t { pte_t __pte; } hw_pte_t;
> 
> Then we'll make it opaque. We have a better way to make it opaque now [2].

Thanks for the summary.

> [2] https://lore.kernel.org/all/2a84fa4f-655d-4c4d-b6ad-b2ee9d37d972@arm.com 
[...]
> [2] shows how we'll make the hw_pte_t opaque. It seems straight path after
> current series.

Even with this approach, one can declare a __hw_pte_storage_t on the
stack and cast its address to hw_pte_t * and it all compiles fine.

> > Once we are clear, maybe without a full
> > patchset, we can go ahead in steps but at the moment it's not clear to
> > me you won't post another conversion like this soon after.
> 
> So this seems to be the only disagreement right now. You want that opaque
> part should become part of the initial series? While we were thinking
> that we'll convert all levels first and then turn them opaque in another series.

No, I don't need it in the initial series. I'd like to see a bit of a
plan laid out: which helpers replace ptep++, ptep + nr and ptep[i], and
what happens to hw_pte_val() and __pte_from_hw() (and their pmd
equivalents). If the arm64 changes in this series stay mostly the same
after the switch, I'm fine with going ahead in steps. Some of these
helpers could even be introduced independently and do some additional
VM_WARN_ON() checks for overflows (we had bugs in the past).

I'd still like the on-stack pmd_populate() uses fixed first. It's a
small series and independent of the type conversion.

> > Anyway, that's not my code, so if the mm folk are happy, please go ahead
> > with the generic series. I may wait enabling it on arm64 until the
> > opaque pte type discussion is settled.
> 
> The arm64 is going to be the first user and then others would follow. Generic
> side maintainers are happy with the current step by step approach but they
> want the arch user first. We are in a deadlock right now.

I don't think we are. s390 seems to be going ahead with this and it
doesn't depend on the arm64 patches.

As I said before, I don't really care about FEAT_D128, I'm not sure
we'll ever merge it unless it becomes mandatory in Arm CPUs. Where I see
benefits of this series is contpte (enforcing the accessors so that the
A/D bits are gathered across the contiguous range) and a potential way
to prevent using on-stack pte_t/pmd_t copies as page table entries (or
make it a lot more verbose so that people stop abusing this).

Thanks.

-- 
Catalin
