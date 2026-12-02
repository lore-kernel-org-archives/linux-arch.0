Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200373;
	b=mqVsfPONe8PCKMXD3QH0oYO/u6wsmx5rftlNABXaiA61SFK+scv4/XS3hqfqIwUY1L6T
	 Bj5Pa694j5vHrgopIOmXVU94xBUrKuEfFqAof7APua/W591dkhEF9fNnX12MAtz6rH+hU
	 E0jMqvT3Gju+NcEVp8yS9o9/vhXh7fdZE+nSC2VXqxhTWmHR0fmISUgQHMJa2MLnUsFiP
	 jrkOJDYOfEX52e7Xd2E6KaxygGwFKTbRio8u8exHJQ7q+r9vd9ZhBsu/Jx6uE32csi73d
	 j4D1Wuum/4iY6YEr7P0IYXYXcuKPTAcYgPgRcRzj5K9ti2ach52OdlnIvipTmjVw2lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=kpsSYU0K8zEDXvoeBsIeQZieWyIbBMD35jFmVCJ9P6w=;
	b=gNBISxbmZ/3K16fg9N0xqjtiQEVqNH7xvmz6zP5iHhNJRwpBtHMDaA8tjHn7zBRZMKxs
	 o2Ws2+J49aJ6oYqVdQqWEiZOlJBUTmPtexdl9yB8+HpM559r9ebDzostjRprTWe/tK3Ni
	 HJETGPd9DZH9XuGJtsjI2P1My9dv/1WpyxkVKgdzfdyWo01KvWnyXZQ28s1NUwAbGJt0I
	 NJvZu4MXgKXq0ON9WauZ/rC3EYjEerFvFK6sZbH0S6vLbUKyM9MMI0suK7epwblv23Z56
	 9PxIR3Ig3w7hp5yKiBT5omOIgY3mOOmBfxXj6H/fFMUsOykNq/BWZyS5dPw8K8scZRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="fmqfBAq/";
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA233606A327
	for <linux-arch@vger.kernel.org>; Wed,  2 Dec 2026 08:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA233606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fmqfBAq/
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c508f61e492so933933366b.2
        for <linux-arch@vger.kernel.org>; Wed, 02 Dec 2026 00:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796200371; x=1796805171; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kpsSYU0K8zEDXvoeBsIeQZieWyIbBMD35jFmVCJ9P6w=;
        b=fmqfBAq/lFlkNqZZREW87ZRwGNdJ/3opgoQWc0i/4EIs4StZRAidXe+7oEodeeVvOs
         JDnAfOL9TTsm1CaBNLnWCCOteQiG6CF1ZnjEfLhXzDGLQ//G57qN/g9974LZ+7dQgBBn
         wE9yt8DOyKpYKxp76jxgZtftEs1pE1tm/ZdhX2DS9yifDTl5ZGKG/IQCaI5pf5wbnmrZ
         UlE7O6RDfrEYL3U1DuIz0zqvHJC7O2hJZha6uY+HYXSCX7k3Vnkg/3g3a0Z2BeatJS8y
         6NQdStRWxTMPRU6mksdcdU0NiOavDIPgwWG/XaqYi2EPe0mMQPnoLFZrRP6KPZPGw6uL
         ikTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200371; x=1796805171;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kpsSYU0K8zEDXvoeBsIeQZieWyIbBMD35jFmVCJ9P6w=;
        b=NQaIgYrFukDKElrM9wyX8keJQ55lRFS+iBvqF57REEYrDRvfQpEszMOEshujFd7Pxq
         bXLII8Qaya1CdmxEhdkT8YacNWW2PL4TV4WyxCHMzbcJnEun3ENauQPeK3jmAgfk2K8H
         VJ8G6Er6UZRdo6v6907LBP/OWzpEgcZa1K9ZWKqZdhr7EriQ2kblQagkycE0B9uHKSQT
         I6doko7S9MhZluoKYIN4sKtmDjWg06ZbSxOZ207Sz62lzXhXNEvxRfW5oaPMXII28VG2
         XrrTfgTJuncTgCcxPEa9uvW7IdrB23fxG5I5WdvIObhvg19uh/ZT2J9xoyzX9ptWpTEu
         NYqA==
