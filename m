Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050533;
	b=OPnsQSWyCCq4W/z3sEtlrke3ALRjtTZax+DYlVX0gu43W1voaajr7yFhPn8xpkh5sGNL
	 crcw/+s0ePIpRnMzGMBnCZ5M66N3hKGoIDQBd/HEHMUQUQw/0Dj1dq3H4hJQsE49BbbcJ
	 f600baE2A39Z1dKw5d85N74Of+WEaDalWHCIXcIeqOu//WbIVOSu1czA45UVlSzoctPMT
	 amnoGBh3SgXnqHhFbe61KS4FsOCmH8ABYJlmY/5YaN4l72ld50l4q9GKFs4EsQviW5z5g
	 TnqlTvyCDmcXqyxef3dVVLKLU+vAzkcBwIxxWXkbFHXbfJatAWbyQWeCwLtQt/LgQ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=N/2QW8MRWPS6kYum+Uu0aCsMOUutPXMcG6lpXv84Zn0=;
	b=nA8woYFFo/UQyM2K2liIVmZsq+Ic/MSunz+UhHrzRRd1gBP9/aW6AviPMfaYa2GgYIlm
	 tvZE9eHSsFf0Pror0zrwJ84E5JV9izLCYKMNmPy6vky5yERJ6eHVpypescbQrHO4s6ozL
	 zWm7K9eb00fVPY/cr/LyQqJn1Zt2xhuyMQRlokvEyT6kt6p2+11wLnA3nsfW3Pnq5vRAb
	 eC4WUadLJ/TJbBlZ6yYFw8mgrY+8pPd6VQHcMwMH+6NTM9ii0HVeO1xo11N2CuIU5hIsF
	 b5CWbI4Y0Amv0MzQ6HOlHLb+x7E0KdDmtXMzwhWiXASuy+HvUd7V7IR6OhR6w48tCoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CUsM1mj0;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D103E606A32E
	for <linux-arch@vger.kernel.org>; Mon, 30 Nov 2026 14:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D103E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CUsM1mj0
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c40aa03ded8so80743066b.2
        for <linux-arch@vger.kernel.org>; Mon, 30 Nov 2026 06:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796050531; x=1796655331; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N/2QW8MRWPS6kYum+Uu0aCsMOUutPXMcG6lpXv84Zn0=;
        b=CUsM1mj0aJYYJlr170+RyRU1R1om5BEWLo1EhxRBtQbYOMTelVGcehlnJIjdzFryd+
         zV0LE075ZRDPGZPTlHbTmOX97HEw4cEsbsdLiIPUhTW7IwxPDwbGQQKdqzabGtbxB3wz
         t2dcfBHhvARzH6ekWldPS1gHfLQe0v8hFTtReSV0mgohWGZQonDF/Z9eMkDdyqiUk9uY
         /CJcKYbgQ2BKnUqoQVffIgfGXGp5TpL8KIZSr451mrUVzG+PlYjs26mibRbCyCqkwa8/
         VHR4ZbaaPgm6TLNeTPYf0KHLCKgX804qh9gjzFmURujAfgd3hwnR2Xm3G5bl+y4GFfM6
         fTYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050531; x=1796655331;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/2QW8MRWPS6kYum+Uu0aCsMOUutPXMcG6lpXv84Zn0=;
        b=VmgBG60OZ/YK5yKbNf23lL3zA5UQwd78OUSwW/1hOu36GFCfSshK0bdYOc0M9dt+HT
         8Z1UGAG5BPVEtQCd+84D0NZYj3BNKCJpqADgU3LtiuYPnqfpwRL9pD0vnn21R/t+TNRw
         HGmxBisknogr93vASbk+OQIj1N2U04TSXQQgq6ReDBc6fzez1+3M2Qcg5RyP1btm/ayB
         RIbRrmhPkVRJbWVz2BWQz3BdiZ0DEUpcVsCGbKccDOFkp5Bld+lfG51qLKcX+X5R3ptJ
         3z50eqliN3ljxHCBf5F7YWjDYex5beAI6Gg/WSacYZ3kMsdKmpTYNgeS8uobYaf6YgGP
         tpPA==
