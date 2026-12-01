Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099210;
	b=UUsGTywps9AfmYZpf06LuUxiEXfGd95cQvAMkrE1smw70HTJIoIy9XsggLQh0cXV9Hgf
	 EA2hF4DV5etHOBHKuYBkVohtulV1DZ8QQlxH1PR/AKZrRCvS2Znt/SAbxs5tmI93JaC1T
	 LtZoPfFbVjoya/gpdmPq3+lBkfGUNmXjmqUki7rS7DQdSwm9QasCXJa0u1rXMr+WRECGo
	 hNvmUFHPyEbbm83oGU20gQzxCGs/1gyS3wb9sVuoLaW/L0XG2DjinDQhERQxCo8eqATxt
	 A2SVbOGGZz7XaI5OvwHklX89/sS6i3eTAt9MlODCeW8lMGndUNdn3ok/Xdd8hV81koA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099210;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+00CaOHoVbNkCyzNCxcr5jjSj8WcxNo+focGt9OF4MU=;
	b=CXaY7c/MKurg1rdX+p+lw1AXyU6a/cuISf15m0RBvWk22TMuVKxPlhxZB/ub81UyRhoB
	 93/c9cLS4WgtIG/2XI61s3gDTyv29LVomC59Ts/YR8KIAzbBrhW/UgYxcj+EgJHkoIlzm
	 S3ckQgces/n+oRi3sFOknfES3G1578a5kWR0E2WOIx3nYNn3/8xfGzebjnot3aq14O9EF
	 d3A9DGGoqmAm9J0qlvQJnW9CZpPDxI1XXwyF0jrqvNgddD9vTijoBGb55jRJIjVCcB5hd
	 gokWl8NPdMFXw0jdadAt8yjARiwWnpLZvqyc1HjfcXLSmC5oIu8W7jwWrbENXdO5mkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAGPsEUH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3D6606A31A;
	Tue,  1 Dec 2026 04:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAGPsEUH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15C8A1F00919;
	Tue,  1 Dec 2026 04:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099209;
	bh=+00CaOHoVbNkCyzNCxcr5jjSj8WcxNo+focGt9OF4MU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cAGPsEUHJuogEB7FtOQTrc3MgmvilnxVZRVm5gJFzlKyNFr8oLfA9h0Fx2fTARBJb
	 KYmGbhQVPwm4iYv+uCjIJatT2mmkBkfun9b2Qu0MhGytnUTxRd5aD2fFolLXH5NghG
	 9KXzRII4sJz3EL38D3euyW01gLGRq2YE0P7APthCdcpDDPRd1BD9iP9ZBP6QAqtPNJ
	 +zeUVHIewdL1k5eC4tXAMASpBg2MG0ro7UrF8Nmf9gflMmV7XWiEND4xhHLXCUGVId
	 3JcqCPwlb+ekE35JpOdmawgm2ApvabTHd3Bn9XmaYlN2yktPp6EApaoeyuonHf5fqr
	 l72FZSud2Bb8Q==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	bpf@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	tglx@kernel.org,
	frederic@kernel.org,
	paulmck@kernel.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	ojeda@kernel.org,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>
Subject: [PATCH v3 15/22] uaccess: Mark pagefault_disable() and pagefault_enable() notrace
Date: Mon, 30 Nov 2026 20:21:54 -0800
Message-ID: <20261201042201.3199928-16-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261201042201.3199928-1-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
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

Mark them notrace explicitly. No functional change.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/uaccess.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 67cdb0a4f583..dd83c33ec23a 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -260,7 +260,7 @@ static __always_inline void pagefault_disabled_dec(void)
  * User access methods will not sleep when called from a pagefault_disabled()
  * environment.
  */
-static inline void pagefault_disable(void)
+static inline void notrace pagefault_disable(void)
 {
 	pagefault_disabled_inc();
 	/*
@@ -270,7 +270,7 @@ static inline void pagefault_disable(void)
 	barrier();
 }
 
-static inline void pagefault_enable(void)
+static inline void notrace pagefault_enable(void)
 {
 	/*
 	 * make sure to issue those last loads/stores before enabling
-- 
2.53.1-Meta

