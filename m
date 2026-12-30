Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617786;
	b=ftUXWLheCpoB4NpfPU9xTvawQsdQogscwuy+GZdmwoKBKTCaXOP7TNXEDUeLBJ0hCUft
	 ueQ1oXZD14zlADZblFoNcQCMA2cv2TOpkg7Ad62+/rfwlJn5Ln4rmLvhEFKY2IK+JyZNS
	 zPjgAXXCV/WAFO3T0PkTGEkInffq3c7Dan4zTi+wh3lcLWDVv0VDfEJYE+d0auMITT7Dg
	 /eHNIW9XBcq3z6bWv9DG4/Z3gevh1X48uGEODKcqd39j9aBtWiYSuCGS2mV2+HR+SG9xt
	 q9BxUaiib21YnZP/dHMbLzonN3hx0XP+AUrGCDhCEAGjR3EcxX3dz8Y9jcnyjOqdxMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617786;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=iEQhSe5WmbuSd6gKA2eNq/7xJiobDbh4u2GQ90c3pz0=;
	b=CqWIRgVJjRyMS4IHpoGdfzO2L52CV85x8iuoGpu9o7rK/DPjDJYlZBcpIzQ++nCmz/Eg
	 ZAZdC0l3iqPZxkCq0izTU/H7vMQjWCQpXxAcVBP6mGuVzeOfq2lALYR3fU0TFQZ/EdixT
	 upWllloSWLsv8QTEU5XEaaGsWT6NlbiR6YyTAAAPMe0H1g2OvH4VUkjuCsimZk2iwY6Ir
	 sr2v0xYjGmZS3Dc3cOnNqkCuiCyG5yLkpysBMP2NwMgFlQGKtPNuE9WzRvLwc9lmEHfqu
	 uGypqSuVm73F+Qu4pTqvMqAPVhHjcM0sLc/5fmT4OaNdvH3VuKzfgcU90pDQcNuGHEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBhECNVn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00BE7606A689;
	Wed, 30 Dec 2026 08:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBhECNVn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A35491F000DB;
	Wed, 30 Dec 2026 08:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617785;
	bh=iEQhSe5WmbuSd6gKA2eNq/7xJiobDbh4u2GQ90c3pz0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=lBhECNVnyQFzaLQAw3vSahUGrppjIvuBf+Qu5W/+hLkaVLX0w1l2fFN30KGkgLRpi
	 XpC3WJyUMiWzQbTfdTOyXfy9SLw5Adgi6a2YfO8FifmXoLO9ToDH03ERjLMCZMPjHj
	 /zKpzmGoCd93DZZeErZeqpKLLaBc+ttM0K19oX0ZMFJeqYpAtzbkIZqoHNNIYMS+4O
	 SBTM/czySnEJf0D2cjieHUWOnXcu9hN1GKKOWgpKluzCK0CiGnX8eQ5HqAZRamP49t
	 f41QjoKDImjoz7cdFWSwz1ZmgZpo4ldtLvNP2rdCjLbneJYOtyb22zf1K/BDvfG+P1
	 uJiNm+ZCKm+Ww==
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
Subject: Re: [PATCH v1 4/7] mm/early_ioremap: check the mapping size before
 counting pages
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
In-Reply-To: <20261224202839.438231-5-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-5-tatashin@kernel.org>
Date: Wed, 30 Dec 2026 10:02:40 +0200
Message-Id: <179861776034.2345675.9769484159773129082.b4-review@b4>
X-Mailer: b4 0.16.1-dev

Hi Pasha,

> __early_ioremap() converts the rounded mapping size to an unsigned int
> page count before checking whether it fits in a fixmap slot. On a
> 64-bit kernel with 4 KiB pages, a page-aligned request for 16 TiB plus
> one page truncates to one page. The caller receives a non-NULL pointer
> but only the first page is mapped.

How realistic it is to get an early_ioremap() request for 16 TiB plus
one page?

> Check the original byte count against the space left in the slot after
> accounting for the offset into the first page. This bounds both the
> addition used to round up the mapping size and the resulting page count.
> Reuse the same slot limit as copy_from_early_mem().
> 
> Fixes: 9e5c33d7aeee ("mm: create generic early_ioremap() support")
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  mm/early_ioremap.c | 21 ++++++++-------------
>  1 file changed, 8 insertions(+), 13 deletions(-)

MM material? :)

-- 
Sincerely yours,
Mike.

