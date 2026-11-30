Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003946;
	b=p+oi01abTc9oDIhENWMysIljKG66Bq5u0YoR+hJ6Jh8aEqn9qs54b0pCCXhSu8MNpn5F
	 ydXRRbKKLeTpjcHYazlGQJUr7PNRaj//kj5u3cEZjoBmg71vTslz4W2/FtlpG1LT5WbMP
	 dIFF2BSmtaKBSY+eL13qH8MMPZY2n9QLlykiFrCzhNzuV3y3y4JAVciWACExZsFJpMCmY
	 Wb/Ynp3B7T/MXthFi+CB9oESDsLnYzXCzHsygj/uzT8Ki/ceVTD+vFtFuqu6njPF+fd0x
	 NsmyzvKUd4DF4iswapp8QooyDUgqnkq/D6KmFfO8eL4o//VlNtau+R5gfewO0aT4DkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003946;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=XyplFIzA94Ok6ECcxbxmFic3ugq7HUE84GG07IuddnI=;
	b=JfLIi1mvsZcIzZE+aug4WoZP92NRhJiXQ+MScBHJl79Ck4vIuzQh7WMVmkANN8ukgEcN
	 s7DvOPodTJFqScKAQhyojgfXhj7uAQoygjCuv+4iWZtGO4tuKT/oDtrTE0U/e5bFOxfmO
	 3l2qWwlUW00uK43o8TJwNHllEbn3wFRlCHzXBG98I5jXcS1DZJQU2xV+z2RdNwO0jE50F
	 V+6xxgNDi1iL6LcsEBKFdZtabnLsetFYuQwJiciJQg8GLM+YZFm9X0EMAFR2vth9C112q
	 Ka/AMftEy3MxEAVjw+pYe29TOHemGKUdMjtTV0qclXT3bMSfoADcO/ZHk25P5d3tLsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjixdFnH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C8F2606A31C;
	Mon, 30 Nov 2026 01:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjixdFnH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C84531F00896;
	Mon, 30 Nov 2026 01:59:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796003945;
	bh=XyplFIzA94Ok6ECcxbxmFic3ugq7HUE84GG07IuddnI=;
	h=From:Date:Subject:To:Cc;
	b=BjixdFnHcdPgj5fQBYGDkOBxsiArSUMjmKDrUB8tmVZX7sarVTihyAwcN73vKkCDs
	 IPQJR6L1D4tUPvbDdjrPF6VXy3UYvpPBO9F9DtlqOVuBjyHDZTeWJKOomOWdmEM75H
	 4K3JySmaOD1qBMmqRMpW9RuVTHKudn30jCEZHGbhMml1pEZma2iYu/iwBW1y6NxDYW
	 Ptl20rjDWQi4yhvAFt4tkAaeQQZCe+YTHpGQ8iShNMWFbg+7W6j19QHi8YPpMUfihb
	 xo8FkxGgis0saQ97EqKwqyUrAlv+SbjmmEcA5QokBrc3kYSzNBP6OVUQZNhaCZWzxx
	 yf4yJIoYpt3Bw==
From: "GUO Ren (XuanTie)" <guoren@kernel.org>
Date: Mon, 30 Nov 2026 01:58:35 +0000
Subject: [PATCH v8] riscv: errata: Add C-SKY ERRATA WRITE_ONCE fixup
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-write_once-v8-1-3e98413e2d4c@kernel.org>
X-B4-Tracking: v=1; b=H4sIAErYDGsC/22Oyw6CMBREf4V0bUlvBQqu/A9DTC0XqI/W3AJqC
 P8u4IaFy5PMnJmRBSSLgR2ikREONljvZsh3ETOtdg1yW83MpJAZgEz4i2yHZ+8M8kpLqBQobZR
 kc+FJWNv3KjuVPw795YqmWwxLoib/4F1LqLdSIUAqkDEUqUqzhANvek/ojjckh/fYU7OUWxs6T
 5/16qCWkb+vBjULEkhzXeyF1rnYasppmr5PypCr9AAAAA==