X-Forwarded-Encrypted: i=1; AL+hErH0djcEhCqWhgz4dBD16lG1r32iX/u0Qk9bqAclUSZ4l5yrAb9ljysieaTyAp6bI++N7DTy8NfRPXKm@vger.kernel.org
X-Gm-Message-State: APuU4Z8t/X4T7oh8cRDTGnxlCI2HzWH1up2dYUASZyqR5Vp/YThkI4Rn
	XiXnW2ToxZPJvrim+i5FixrQkgQ6i+4AZwT3xIzR/tN5UeeUNyr9sF7iq8plpeX1yf6qFPZ8SSN
	JX0WIv8cKcsJGJ54EcQ==
X-Received: from ejbca20.prod.google.com ([2002:a17:906:a3d4:b0:c33:12e4:e7d0])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:1b1a:b0:c50:52b4:eb04 with SMTP id a640c23a62f3a-c513a99a675mr2654892966b.16.1796050530840;
 Mon, 30 Nov 2026 06:55:30 -0800 (PST)
Date: Mon, 30 Nov 2026 14:55:30 +0000
In-Reply-To: <avntYdLF2xvDh47A@kernel.org>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-3-tarunsahu@google.com>
 <DMRK0PU0VCN3.15F59WLOQ05P4@soleen.com> <avntYdLF2xvDh47A@kernel.org>
Message-ID: <9huzv75emkrh.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 02/19] kho: block: Record the entry size in the block header
From: tarunsahu@google.com
To: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
	David Matlack <dmatlack@google.com>, Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, 
	loganodell@google.com, arnd@arndb.de, dwmw2@infradead.org, 
	baolu.lu@linux.intel.com, Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, 
	alex@shazbot.org, gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, kvm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	skhawaja@google.com, sagis@google.com, linux-arch@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Mike Rapoport <rppt@kernel.org> writes:

