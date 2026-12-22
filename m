Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914677;
	b=JAKWRLJhkbbiUj+c0neCShnXpoZrA1LN4PL1tGTdEzx2tmekA04cHUnJ7RvV4Pb7emVD
	 NPouL/Cernhsj3PEdLjE+NQ2VweyAxzJojAxsEQIkZ3SKr2ph4avqDBA5nMVnwJBTOGwa
	 u2xV4xLJPiIFi27Hl+MxMyJRPoFhsEBhEu+ZpWJLyYF7kiLGRZZunlulhkCLjMcBen9L5
	 j2nz59776IsSJBFue1l7cfH8WfHgrTmShA0tw/XsLYm0Yf2ibmi+mtRso7nvvdOOS5Y90
	 fDnQi/j4i44YQnqYC+Bi9LcC+/HdZPkOdA8CkSZqygeOg1ntJTF77NaJ9DdySpIOw5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914677;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mUfF4nrOQk6BAiLf/ityeM8J3skFsAjdgClGv5NUwZg=;
	b=PE1y0Rx6xpb/tTApLxncNda4VbuFZZLcH3DIPydftyDA6eNxOUjgkI7ksANDjCqWTzXC
	 X73FdEJX4Ehrf2JhxY4pfxvnVM8DSzHIJSWS2pUbhZqvQdZAAUe5+yZ0Y6el6KzFmHioI
	 MqI4afymnaptYOLo3a9YR0etpxLfenNtpp4rUb+BqAzmz28U/tn5KeTlndntJ+Yg+3/1S
	 /JHxWkePcAFibELYIj0mXTS/T4K5r2UYA8tqTfHZsjlV37zhZkJtbYq3IvrcsWkZJOacB
	 yWXsE9TZv+t1i9ryo35NKGBvOhHBq6yGfZ93MC9cPi6A9Qz2gE7yHjKerBhWLIpy78g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MkkKu7JB;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3063606A333;
	Tue, 22 Dec 2026 04:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3063606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MkkKu7JB
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 03AAE1576;
	Mon, 21 Dec 2026 20:44:26 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 7EB043F628;
	Mon, 21 Dec 2026 20:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797914668; bh=FFjcIs5/YkgEBh+H7QgLrAMSgOMq/F13Sl9m6YdVrDI=;
	h=From:To:Cc:Subject:Date:From;
	b=MkkKu7JBf9Y8cKZmzVQlMlZGdpVKdaleIEdrCRUHM/8V9ZHX39bxQtjnDOZ5wjLCH
	 teZvo/hOhlpYW8xcyTt4MQ5sJ1B+t19hIQnIlkNtXplFBHfQ5FUcyDyV8AdBp+8O5D
	 aDNWRkPkYdikVqauf5vcfxkepVudvHxpCe5kjPIk=
From: Linu Cherian <linu.cherian@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	David Hildenbrand <david@kernel.org>,
	Dev Jain <dev.jain@arm.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linu Cherian <linu.cherian@arm.com>
Subject: [PATCH 0/2] mm, arm64: Clarify flush_tlb_page() and fix its level hint
Date: Tue, 22 Dec 2026 10:14:02 +0530
Message-ID: <20261222044404.275475-1-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,
This series follows up on the discussion of my earlier fix [1],
"mm/memory: Use a level-agnostic TLB flush for arm64 CoW faults".
That discussion highlighted the need to clarify the flush_tlb_page()
API contract.

The cached translation covering an address passed to flush_tlb_page()
may be a block translation. The API therefore does not guarantee a
level 3 page-table entry.

This series clarifies the API documentation and removes the level 3
TTL hint from the arm64 implementation.

[1] https://lore.kernel.org/r/20261215065636.3559103-2-linu.cherian@arm.com/

LLM assistance was used for message drafting and sanity testing.

Linu Cherian (2):
  mm: Clarify size/leaf level assumptions for flush_tlb_page
  arm64: Remove level 3 TTL hint from flush_tlb_page

 Documentation/core-api/cachetlb.rst | 9 ++++++---
 arch/arm64/include/asm/tlbflush.h   | 4 ++--
 2 files changed, 8 insertions(+), 5 deletions(-)

Thanks,
Linu Cherian.

-- 
2.43.0

