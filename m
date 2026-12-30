Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645973;
	b=boL4Id5BXnbTpZI7w+SMiknXIBJTsd2T1uxvj1IDXM4epf6YSNzF7mARF7MXyATcXxBp
	 D/bgDWvSa4WPxqvWHd/fY2sdakeWrQPQmKEWpRrkfJg6L8nAaOmUeOyKEbCgDo9hp0hfY
	 JyabQ089TI5DVhDAXV3uJPJWzmadpNETwXW09VFnWT+02kQmcOv4XZa8fKi9VipPmsc3s
	 gnEQM5ix52XM2EOrHiC86YLzzOEk41kb82lWmglVLe+Z0wYCPoCG6euWaCapvLDcoyCLq
	 1VywwmtgqShiJmoSeyfUueQl4xxN8+rq5q667pBbg1ZxqucaZeAgdeCfhiOJ/p0Kwow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645973;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JT4igdmq+ARvgkVpJpRnsXFmMxabfKz7drxl78YOpZc=;
	b=v5zc4rEdVffB5S/3RUUJYplOr6xcu90HaF+yzoLN1YXXsFDWgc8DbbwJ6ZtSx4eJYfdL
	 R+7N36NkUMEQbWIDHG9J8Sd0YxeFxVx8xWuOKwroeQ/m06uN9gId1HHUeKQiVNauZubAZ
	 7n0BANGdOP7CLeEcl3ApIUiVzPmCriKLFo5FoOo65jJVTfNzn29711jheOB7cYdTDcFLJ
	 5KC9ozxShYIhQrcgoyBZot/cfJjG5cHlX1QISuQHaYa+rFclcxCLcamXFOIbb1+j8jhdZ
	 ZkDp3esUlLYB8psz3dQ7SgQfA5/JmI2ClqNJFlbUfkUg0MkIOLthTaiQDaDlbdd4ceg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t+AOg1Dc;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F63B606A31F;
	Wed, 30 Dec 2026 15:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F63B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t+AOg1Dc
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C8BF2497;
	Wed, 30 Dec 2026 07:52:49 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3B1033F673;
	Wed, 30 Dec 2026 07:52:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798645972; bh=+PM3BA/v1GVYC4d7fvpmT/eElTOcPVUyS4LVpl5ZFIk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=t+AOg1Dcl3v3KHygiEVjq4yccpShMbSsHGqKh3pUpxOrbtgTfSZA9rJEtMV40IhJt
	 s/YTaHcOttTpjTh0w8+SKmPAsd5jHUuG7PViVXX6APmmvp9cPHzGfiv/zo59o9G26P
	 wLOyX4IQdqu5o4FE75YKWi9M/d+D2f+eswzFaBjk=
Date: Wed, 30 Dec 2026 15:52:43 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Linu Cherian <linu.cherian@arm.com>
Cc: Will Deacon <will@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	David Hildenbrand <david@kernel.org>, Dev Jain <dev.jain@arm.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: Remove level 3 TTL hint from flush_tlb_page
Message-ID: <azUoy2DATc56T5S9@arm.com>
References: <20261222044404.275475-1-linu.cherian@arm.com>
 <20261222044404.275475-3-linu.cherian@arm.com>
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
In-Reply-To: <20261222044404.275475-3-linu.cherian@arm.com>

On Tue, Dec 22, 2026 at 10:14:04AM +0530, Linu Cherian wrote:
> flush_tlb_page API callers do not guarantee the cached translation
> to be always present in level 3 of the page table.
> 
> Fix this by partially reverting commit 752a0d1d483e
> ("arm64: mm: Provide level hint for flush_tlb_page()")
> to remove the level 3 TTL hint from __flush_tlb_page().
> 
> Fixes: 752a0d1d483e ("arm64: mm: Provide level hint for flush_tlb_page()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Linu Cherian <linu.cherian@arm.com>

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
