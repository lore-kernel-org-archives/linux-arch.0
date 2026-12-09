Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845744;
	b=QwGOCdva/633jjCOLB5aFH7d96gX8M58GWxBIMlI6Omi08/lgEJ5TUGOiAOndxv1jLJF
	 XtNv9EeQX19U/758ZeCcOBD643FnKg2+nzYcDM+7/+e8GocP95pUp8xhdd9L778Mcljf1
	 iET6K4EKdFz7HjM2qTXR6rQ35Nl7Bsqale1XoSXYSxNybTXH37wrcxoB9z6Y6Wrx8yHRo
	 +SfUW7lqE25oMyhWUX3WRBDru004MC8gOaHZgSytRWqASOX7xXr7ik2PpWG1VX5Vy5Cdu
	 D+23+ZgnYj0acqzAk8uTAFvIty7ZCDylGWJUiViimg0Cij+hq7lBaNgZsQciQEEDJwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845744;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=OPC4ml6Vvk5KXxHr567smFWjAwP7oV8vUpwHpIpAtTY=;
	b=DjoLGPDGulwhxyMMOKe8JAXZjh/za25tZ8AiWf9xIQZXSTKOUBCcMfQ9sc2fZERxEjcc
	 0phWhSd2HzxHLybclJ1faGsABiLZ4Jnjw6elRDPnrt6lwIvNe4WAC0Vnw9NS9OwqSJ01R
	 zczFt878YYrtESwUfPSpyDFCeJVYzziZbCkfr0NDAgGa/H3DwQ4jCZbIzdo5H65laJFje
	 R8Eu9HH8X59ssZh37Xfnfe4veVDm3EBfuPoOOWSjdvMOIeUH9MJI9iNepQyNqQ8pcNZar
	 sq2lqrzJjxsbo5mb02BO7mVQjVJOPkiFuV5AHIDpIpkuRYURdzmF/Na4D8/cabMyzKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d9S/oVAV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B66606A31D;
	Wed,  9 Dec 2026 19:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9S/oVAV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DC231F00936;
	Wed,  9 Dec 2026 19:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845744;
	bh=OPC4ml6Vvk5KXxHr567smFWjAwP7oV8vUpwHpIpAtTY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=d9S/oVAV/iX5rbw6Op6uDnqDlnuJjhbTzfpOhYQ/4G6xTFiCXV6tRn1qCFrqlpjyU
	 1ctR+oXSt7Hu1ykfFpk3qqaWZ3tf8cnsZ9mvK+KoqeaeNjYXXkOfs79Dd5tHHPtZQF
	 VGXMtZegYmHhdnqU2JAY/zRIvdF+M4DTtFmRutoNnHGAZBTkpQMxfLBT7DfTgq9uIi
	 9zlIcOrr0QTaQvHZYw+u2ETSrSk8Xsy/OefR5xHsOdqwV3DpwvESCE+gydzITX1ipn
	 Sd0X3PQWvRwKPBHw9taasKb/god7xQNUQURYhieQeprjyw5Fl0HHh/YSO+X7i8/Ur4
	 KU3zhtC9PloNA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 33253780043;
	Wed,  9 Dec 2026 14:49:03 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 14:49:03 -0500
X-ME-Sender: <xms:rrAZa6YGAGAfBeWbLEkPFhaJKOUjI7aEoKbLIf0-4tCFY4vZicYa0w>
    <xme:rrAZa4PMktYxfICuNcCcjdEhuDQYzQJh58B9jbDvJkRn_sUBhoR1cTrF2Pu6CPN4B
    1rSa6Pwaiy5BTAixYudR5mEsJxspjOe4oBqJCbzQp2HvltQ1UFNSRU2>
X-ME-Proxy-Cause: dmFkZTEXC6Mt2DnNE2e55gqLp6C4UjlShKFe4AhdCtgCermjHR9LRALYF/qmH0NAFPyvhb
    7T6ZYsxWjbOvYeXoGVZJczoLE2SFriPdnddndUM2D5EIOz+4AXC8Fp2XVVgn7fenUjFz/t
    wBXZPLir8wWX+UfdJPc0jzgie5GUJFOeGaMzmjNGC7nsvSmiLsXZyrDmlWAoVThx+USCM9
    Jd+beMjBdGPJqA4BnQmSYH9pCIxc34wsA+zWpLxXHrgJ1hMs8PN6Rx4jHh3tQU6yZTtABn
    vYgSTyEmzX9SYGh2La5sBRUTwICQljoyzbkQaIrJQq+9oPzdTrocI6qiXzh+KAAuPBTWPM
    ecQg8l2PYbJ1UU7/sIwGBPymwFQP3XhE2D61wUlDSYiWoJhldiZ6aQ1ijKAyJI54EbebUw
    I6S1SgM+sToHgKzAD+11y8K6Jyb3xcC98h8TMlkpPqGQ/Ap77+ug4S3lUDz4eV/W5vqHJX
    zf0sZxm2PYTm96LpuaFX7+VjSqEkTvg6E13YExRtRHH9kLjEZSNnMITeSsbBJr9pjy9vOo
    YWFEl33+QdhGV44WefoH9OzWGmoXh2fjvpym5RSl7I2xtsGEQ6Tj5gX/B244cq9Fht4CDy
    ItiBIYXgs3YPhGKyUAhqGV3HJ3LaNJMwJHmtiEfPNEMZtan/Pr0vluRlL1GQ
