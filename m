Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947458;
	b=O4Sc/42n0SAZLngU+pQ0VWY8hBfQsFcHvZYbrh6aRbPyqgYsYutUZzCq7wcXBwvQHR45
	 OOo+/szNlKSK+yA7ybLkzoxqccHhF1/brf8ZsT5/A7KOQCPkS+WXI4VmhQevQwdCJ2l0a
	 c/jcEL9XF/sasaRmC/XsbS0g0718u9WGDNspen85ZlEO5Fj8Tc7Bdz885q8Ihr2XMNmjQ
	 SJxtiRMqpAHcl4Ho508Ssg9vcpxb+mzGm5CCiWLYjILp/oBzhJ8iIvi6kMr+XW0jUuKmV
	 RRzS7uvwbVrOVb1k7KkCwq6hXPkEQeNQQIF17r9BLAQwRhc0E8LE49kMZXlNJbp+goQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947458;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=0fUGVZkJqe/9dW0Hzxea2B+o2re4tVA3cdHxCe20D+4=;
	b=uylL/2E/01pv6GIFXhyiwKyvwEQBBnTMXqIuD93HxKrdDBkdmCOtKBocUkt22vf/9hpz
	 6mE86F4n6EZAVaL28kPedARgXiZHDqYQjhJE2J5yHQHm1E7C4GFdzFSLnSRCNqs9SgwsA
	 Ce4DwEsYmm7UJbVO261Go48E4mxEEipwGo8S4kK/GIxo3KCM9fsCxM5oRtkKAyX7dVbGa
	 ho5ui7X/uJbJZUwPntDOhYsIibtARgczllf3+wHIOPlvmTe0N52wLug5UJSKKi2xnUPdU
	 3UOJ+noqv5ooAESkJoEiNM74kLsllEsOlfgN4p5dNsk8eieMLcMB9o4PC700rU6Siug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=d9zzcIiq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qBB4hYbD;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23158606A31A
	for <linux-arch@vger.kernel.org>; Tue, 22 Dec 2026 13:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23158606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=d9zzcIiq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qBB4hYbD
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 285CE7A01D3
	for <linux-arch@vger.kernel.org>; Tue, 22 Dec 2026 08:50:57 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Tue, 22 Dec 2026 08:50:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm3; t=1797947455; x=1798033855; bh=0f
	UGVZkJqe/9dW0Hzxea2B+o2re4tVA3cdHxCe20D+4=; b=d9zzcIiqg1Jkg/vXP5
	jncynOeatZPCkjQ6dZ/QYY1ahCy3ZOf3Cu1P+/7YcpOxaSd1l0AXmZJKjdxsaSOC
	pbIiof/ydqr0d0gpBBYaPx8j+h3FcwSZvqwS8cGoIUhWiobgjtMK5MeOsGf71enC
	E2+ZVv+WiiLFzcuPhuiM4KEHBGkZtJqeT5YmpTZpKbut2dzVszCBgq/4ZtDRr+gW
	yFntoAk/qvgMOYIjM+kMuQ5kVVmzfN5caByudTAjTLnBP44K5xrF9GmGcZQ4OAVl
	6FyF0Yce5q9V2T4urpdHykNYvasd/ax0laANkSt0CcR8by8yhmus6/3B4gTmikqr
	+VfQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797947455; x=1798033855; bh=0fUGVZkJqe/9dW0Hzxea2B+o2re4
	tVA3cdHxCe20D+4=; b=qBB4hYbD6MpaAX6o/3jefSQHbx2MZRZHhl3MK8jGejH/
	j3fHEl01cHSyEdY62fbz9wouxZ5K6n2eaGk7V4JtZ5sL+RroIT/4esYPITbem7IX
	AI0shMNut0YFaGTFakeLUS3NRZFLPPvcR0fEnOZ2qNoxZ5hr/FtV0tYy74Dd5G97
	k3ChX9BcN7JJf1z7tvWBqscausVzoBCSPwK2venEO6bjLTSkhsCalRimQh/kgsQw
	+3HbzYZsL1FlGz0nXjlazJzQv4j8+utVTjkrPMHp1NlQsNCWuPX2nKguX7UCfl1u
	LgTokEYBpmgntw/nPORiSHwujL5ehHmMxF9oy7W/7w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797947455; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFyY2hAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:ElGqzgmdw+abMxKvY5zGkl5NE9Ie7VzPXs8UEkI/0H11vW4
	bLbW1ooUFE7C5eqsKoJcK15lL6425SajYtSSUF+kBQHZJhWDJaQlMc41TQPSJu4c
	9/uLnHHDhrrUlY4dgCNa5k5o3MjCaeO7kLtsoi+NfXOwofUXJvHT/sjN0T5erHvs
	HZnLlCId9XbTqxCPrjMCJi+HYNtob8RaYscsutd40vyJaIR88FEjzXQeJU0mrx1X
	N4GDaEpK8Wsk7+0mMYMdDWNXpp19Z89Oh/Xrru8P4N9ZOnjjLTEp74A58Zg5hT2v
	PGz/SAw2uXTjFVZCkkdgkRsjjSStARuHfrZ5oAA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:zuLVl8kXLUsVRybPSdwS16uptOBE5khx7z9s9qxN4I4=:2ZGv/hzIFZe6Ol97d029G1JPhvSiZ1zXyPRYVYHaZLw=;