X-Change-ID: 20261124-write_once-da21d717ac72
To: Drew Fustini <fustini@kernel.org>, Han Gao <gaohan@iscas.ac.cn>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann <arnd@arndb.de>, 
 Chen Wang <chen.wang@linux.dev>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, sophgo@lists.linux.dev, 
 Alexandre Ghiti <alexghiti@rivosinc.com>, 
 Leonardo Bras <leobras@redhat.com>, Yao Zi <me@ziyao.cc>, 
 Chen Wang <unicorn_wang@outlook.com>, 
 Xiaoguang Xing <xiaoguang.xing@sophgo.com>, 
 "GUO Ren (XuanTie)" <guoren@kernel.org>
X-Mailer: b4 0.16.0

The early version of C-SKY C910 core has a store merge buffer
delay problem. The store merge buffer could improve the store queue
performance by merging multi-store requests, but when there are not
continued store requests, the prior single store request would be
waiting in the store queue for a long time. That would cause
significant problems for communication between multi-cores. This
problem was found on sg2042 platform with the qspinlock lock torture
test.

So appending a fence w.o could immediately flush the store merge
buffer and let other cores see the write result.

This will apply the WRITE_ONCE errata to handle the non-standard
behavior via appending a fence w.o instruction for WRITE_ONCE().

This problem is only observed on the sg2042 hardware platform: it
takes hours of locktorture stress testing to trigger the livelock
once, and an interrupt can break the livelock. No user space
application has been observed to hit this problem, so there is no
need to modify user space WRITE_ONCE(). The vDSO code runs in user
space context as well, so its WRITE_ONCE() does not need the errata
fence either.

Acked-by: Arnd Bergmann <arnd@arndb.de>
Reviewed-by: Alexandre Ghiti <alexghiti@rivosinc.com>
Reviewed-by: Leonardo Bras <leobras@redhat.com>
Reviewed-by: Inochi Amaoto <inochiama@gmail.com>
Tested-by: Han Gao <gaohan@iscas.ac.cn>
Tested-by: Yao Zi <me@ziyao.cc>
Cc: Chen Wang <unicorn_wang@outlook.com>
Cc: Xiaoguang Xing <xiaoguang.xing@sophgo.com>
Cc: Paul Walmsley <pjw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>
Co-developed-by: Han Gao <gaohan@iscas.ac.cn>
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
Reviewed-by: Drew Fustini <fustini@kernel.org>
Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
---
Changelog

v8:
 - Add Reviewed-by: Drew Fustini <fustini@kernel.org>, who tested v7
   on QEMU -cpu thead-c906 with CONFIG_DEBUG_VIRTUAL=y: it boots fine
   and the vDSO has no entries in .alternative.
 - Refine the tile.

v7:
https://lore.kernel.org/linux-riscv/20261124-write_once-v7-1-4158a930aa80@kernel.org/
 - Define BUILD_VDSO for the riscv vDSO build (as arm64, powerpc and
   others do) and use it to keep the WRITE_ONCE errata alternative out
   of the vDSO. The vdso getrandom code uses WRITE_ONCE(), so v6 added
   .alternative entries to the vDSO and booting with
   CONFIG_DEBUG_VIRTUAL=y hit VIRTUAL_BUG_ON() in vmalloc_to_page(),
   as reported by Drew Fustini:
   https://lore.kernel.org/linux-riscv/awPgjwuswbjeDftg@thelio/
   Fold in Han Gao's "riscv: vdso: Define BUILD_VDSO" patch:
   https://lore.kernel.org/linux-riscv/20261124-riscv-vdso-build-vdso-v1-1-c52b0b3592dc@iscas.ac.cn/
 - Clarify in the commit message why user space and the vDSO are not
   affected by the livelock.
 - Rebase on v7.4-rc4.

v6:
https://lore.kernel.org/linux-riscv/20261120012712.1957564-1-guoren@kernel.org/
 - Refine the title
 - Focus on SG2042 fixup
 - Rebase on v7.4-rc3

v5:
https://lore.kernel.org/linux-riscv/20260421143154.1590156-1-guoren@kernel.org/
 - Add Acked-by: Arnd Bergmann <arnd@arndb.de> for asm/generic
 - Add Reviewed-by: Inochi Amaoto <inochiama@gmail.com>
 - Rebase on v7.0