X-ME-Proxy: <xmx:r7AZa53qxyR4G1PttsprKlB0iqIIn2G2yhjt0XnjsbHt1Sxj7X8t3A>
    <xmx:r7AZa-vmUyXvWCNBeuB5aSeNvEO9fVJqNseZ7aqT_M1sJ_ceVfM__g>
    <xmx:r7AZa5gDjzVYpqxaqneiiXQYXv6KrGfsy9DaQfTHQfXmt0oPoa6c6Q>
    <xmx:r7AZa9B4yOsrgNAQ7o38M_2eGxWo7wnzuDGKjzeb52UWKvIYXOTqHg>
    <xmx:r7AZaxXoTHB9xl_XNhbyBi7OmPbBRc9rR2nTD3ljT6eawrOVug7qONCH>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id E4611F60088; Wed,  9 Dec 2026 14:49:02 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ARGbHQpDctHN
Date: Wed, 09 Dec 2026 14:48:41 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org,
 linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, jolsa@kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, catalin.marinas@arm.com, will@kernel.org,
 mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name,
 maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
 chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com,
 borntraeger@linux.ibm.com, svens@linux.ibm.com, tglx@kernel.org,
 mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org,
 hpa@zytor.com, arnd@arndb.de, linux-arm-kernel@lists.infradead.org,
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-arch@vger.kernel.org
Message-Id: <20261208213303.15984-3-mason@kernel.org>
In-Reply-To: <20261208213303.15984-1-mason@kernel.org>
References: <20261208213303.15984-1-mason@kernel.org>
Subject: [PATCH v3 2/2] fprobe: Remove asm/fprobe.h
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

These headers encode fprobe pointers for the shadow stack, and nothing
uses them now that it has IDs instead.

Signed-off-by: Chris Mason <mason@kernel.org>
---
 arch/arm64/include/asm/Kbuild       |  1 -
 arch/loongarch/include/asm/fprobe.h | 12 --------
 arch/powerpc/include/asm/fprobe.h   | 12 --------
 arch/riscv/include/asm/Kbuild       |  1 -
 arch/s390/include/asm/fprobe.h      | 10 -------
 arch/x86/include/asm/Kbuild         |  1 -
 include/asm-generic/fprobe.h        | 46 -----------------------------
 7 files changed, 83 deletions(-)
 delete mode 100644 arch/loongarch/include/asm/fprobe.h
 delete mode 100644 arch/powerpc/include/asm/fprobe.h
 delete mode 100644 arch/s390/include/asm/fprobe.h
 delete mode 100644 include/asm-generic/fprobe.h

diff --git a/arch/arm64/include/asm/Kbuild b/arch/arm64/include/asm/Kbuild
index 31441790b8082..5af30d772a8d0 100644
--- a/arch/arm64/include/asm/Kbuild
+++ b/arch/arm64/include/asm/Kbuild
@@ -8,7 +8,6 @@ syscall-y += unistd_32.h
 syscall-y += unistd_compat_32.h
 
 generic-y += early_ioremap.h
-generic-y += fprobe.h
 generic-y += mcs_spinlock.h
 generic-y += mmzone.h
 generic-y += qrwlock.h
diff --git a/arch/loongarch/include/asm/fprobe.h b/arch/loongarch/include/asm/fprobe.h
deleted file mode 100644
index 7af3b3126caf1..0000000000000
--- a/arch/loongarch/include/asm/fprobe.h
+++ /dev/null
@@ -1,12 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_LOONGARCH_FPROBE_H
-#define _ASM_LOONGARCH_FPROBE_H
-
-/*
- * Explicitly undef ARCH_DEFINE_ENCODE_FPROBE_HEADER, because loongarch does not
- * have enough number of fixed MSBs of the address of kernel objects for
- * encoding the size of data in fprobe_header. Use 2-entries encoding instead.
- */
-#undef ARCH_DEFINE_ENCODE_FPROBE_HEADER
-
-#endif /* _ASM_LOONGARCH_FPROBE_H */
diff --git a/arch/powerpc/include/asm/fprobe.h b/arch/powerpc/include/asm/fprobe.h
deleted file mode 100644
index d64bc28fb3d3c..0000000000000
--- a/arch/powerpc/include/asm/fprobe.h
+++ /dev/null
@@ -1,12 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_PPC_FPROBE_H
-#define _ASM_PPC_FPROBE_H
-
-#include <asm-generic/fprobe.h>
-
-#ifdef CONFIG_64BIT
-#undef FPROBE_HEADER_MSB_PATTERN
-#define FPROBE_HEADER_MSB_PATTERN	(PAGE_OFFSET & ~FPROBE_HEADER_MSB_MASK)
-#endif
-
-#endif /* _ASM_PPC_FPROBE_H */
diff --git a/arch/riscv/include/asm/Kbuild b/arch/riscv/include/asm/Kbuild
index 7721b63642f41..38d204ad0e1a5 100644
--- a/arch/riscv/include/asm/Kbuild
+++ b/arch/riscv/include/asm/Kbuild
@@ -4,7 +4,6 @@ syscall-y += syscall_table_64.h
 
 generic-y += early_ioremap.h
 generic-y += flat.h
