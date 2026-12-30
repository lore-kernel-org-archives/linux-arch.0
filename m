Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617796;
	b=5iu2SrxFE+cNGMSie4pPu5+Fu6KxDuq31j9/s12EQeUWlA81+ZUgZ8rtazM7S+OWISeR
	 wO52e/ZtW4+8Z9UEaBau2FuZGYsDS5vfUqnbPwZ7kr2GbZ+rNl5A8YnrN2HrKmxxn1Z6D
	 uDQhpPckxN8gb67R+8LPiOlYqum0qBegzvi9O9o6I8okzBDGS2188LoTzkT08BkGdElQ8
	 fRmQQzalubDF6r/akc9kNnnkheUOITLwmSU9AWiUgCcuCg4oHa70GW5P7t3CBtMT0ltyt
	 KfzaL/3PXi1EHmPcS5iIiJ5bH/hNmHSWrubyZs+W0gR1+nfFTzIddkmJ53gJCdHkYzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617796;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=vzUFuCYtYOZ4/VfWctGR0roT470WcA0ItcIbk7oepQo=;
	b=5rofsSV6T0Zqv8mHgXs/eE010OLmVqMmb/aZQjUtLzDUAoaOQAKRbZ3jokSp11K9GQOx
	 scLlV4qS4ipwb4//NNbmThb0/xMiQkA3NNwwI95/x5o41oj6MyAhXyqPwrzvsGIOnNg31
	 0NG+e3Av6rpz+QIc0uW5PXHATq+/Wt/nxljW3AVE2w122divqQD7cPZF77OLol4ZTCV77
	 Jq2OXo1VqGAi+NT/KII36kRTiQqZ8c7k6svoq9AbQtNQGomC9jJnlLoTm7A06uvjX1zgb
	 esOLVwGpT0fXSwphE6fSaGBHSHsZ3M+oWk1Yxsdmjk+NmU2fy8CNVmpMYKYyTUtkl6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BEYTDi9L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B164D606A31F;
	Wed, 30 Dec 2026 08:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BEYTDi9L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92FAF1F008B4;
	Wed, 30 Dec 2026 08:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617796;
	bh=vzUFuCYtYOZ4/VfWctGR0roT470WcA0ItcIbk7oepQo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=BEYTDi9LkE/KmjyfJlhXTUCAJbgf/uQigyR4vQAA23DYvqYEgX0LgfLWQzSqPrlng
	 +YOyK1UwPA/2n+TdlPksuu1x5UMYti7RpoxfUmZPn7n8HRHtjb3w0aM7UzTpwG7kkg
	 308UZDXC+Y3YG/yd+wQcvZITIMp0k6LDLyhjfYQ5kjC3FsA0jM7NAVULoeHIlqX7lI
	 0kW+rLEN3CGjDQOKvbK4H+BBI9uVS1Tu5Yf4MzLQgHcLAP8OXdfw6TBDMJKdPrYhT2
	 joyL0lXBiVB9ChfNxfpycqRbjNn92GQp9kt4NpXQWS36v4I3HGEZToXOJA74m5wL+8
	 ThasNMO0Xg/GA==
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
Subject: Re: [PATCH v1 7/7] x86/boot: reject out-of-range memory regions
 before KASLR alignment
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
In-Reply-To: <20261224202839.438231-8-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-8-tatashin@kernel.org>
Date: Wed, 30 Dec 2026 10:02:40 +0200
Message-Id: <179861776034.2345675.6504557189644033265.b4-review@b4>
X-Mailer: b4 0.16.1-dev

Hi Pasha,

> The x86 decompressor clips the end of each memory region to mem_limit
> but aligns the start before checking whether the region is empty. If
> the start is close to U64_MAX, ALIGN() can wrap it to zero. Physical
> KASLR can then select a slot outside the supplied region and overwrite
> memory that was never available for kernel placement.
> 
> Reject an empty range before rounding up the start. Check on every
> iteration because skipping an overlap can also advance the start past
> the clipped end. Keep the check after alignment as rounding up can
> still move an otherwise valid start past the end.
> 
> Fixes: bf457be1548e ("x86/kaslr: Drop some redundant checks from __process_mem_region()")
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  arch/x86/boot/compressed/kaslr.c | 4 ++++
>  1 file changed, 4 insertions(+)

This is x86 material.

-- 
Sincerely yours,
Mike.

