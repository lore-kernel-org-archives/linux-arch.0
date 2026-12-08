Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764972;
	b=Bg4kNRQqoEfWMydknn2pgQvQORx3bLY0w4Ja498245quOW+v+s2w9Kk0pvu4T5ZqENJq
	 /FFGI544ye0gt9ULORElxA3Watgb1LjgjgjOQaRSF2RVOnTPK7p87MYnf7fR4LqCocVYK
	 bK5IES5095dtWJ4gT6n2vg2Dd7ruH6iP1NXkigqGEuqPAmPWA+N6Gvl/Qela76H8noogs
	 8CVshPZ9BZYU2j1WGF5H7X/6Iwb3FmHP5KXaeAKMVnT6OWTo5wfsZWXaScVdlpRYlxNK8
	 alODrj7XgI8hFgQdm0b838U8Y5l/ioXgnVY74gmMoTrz9hFp3l6KrPleg92+W8DoUww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=O+CJS5SSSTJrbArrd0IIjdnU2HHOtmuHyj68KI22CRg=;
	b=RSE0Xt88RUSBBWJUnbi1ws8cltorQPEqvP+yjyJCKy5cXdOYeQP2PuoGtIh1WIthH8s5
	 F4mIvR/i5vSxt7adLSAjaltBLBD2jIE+PRR4c9aSwP2X8JjDmJ//M3rLDjttqrOMPQLGI
	 iOMGxE6QlxNjH3qSX5ftcNBWBFxD9vLLEBIVqqIOg905uiqsI+gg1ps+3ShOULM9Z0Vmz
	 sCF5METAPKnDBU3bnNQuBrnKxBlfAIAvlRgIHzDpEB5MrMTWelgL5lnjjkGCpd03b+bu2
	 STOk8Iwc7rWA6J0uNYge3eNikZyy7cPcn5i/nqMbG431QY9J9Y/5WPOWekxUFzG99qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ocehJcyS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09911606A31D;
	Tue,  8 Dec 2026 21:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ocehJcyS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0E731F0092B;
	Tue,  8 Dec 2026 21:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764971;
	bh=O+CJS5SSSTJrbArrd0IIjdnU2HHOtmuHyj68KI22CRg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ocehJcySn1Z84Xs2eqRlpwRb1yYVv+rtSQr4EAeD+7U9TRcNRNxtGIch5MG1ntS6X
	 kzTgpxNpul3Wgph0n6nFvvEu8x8b9QC8uY8e6vmWlNgyArbuH5wIZhWCJaUtmgLdbU
	 5oh/8YjZZ0g6ocqnoZnZBLEpc4yOcexT+yEMfci9Li4Ct2cd6zyLBGwvKcwRcbYqVw
	 SB4iDHM99D1Upn8A7qy9nEmvfsvDtX/4CyuCeGrhdOfKIkWH91BM94cgJoZSrajSZ+
	 1hM4ZV05JjbNMnBlU3BQMX/sJfygH6tjhRDGAEdOupbIuJo6Vl3k8wA6/GOJ5qKowl
	 LIHDxU56n7Qqw==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	live-patching@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	ojeda@kernel.org,
	david.laight.linux@gmail.com,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>
Subject: [PATCH v4 24/31] uaccess: Make pagefault_disable() and pagefault_enable() __always_inline
Date: Tue,  8 Dec 2026 13:20:16 -0800
Message-ID: <20261208212023.2149318-25-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208212023.2149318-1-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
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

copy_to_kernel_nofault() and copy_to_user_nofault() are declared
notrace in <linux/uaccess.h>. They call pagefault_disable() and
pagefault_enable(), which are plain inline functions, so an out-of-line
copy is untraced only because inline implies notrace.

Make them __always_inline, which implies notrace. No functional change.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/uaccess.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 67cdb0a4f583..2a1f7a2ab167 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -260,7 +260,7 @@ static __always_inline void pagefault_disabled_dec(void)
  * User access methods will not sleep when called from a pagefault_disabled()
  * environment.
  */
-static inline void pagefault_disable(void)
+static __always_inline void pagefault_disable(void)
 {
 	pagefault_disabled_inc();
 	/*
@@ -270,7 +270,7 @@ static inline void pagefault_disable(void)
 	barrier();
 }
 
-static inline void pagefault_enable(void)
+static __always_inline void pagefault_enable(void)
 {
 	/*
 	 * make sure to issue those last loads/stores before enabling
-- 
2.53.1-Meta