X-ME-Sender: <xms:PYAqa66HGtsZxsfWPrV3IZiI9STpab4pWpi9NGql4Y7RxiyMYlrUiw>
    <xme:PYAqa-vsKPS1A2CLq3u1EapLqeM5r-071XpqR-ycJ75yqV8qUbTvEt25tFldY-CIH
    uNVh9-EKnY_YjEp7EDhm2ke8dZ1GnB8GjRe9CHKJIvEB4ZMbyQWcAw>
X-ME-Proxy-Cause: dmFkZTE6GY5o9RASaXY6DgYZqjYB+48UeXPWs6zXYbTWvOKitD4gfjkz/mZDWjCf6Q4yIn
    y0nijbBP1d4jaViAa+9ACxjQbnLTEQxxYsbNq8Y0+cDzTTgKX+dAjUkq0iuMXhUhW7fmIF
    X6FfVbm6qRmWhxXf+79NxtDG1+NbQ4V0Zdp8fHBLzWr++1abkq8iqag416xJipr+NF2zkM
    XjbwFhOmRCLAyaYFRx5eRqpq5TvLCX6vyFzFBdveHnBYOwyW11AjPlb7XydwWovP/OGGuj
    kHmxcxYSHK20A0BJuBOBw+DafEEghvgjEs5udWs6wuvm99hkzYmsufFKmK8uDdkO0wWYmh
    jIOmCDTiWc5sli3a8Dnbsp1adTvpkUcZeFZqHI1aV6nx/fncdfnkSQ+S1Zjl9ahTeUdh8X
    pW3MHAdMmC8QR2Txitc9aST4RdCG96Vc5BB2q5BEkj0uqh3vNjfUKwg2/E2O8KkxgE4ON6
    KkKbBF4npzZCnWHrV9EI+2t66kywHJUOh0HbaKaxkS+WlawueK+0zc2KptOiQ9PEzDRpKs
    TpbZ/jOdAh1wh877dS4CPZujDU3BoNHalJRfhV5wVWVuz+85IajKPKkv5WptcvLeZu9YHf
    YRKBQDetmZTEYpA8NnkxqZ+IAHDKm7vVYbmxemBMXKb5Zk0IsZf/AA+Sw7Iw
X-ME-Proxy: <xmx:PoAqawdmmAg5RVGJ1mBNCUWwxRfFdpXBXs4MfJiKD2wl1ZHc7WaojA>
    <xmx:PoAqayU8k78dCYqu5pSmzUgaieAPiDnrJb2rrrKq07D1UfxKbrcvaA>
    <xmx:PoAqa5fjqM_LkvExnT_PBC3Hbxxj2oh4SS_JBBCfZI0IVG93TAX2PQ>
    <xmx:PoAqa-NRxUtCa6_CgucHdqYHvFG6YGOM3GQ6LOl-g6DxP2mllQ3Udw>
    <xmx:P4Aqa5SWY-NAee0AUXd8UDE3KgIdn_zWOMEmPUGhqxchovElufbWMiJK>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C164332A009C; Tue, 22 Dec 2026 08:50:53 -0500 (EST)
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
Date: Tue, 22 Dec 2026 14:50:33 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Linus Torvalds" <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Linux-Arch <linux-arch@vger.kernel.org>
Message-Id: <d5ddfd85-d070-4f21-9bb6-aa9f4a756848@app.fastmail.com>
Subject: [GIT PULL] asm-generic: cross-architecture updates for 7.5
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/arnd/asm-generic.git tags/asm-generic-7.5

