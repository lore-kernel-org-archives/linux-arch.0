Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054951;
	b=Mw3lRCudrHrJhywWVLh32NtKNAa63r275xDp/y2zwZGpyW8C+OBTpDCkL/ThiYkCF1ZG
	 7hT2KYIDK3Cfg9u7R3VmVynhLQ3E6pOiMaCbrRAXA80pDvExUVv7DvYPXnmQDuY4qeyqg
	 ZsDFK6tykQsm9YNdV343FF3CA0pB9MsTXchgLV/EN4YVHHFIoLcSR/LW8cY0w7j/1v3Lj
	 L5ij9KFANPrz8BmkV9OFdoxwSU1zjAB0rEuiDo0Le2rik8sj+QBLQR9oG9rHnJaAgg505
	 aieUZerf1+kjGY94BCRQ3sTwIXfgtJXFpzxn4JQSf1jTayCKMYQQIxV2oV/5eTG7usQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ng7JKT+d7LhusyfuKZG7g7vIxpAUFYCcvWTENnG9jvA=;
	b=SgtqOV/kKEP7O64Az+iFdPJLJu4O6Cw76cjHApoSuXt+RSwQGVjkesMBIDsLW87VQ+Kb
	 oohIK2jYdscOaNmWXjQAuUt9xICxsPYrQ3vCMtCBfxxfjz/zSHBeQUiMe1WsW8SlhX7Xl
	 cIgq4rCdb9Grs9SJLeRVrgRgUHObapcVTAxpAVQjw4TyeL6HKw4WNLMDj3fc5gjWjHCrT
	 vV3U6/zB04zd1RJMUSlnofxym14TAN+srjl7HpT5+0leo+5B/BQvW3CnJ0XIVHwxH+5gk
	 aN67gA0I6/ofdwdi1WnRMr32LNfJYlwzHJHOhcbnseJ8II2q8HktyTwHnCF9b68/ELw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HF9qHeCX;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512A2606A320
	for <linux-arch@vger.kernel.org>; Mon, 30 Nov 2026 16:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 512A2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HF9qHeCX
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c508bafaddfso816111866b.1
        for <linux-arch@vger.kernel.org>; Mon, 30 Nov 2026 08:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054948; x=1796659748; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ng7JKT+d7LhusyfuKZG7g7vIxpAUFYCcvWTENnG9jvA=;
        b=HF9qHeCXL2GiLm7IFKri7p47HSsWAeYafBpueK5THu9Yps3nMTL3YisMg7qj2wCkcU
         kExyfsW+bfZbvjDC/49nOVkINHy9KQuqwCQlAxugqakbCl847DthpZmlxSC50wW2j+4r
         bKb7+iOthXcHRLq37omP6ZQ0h2C04MIqQyzSyodOzowGV3WCQTKu8fqDleBDcjDN3QgE
         tcOKWHSKm+bECEIToQrweb9z2gd52UpLrL6qDjpB3erMjHdrCjsMkEX1sPGPZ4jSw4Bs
         FImXiy8/74364juKRc7uEB8sHuoKlMiLrsezo4rBLCBGHFysX+vUGV51PqxBR3TiZlnD
         U1pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054948; x=1796659748;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ng7JKT+d7LhusyfuKZG7g7vIxpAUFYCcvWTENnG9jvA=;
        b=jD0eRwexP3vRj9hzjZp4Rwpw32Q2cKsYwq6+GNTQtXP8bpTFcc839mc8k8YQXORkVn
         uWS20oPzHQHybzVnW2HxZ5s5hjIKA9JTrCoyLnHsDL7hOXPIpnVcd9+ITUO5Z7pq58fD
         PJ5iSdKrMxRL9q/f9bdCXCZY8qGHwwm9ea+S3JT0Z/gcWyuQ/fLUUEFl4yNEMMa3MRKP
         pc5UGyQXufTJMphB2QsAfgWxyWEW+jbK3ZTyEb8l/hGYVPSy3/vHpS5LOHEmlnqETRwO
         4EaQ4wwVxgYJq8ScfGfE5VVx9uvi0A4eQfOrUuFkt4MVvQVYtbJptVm8M2YHFi+QOaqg
         YNMA==
