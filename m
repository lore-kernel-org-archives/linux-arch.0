Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045375;
	b=ZHePrkfDYDr9z7EIxWzLH4zo6ZPQo4ZGgSobFoK+LjXOKPWcwJ1aRLjHF1Th0qtPdvln
	 E+/wrpGDhYOw26QxDq2d1YJunNesoR4oIcOa1L2Lsb0vugEP32E3b+UqcudRHIG6wY2VG
	 +knfVYwCiQQya+WUXppZjSBT3BCuqWGtZ1JY62oEuJXHETHLscegWp4eAHoFEPdeSW+iH
	 0waDG3qYHRqx19R6tn+c6k9hbHT7MiRc2O3wsuj1JqjDPl32KoOEejiW4jSWDcmpplA3T
	 ow1YWcYeiMVx/VPI57MFJPKkmH5P/TEujIXASxWphQnUc6Lcp0oBE0heXcnpo2GW9AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045375;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MeJ3yzsGDEJriEps+XqdpP3v4xpy8HB+inF1Wc4wzO0=;
	b=z3jLFlXUs7UxcqlkZyhhwK2xOKtj5aSczlA2s3ZqKhN4gom0sb7Jd2qNIhLl0xvxIbZI
	 Vgl1YiDUt1oRWofo0vTJgqucGlMxAp/pVCJByTLL2eRX5gAG820CWcnmE1MpwFa/T8nkn
	 LZOuCE5Tcp6HxpQjUhQ8biYRrMpW+c+polJEbJGTNfwnK6YLJw2KbzyMaRKEJ0DnXtqg8
	 2CvigSZXsp2haaoErfcMTgWoQJ2cxMhG9ggBspUaYkif0u9F3ab8eAZL+CaJGn0deGufN
	 oyWrZ6FNEnh/4Hd4HrrRi2zZo3vaCCDaC/JZ3Uq6AvdxPonh+TLnNGxKxJ3F1ZAnbUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=S88zVmXl;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF0F1606A325;
	Sat, 12 Dec 2026 03:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0F1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=S88zVmXl
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 78AB415A1;
	Fri, 11 Dec 2026 19:16:11 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 4A6743F7B4;
	Fri, 11 Dec 2026 19:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797045374; bh=ub/3YpnFGmutn+gUlkDoIExbPvzzTFmUB0HdN52jiEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=S88zVmXlaa2Q/a4PBKgDNlkw9SDj7Oqfae7JAAH8lAs/gyW7x9+VFgHi8Qz2X4Klr
	 eDbKKj960Hyvg9Czajk9rGqP+bl/HmctZdp8IMo7cMJGUuKA1U6E9ctuZ/hiVE6+pG
	 41rD+ymIkdQuXxgnmwaA69z9I3ZoH34klmrdRXCw=
From: Linu Cherian <linu.cherian@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linu Cherian <linu.cherian@arm.com>
Subject: [PATCH 1/2] mm: Allow __set_fixmap_offset to take dynamic indices
Date: Sat, 12 Dec 2026 08:45:50 +0530
Message-ID: <20261212031551.3120295-2-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212031551.3120295-1-linu.cherian@arm.com>
References: <20261212031551.3120295-1-linu.cherian@arm.com>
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

arm64 needs to use multiple fixmap PTE slots in order to
optimize the unmapping of PTE fixmap slots by batching them.

__set_fixmap_offset() currently uses fix_to_virt(), whose BUILD_BUG_ON()
prevents its use with runtime-selected indices.

Rework __set_fixmap_offset() to use __fix_to_virt() and retain the
compile time checks by adding a conditional BUILD_BUG_ON, so that
constant index callers retain the existing behaviour.

Signed-off-by: Linu Cherian <linu.cherian@arm.com>
---
 include/asm-generic/fixmap.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/include/asm-generic/fixmap.h b/include/asm-generic/fixmap.h
index 3ff832ebcea5..348a258fb6c8 100644
--- a/include/asm-generic/fixmap.h
+++ b/include/asm-generic/fixmap.h
@@ -74,8 +74,10 @@ static inline unsigned long virt_to_fix(const unsigned long vaddr)
 #define __set_fixmap_offset(idx, phys, flags)				\
 ({									\
 	unsigned long ________addr;					\
+	if (__builtin_constant_p(idx))					\
+		BUILD_BUG_ON(idx >= __end_of_fixed_addresses);		\
 	__set_fixmap(idx, phys, flags);					\
-	________addr = fix_to_virt(idx) + ((phys) & (PAGE_SIZE - 1));	\
+	________addr = __fix_to_virt(idx) + ((phys) & (PAGE_SIZE - 1));	\
 	________addr;							\
 })
 
-- 
2.43.0