for you to fetch changes up to 467aa691fad6949b1c97ea216f5657aec6877dc4:

  math-emu: fix wrong word index in _FP_FRAC_CLZ_4 (2026-12-18 12:40:28 +0100)

----------------------------------------------------------------
asm-generic updates for 7.5

A number separate cleanups made it in this time:

 - Thomas Huth finishes his work to change the "__ASSEMBLY__" checks
   in headers to the predefined "__ASSEMBLER__". This is the majority
   of the changes here.

 - Simon Schuster and Vineet Gupta contribute patches to stop using
   libgcc on nios2 and arc, I added another patch for openrisc to do
   the same. Only arch/parisc now still uses libgcc, but changing that
   would require a more invasive patch.

 - Julian Vetter cleans up the "__get_unaligned" helpers in the
   common headers.

Another series to unify the various architecture specific syscall.tbl
files did not make it this time.

----------------------------------------------------------------
Arnd Bergmann (2):
      Merge tag 'nios2_updates_for_v7.5' of git://git.kernel.org/pub/scm/linux/kernel/git/dinguyen/linux into HEAD
      openrisc: stop using libgcc

Dinh Nguyen (2):
      lib: extract 32bit mul/div helpers from nios2 into GENERIC_LIB
      nios2: Drop usage of libgcc in favour of GENERIC_LIB_*

Imre Kaloz (1):
      math-emu: fix wrong word index in _FP_FRAC_CLZ_4

Julian Vetter (2):
      include/linux/unaligned.h: remove deprecated __get_unaligned_cpuX() helpers
      tools/include/linux/jhash.h: replace __get_unaligned_cpu32 in jhash function

Randy Dunlap (1):
      asm-generic/io.h: fix grammar typos

Simon Schuster (1):
      nios2: export __divsi3_table

Thomas Huth (14):
      of: fdt: Replace __ASSEMBLY__ with __ASSEMBLER__ in of_fdt.h header file
      smccc: Replace __ASSEMBLY__ with __ASSEMBLER__
      ARM: PXA: Replace __ASSEMBLY__ with __ASSEMBLER__
      ARM: BCM7XXX: Replace __ASSEMBLY__ with __ASSEMBLER__
      arm: Replace __ASSEMBLY__ with __ASSEMBLER__ in ptrace uapi header
      arm: Replace __ASSEMBLY__ with __ASSEMBLER__ in non-uapi headers
      hexagon: Replace __ASSEMBLY__ with __ASSEMBLER__ in uapi headers
      hexagon: Replace __ASSEMBLY__ with __ASSEMBLER__ in non-uapi headers
      asm-generic: Replace __ASSEMBLY__ with __ASSEMBLER__ in uapi headers
      uapi: Replace __ASSEMBLY__ with __ASSEMBLER__ in uapi headers
      asm-generic: Replace __ASSEMBLY__ with __ASSEMBLER__ in non-uapi headers
      include: Replace __ASSEMBLY__ with __ASSEMBLER__ in non-uapi headers
      treewide: Stop defining __ASSEMBLY__ for assembler files
      selftests: vDSO: Fix header search list for vgetrandom-chacha.S