X-Forwarded-Encrypted: i=1; AL+hErEA8HIot3vmqKbrlv5yceyC8JEi2FLsUDAjpRTigGCKOEAcjkjvDw81Dh/sstID1cXfi1pwPlKEJC4m@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ogd9v76acjd95Ob6k4/9efWuNIzaSN0SM+euzG5wjMdUic81A
	UTXrAQ7ozAEwkxwwH/pmL2O4b0vhFtVKPZvjzBWizTeGtiSbxxTwje10q6ZEQNUBDSKS/4u7Swn
	7A3mzEYm77TO8DMteLg==
X-Received: from ejzr19.prod.google.com ([2002:a17:906:c293:b0:c3f:8199:7182])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:17c9:b0:c46:7ec3:fde7 with SMTP id a640c23a62f3a-c513a8920damr2165728166b.31.1796054947137;
 Mon, 30 Nov 2026 08:09:07 -0800 (PST)
Date: Mon, 30 Nov 2026 16:09:06 +0000
In-Reply-To: <2vxzh5h3wjv8.fsf@kernel.org>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-8-tarunsahu@google.com>
 <2vxzh5h3wjv8.fsf@kernel.org>
Message-ID: <9huzpkvmmhct.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 07/19] kho: vmalloc: Add the feature header
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, 
	maz@kernel.org, will@kernel.org, David Matlack <dmatlack@google.com>, 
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

