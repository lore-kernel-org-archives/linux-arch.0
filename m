Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144123;
	b=JDKUKboLQZ+h8Z7MpC/nNGWDnPqfskLdFTt1SFCE4la08Zn1WfR+PpZajUhIwB7d3z9m
	 Sb+D/1lJZQqLjdODK5fLdsbjKZubFvFL1mBqKHn1ISktmYRKlJJlHDzqoA8cteGSZqkG1
	 RqHSaCBnZCsFxhKKdfYUGS5oGBkiW/qN3mozzamvKgFsOQbwexluzrN/NmPnw9PfWQloc
	 43yAUdBcyFaQT1bKyaxWpqhIkVkzc9C3um1crQzwqWBDcIZ/4bRHAM+JAlQubMm7cHrlb
	 iVE3xv4WI6aNfD6DdBlE++/VGvBZJLdNtThQDvnB1KGB7G1+wZvyFWiGpmTDi6IYJfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144123;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bmiwbvMDPgQ1G/XmT4s6Vtgtxp3n85iYa/r6Cfrgm8w=;
	b=XEO7jbG/RKrnk6UJnZlWVRrRUnbvoZk3ELnENl7B2NAxwvqBUesXDcKTdqznJYtKzoz8
	 HvYLLr/boP/fV0bkI9IqhCKaoEUIyqGk7BS1NufiXN/sSH9LlFQALEX7eZ4JMTV3Nu5Yz
	 /zJdAjmbLY7b0QbfI/PvWyQbOIZvwo3xwTYVhBNN9TQZz01Sgzok9cP0K9db6BwfalQyy
	 iLmh11NIh0TkfOo0b3LZ2yHfdtcWyiJm6UPiptuVrPaltvro4J+Lr2bngnr0O9+/hP7dp
	 YxuYY5bsjVbFOasVYRPAWWkrm3QjbcYPY+R+g2+xi8YvXvZ3G2Wu0j88JAGH21TTtPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ORPA5Kej;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2BF606A33C;
	Thu, 24 Dec 2026 20:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ORPA5Kej
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9B921F000D9;
	Thu, 24 Dec 2026 20:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144123;
	bh=bmiwbvMDPgQ1G/XmT4s6Vtgtxp3n85iYa/r6Cfrgm8w=;
	h=From:To:Cc:Subject:Date;
	b=ORPA5Kej3ZFHQbIHtw3vxQA1LZyrrjFoW1oa/8tIN8d3G9JMlbf4VKCFBmTLEt9WC
	 WBobGaXnFmDy+04Qm/dBHfHIdFvffpWn7nCT9u7LtHM+AapEKCpBC913CilSUSUkQ+
	 dMHOGLHxFjHolpBAzxbcQ8qXy8n4hGkY+bThmfHxEm+Vy2FYjsucaheijqRoz3LxiR
	 TSiafguFtUjoa15owf53Eo1Fx01QjF5ysqfkjbZARoiThwjuakbmqrVUf0k6rltyJV
	 Fxpvz1k4xiUiO6wsrCXA9uAGcsC4+f0w2QTP5Jb+GfhtsJK1MYWFw3APB3ggERxEHb
	 MIcboUyL+ZW9g==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	arnd@arndb.de,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	david@kernel.org,
	mingo@redhat.com,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org,
	tglx@kernel.org,
	x86@kernel.org
Cc: baoquan.he@linux.dev,
	catalin.marinas@arm.com,
	graf@amazon.com,
	hpa@zytor.com,
	liam@infradead.org,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev,
	mhocko@suse.com,
	msalter@redhat.com,
	nivedita@alum.mit.edu,
	vbabka@kernel.org
Subject: [PATCH v1 0/7] kho: fix vmalloc restore and harden early boot
Date: Thu, 24 Dec 2026 15:28:32 -0500
Message-ID: <20261224202839.438231-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

While I was working on the kho-ro series, my AI agents found several
latent issues.

This series addresses those issues independently of kho-ro. Patches
1-4 and 7 fix specific bugs and carry Fixes: tags. I omitted the tags
from patches 5 and 6 because they harden the early boot paths against
malformed handover records.

The patches are ordered by priority, taking both impact and likelihood
into account. The two vmalloc fixes come first because both problems
can occur with valid handover data.

Patch 6 needs the helper in patch 5. Patches 3, 4 and 7 also apply to
boots without kho. The series is based on liveupdate/next.

Pasha Tatashin (7):
  kho: free restored vmalloc pages on failure
  kho: account restored vmalloc pages in NR_VMALLOC
  x86/boot: skip huge page arguments without a value
  mm/early_ioremap: check the mapping size before counting pages
  kho: validate the bootmem array address and length
  x86/boot: validate kho bootmem before choosing a KASLR slot
  x86/boot: reject out-of-range memory regions before KASLR alignment

 arch/x86/boot/compressed/kaslr.c     | 11 ++++++++++-
 include/asm-generic/kexec_handover.h | 14 ++++++++++++++
 kernel/liveupdate/kho_core.c         | 22 +++++++++++++++++++++-
 mm/early_ioremap.c                   | 21 ++++++++-------------
 4 files changed, 53 insertions(+), 15 deletions(-)


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