Vineet Gupta (4):
      ARC: math emul: elide 64/64 divide and floating point routines
      ARC: math emul: use existing lib versions of libgcc routines
      Revert "ARC: Strip libgcc debug information when generating BTF"
      ARC: stop linking libgcc

 Documentation/dev-tools/checkuapi.rst              |  2 +-
 Makefile                                           |  2 +-
 arch/alpha/boot/compressed/Makefile                |  2 +-
 arch/arc/Kconfig                                   | 10 +++
 arch/arc/Makefile                                  | 13 +--
 arch/arc/kernel/arcksyms.c                         | 37 ---------
 arch/arc/lib/Makefile                              |  8 --
 arch/arm/include/asm/assembler.h                   |  2 +-
 arch/arm/include/asm/barrier.h                     |  4 +-
 arch/arm/include/asm/cache.h                       |  2 +-
 arch/arm/include/asm/cp15.h                        |  4 +-
 arch/arm/include/asm/cputype.h                     |  4 +-
 arch/arm/include/asm/current.h                     |  4 +-
 arch/arm/include/asm/delay.h                       |  4 +-
 arch/arm/include/asm/domain.h                      |  8 +-
 arch/arm/include/asm/fpstate.h                     |  2 +-
 arch/arm/include/asm/ftrace.h                      |  6 +-
 arch/arm/include/asm/hardware/cache-b15-rac.h      |  2 +-
 arch/arm/include/asm/hardware/cache-l2x0.h         |  4 +-
 arch/arm/include/asm/hardware/dec21285.h           |  2 +-
 arch/arm/include/asm/hardware/ioc.h                |  2 +-
 arch/arm/include/asm/hardware/iomd.h               |  4 +-
 arch/arm/include/asm/hardware/memc.h               |  2 +-
 arch/arm/include/asm/hwcap.h                       |  2 +-
 arch/arm/include/asm/irq.h                         |  2 +-
 arch/arm/include/asm/kexec.h                       |  4 +-
 arch/arm/include/asm/kgdb.h                        |  4 +-
 arch/arm/include/asm/linkage.h                     |  4 +-
 arch/arm/include/asm/mach/arch.h                   |  2 +-
 arch/arm/include/asm/mcpm.h                        |  4 +-
 arch/arm/include/asm/memory.h                      |  4 +-
 arch/arm/include/asm/mpu.h                         |  4 +-
 arch/arm/include/asm/opcodes.h                     | 12 +--
 arch/arm/include/asm/page.h                        |  4 +-
 arch/arm/include/asm/pgtable-2level.h              |  4 +-
 arch/arm/include/asm/pgtable-3level.h              |  4 +-
 arch/arm/include/asm/pgtable-nommu.h               |  4 +-
 arch/arm/include/asm/pgtable.h                     |  8 +-
 arch/arm/include/asm/probes.h                      |  4 +-
 arch/arm/include/asm/proc-fns.h                    |  4 +-
 arch/arm/include/asm/ptrace.h                      |  4 +-
 arch/arm/include/asm/system_info.h                 |  4 +-
 arch/arm/include/asm/system_misc.h                 |  4 +-
 arch/arm/include/asm/thread_info.h                 |  2 +-
 arch/arm/include/asm/thread_notify.h               |  2 +-
 arch/arm/include/asm/tlbflush.h                    | 10 +--
 arch/arm/include/asm/tls.h                         |  4 +-
 arch/arm/include/asm/unified.h                     |  6 +-
 arch/arm/include/asm/unwind.h                      |  4 +-
 arch/arm/include/asm/v7m.h                         |  4 +-
 arch/arm/include/asm/vdso.h                        |  4 +-
 arch/arm/include/asm/vdso/cp15.h                   |  4 +-
 arch/arm/include/asm/vdso/gettimeofday.h           |  4 +-
 arch/arm/include/asm/vdso/processor.h              |  4 +-
 arch/arm/include/asm/vfp.h                         |  2 +-
 arch/arm/include/asm/virt.h                        |  4 +-
 arch/arm/include/uapi/asm/ptrace.h                 |  4 +-
 arch/arm/mach-footbridge/include/mach/hardware.h   |  2 +-
 arch/arm/mach-pxa/irqs.h                           |  2 +-
 arch/arm/mach-pxa/pxa-regs.h                       |  2 +-
 arch/arm/mach-sa1100/include/mach/bitfield.h       |  2 +-
 arch/arm/mach-sa1100/include/mach/hardware.h       |  2 +-
 arch/arm/tools/gen-mach-types                      |  2 +-
 arch/arm64/kernel/vdso32/Makefile                  |  1 -
 arch/hexagon/include/asm/hexagon_vm.h              |  4 +-
 arch/hexagon/include/asm/mem-layout.h              |  6 +-
 arch/hexagon/include/asm/page.h                    |  4 +-
 arch/hexagon/include/asm/processor.h               |  4 +-
 arch/hexagon/include/asm/thread_info.h             | 12 +--
 arch/hexagon/include/uapi/asm/registers.h          |  4 +-
 arch/loongarch/vdso/Makefile                       |  2 +-
 arch/mips/boot/compressed/Makefile                 |  2 +-
 arch/mips/vdso/Makefile                            |  2 +-
 arch/nios2/Kconfig                                 | 10 +++
 arch/nios2/Makefile                                |  4 +-
 arch/nios2/kernel/nios2_ksyms.c                    | 22 -----
 arch/nios2/lib/Makefile                            |  1 +
 arch/nios2/lib/math.c                              | 24 ++++++
 arch/openrisc/Kconfig                              | 10 +++
 arch/openrisc/Makefile                             |  3 -
 arch/openrisc/kernel/or32_ksyms.c                  | 14 ----
 arch/powerpc/boot/Makefile                         |  2 +-
 arch/powerpc/platforms/cell/spufs/Makefile         |  2 +-
 arch/s390/Makefile                                 |  2 +-
 arch/x86/boot/Makefile                             |  2 +-
 arch/x86/boot/compressed/Makefile                  |  2 +-
 arch/x86/realmode/rm/Makefile                      |  2 +-
 arch/xtensa/kernel/Makefile                        |  2 +-
 drivers/firmware/efi/libstub/Makefile              |  2 +-
 drivers/net/wan/Makefile                           |  2 +-
 include/asm-generic/barrier.h                      |  4 +-
 include/asm-generic/bug.h                          |  4 +-
 include/asm-generic/current.h                      |  2 +-
 include/asm-generic/error-injection.h              |  2 +-
 include/asm-generic/int-ll64.h                     |  6 +-
 include/asm-generic/io.h                           |  4 +-
 include/asm-generic/rwonce.h                       |  4 +-
 include/asm-generic/signal.h                       |  4 +-
 include/linux/amba/serial.h                        |  4 +-
 include/linux/annotate.h                           | 18 ++---
 include/linux/arm-smccc.h                          | 10 +--
 include/linux/cfi_types.h                          |  6 +-
 include/linux/compiler.h                           |  4 +-
 include/linux/compiler_types.h                     |  8 +-
 include/linux/edd.h                                |  4 +-
 include/linux/err.h                                |  2 +-
 include/linux/export.h                             |  2 +-
 include/linux/init.h                               |  6 +-
 include/linux/ioport.h                             |  4 +-
 include/linux/libgcc.h                             | 10 +++
 include/linux/linkage.h                            |  6 +-
 include/linux/mem_encrypt.h                        |  4 +-
 include/linux/of_fdt.h                             |  4 +-
 include/linux/pe.h                                 |  4 +-
 include/linux/platform_data/emif_plat.h            |  4 +-
 include/linux/ti-emif-sram.h                       |  2 +-
 include/linux/types.h                              |  4 +-
 include/linux/unaligned.h                          |  1 -
 include/linux/unaligned/packed_struct.h            | 46 -----------
 include/math-emu/op-4.h                            |  2 +-
 include/uapi/asm-generic/int-l64.h                 |  4 +-
 include/uapi/asm-generic/int-ll64.h                |  4 +-
 include/uapi/asm-generic/signal-defs.h             |  2 +-
 include/uapi/asm-generic/signal.h                  |  4 +-
 include/uapi/linux/a.out.h                         |  4 +-
 include/uapi/linux/const.h                         |  4 +-
 include/uapi/linux/edd.h                           |  4 +-
 include/uapi/linux/hdlc/ioctl.h                    |  4 +-
 include/uapi/linux/types.h                         |  4 +-
 lib/Kconfig                                        | 15 ++++
 lib/Makefile                                       | 10 +++
 lib/divmod.c                                       | 94 ++++++++++++++++++++++
 lib/mulsi3.c                                       | 24 ++++++
 scripts/Makefile.build                             |  2 +-
 scripts/gfp-translate                              |  2 +-
 scripts/headers_install.sh                         |  1 -
 .../sbom/tests/cmd_graph/test_savedcmd_parser.py   |  2 +-
 tools/include/asm-generic/barrier.h                |  4 +-
 tools/include/asm/alternative.h                    |  2 +-
 tools/include/linux/cfi_types.h                    |  6 +-
 tools/include/linux/compiler.h                     |  4 +-
 tools/include/linux/jhash.h                        |  9 ++-
 tools/include/linux/unaligned/packed_struct.h      | 47 -----------
 tools/include/uapi/linux/const.h                   |  4 +-
 tools/perf/check-headers.sh                        |  2 +-
 tools/testing/selftests/kvm/lib/riscv/handlers.S   |  4 -
 tools/testing/selftests/vDSO/Makefile              |  3 +-
 tools/testing/selftests/vDSO/vgetrandom-chacha.S   |  2 -
 148 files changed, 453 insertions(+), 436 deletions(-)
 create mode 100644 arch/nios2/lib/math.c
 delete mode 100644 include/linux/unaligned/packed_struct.h
 create mode 100644 lib/divmod.c
 create mode 100644 lib/mulsi3.c
 delete mode 100644 tools/include/linux/unaligned/packed_struct.h