v4:
https://lore.kernel.org/linux-riscv/20260412143116.1445893-1-guoren@kernel.org/
 - Add Reviewed-by: Alexandre Ghiti <alexghiti@rivosinc.com>
   (https://lore.kernel.org/linux-riscv/1cfdf6c1-a384-43ad-9588-284335d073f7@ghiti.fr/)
 - Add Tested-by: Yao Zi <me@ziyao.cc>
 - Rebase on v7.0-rc7

v3:
https://lore.kernel.org/linux-riscv/20260125063941.443777-1-guoren@kernel.org/
 - Rebase on 6.19-rc6.
 - Remove errata_list_vendors patch which has been merged.
 - Add Tested-by tag.

v2:
https://lore.kernel.org/linux-riscv/20250713155321.2064856-1-guoren@kernel.org/
 - Add new header file for errata_list_vendors.
 - Rebase newest kernel version.

v1:
https://lore.kernel.org/all/20241214143039.4139398-1-guoren@kernel.org/
---
Changes in v8:
- Add Reviewed-by: Drew Fustini <fustini@kernel.org>, who tested v7
  on QEMU -cpu thead-c906 with CONFIG_DEBUG_VIRTUAL=y: it boots fine
  and the vDSO has no entries in .alternative.
- No functional change; code is identical to v7.
- Link to v7: https://patch.msgid.link/20261124-write_once-v7-1-4158a930aa80@kernel.org

To: Paul Walmsley <pjw@kernel.org>
To: Palmer Dabbelt <palmer@dabbelt.com>
To: Albert Ou <aou@eecs.berkeley.edu>
To: Alexandre Ghiti <alex@ghiti.fr>
To: Arnd Bergmann <arnd@arndb.de>
To: Chen Wang <chen.wang@linux.dev>
To: Inochi Amaoto <inochiama@gmail.com>
Cc: linux-riscv@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arch@vger.kernel.org
Cc: sophgo@lists.linux.dev
---
 arch/riscv/Kconfig.errata                    | 18 +++++++++++++++++
 arch/riscv/errata/thead/errata.c             | 20 +++++++++++++++++++
 arch/riscv/include/asm/errata_list_vendors.h |  3 ++-
 arch/riscv/include/asm/rwonce.h              | 30 ++++++++++++++++++++++++++++
 arch/riscv/kernel/vdso/Makefile              |  1 +
 include/asm-generic/rwonce.h                 |  2 ++
 6 files changed, 73 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/Kconfig.errata b/arch/riscv/Kconfig.errata
index 4f77b3c6d7fd..dfa99f1cfd4e 100644
--- a/arch/riscv/Kconfig.errata
+++ b/arch/riscv/Kconfig.errata
@@ -179,4 +179,22 @@ config ERRATA_THEAD_GHOSTWRITE
 
 	  If you don't know what to do here, say "Y".
 
+config ERRATA_THEAD_WRITE_ONCE
+	bool "Apply C-SKY WRITE_ONCE errata"
+	depends on ERRATA_THEAD
+	default y
+	help
+	  The early version of C-SKY C9xx cores of sg2042 & th1520 have a
+	  store merge buffer delay problem. The store merge buffer could
+	  improve the store queue performance by merging multi-store
+	  requests, but when there are no continued store requests, the
+	  prior single store request would be waiting in the store queue
+	  for a long time. That would cause significant problems for
+	  communication between multi-cores. Appending a fence w.o could
+	  immediately flush the store merge buffer and let other cores
+	  see the write result.
+
+	  This will apply the WRITE_ONCE errata to handle the non-standard
+	  behavior via appending a fence w.o instruction for WRITE_ONCE().
+
 endmenu # "CPU errata selection"
diff --git a/arch/riscv/errata/thead/errata.c b/arch/riscv/errata/thead/errata.c
index 6f1c683f0ec0..64683882d50b 100644
--- a/arch/riscv/errata/thead/errata.c
+++ b/arch/riscv/errata/thead/errata.c
@@ -168,6 +168,23 @@ static bool errata_probe_ghostwrite(unsigned int stage,
 	return true;
 }
 
+static bool errata_probe_write_once(unsigned int stage,
+				    unsigned long arch_id, unsigned long impid)
+{
+	if (!IS_ENABLED(CONFIG_ERRATA_THEAD_WRITE_ONCE))
+		return false;
+
+	/* target-c9xx cores report arch_id and impid as 0 */
+	if (arch_id != 0 || impid != 0)
+		return false;
+
+	if (stage == RISCV_ALTERNATIVES_BOOT ||
+	    stage == RISCV_ALTERNATIVES_MODULE)
+		return true;
+
+	return false;
+}
+
 static u32 thead_errata_probe(unsigned int stage,
 			      unsigned long archid, unsigned long impid)
 {
@@ -183,6 +200,9 @@ static u32 thead_errata_probe(unsigned int stage,
 
 	errata_probe_ghostwrite(stage, archid, impid);
 
+	if (errata_probe_write_once(stage, archid, impid))
+		cpu_req_errata |= BIT(ERRATA_THEAD_WRITE_ONCE);
+
 	return cpu_req_errata;
 }
 
diff --git a/arch/riscv/include/asm/errata_list_vendors.h b/arch/riscv/include/asm/errata_list_vendors.h
index 02b5ab0d23a8..678cd0d42b42 100644
--- a/arch/riscv/include/asm/errata_list_vendors.h
+++ b/arch/riscv/include/asm/errata_list_vendors.h
@@ -19,7 +19,8 @@
 #define	ERRATA_THEAD_MAE 0
 #define	ERRATA_THEAD_PMU 1
 #define	ERRATA_THEAD_GHOSTWRITE 2
-#define	ERRATA_THEAD_NUMBER 3
+#define	ERRATA_THEAD_WRITE_ONCE 3
+#define	ERRATA_THEAD_NUMBER 4
 #endif
 
 #ifdef CONFIG_ERRATA_MIPS
diff --git a/arch/riscv/include/asm/rwonce.h b/arch/riscv/include/asm/rwonce.h
new file mode 100644
index 000000000000..327a663f90d2
--- /dev/null
+++ b/arch/riscv/include/asm/rwonce.h
@@ -0,0 +1,30 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+
+#ifndef __ASM_RWONCE_H
+#define __ASM_RWONCE_H
+
+#include <linux/compiler_types.h>
+#include <asm/alternative-macros.h>
+#include <asm/vendorid_list.h>
+#include <asm/errata_list_vendors.h>
+
+#if defined(CONFIG_ERRATA_THEAD_WRITE_ONCE) && !defined(NO_ALTERNATIVE) \
+					    && !defined(BUILD_VDSO)
+
+#define __WRITE_ONCE(x, val)				\
+do {							\
+	*(__volatile__ typeof(x) *)&(x) = (val);	\
+	asm volatile(ALTERNATIVE(			\
+		"nop",					\
+		"fence w, o",				\
+		THEAD_VENDOR_ID,			\
+		ERRATA_THEAD_WRITE_ONCE,		\
+		CONFIG_ERRATA_THEAD_WRITE_ONCE)		\
+		: : : "memory");			\
+} while (0)
+
+#endif /* CONFIG_ERRATA_THEAD_WRITE_ONCE && !NO_ALTERNATIVE && !BUILD_VDSO */
+
+#include <asm-generic/rwonce.h>
+
+#endif	/* __ASM_RWONCE_H */
diff --git a/arch/riscv/kernel/vdso/Makefile b/arch/riscv/kernel/vdso/Makefile
index c023046a3fd7..b99645672634 100644
--- a/arch/riscv/kernel/vdso/Makefile
+++ b/arch/riscv/kernel/vdso/Makefile
@@ -35,6 +35,7 @@ endif
 
 ccflags-y := -fno-stack-protector
 ccflags-y += -DDISABLE_BRANCH_PROFILING
+ccflags-y += -DBUILD_VDSO
 ccflags-y += -fno-builtin
 ccflags-y += $(CONFIG_CC_OPT_INLINE_MEMSET)
 ccflags-y += $(KBUILD_BASE_ISA)$(CFI_MARCH)
diff --git a/include/asm-generic/rwonce.h b/include/asm-generic/rwonce.h
index 52b969c7cef9..4e2d941f15a1 100644
--- a/include/asm-generic/rwonce.h
+++ b/include/asm-generic/rwonce.h
@@ -50,10 +50,12 @@
 	__READ_ONCE(x);							\
 })
 
+#ifndef __WRITE_ONCE
 #define __WRITE_ONCE(x, val)						\
 do {									\
 	*(volatile typeof(x) *)&(x) = (val);				\
 } while (0)
+#endif
 
 #define WRITE_ONCE(x, val)						\
 do {									\

---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
change-id: 20261124-write_once-da21d717ac72

Best regards,
--  
GUO Ren (XuanTie) <guoren@kernel.org>

