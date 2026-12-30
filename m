Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617780;
	b=Ftfy7ucutISEgOaNgBpK9UKIaj7cKBrRDO3aWgScQ9+FAoySS4bDsN6TcbiXfdDcOdRD
	 tjXrBk/R/YA0fZx08CmwUqAaU7WlL+aHqldlqDdrvsZDBAxVT4oZSevFsysmu22x3wqmh
	 NPZUeJ2mg8C356Y1TISu5Mivc4btuDWZIh/qb0VO+7HEZfnSajqrXzCn7ztkg/hbV1wEi
	 O22N8fGjvUQBGuGGBR6xR8O6tzF88BOAZb04rlHcEzvjDjjbZREY7YkB2msPDVGz3+VIq
	 wmtxcwO5VyHOA1BeCEZ/8lZ530vozK9RweLLJSotdXFpGsHlsUp5WLcPb6RfR9hvZNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617780;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=dPm1/7/6WDOhayfUObZewtdb7oUBEZZqv4q7jmkLK3Q=;
	b=Na1SLvQzEi6ccTXnVNG8Ga53NwL9om+PSpi54rOU1NYZQo3IiJz3mQeBq5D5iHO8Q6L5
	 EmaK5FmTbLJDfpLrnz9Sn/HCa22hPXmEle2LEnzAgM/bYHhXMPoiojZ2+xMy+FlWBVbuN
	 o/CrOL7KICxOSn0t/wULo6TH55/arW/8Y3Kv3A8JUK+cYm6rIjzaqnXjBN0ctwRd9kuxj
	 rl6RjdXE24ZPK9A4ZHnMXnmdqhe3TFQWVK94yap0vNE3bbuerDaDtr8gD5EtCMsWjmhVj
	 rRN1M+vTIrZeiZXhxJd3zqk48DjQgAGmcIullChSKjrf+8apbYp7x9c/dlxBN0cmnlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mD5CwhXE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCAF606A683;
	Wed, 30 Dec 2026 08:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mD5CwhXE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FF6A1F008B5;
	Wed, 30 Dec 2026 08:02:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617780;
	bh=dPm1/7/6WDOhayfUObZewtdb7oUBEZZqv4q7jmkLK3Q=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=mD5CwhXEKFjRrwlQAi25qooPKm4E73rBkMMgyDQ8NYXwxHJqkRupU75qXttG5iU3u
	 Zlsc9JnXKmREXCmcka2uECBa7IoEo93wsAYs6ZZO1QHhPvYP0eBVWX7EcCoOB3vFqJ
	 ZcjedTyVBfUjW9C7eR2a7MogdHF5BdVYMRAhfcXsjeRBzbkgV23hskz4wsZsu0ok4+
	 2X+X9aRwkiCWTgPxfie5gSPwloMELoHTMH7h1RnO/Vdf3eM0XN8c2uCW0dAjd1EQQm
	 jEGvK89FBoL9nsVhKSow1GiOJfU9sk+wK8DnsmC3V8IDYsiid70urpwVcCGU/lnO9e
	 nA9itaA/EyEIA==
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
Subject: Re: [PATCH v1 3/7] x86/boot: skip huge page arguments without a
 value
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
In-Reply-To: <20261224202839.438231-4-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-4-tatashin@kernel.org>
Date: Wed, 30 Dec 2026 10:02:40 +0200
Message-Id: <179861776034.2345675.15821874751270080741.b4-review@b4>
X-Mailer: b4 0.16.1-dev

Hi Pasha,

> A bare hugepagesz or a bare hugepages after hugepagesz=1G causes a
> NULL pointer dereference in the x86-64 decompressor when KASLR is enabled.
> 
> Without an '=' sign, next_arg() sets val to NULL. parse_gb_huge_pages()
> passes it to memparse() or boot_kstrtoul(). Since the decompressor can
> identity-map address zero, the parser may read unrelated memory as the
> option value instead of faulting.
> 
> Skip these options as the kernel does and continue scanning for memory
> limits.
> 
> Fixes: 747ff6265db4 ("x86/boot/KASLR: Skip specified number of 1GB huge pages when doing physical randomization (KASLR)")
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  arch/x86/boot/compressed/kaslr.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

I believe this should go via the tip tree, it has nothing to do with
KHO/liveupdate.

-- 
Sincerely yours,
Mike.

