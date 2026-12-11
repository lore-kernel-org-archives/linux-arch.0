Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950761;
	b=qJcQQos4vfHZr9baPz0k4h6iLDJRd6F4KpN+iSq8k4rreWzGCY1Vwt3tdA/hg7NIJyVy
	 2sxkEMIpDrkqOcqVjI4S1MNngBpkhfGY7DFZBVMO1AupATdX3TjuK05O2fZko9dTIuBlm
	 QDdKrkmG7D0BLN485Oh3VTM5xZJzx1C4iZ/J9j5wKkUrdmPapFMgvtQU+cx0gz7DG+9IO
	 t6gDOHzIf2hyBSP4GQrY0/HSDsb7QoJP/L/1NrTbXncTE+tY+TQWdIZBlBNjVivtKei7l
	 gqLmXFo05P0tBwa7uNdMOr3tcWSFIuANHyCJqpORRX9J2A+BWyS4VAjM4RP+q43ATBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950761;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=EsSfF1a+J/RyL3XFjpVdTij5VwL4YAU3rqzHrKJSajo=;
	b=Us2MJU/DxgxgIKrOhuk22aYCrTeyuJ0YXqGGvRjaJgfIyqlH5GMIkLdUfVn97Y1Pa0GT
	 ru8JhY0zIdHlH+rRGObuj5MULF30mS2ah4r+9itF6Zd59d3L8qvG+ZLDUyCfkGZnRQ6kr
	 lD8ER4F+YgS647IOQ5fKu+CSpPDy5KfV2At/Byv/v7LshyyfAdSG5MdoufRXHytemDvtE
	 eaj84Ulo2AZ1P4O7HZu+Pe3ciKwfzO3JNODUiCn/h+MIcfBpKqt/XSTbJxULPYN/grr42
	 Y3ddkOKq1FRsMOX7i8HhbdUdB/GAluKmPFWbdq5YgIr6thx9Yg2WICBUokKlL8k+MOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="i/DDDvtV";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32B78606A335;
	Fri, 11 Dec 2026 00:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B78606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=i/DDDvtV
Received: from [192.168.0.88] (192-184-212-33.fiber.dynamic.sonic.net [192.184.212.33])
	by linux.microsoft.com (Postfix) with ESMTPSA id 0191620B7167;
	Thu, 10 Dec 2026 16:59:15 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 0191620B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796950756;
	bh=EsSfF1a+J/RyL3XFjpVdTij5VwL4YAU3rqzHrKJSajo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=i/DDDvtV2aPXG0YNOb71cuG1AAGRkP7ztURGprUww2K92slxuOIctS5Vdw3+bueCp
	 zlNO1Nt8cUkTbrX2tGCoVhOXLTBTBLJ44qgAml3uj78i8csGbbniw2ze4ovAt3nX4H
	 n71Vlalyl6jzfiBNlENG7kS1USsAmeV2zEltUNfI=
Message-ID: <5c302436-fc98-75c0-1a31-8da7815333b7@linux.microsoft.com>
Date: Thu, 10 Dec 2026 16:59:19 -0800
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.13.1
Subject: Re: [PATCH V4 5/5] x86/hyperv: Implement root partition IOMMU kernel
 only driver
Content-Language: en-US
To: Jacob Pan <jacob.pan@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org,
 iommu@lists.linux.dev, linux-arch@vger.kernel.org, jgg@nvidia.com,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
 dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, joro@8bytes.org,
 will@kernel.org, robin.murphy@arm.com, arnd@arndb.de
References: <20261105020106.3496339-1-mrathor@linux.microsoft.com>
 <20261105020106.3496339-6-mrathor@linux.microsoft.com>
 <20261110221905.000009e2@linux.microsoft.com>
 <61a85f4b-b2c9-1b31-b978-318d5c2b86b3@linux.microsoft.com>
 <20261210164336.00001c6c@linux.microsoft.com>
From: Mukesh R <mrathor@linux.microsoft.com>
In-Reply-To: <20261210164336.00001c6c@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 16:43, Jacob Pan wrote:
> Hi Mukesh,
> 
> On Wed, 9 Dec 2026 17:49:21 -0800
> Mukesh R <mrathor@linux.microsoft.com> wrote:
> 
>>>> +static int hv_iommu_map_pages(struct iommu_domain *immdom, ulong
>>>> iova,
>>>> +			      phys_addr_t paddr, size_t pgsize,
>>>> size_t pgcount,
>>>> +			      int prot, gfp_t gfp, size_t *mapped)
>>>> +{
>>>> +	u32 map_flags;
>>>> +	int ret;
>>>> +	u64 status = 0;
>>>> +	ulong npages, sav_iova = iova, done = 0;
>>>> +	struct hv_iommu_domain *hvdom = to_hv_domain(immdom);
>>>> +	size_t size = pgsize * pgcount;
>>>> +
>>>> +	map_flags = HV_MAP_GPA_READABLE;	/* required */
>>> Why required? If the core asks for write-only, this still grant read
>>> access? VT-d S2 PTE has separate R W bits.
>>
>> Hypervisor will fail the mapping hypercall if this is not set.
>>
>>> Maybe reject write-only if mshv cannot handle it.
>>> if ((prot & IOMMU_WRITE) && !(prot & IOMMU_READ))
>>>       return -EINVAL;
>>
>> That would require urgent addressing of the iommu core to pass R.
>> But, in general, if entry is writable, read has to be ok imo...
>> so i agree with hyp team that this should be ok.
> Actually, I think adding R=1 permission does not further violate DMA API
> expectations in that S1 PTE (when used for paging domain) has only 1
> bit for R/W, when write permission is given, read is already allowed by
> the HW. See vt-d spec 3.6.1 Access Rights, AMD v2 has similar rules
> Maybe just add the above as a comment.
> 
> Thanks,
> Jacob

Ok, will do. Thanks.

Also, this is old code from 5.x days being carried forward. I saw that
there is also a HV_MAP_GPA_NO_ACCESS that hyp accepts, so I'll rework
the prot assignment a bit (no pun intended).

Thanks,
-Mukesh