X-Forwarded-Encrypted: i=1; AL+hErFIbXhlGUK4d/wRsiqF5QF2PepZGFrdUVLKllhefEXLHMNz01IJrdyTsbFNZHPX1OOIlpzMPIbDKazj@vger.kernel.org
X-Gm-Message-State: APuU4Z9EO3ZobYZ59Ghhu/JDShdeN+iwl0HGHBke5XXskEGhOcwdmttO
	uZL40kv96ZeOB9pqmkJcQz+NJFGL11GKd9yLHoWecDPx+dCZC0iiAzfOkuxTQ33rPBg3SxrV8OH
	VfPkdeIlO9evI3svIpQ==
X-Received: from ejq13-n2.prod.google.com ([2002:a17:906:418d:20b0:c50:db6d:bc64])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:6ea8:b0:c51:3bde:bfd0 with SMTP id a640c23a62f3a-c513bdec070mr3323425266b.47.1796200370925;
 Wed, 02 Dec 2026 00:32:50 -0800 (PST)
Date: Wed, 02 Dec 2026 08:32:50 +0000
In-Reply-To: <2vxzcxrrwjsv.fsf@kernel.org>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-9-tarunsahu@google.com>
 <DMRP21FATCC0.ARAURXWV85JP@google.com> <9huzse13pxhq.fsf@tarunix.c.googlers.com>
 <2vxzcxrrwjsv.fsf@kernel.org>
Message-ID: <9huzse0g3wwd.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 08/19] kho: block: Add the feature header to blocks
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: David Matlack <dmatlack@google.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
	Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, loganodell@google.com, 
	arnd@arndb.de, dwmw2@infradead.org, baolu.lu@linux.intel.com, 
	Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, alex@shazbot.org, 
	gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, kvm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	skhawaja@google.com, sagis@google.com, linux-arch@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Pratyush Yadav <pratyush@kernel.org> writes:

> On Sat, Nov 14 2026, tarunsahu@google.com wrote:
>
>> "David Matlack" <dmatlack@google.com> writes:
>>
>>> On Tue Nov 10, 2026 at 5:01 AM UTC, Tarun Sahu wrote:
>>>> Precede struct kho_block_header_ser with struct kho_ser_hdr using
>>>> DECLARE_KHO_SER. Each block in a block set starts with struct
>>>> kho_ser_hdr followed by struct kho_block_header_ser. Serialized entries
>>>> start immediately after the header payload at offset fhdr->size.
>>>
>>> This adds a feature header to every block in the set, but the layout it
>>> describes is a property of the whole set: all blocks are written by the
>>> same kernel with the same header.
>>>
>>> Blocks are only ever added and removed at the tail, so the head block
>>> is stable for the lifetime of the set. I'd put a single set-wide
>>> header in the first block only, e.g. a struct kho_block_set_ser with
>>> its own feature header, and keep the per-block header to next and
>>> count.
>>>
>>> entry_size (added in patch 2) is another set-wide property that belongs
>>> there. All blocks in a set have the same entry size, so recording it in
>>> every block is redundant, and restore has to check that the copies
>>> agree.
>>>
>>
>> Yes, adding a ser_hdr to each block_header is unnecessary and also cause
>> 8 bytes to get added to every block. This can be solved like you said by
>> adding it only to the first block. But this will make number of entries
>> in block[0] to be less than blocks 1..N. I am not sure if that is
>> acceptable but if it can be then we can avoid adding ser_hdr to each
>> block. Same for entry_size which can be moved to the first block only
>> like you suggested part of struct kho_block_set_ser.
>
> I think it is simpler to do as kho_vmalloc does and just have a separate
> out-of-band structure to hold all the metadata.


Right, I will implement this in v5. Thanks
>
> [...]
>
> -- 
> Regards,
> Pratyush Yadav