> On Tue, Nov 10, 2026 at 08:10:32AM -0500, Pasha Tatashin wrote:
>> On Tue Nov 10, 2026 at 12:01 AM EST, Tarun Sahu wrote:
>> > Subsystems using the KHO Serialization Blocks framework currently do
>> > not record the serialized entry size in the block header. The entry size
>> > is only known to individual callers, which must track and store it in an
>> > owning serialized data structure. If a newer source kernel adds fields
>> > to an entry, the changed entry size breaks the stride when an older
>> > target kernel iterates over blocks.
>> >
>> > Add an entry_size field to struct kho_block_header_ser. On the outgoing
>> > side, record bs->entry_size into every block header during allocation.
>> > During restoration, derive the entry stride directly from the block
>> > header instead of relying on caller-supplied dimensions. The
>> > kho_block_set_init() interface remains unchanged. A zero entry size,
>> > or one that differs between blocks of a set, is rejected during
>> > restoration.
>> >
>> > This change modifies the serialized layout of struct kho_block_header_ser
>> > and shifts the offset of serialized entries within preserved blocks.
>> > Bump KHO_FDT_COMPATIBLE from kho-v4 to kho-v5 so that pre-v5 and post-v5
>> > kernels cleanly reject mismatched handover state during boot. Also
>> > update the stale compatible string example in the documentation.
>> >
>> > Suggested-by: Pratyush Yadav <pratyush@kernel.org>
>> > Signed-off-by: Tarun Sahu <tarunsahu@google.com>
>> > ---
>> >  include/linux/kho/abi/block.h          | 10 ++++----
>> >  include/linux/kho/abi/kexec_handover.h |  6 ++---
>> >  kernel/liveupdate/kho_block.c          | 32 +++++++++++++++++++++++---
>> >  3 files changed, 38 insertions(+), 10 deletions(-)
>> >
>> > diff --git a/include/linux/kho/abi/block.h b/include/linux/kho/abi/block.h
>> > index 36bdbaf9b3b8..a40b0906c821 100644
>> > --- a/include/linux/kho/abi/block.h
>> > +++ b/include/linux/kho/abi/block.h
>> > @@ -40,9 +40,10 @@
>> >  
>> >  /**
>> >   * struct kho_block_header_ser - Header for the serialized data block.
>> > - * @next:  Physical address of the next struct kho_block_header_ser.
>> > - * @count: The number of entries that immediately follow this header in the
>> > - *         memory block.
>> > + * @next:       Physical address of the next struct kho_block_header_ser.
>> > + * @count:      The number of entries that immediately follow this header in the
>> > + *              memory block.
>> > + * @entry_size: The size in bytes of each serialized entry in the block.
>> >   *
>> >   * This structure is located at the beginning of a block of physical memory
>> >   * preserved across a kexec. It provides the necessary metadata to interpret
>> > @@ -51,9 +52,10 @@
>> >  struct kho_block_header_ser {
>> >  	u64 next;
>> >  	u64 count;
>> > +	u64 entry_size;
>> >  };
>> >  
>> > -static_assert(sizeof(struct kho_block_header_ser) == 16);
>> > +static_assert(sizeof(struct kho_block_header_ser) == 24);
>> >  static_assert(!IS_ENABLED(CONFIG_64BIT) ||
>> >  	      __alignof__(struct kho_block_header_ser) == 8);
>> 
>> The above change goes away once my comment on the previous patch 
>> is addressed.
>> 
>> >  
>> > diff --git a/include/linux/kho/abi/kexec_handover.h b/include/linux/kho/abi/kexec_handover.h
>> > index 2f4fb9c63942..6f12f5037ea5 100644
>> > --- a/include/linux/kho/abi/kexec_handover.h
>> > +++ b/include/linux/kho/abi/kexec_handover.h
>> > @@ -41,7 +41,7 @@
>> >   *   restore the preserved data.::
>> >   *
>> >   *     / {
>> > - *         compatible = "kho-v3";
>> > + *         compatible = "kho-v5";
>> >   *
>> >   *         preserved-memory-map = <0x...>;
>> >   *
>> > @@ -62,7 +62,7 @@
>> >   *     };
>> >   *
>> >   *   Root KHO Node (/):
>> > - *     - compatible: "kho-v3"
>> > + *     - compatible: "kho-v5"
>> 
>> These are just examples, don't update them.
>> 
>> >   *
>> >   *       Identifies the overall KHO ABI version.
>> >   *
>> > @@ -90,7 +90,7 @@
>> >   */
>> >  
>> >  /* The compatible string for the KHO FDT root node. */
>> > -#define KHO_FDT_COMPATIBLE "kho-v4"
>> > +#define KHO_FDT_COMPATIBLE "kho-v5"
>> >  
>> >  /* The FDT property for the preserved memory map. */
>> >  #define KHO_FDT_MEMORY_MAP_PROP_NAME "preserved-memory-map"
>> > diff --git a/kernel/liveupdate/kho_block.c b/kernel/liveupdate/kho_block.c
>> > index 0d2a342ef422..9b148009085e 100644
>> > --- a/kernel/liveupdate/kho_block.c
>> > +++ b/kernel/liveupdate/kho_block.c
>> > @@ -16,6 +16,12 @@
>> >   * array of serialized entries. Multiple blocks are linked together via a
>> >   * physical pointer in the header, forming a linked list that can be easily
>> >   * traversed in both the current and the next kernel.
>> > + *
>> > + * Each block header also records the size of its entries. A newer kernel may
>> 
>> "newer kernel" does not make sense in the documentation comment, as any 
>> kernel can do that. I would suggest "outgoing kernel." 
>
> My understanding that here "newer" kernel refers to a newer kernel version
> rather than incoming or outgoing. So the docs should say something like
> "different kernel versions may have different size of the entry"

Yes, Mike, this suggestion is more clear. Ack.

~Tarun


>
>> By the way, in this series you use the terms "source" and "destination"
>> kernel, whereas traditionally we have used "outgoing" and "incoming."
>> While both conventions work, it would be preferable to maintain
>> consistency.
>
> -- 
> Sincerely yours,
> Mike.