-generic-y += fprobe.h
 generic-y += kvm_para.h
 generic-y += mmzone.h
 generic-y += mcs_spinlock.h
diff --git a/arch/s390/include/asm/fprobe.h b/arch/s390/include/asm/fprobe.h
deleted file mode 100644
index 5ef600b372f4b..0000000000000
--- a/arch/s390/include/asm/fprobe.h
+++ /dev/null
@@ -1,10 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_S390_FPROBE_H
-#define _ASM_S390_FPROBE_H
-
-#include <asm-generic/fprobe.h>
-
-#undef FPROBE_HEADER_MSB_PATTERN
-#define FPROBE_HEADER_MSB_PATTERN 0
-
-#endif /* _ASM_S390_FPROBE_H */
diff --git a/arch/x86/include/asm/Kbuild b/arch/x86/include/asm/Kbuild
index 47ef8cb482e3b..8414d0124381c 100644
--- a/arch/x86/include/asm/Kbuild
+++ b/arch/x86/include/asm/Kbuild
@@ -11,7 +11,6 @@ generated-y += xen-hypercalls.h
 generated-y += cpufeaturemasks.h
 
 generic-y += early_ioremap.h
-generic-y += fprobe.h
 generic-y += mcs_spinlock.h
 generic-y += mmzone.h
 generic-y += ring_buffer.h
diff --git a/include/asm-generic/fprobe.h b/include/asm-generic/fprobe.h
deleted file mode 100644
index 8659a4dc6eb6c..0000000000000
--- a/include/asm-generic/fprobe.h
+++ /dev/null
@@ -1,46 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only */
-/*
- * Generic arch dependent fprobe macros.
- */
-#ifndef __ASM_GENERIC_FPROBE_H__
-#define __ASM_GENERIC_FPROBE_H__
-
-#include <linux/bits.h>
-
-#ifdef CONFIG_64BIT
-/*
- * Encoding the size and the address of fprobe into one 64bit entry.
- * The 32bit architectures should use 2 entries to store those info.
- */
-
-#define ARCH_DEFINE_ENCODE_FPROBE_HEADER
-
-#define FPROBE_HEADER_MSB_SIZE_SHIFT (BITS_PER_LONG - FPROBE_DATA_SIZE_BITS)
-#define FPROBE_HEADER_MSB_MASK					\
-	GENMASK(FPROBE_HEADER_MSB_SIZE_SHIFT - 1, 0)
-
-/*
- * By default, this expects the MSBs in the address of kprobe is 0xf.
- * If any arch needs another fixed pattern (e.g. s390 is zero filled),
- * override this.
- */
-#define FPROBE_HEADER_MSB_PATTERN				\
-	GENMASK(BITS_PER_LONG - 1, FPROBE_HEADER_MSB_SIZE_SHIFT)
-
-#define arch_fprobe_header_encodable(fp)			\
-	(((unsigned long)(fp) & ~FPROBE_HEADER_MSB_MASK) ==	\
-	 FPROBE_HEADER_MSB_PATTERN)
-
-#define arch_encode_fprobe_header(fp, size)			\
-	(((unsigned long)(fp) & FPROBE_HEADER_MSB_MASK) |	\
-	 ((unsigned long)(size) << FPROBE_HEADER_MSB_SIZE_SHIFT))
-
-#define arch_decode_fprobe_header_size(val)			\
-	((unsigned long)(val) >> FPROBE_HEADER_MSB_SIZE_SHIFT)
-
-#define arch_decode_fprobe_header_fp(val)					\
-	((struct fprobe *)(((unsigned long)(val) & FPROBE_HEADER_MSB_MASK) |	\
-			   FPROBE_HEADER_MSB_PATTERN))
-#endif /* CONFIG_64BIT */
-
-#endif /* __ASM_GENERIC_FPROBE_H__ */
