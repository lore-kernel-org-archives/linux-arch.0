Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764967;
	b=34U9sxtcPgESN/0rP5xUjr4oTboDo+J8DA52FA6GitHdOK7in3lSlLZfOnJIq9Cf/nlY
	 vYcLUJFToAhMU7zUhiJAVATfA/0Ismk1GdQG3ZSJ6bpSbGABDaEk4ETqv2VYKqbyH6tYy
	 dEROQgHqnj2zYef3xRS3vfet8WKplIL/HkBv9zI+JG+T+dPGZAGRED3dx21nGNXeskJDH
	 GicFTt8PZ93oVLwJHnpoCrlsbdZVhgNqWE1coMQ59WVKgetUZI4vBPVQbVq8BOy9cnecm
	 BBARU460KVrg/i5+0Jwv0SKsPBaKtWMICt99O+ZAYpNqIPFsOOJRU2MQpmnZeRmtfyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764967;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1rqIpYozsAV7EOnvP68WNilHXw0EvhyJ0C+u56kJqiI=;
	b=x/ClCNdI2f+fg76BArXMhv1N8xWkTXffjC9NuGEwPxWRE/jBeoVP+/w6JPJG+wUXSQjj
	 wdm5FAN1fQwIy9s/oTrC038PiNiXuWA7mxgrr5/g8wO/vHBzV9e+FGvGXesCTMF8lX9pP
	 BROMiaHLGx0QryH0jam3zyCSunoiy83FYUQbmSCusUAv7NvausRkNVz4oGeMt48qDvnwB
	 53EmKLDHkG18PXbMxTmGWFGSnBTdf0voqF2+WXIBseFIMrbjwRNYg/l+pDAdBfUPqGSht
	 cN6ImPpUTn688B3EPH0nhRiKYPWxCmQCv8bHcS0HOKaYjrc1hxo50QHZTndL1JXGdfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2oXqiM7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF6E606A31D;
	Tue,  8 Dec 2026 21:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2oXqiM7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2441F00A04;
	Tue,  8 Dec 2026 21:22:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764966;
	bh=1rqIpYozsAV7EOnvP68WNilHXw0EvhyJ0C+u56kJqiI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D2oXqiM7MIdxIZUTjKPG8jyNXKBBNISKlWfXyPyaBMkPuJPc6Tu7RxVejBRhPFycv
	 4BqWLIiHxc6VIxICkx5Qser54dttCE2UvSqPOJp6twrhBhn3kO8Kliqt2ag6+FqrVK
	 oBGUjYWPUzHiPsh7TuwaZlI/Rf3FYLgyXUX+KC3I/n2GkgDHBZ+j76tapuqr6vdnh7
	 A+Wm/LdeHXf5GkoxM9/0gFgPMdN3sZNEKfWEgl1HGOAzjKgV0N2Yue6kix2CngKTIq
	 qeBMROF+5yQbC8EWfrwFFkIhE5DmpZ6RiXw0kCbfBTyHnccokGMhkff0qb+spY7ALk
	 fGSEf2eagJRSA==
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
	Song Liu <song@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	Arnd Bergmann <arnd@arndb.de>
Subject: [PATCH v4 23/31] kallsyms: Make the kernel text address checks __always_inline
Date: Tue,  8 Dec 2026 13:20:15 -0800
Message-ID: <20261208212023.2149318-24-song@kernel.org>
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

Commit c0d80ddab899 ("kernel/extable.c: mark core_kernel_text notrace")
made core_kernel_text() notrace, because the MIPS function graph tracer
calls it and tracing it recursed without bound. core_kernel_text()
calls is_kernel_text() and is_kernel_inittext(). is_kernel_text()
calls __is_kernel_text() and, on architectures that do not define
__HAVE_ARCH_GATE_AREA, such as MIPS, the in_gate_area_no_mm() stub.
These are plain inline functions, so an out-of-line copy of any of them
is untraced only because inline implies notrace.

Make them __always_inline, which implies notrace. No functional change.

Cc: David Hildenbrand <david@kernel.org>
Cc: linux-mm@kvack.org
Cc: Arnd Bergmann <arnd@arndb.de>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/asm-generic/sections.h | 4 ++--
 include/linux/kallsyms.h       | 2 +-
 include/linux/mm.h             | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/asm-generic/sections.h b/include/asm-generic/sections.h
index 0755bc39b0d8..a40baf2122d5 100644
--- a/include/asm-generic/sections.h
+++ b/include/asm-generic/sections.h
@@ -193,7 +193,7 @@ static inline bool is_kernel_ro_after_init(unsigned long addr)
  *
  * Returns: true if the address is located in .init.text, false otherwise.
  */
-static inline bool is_kernel_inittext(unsigned long addr)
+static __always_inline bool is_kernel_inittext(unsigned long addr)
 {
 	return addr >= (unsigned long)_sinittext &&
 	       addr < (unsigned long)_einittext;
@@ -208,7 +208,7 @@ static inline bool is_kernel_inittext(unsigned long addr)
  * Returns: true if the address is located in .text, false otherwise.
  * Note: an internal helper, only check the range of _stext to _etext.
  */
-static inline bool __is_kernel_text(unsigned long addr)
+static __always_inline bool __is_kernel_text(unsigned long addr)
 {
 	return addr >= (unsigned long)_stext &&
 	       addr < (unsigned long)_etext;
diff --git a/include/linux/kallsyms.h b/include/linux/kallsyms.h
index d5dd54c53ace..2bf4c10adf56 100644
--- a/include/linux/kallsyms.h
+++ b/include/linux/kallsyms.h
@@ -24,7 +24,7 @@
 struct cred;
 struct module;
 
-static inline int is_kernel_text(unsigned long addr)
+static __always_inline int is_kernel_text(unsigned long addr)
 {
 	if (__is_kernel_text(addr))
 		return 1;
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 040cff64381b..722d5a8565b5 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -5378,7 +5378,7 @@ static inline struct vm_area_struct *get_gate_vma(struct mm_struct *mm)
 {
 	return NULL;
 }
-static inline int in_gate_area_no_mm(unsigned long addr) { return 0; }
+static __always_inline int in_gate_area_no_mm(unsigned long addr) { return 0; }
 static inline int in_gate_area(struct mm_struct *mm, unsigned long addr)
 {
 	return 0;
-- 
2.53.1-Meta

