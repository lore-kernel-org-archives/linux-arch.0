Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797210506;
	b=v6FhF+0X6gcLyAdt+kxuJf9UaqLW2FrNgptjxg4mF1siH9qWg9AcK4sFworBp25TyFTo
	 Ef6GdBmxX/+OZouJvTLrfqjoVllwMXmGO1kIYIeRzIYZskszhLBdhApvL5XwIDVDFE7wn
	 xVNZKR92eXmh9e0fGN2dDRYzJ1f6GpOMUigjjsYSwB8ytn+OS7BHAClcfwVWsdJQUsrMP
	 1Egs6N/MpfzYIgz/kn1Qrml24zkPxlwPsWzkviW4AmwykTFJfdnNHvq7ytxvp1oypYDSj
	 2kB/MGsYGbTXmoZ5x8aYvPk4btcpHbVIxLbSGGwTmWkXfTG2jgzbrApxVSXe7G5LyxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210506;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MxTTgD740Ll3jtkmha1q/sJNfxRGHE6jUAfyfRQ5Q0k=;
	b=Oq++FttXIJbunbBwPDyMmpRtP/3NsvSSybTBEbYeMcuA0GNylhfHk4Ver51kN/BDzgM0
	 qQtKWfmdwA8FHZasa+Anpyr1OKsTI/W3CleUYmPL6rFX63EIm5WYZuethAf5tFWvwVTn7
	 F9U+CCmswdp0Nosl2ZkORMJpcMOt9ZbsOk2lpkHNOtHNTYqzRYufFTPQgToklShi/XpS9
	 do/LaNS/cELHVvStXp3k40hAhOCyhG0NC1MtA4Ph6G48FRNMlMofeu2rZ1iivVqth13sF
	 hVlay7oSckAI24vFY67hRdCJ9V+2OcPi58ohWj9Yg9ihUC1iQpJ57wQhzJiMjyj8eXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMkP9+yK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF69B606A31D;
	Mon, 14 Dec 2026 01:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMkP9+yK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 346181F00936;
	Mon, 14 Dec 2026 01:08:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797210506;
	bh=MxTTgD740Ll3jtkmha1q/sJNfxRGHE6jUAfyfRQ5Q0k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XMkP9+yKkF2AEXTKbsVEG7vRdy4hJcFvshb41MMfDhScX0CyCKYRHyMl2S0esSXBq
	 CWcBQeY2es3AnNdxxs67/dNx26eL6+nCNJ0GoaOgRTsEH3Q+C5rEnei1ubFhcUhWCB
	 rOiatT2QUXKI3uemR5AdTbpaPF8RyjN196cqQ09fzHqNWIWgbkZYOVyZQ6jkDKJG2y
	 CoNvpiK5fAEL1IkIjCp5J3glo4WemvskamVGbSGDPt1DVRYxOQV3nXy/XYazew+/Wv
	 jsdaQ1ievG6cyHbc2UtgMC4j7GSbUYfYRxWKTa0TgeqipP5EWzoIp5ExRJrnerSR8A
	 Z19yToTlV0XXg==
Date: Sun, 13 Dec 2026 17:08:25 -0800
From: Wei Liu <wei.liu@kernel.org>
To: Magnus Kulke <magnuskulke@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, Wei Liu <liuwe@microsoft.com>,
	"K. Y. Srinivasan" <kys@microsoft.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Mukesh R <mrathor@linux.microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Magnus Kulke <magnuskulke@microsoft.com>,
	Anirudh Rayabharam <Anirudh.Rayabharam@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	linux-kernel@vger.kernel.org,
	Souradeep Chakrabarti <schakrabarti@microsoft.com>,
	Long Li <longli@microsoft.com>, Dexuan Cui <decui@microsoft.com>,
	Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org
Subject: Re: [PATCH v5] mshv: remove deposited pages from direct map
Message-ID: <20261214010825.GA2764453@liuwe-devbox-debian-v2.local>
References: <20261103152416.404545-1-magnuskulke@linux.microsoft.com>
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
In-Reply-To: <20261103152416.404545-1-magnuskulke@linux.microsoft.com>

On Tue, Nov 03, 2026 at 04:24:16PM +0100, Magnus Kulke wrote:
> hv_call_deposit_pages() donates pages (deposit) to hypervisor for L2
> guest on L1VH systems via HVCALL_DEPOSIT_MEMORY. The hypervisor takes
> ownership of those pages and per contract revokes root partition
> access to them, raising a #GP on access from the L1VH root partition.
> 
> However, the pages remain mapped in the kernel direct map, so kernel
> code may still access them even though the hypervisor has revoked
> access.
> 
> Helpers such as "load_unaligned_zeropad()" deliberately read past the
> end of a buffer and across page boundaries. A read into an unmapped
> page is tolerated and triggers a #PF, for which the kernel executes
> a fixup in the exception table.
> 
> If such a call steps into a page that has been deposited, the access
> raises a #GP by the hypervisor from which the above handler cannot
> recover and the kernel panics:
> 
>   Oops: general protection fault, maybe for address 0xff1100941a3dfffc
>   RIP: 0010:csum_partial+0xe5/0x110
> 
> This condition will appear on L1VH system that have created L2
> partitions (and hence deposited pages) and exercise networking code
> paths such as csum_partial() can trigger this condition when a buffer
> ends close to a page boundary (e.g fffc in the above example).
> 
> The fix is to remove the deposited pages from the direct map before
> they are passed to the hypervisor, and restore them when the hypervisor
> returns them again.
> 
> We want to avoid flushing the TLB in the loop, so we use
> set_direct_map_invalid_noflush() when marking a deposited page invalid
> and flush the affected page ranges in one go ourselves. In the opposite
> direction this is not required:
> 
>   > If a paging-structure entry is modified to change the P flag from
>   > 0 to 1, no invalidation is necessary. This is because no TLB entry
>   > or paging-structure cache entry is created with information from a
>   > paging-structure entry in which the P flag is 0.
> 
> (Intel SDM Vol. 3, 4.10.4.3)
> 
> Signed-off-by: Magnus Kulke <magnuskulke@linux.microsoft.com>
> 
> Changes since v4:
> 
> - Adjusted for set_direct_map_{default,invalid}_noflush() signature
>   changes
> - Stop direct-map removal at first failure, restore/free supplied
>   pages within the helper
> - Leak only pages that cannot be restored
> - Extract contiguous pfn-run detection into helper
> 
> Changes since v3:
> 
> - Batch contiguous pages in the restore path
> - Adjusted comment about failure modes
> 
> Changes since v2:
> - Checkpatch format fix
> 
> Changes since RFC:
> - Handle direct-map restoration failures without returning unmapped
>   pages to the allocator.
> - Move freeing of withdrawn pages into the restoration helper.
> ---
>  drivers/hv/hv_proc.c           | 112 +++++++++++++++++++++++++++++++--
>  drivers/hv/mshv_root_hv_call.c |   4 +-
>  include/asm-generic/mshyperv.h |   4 ++
>  3 files changed, 112 insertions(+), 8 deletions(-)

Queued to hyperv-next.