> On Tue, Nov 10 2026, Tarun Sahu wrote:
>
>> Register struct kho_vmalloc with the KHO serialization feature header
>> mechanism to allow future additive fields or feature extensions without
>> breaking live update ABI compatibility.
>>
>> Add DECLARE_KHO_SER(kho_vmalloc, 16, 0, 0) to register the 16-byte
>> structure with 0 required and 0 optional features. Update function
>> prototypes in include/linux/kexec_handover.h to take
>> DECLARE_KHO_SER_HDR(kho_vmalloc, *fhdr) parameters, documenting which
>> registered structure the feature header belongs to while enforcing
>> compile-time type verification.
>>
>> In kho_preserve_vmalloc(), initialize the feature header with
>> kho_ser_init() and access the payload fields via kho_ser_payload().
>> In kho_restore_vmalloc(), validate incoming required features with
>> kho_ser_validate() and access payload fields via kho_ser_payload().
>> In kho_unpreserve_vmalloc(), access payload fields via kho_ser_payload().
>> The chunk page format and traversal remain unchanged.
>>
>> Update memfd_luo and test_kho to pass typed feature header pointers
>> and use kho_ser_size() for allocation sizing.
>>
>> Signed-off-by: Tarun Sahu <tarunsahu@google.com>
> [...]
>> diff --git a/include/linux/kho/abi/memfd.h b/include/linux/kho/abi/memfd.h
>> index 7b49dd6d7e2a..b0597c438973 100644
>> --- a/include/linux/kho/abi/memfd.h
>> +++ b/include/linux/kho/abi/memfd.h
>> @@ -80,9 +80,9 @@ static_assert(!IS_ENABLED(CONFIG_64BIT) ||
>>   * @seals:     The seals present on the memfd. The seals are uABI so it is safe
>>   *             to directly use them in the ABI.
>>   * @flags:     Flags for the file. Unused flag bits must be set to 0.
>> - * @nr_folios: Number of folios in the folios array.
>> - * @folios:    Pointer to KHO vmalloc descriptor for the array of
>> - *             struct memfd_luo_folio_ser.
>> + * @nr_folios:   Number of folios in the folios array.
>> + * @folios_fhdr: Pointer to KHO vmalloc descriptor for the array of
>> + *               struct memfd_luo_folio_ser.
>>   */
>>  struct memfd_luo_ser {
>>  	u64 pos;
>> @@ -90,7 +90,7 @@ struct memfd_luo_ser {
>>  	u32 seals;
>>  	u32 flags;
>>  	u64 nr_folios;
>> -	DECLARE_KHOSER_PTR(folios, struct kho_vmalloc *);
>> +	DECLARE_KHOSER_PTR(folios_fhdr, DECLARE_KHO_SER_HDR(kho_vmalloc, *));
>
> This doesn't _only_ point to the feature header. It points to the
> vmalloc buffer of of folios, conceptually. So it should be called
> "folios". Reading folios_fhdr everywhere is super confusing and hard to
> read. Users of KHO vmalloc should be pointing to the KHO malloc
> serialization structure, not to its headers or so on.
>
> The feature header is an implementation detail of kho_vmalloc (same for
> others). It should not be visible to its callers.


Sounds good to me.
>
>>  };
>>  
>>  static_assert(sizeof(struct memfd_luo_ser) == 40);
>> diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
>> index 641a3b4c88fb..6e428df717cc 100644
>> --- a/kernel/liveupdate/kexec_handover.c
>> +++ b/kernel/liveupdate/kexec_handover.c
>> @@ -1378,20 +1378,20 @@ static void kho_vmalloc_unpreserve_chunk(struct kho_vmalloc_chunk *chunk,
>>  /**
>>   * kho_preserve_vmalloc - preserve memory allocated with vmalloc() across kexec
>>   * @ptr: pointer to the area in vmalloc address space
>> - * @preservation: placeholder for preservation metadata
>> + * @fhdr:         placeholder for preservation metadata
>>   *
>>   * Instructs KHO to preserve the area in vmalloc address space at @ptr. The
>>   * physical pages mapped at @ptr will be preserved and on successful return
>> - * @preservation will hold the physical address of a structure that describes
>> - * the preservation.
>> + * @fhdr will hold the preservation metadata.
>>   *
>>   * NOTE: The memory allocated with vmalloc_node() variants cannot be reliably
>>   * restored on the same node
>>   *
>>   * Return: 0 on success, error code on failure
>>   */
>> -int kho_preserve_vmalloc(void *ptr, struct kho_vmalloc *preservation)
>> +int kho_preserve_vmalloc(void *ptr, DECLARE_KHO_SER_HDR(kho_vmalloc, *fhdr))
>>  {
>> +	struct kho_vmalloc *vmalloc_ser;
>>  	struct kho_vmalloc_chunk *chunk;
>>  	struct vm_struct *vm = find_vm_area(ptr);
>>  	unsigned int order, flags, nr_contig_pages;
>> @@ -1404,13 +1404,18 @@ int kho_preserve_vmalloc(void *ptr, struct kho_vmalloc *preservation)
>>  	if (vm->flags & ~KHO_VMALLOC_SUPPORTED_FLAGS)
>>  		return -EOPNOTSUPP;
>>  
>> +	kho_ser_init(fhdr, kho_vmalloc);
>> +
>> +	vmalloc_ser = kho_ser_payload(fhdr, kho_vmalloc);
>> +
>>  	flags = vmalloc_flags_to_kho(vm->flags);
>>  	order = get_vm_area_page_order(vm);
>> +	vmalloc_ser->order = order;
>
> Nit: Why is this moving around? Seems like a stray change.
>
> Also, renaming preservation to vmalloc_ser adds a lot of noise to your
> diff. Perhaps keep it as-is for now?

I tried to make it clear that each structure is serialized individually.
like every *_ser comes with a hdr.

>>  
>>  	chunk = new_vmalloc_chunk(NULL);
>>  	if (!chunk)
>>  		return -ENOMEM;
>> -	KHOSER_STORE_PTR(preservation->first, chunk);
>> +	KHOSER_STORE_PTR(vmalloc_ser->first, chunk);
>>  
>>  	nr_contig_pages = (1 << order);
>>  	for (int i = 0; i < vm->nr_pages; i += nr_contig_pages) {
> [...]
>
> -- 
> Regards,
> Pratyush Yadav
