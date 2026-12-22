Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914680;
	b=3vxFTCs5gSeGd8UUbE3byPdyoPeOkBEhEfH46/VhkjXTF8FGhe79D8arqzP2kAQcSW3+
	 AuGhXvj+n+ucIJ1VyLSb+/Jm0ATg+p+86+l2PoHEiudzyTAFCTesFsi7/5ez/YG6dldWm
	 JZ7UIVk7/K25XjaMoiQXacfaR/IK1j342XWbyCdixEYKHhDsI2dZcq1lDJW2b9AhL8SiJ
	 iWQyPgYPrqSNx3sj9mo2BOSSd6Y4WQBN9JsFc3TZ+NyMOUhXJThcYVRgsstp5ksSCkJx/
	 Ke+kJ7TqfqoI6+4CqTSOQvCtMXlmyIECkRqGNTL014DH/YIU9epB3peL70IwY2GH0DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914680;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NvEQuTXY1zaSntp2q8++pDsnsNZo/0KC312YBE3HNao=;
	b=17uokJJwL2FdssMIdxtYy6Exph8RrEPwyAofRgCTUJtVdEfB3r6DiORKsfcPZTHd4WhT
	 jIERM9dpVxerpStmBZKHvdmAnTfYE7vMnlV0/QePomHa6ubdDIHHV76H9l+2wr/SF4HEp
	 6rOGxU/midH4MiD6hOP6jMIHnEBVU4y7CCSbjeluZzXUgD0Bxu65WfjKzpkuhU6ppKrtb
	 vc2smyx3iGgZdASOqh9xclORjwhHhtysGkSNFDI9l/9DU1YWyGe5sZfBnhxvlG0VsmxWe
	 xCcx2RWqbtesGgHxNgfpka/oRx6tqG6RLHg0Mt6LZmLcSKXYB9PjTTAU0q/BVXHDNoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="WWEL/ZAH";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 396D6606A336;
	Tue, 22 Dec 2026 04:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 396D6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WWEL/ZAH
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CCD081650;
	Mon, 21 Dec 2026 20:44:36 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 5ED083F628;
	Mon, 21 Dec 2026 20:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797914679; bh=FxYrbQagD7tZlnq3qPy/MmpCvHirjVQG70/6yCuY/Xo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WWEL/ZAHX9sYPuDXDT3EmsrvJk9ZYmOQ+fmX6TvwTZxPRN2l7xGn5XwHw0LxONYr5
	 zxZ+DNaSB/2dguaIZTYVlT5Nea5FvxSQay+ycHqtdyKeMHC6OMVYIbfploxakyIKKT
	 qD1QKf65E6Teaxfdsp9h+WXOynOBaJ2B25M+pE1s=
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
Subject: [PATCH 1/2] mm: Clarify size/leaf level assumptions for flush_tlb_page
Date: Tue, 22 Dec 2026 10:14:03 +0530
Message-ID: <20261222044404.275475-2-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222044404.275475-1-linu.cherian@arm.com>
References: <20261222044404.275475-1-linu.cherian@arm.com>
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

The existing wording describes a PAGE_SIZE-sized translation,
although the cached translation covering the requested page may
be larger.

Clarify that the flush_tlb_page API name does not imply
size or page table leaf level of the cached translation
on the TLB.

Signed-off-by: Linu Cherian <linu.cherian@arm.com>
---
 Documentation/core-api/cachetlb.rst | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/core-api/cachetlb.rst b/Documentation/core-api/cachetlb.rst
index 889fc84ccd1b..835f596e1da0 100644
--- a/Documentation/core-api/cachetlb.rst
+++ b/Documentation/core-api/cachetlb.rst
@@ -72,13 +72,16 @@ changes occur:
 
 4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
 
-	This time we need to remove the PAGE_SIZE sized translation
-	from the TLB.  The 'vma' is the backing structure used by
+	This time we need to remove the cached translation from the
+	TLB covering [start, start + PAGE_SIZE - 1] where start is the
+	page aligned 'addr'. The 'vma' is the backing structure used by
 	Linux to keep track of mmap'd regions for a process, the
 	address space is available via vma->vm_mm.  Also, one may
 	test (vma->vm_flags & VM_EXEC) to see if this region is
 	executable (and thus could be in the 'instruction TLB' in
-	split-tlb type setups).
+	split-tlb type setups). Implementations should not make assumptions
+	about the size or page table leaf level of the cached translation
+	that covers the requested range.
 
 	After running, this interface must make sure that any previous
 	page table modification for address space 'vma->vm_mm' for
-- 
2.43.0

