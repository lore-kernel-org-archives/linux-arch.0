Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372179;
	b=1w3xahYKNiwQvMHyzgBrcXKOMd3YqWQmLScTj5ULqFtHfG0P9xb20SYbYYow/d1dYzDT
	 z8j62dK5/YB7UkWDIuihoXUyBAERRy0ZgfNFjmd70YiBuDuzSNaK1N3QfbHzacsNiyQzw
	 fZ+GRfTSpWnSrwJFnNggdj4mvM3TzyF+CEkB+hSJlo3Nr+/ZkUeR7GmWVRh99hlnrZnIu
	 DigkdxfswBTL9vJ1Jo9rArZvJS8Bj7uYvrZdZgEhv0HhaO028Z/R4S29BRYCKNEoqG1wb
	 SzO5krZsdI9fgSAg/UMVqSmqtcxppSLwJrznxeezuFkYgqSFCoXHlfkjgPfH/kH3oBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372179;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=B6BQFQYYflx97AGSpGC61a+Gs0lBadYj7TMSjjpHcyg=;
	b=C92XixcEE/oxBVl3vLOcNrN4NMhPHkVePUVfXc6SOjEGv9bhOzWL64oV1loinD7munP8
	 0LioLh4/RqA9zJx06wtEF2RPskeIuT0Pkmg2ddnMp6DKTY5fxP1nUzBWa5sKwYfNT8vLa
	 J+d7dDBkfLJT4EyMFuA+S8LQG0O9sKY3Oqa45rco1hzflkcx9Ncj5r8ig8CEKbEHYh9B0
	 C/gLPCsiKPEoX+28eT+KRJACkdYnrdCzd0Hb1R28UixsrrVQeHZhDfGfemw4VQsKNFSPY
	 TZTf9pFPEofbgbCqx4hvD1+U1vljy/Sm9Hmp73II9UxWtsrnvWSmOhL6u6JmocJICeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=obtvUMjF;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B645606A31D;
	Tue, 15 Dec 2026 22:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B645606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=obtvUMjF
Received: from localhost (unknown [4.194.122.144])
	by linux.microsoft.com (Postfix) with ESMTPSA id 3CAD120B716D;
	Tue, 15 Dec 2026 14:02:43 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 3CAD120B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797372172;
	bh=B6BQFQYYflx97AGSpGC61a+Gs0lBadYj7TMSjjpHcyg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=obtvUMjFuQAwHEg1K2p85kHAtn70UAGbGi9yX+qxmVDdCJRI08k4Qo5n2w768tTod
	 e+A/lY7uimCiStVkjd13Tlf+BtCCh5kWojnBkYwuTWOu9FddU2zLuEWmJ7Ndxd/Jpc
	 2QNsIIkDMkvpNWuMrXXVn7k38U5pwHaExBL+CtOA=
Date: Tue, 15 Dec 2026 14:02:46 -0800
From: Jacob Pan <jacob.pan@linux.microsoft.com>
To: Yu Zhang <zhangyu1@linux.microsoft.com>
Cc: Mukesh R <mrathor@linux.microsoft.com>, linux-hyperv@vger.kernel.org,
 linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
 linux-arch@vger.kernel.org, jgg@nvidia.com, haiyangz@microsoft.com,
 wei.liu@kernel.org, decui@microsoft.com, tglx@kernel.org, mingo@redhat.com,
 bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, arnd@arndb.de,
 jacob.pan@linux.microsoft.com
Subject: Re: [PATCH V5 5/5] x86/hyperv: Implement root partition IOMMU
 kernel only driver
Message-ID: <20261215140246.000071c8@linux.microsoft.com>
In-Reply-To: <s6ozyck3wnksjtolipiy43rzwj5kfeeexpn6xp2mbxv5rpcbyh@tls4jkrqdq2l>
References: <20261211014556.972667-1-mrathor@linux.microsoft.com>
	<20261211014556.972667-6-mrathor@linux.microsoft.com>
	<h3sn6752hs7sszg4g25e3k2iwnrlkxslzjp7v4irshbx3xin3r@rx5eillllrtr>
	<000725f0-8312-928c-f16a-290df1790f30@linux.microsoft.com>
	<s6ozyck3wnksjtolipiy43rzwj5kfeeexpn6xp2mbxv5rpcbyh@tls4jkrqdq2l>
Organization: LSG
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi Yu,

On Tue, 15 Dec 2026 18:17:27 +0800
Yu Zhang <zhangyu1@linux.microsoft.com> wrote:

> > > And for AMD platforms, amd_iommu_detect() only checks the ACPI
> > > IVRS table without probing its registers, so  "amd_iommu=off"
> > > may be useful - but still not kinda annoying.
> > > Could we instead write:
> > >       pci_swiotlb_detect();
> > >       if (hv_root_partition()) {
> > >           hv_root_iommu_detect();
> > >       } else {
> > >           gart_iommu_hole_init();
> > >           amd_iommu_detect();
> > >           detect_intel_iommu();
> > >       }
> > >       swiotlb_init(x86_swiotlb_enable, x86_swiotlb_flags);
> > > This can remove the need for the cmdline workaround in below
> > > Kconfig.  
> > 
> > It is a suggestion to avoid any unnecessary processing.
> >   
> 
> Avoiding the unnecessary Intel flow (and its spurious "[Firmware Bug]"
> taint) is one part. And my concern is also about relying on manual
> kernel command-line parameters as a workaround.
>  
We definitely want to avoid requiring command-line options.

IMHO, exposing both native and PV IOMMU interfaces is a Hyper-V bug or
misconfiguration. Just as we would not expect a DMAR table on an AMD
platform with an AMD IOMMU, why would Hyper-V expose DMAR when it
provides the Hyper-V PV IOMMU?

No changes to this patch are needed if Hyper-V is fixed not to expose
the native ACPI IOMMU tables when it provides the Hyper-V PV IOMMU.

