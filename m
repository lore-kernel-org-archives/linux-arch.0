Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691558;
	b=V6ZKwiiKXSzx7OiA4tmQuQ/IdAaS6VqiwXEq1BaBX8wpqEfMk7nwbBjuINMW/uDTbMnS
	 JHi8MHitlywOBBgIn4Mj8SdZkVFHebMRY+tIgygb7+nXQK7SxQrT80RSPdp/Msy5DfD9E
	 6DUp2Ybfao3efotIkbUxDBz8m4qjLqkAdsgbu0A4jVu/5szept7YfG1tfYutGiI1NP2Q/
	 aKyp8eozSqCWWpDhvW79CwMUcW9TGM/uXCuSJ3pvvgE42qMUvoNhcRDlJ9Td/t8bahY5N
	 IVJA6WldIv4cCX32jOASEbenLWFyi1NXQj+hWNzX0ZOziKPejIRexyIv5zAQFgtqrhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691558;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=OJ1wbAjPmown3BEK4xtCfcIAfXzDw3ZQYrr2ewRBWzY=;
	b=AdyhnOhLC50Lpd4rUdcWP8l7CkzGvNfMF5yO4pqYCno+BmMbL55bPjPsVsaHUFUNqees
	 cDYgKJxucDbob6EZlBQKZoR6KONwHQTt8Cd+lq98aWwBPiVB6BmOFvz03VROngZTEtVdF
	 KTrpklnwjRoxI3t3funtwAPVTBTEQlb/+/SbUafeJnLyiDnEd6j0KLLyJuCCjqTMvINwP
	 JeSGmTGGJX49MFJf25lltaPgjQ7dgptNPt9M4jYyNnIzfJk4bxn50YG4ODPw0GCMbSDlS
	 weubTUN1kJGlTpirSEba5vels07qow5egFvtv601xLB7pSRlP41HGu9tZV1Dn6udTbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i6SZmtML;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7BE606A32F
	for <linux-arch@vger.kernel.org>; Sat, 19 Dec 2026 14:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E7BE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i6SZmtML
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797691557; x=1829227557;
  h=date:from:to:cc:subject:message-id;
  bh=OJ1wbAjPmown3BEK4xtCfcIAfXzDw3ZQYrr2ewRBWzY=;
  b=i6SZmtMLQUamSdyXdt5JbBB2+vh6zpLmW081xixevOL7iVS7jo5LWNWY
   y8ho7+C88dty/WFnM+c2w67Ec4GeiwruT3ZEj6m9kEC/aKT3pB5EX9Zke
   zt7Rng9VQPq0n41XRzHwFSDgGu+T05f+aSK1h9oZxCp6iXxa+wVZq7dXf
   YP1Cbr62sFUe91cm9z3Tl5yF6fMy3sBdX9829p2otxwXC4KZzk/4/Sw/8
   5+/ZmbRms1VC0wjiNBkEfHcv6+/1+Tnhy6O/BHd13Bt/eYx/bC/IFTK3M
   Khb3ljby5/cESjHKciltUddCc6HZ2sMd1t7j7PXm8Xh1/Bw0N4vmBs0a9
   A==;
X-CSE-ConnectionGUID: N8t5gW4JRt+GbSdIcib/8w==
X-CSE-MsgGUID: rmdPg2KUTCu9Wn33Oy1XwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6776905"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6776905"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 06:45:56 -0800
X-CSE-ConnectionGUID: zp34A0KmRs+sEbyoV9A5ng==
X-CSE-MsgGUID: +emMKpF+R+ufZtJJQd9K+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18362080"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 19 Dec 2026 06:45:55 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xevh2-00000000TP9-2nzh;
	Sat, 19 Dec 2026 14:45:52 +0000
Date: Sat, 19 Dec 2026 22:45:10 +0800
From: kernel test robot <lkp@intel.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: linux-arch@vger.kernel.org
Subject: [arnd-asm-generic:asm-generic] BUILD SUCCESS
 467aa691fad6949b1c97ea216f5657aec6877dc4
Message-ID: <20261219224510.O0ov2zaM-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/arnd/asm-generic.git asm-generic
branch HEAD: 467aa691fad6949b1c97ea216f5657aec6877dc4  math-emu: fix wrong word index in _FP_FRAC_CLZ_4

elapsed time: 1528m

configs tested: 396
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       allnoconfig    gcc-16.2.0
alpha                      allyesconfig    gcc-14
alpha                         defconfig    clang-22
alpha          randconfig-2000-20261219    gcc-13.5.0
alpha          randconfig-2001-20261219    gcc-13.5.0
alpha          randconfig-2200-20261219    gcc-13.5.0 smatch
alpha         randconfig-r2103-20261219    clang-24   cocci
alpha         randconfig-r2305-20261219    gcc-10.5.0 sparse
arc                        allmodconfig    clang-24
arc                         allnoconfig    gcc-16.2.0
arc                        allyesconfig    clang-24
arc                    axs103_defconfig    gcc-16.2.0
arc                           defconfig    clang-22
arc            randconfig-2000-20261219    gcc-13.5.0
arc            randconfig-2001-20261219    gcc-13.5.0
arc            randconfig-2002-20261219    gcc-13.5.0
arc            randconfig-2003-20261219    gcc-13.5.0
arc            randconfig-2004-20261219    gcc-13.5.0
arc            randconfig-2005-20261219    gcc-13.5.0
arc            randconfig-2006-20261219    gcc-8.5.0
arc            randconfig-2007-20261219    gcc-8.5.0
arc            randconfig-2200-20261219    gcc-13.5.0 smatch
arc           randconfig-r2106-20261219    gcc-12.5.0 cocci
arc           randconfig-r2107-20261219    gcc-8.5.0  cocci
arc           randconfig-r2110-20261219    gcc-12.5.0 cocci
arc           randconfig-r2110-20261219    gcc-8.5.0  cocci
arc           randconfig-r2302-20261219    gcc-10.5.0 sparse
arc           randconfig-r2303-20261219    gcc-8.5.0  sparse
arc           randconfig-r2309-20261219    gcc-8.5.0  sparse
arc                  vdk_hs38_defconfig    gcc-16.2.0
arm                         allnoconfig    gcc-16.2.0
arm                        allyesconfig    clang-24
arm                    collie_defconfig    gcc-16.2.0
arm                           defconfig    clang-22
arm                 imx_v4_v5_defconfig    gcc-16.2.0
arm                  multi_v7_defconfig    gcc-16.2.0
arm            randconfig-2000-20261219    gcc-16.2.0
arm            randconfig-2001-20261219    gcc-16.2.0
arm            randconfig-2002-20261219    gcc-16.2.0
arm            randconfig-2003-20261219    gcc-8.5.0
arm            randconfig-2004-20261219    gcc-8.5.0
arm            randconfig-2005-20261219    gcc-8.5.0
arm            randconfig-2006-20261219    gcc-8.5.0
arm            randconfig-2200-20261219    gcc-15.3.0 smatch
arm           randconfig-r2302-20261219    gcc-12.5.0 sparse
arm                  vexpress_defconfig    gcc-16.2.0
arm                   wpcm450_defconfig    gcc-16.2.0
arm64                      allmodconfig    clang-24
arm64                       allnoconfig    gcc-16.2.0
arm64                         defconfig    clang-22
arm64          randconfig-2000-20261219    gcc-16.2.0
arm64          randconfig-2001-20261219    gcc-16.2.0
arm64          randconfig-2002-20261219    gcc-16.2.0
arm64          randconfig-2003-20261219    gcc-9.5.0
arm64          randconfig-2004-20261219    gcc-9.5.0
arm64          randconfig-2005-20261219    gcc-9.5.0
arm64          randconfig-2006-20261219    gcc-9.5.0
arm64          randconfig-2200-20261219    clang-17   smatch
arm64         randconfig-r2102-20261219    clang-24   cocci
arm64         randconfig-r2301-20261219    gcc-8.5.0  sparse
arm64         randconfig-r2308-20261219    gcc-16.2.0 sparse
csky                       allmodconfig    gcc-16.2.0
csky                        allnoconfig    gcc-16.2.0
csky                          defconfig    clang-22
csky           randconfig-2000-20261219    gcc-15.3.0
csky           randconfig-2001-20261219    gcc-15.3.0
csky           randconfig-2002-20261219    gcc-9.5.0
csky           randconfig-2003-20261219    gcc-9.5.0
csky           randconfig-2200-20261219    gcc-13.5.0 smatch
csky          randconfig-r2105-20261219    clang-24   cocci
csky          randconfig-r2106-20261219    gcc-8.5.0  cocci
csky          randconfig-r2106-20261219    gcc-9.5.0  cocci
csky          randconfig-r2305-20261219    gcc-8.5.0  sparse
hexagon                    alldefconfig    gcc-16.2.0
hexagon                    allmodconfig    gcc-14
hexagon                     allnoconfig    gcc-16.2.0
hexagon                       defconfig    clang-22
hexagon        randconfig-2000-20261219    gcc-15.3.0
hexagon        randconfig-2001-20261219    gcc-15.3.0
hexagon        randconfig-2002-20261219    gcc-8.5.0
hexagon        randconfig-2003-20261219    gcc-8.5.0
hexagon        randconfig-2200-20261219    clang-23   smatch
hexagon       randconfig-r2101-20261219    clang-24   cocci
hexagon       randconfig-r2101-20261219    gcc-16.2.0 cocci
hexagon       randconfig-r2101-20261219    gcc-8.5.0  cocci
hexagon       randconfig-r2300-20261219    gcc-8.5.0  sparse
hexagon       randconfig-r2305-20261219    gcc-8.5.0  sparse
i386                       allmodconfig    gcc-14
i386                        allnoconfig    gcc-16.2.0
i386                       allyesconfig    gcc-14
i386                          defconfig    clang-22
i386           randconfig-2000-20261219    gcc-14
i386           randconfig-2001-20261219    gcc-14
i386           randconfig-2002-20261219    gcc-14
i386           randconfig-2003-20261219    gcc-14
i386           randconfig-2004-20261219    gcc-14
i386           randconfig-2005-20261219    gcc-14
i386           randconfig-2006-20261219    clang-23
i386           randconfig-2007-20261219    clang-23
i386           randconfig-2008-20261219    clang-23
i386           randconfig-2009-20261219    clang-23
i386           randconfig-2010-20261219    clang-23
i386           randconfig-2011-20261219    clang-23
i386           randconfig-2012-20261219    clang-23
i386           randconfig-2100-20261219    gcc-14     cocci
i386           randconfig-2101-20261219    gcc-14     cocci
i386           randconfig-2102-20261219    gcc-14     cocci
i386           randconfig-2103-20261219    gcc-14     cocci
i386           randconfig-2104-20261219    gcc-14     cocci
i386           randconfig-2105-20261219    gcc-14     cocci
i386           randconfig-2200-20261219    clang-23   smatch
i386           randconfig-2300-20261219    gcc-14     sparse
i386           randconfig-2301-20261219    gcc-14     sparse
i386           randconfig-2302-20261219    gcc-14     sparse
i386          randconfig-r2105-20261219    clang-24   cocci
i386          randconfig-r2107-20261219    gcc-12.5.0 cocci
i386          randconfig-r2107-20261219    gcc-9.5.0  cocci
i386          randconfig-r2110-20261219    gcc-14.4.0 cocci
i386          randconfig-r2301-20261219    gcc-10.5.0 sparse
i386          randconfig-r2306-20261219    gcc-8.5.0  sparse
i386          randconfig-r2307-20261219    gcc-16.2.0 sparse
loongarch                  allmodconfig    clang-24
loongarch                   allnoconfig    gcc-16.2.0
loongarch                     defconfig    gcc-16.2.0
loongarch          loongson32_defconfig    gcc-16.2.0
loongarch      randconfig-2000-20261219    gcc-15.3.0
loongarch      randconfig-2001-20261219    gcc-15.3.0
loongarch      randconfig-2002-20261219    gcc-8.5.0
loongarch      randconfig-2003-20261219    gcc-8.5.0
loongarch      randconfig-2200-20261219    clang-21   smatch
loongarch     randconfig-r2108-20261219    gcc-9.5.0  cocci
loongarch     randconfig-r2303-20261219    gcc-13.5.0 sparse
loongarch     randconfig-r2310-20261219    gcc-16.2.0 sparse
loongarch     randconfig-r2311-20261219    gcc-8.5.0  sparse
m68k                       allmodconfig    gcc-16.2.0
m68k                        allnoconfig    gcc-16.2.0
m68k                       allyesconfig    clang-24
m68k                          defconfig    gcc-16.2.0
m68k                  m5272c3_defconfig    gcc-16.2.0
m68k                 m5275evb_defconfig    gcc-16.2.0
m68k                 m5282evb_defconfig    gcc-16.2.0
m68k                   nettel_defconfig    gcc-16.2.0
m68k           randconfig-2000-20261219    gcc-13.5.0
m68k           randconfig-2001-20261219    gcc-13.5.0
m68k           randconfig-2200-20261219    gcc-16.2.0 smatch
m68k          randconfig-r2100-20261219    clang-24   cocci
m68k          randconfig-r2102-20261219    clang-24   cocci
m68k          randconfig-r2109-20261219    gcc-8.5.0  cocci
m68k          randconfig-r2301-20261219    gcc-12.5.0 sparse
m68k          randconfig-r2301-20261219    gcc-8.5.0  sparse
m68k          randconfig-r2311-20261219    gcc-16.2.0 sparse
m68k                     virt_defconfig    gcc-16.2.0
microblaze                  allnoconfig    gcc-16.2.0
microblaze                 allyesconfig    gcc-16.2.0
microblaze                    defconfig    gcc-16.2.0
microblaze     randconfig-2000-20261219    gcc-13.5.0
microblaze     randconfig-2001-20261219    gcc-13.5.0
microblaze     randconfig-2200-20261219    gcc-9.5.0  smatch
microblaze    randconfig-r2106-20261219    gcc-14.4.0 cocci
microblaze    randconfig-r2109-20261219    gcc-14.4.0 cocci
microblaze    randconfig-r2303-20261219    gcc-12.5.0 sparse
microblaze    randconfig-r2304-20261219    gcc-12.5.0 sparse
microblaze    randconfig-r2308-20261219    gcc-8.5.0  sparse
mips                       allmodconfig    gcc-16.2.0
mips                        allnoconfig    gcc-16.2.0
mips                       allyesconfig    gcc-16.2.0
mips               cu1000-neo_defconfig    gcc-16.2.0
mips           decstation_r4k_defconfig    gcc-16.2.0
mips                     ip22_defconfig    gcc-16.2.0
mips                 lemote2f_defconfig    gcc-16.2.0
mips                    malta_defconfig    gcc-16.2.0
mips          malta_qemu_32r6_defconfig    gcc-16.2.0
mips                maltasmvp_defconfig    gcc-16.2.0
mips                pic32mzda_defconfig    gcc-16.2.0
mips           randconfig-2000-20261219    gcc-11.5.0
mips           randconfig-2001-20261219    gcc-11.5.0
mips           randconfig-2002-20261219    gcc-11.5.0
mips           randconfig-2200-20261219    gcc-8.5.0  smatch
mips          randconfig-r2102-20261219    clang-24   cocci
mips          randconfig-r2104-20261219    clang-24   cocci
mips          randconfig-r2111-20261219    gcc-14.4.0 cocci
mips          randconfig-r2304-20261219    gcc-13.5.0 sparse
mips          randconfig-r2304-20261219    gcc-8.5.0  sparse
nios2                      allmodconfig    gcc-16.2.0
nios2                       allnoconfig    gcc-16.2.0
nios2                         defconfig    gcc-16.2.0
nios2          randconfig-2000-20261219    gcc-15.3.0
nios2          randconfig-2001-20261219    gcc-15.3.0
nios2          randconfig-2002-20261219    gcc-8.5.0
nios2          randconfig-2003-20261219    gcc-8.5.0
nios2          randconfig-2200-20261219    gcc-8.5.0  smatch
nios2         randconfig-r2300-20261219    gcc-8.5.0  sparse
nios2         randconfig-r2301-20261219    gcc-13.5.0 sparse
openrisc                   allmodconfig    gcc-16.2.0
openrisc                    allnoconfig    gcc-16.2.0
openrisc                      defconfig    gcc-16.2.0
openrisc       randconfig-2000-20261219    gcc-11.5.0
openrisc       randconfig-2001-20261219    gcc-11.5.0
openrisc       randconfig-2002-20261219    gcc-11.5.0
openrisc       randconfig-2200-20261219    gcc-16.2.0 smatch
openrisc      randconfig-r2104-20261219    clang-24   cocci
openrisc      randconfig-r2111-20261219    gcc-12.5.0 cocci
openrisc      randconfig-r2306-20261219    gcc-16.2.0 sparse
openrisc      randconfig-r2307-20261219    gcc-16.2.0 sparse
openrisc           simple_smp_defconfig    gcc-16.2.0
parisc                     allmodconfig    gcc-16.2.0
parisc                      allnoconfig    gcc-16.2.0
parisc                     allyesconfig    clang-24
parisc                        defconfig    gcc-16.2.0
parisc         randconfig-2000-20261219    gcc-15.3.0
parisc         randconfig-2001-20261219    gcc-15.3.0
parisc         randconfig-2002-20261219    clang-23
parisc         randconfig-2003-20261219    clang-23
parisc         randconfig-2200-20261219    gcc-15.3.0 smatch
parisc        randconfig-r2103-20261219    gcc-8.5.0  cocci
parisc        randconfig-r2304-20261219    gcc-10.5.0 sparse
parisc64                      defconfig    gcc-16.2.0
powerpc              adder875_defconfig    gcc-16.2.0
powerpc                    allmodconfig    gcc-16.2.0
powerpc                     allnoconfig    gcc-16.2.0
powerpc                bamboo_defconfig    gcc-16.2.0
powerpc              ge_imp3a_defconfig    gcc-16.2.0
powerpc        randconfig-2000-20261219    clang-24
powerpc        randconfig-2001-20261219    clang-24
powerpc        randconfig-2002-20261219    clang-24
powerpc        randconfig-2003-20261219    clang-23
powerpc        randconfig-2004-20261219    clang-23
powerpc        randconfig-2200-20261219    clang-23   smatch
powerpc       randconfig-r2108-20261219    gcc-8.5.0  cocci
powerpc       randconfig-r2109-20261219    gcc-12.5.0 cocci
powerpc       randconfig-r2307-20261219    gcc-8.5.0  sparse
powerpc               tqm8541_defconfig    gcc-16.2.0
powerpc                  warp_defconfig    gcc-16.2.0
powerpc64      randconfig-2000-20261219    clang-24
powerpc64      randconfig-2001-20261219    clang-24
powerpc64      randconfig-2002-20261219    clang-24
powerpc64      randconfig-2003-20261219    clang-23
powerpc64      randconfig-2004-20261219    clang-23
powerpc64      randconfig-2200-20261219    clang-21   smatch
powerpc64     randconfig-r2100-20261219    clang-24   cocci
powerpc64     randconfig-r2105-20261219    gcc-8.5.0  cocci
powerpc64     randconfig-r2111-20261219    gcc-9.5.0  cocci
powerpc64     randconfig-r2300-20261219    gcc-12.5.0 sparse
powerpc64     randconfig-r2304-20261219    gcc-8.5.0  sparse
riscv                      allmodconfig    clang-24
riscv                       allnoconfig    gcc-16.2.0
riscv                      allyesconfig    clang-24
riscv                         defconfig    gcc-16.2.0
riscv                         defconfig    gcc-16.2.0
riscv          randconfig-2000-20261219    gcc-16.2.0
riscv          randconfig-2001-20261219    gcc-16.2.0
riscv          randconfig-2002-20261219    gcc-16.2.0
riscv          randconfig-2003-20261219    gcc-16.2.0
riscv          randconfig-2004-20261219    gcc-16.2.0
riscv          randconfig-2005-20261219    gcc-16.2.0
riscv          randconfig-2006-20261219    gcc-16.2.0
riscv          randconfig-2007-20261219    gcc-16.2.0
riscv          randconfig-2200-20261219    gcc-12.5.0 smatch
riscv         randconfig-r2107-20261219    gcc-14.4.0 cocci
riscv         randconfig-r2111-20261219    gcc-8.5.0  cocci
riscv         randconfig-r2300-20261219    gcc-10.5.0 sparse
riscv         randconfig-r2303-20261219    gcc-8.5.0  sparse
riscv         randconfig-r2305-20261219    gcc-12.5.0 sparse
riscv         randconfig-r2306-20261219    gcc-16.2.0 sparse
riscv         randconfig-r2308-20261219    gcc-16.2.0 sparse
s390                       allmodconfig    clang-24
s390                        allnoconfig    gcc-16.2.0
s390                       allyesconfig    gcc-16.2.0
s390                          defconfig    gcc-16.2.0
s390           randconfig-2000-20261219    gcc-12.5.0
s390           randconfig-2001-20261219    gcc-12.5.0
s390           randconfig-2002-20261219    gcc-12.5.0
s390           randconfig-2003-20261219    gcc-12.5.0
s390           randconfig-2004-20261219    gcc-12.5.0
s390           randconfig-2005-20261219    gcc-12.5.0
s390           randconfig-2006-20261219    gcc-16.2.0
s390           randconfig-2007-20261219    gcc-16.2.0
s390           randconfig-2200-20261219    clang-17   smatch
s390          randconfig-r2100-20261219    gcc-16.2.0 cocci
s390          randconfig-r2100-20261219    gcc-8.5.0  cocci
s390          randconfig-r2103-20261219    clang-24   cocci
s390          randconfig-r2108-20261219    gcc-14.4.0 cocci
s390          randconfig-r2311-20261219    gcc-16.2.0 sparse
sh                         allmodconfig    gcc-14
sh                          allnoconfig    gcc-16.2.0
sh                         allyesconfig    clang-24
sh                            defconfig    clang-24
sh          ecovec24-romimage_defconfig    gcc-16.2.0
sh                  edosk7705_defconfig    gcc-16.2.0
sh                    kfr2r09_defconfig    gcc-16.2.0
sh                    landisk_defconfig    gcc-16.2.0
sh                    polaris_defconfig    gcc-16.2.0
sh                    r7780mp_defconfig    gcc-16.2.0
sh             randconfig-2000-20261219    gcc-16.2.0
sh             randconfig-2001-20261219    gcc-16.2.0
sh             randconfig-2002-20261219    gcc-16.2.0
sh             randconfig-2003-20261219    gcc-16.2.0
sh             randconfig-2004-20261219    gcc-16.2.0
sh             randconfig-2005-20261219    gcc-16.2.0
sh             randconfig-2006-20261219    gcc-16.2.0
sh             randconfig-2007-20261219    gcc-16.2.0
sh             randconfig-2200-20261219    gcc-13.5.0 smatch
sh            randconfig-r2101-20261219    clang-24   cocci
sh            randconfig-r2103-20261219    clang-24   cocci
sh            randconfig-r2104-20261219    gcc-16.2.0 cocci
sh            randconfig-r2302-20261219    gcc-13.5.0 sparse
sh                     se7750_defconfig    gcc-16.2.0
sh                     se7780_defconfig    gcc-16.2.0
sparc                      alldefconfig    gcc-16.2.0
sparc                       allnoconfig    gcc-16.2.0
sparc                         defconfig    gcc-16.2.0
sparc          randconfig-2000-20261219    gcc-14
sparc          randconfig-2001-20261219    gcc-14
sparc          randconfig-2002-20261219    gcc-15.3.0
sparc          randconfig-2003-20261219    gcc-15.3.0
sparc          randconfig-2200-20261219    gcc-16.2.0 smatch
sparc         randconfig-r2102-20261219    gcc-16.2.0 cocci
sparc         randconfig-r2103-20261219    gcc-16.2.0 cocci
sparc         randconfig-r2105-20261219    gcc-16.2.0 cocci
sparc         randconfig-r2300-20261219    gcc-13.5.0 sparse
sparc         randconfig-r2310-20261219    gcc-8.5.0  sparse
sparc64                    allmodconfig    gcc-16.2.0
sparc64                       defconfig    clang-24
sparc64        randconfig-2000-20261219    gcc-14
sparc64        randconfig-2001-20261219    gcc-14
sparc64        randconfig-2002-20261219    gcc-15.3.0
sparc64        randconfig-2003-20261219    gcc-15.3.0
sparc64        randconfig-2200-20261219    clang-24   smatch
sparc64       randconfig-r2101-20261219    clang-24   cocci
sparc64       randconfig-r2110-20261219    gcc-9.5.0  cocci
sparc64       randconfig-r2302-20261219    gcc-8.5.0  sparse
um                         allmodconfig    clang-24
um                          allnoconfig    gcc-16.2.0
um                         allyesconfig    gcc-14
um                            defconfig    clang-24
um                       i386_defconfig    clang-24
um             randconfig-2000-20261219    gcc-14
um             randconfig-2001-20261219    gcc-14
um             randconfig-2002-20261219    gcc-15.3.0
um             randconfig-2003-20261219    gcc-15.3.0
um             randconfig-2200-20261219    gcc-14     smatch
um            randconfig-r2100-20261219    clang-24   cocci
um            randconfig-r2104-20261219    clang-24   cocci
um            randconfig-r2105-20261219    clang-24   cocci
um                     x86_64_defconfig    clang-24
x86_64                     allmodconfig    gcc-14
x86_64                      allnoconfig    gcc-16.2.0
x86_64                     allyesconfig    gcc-14
x86_64                        defconfig    clang-24
x86_64                            kexec    gcc-14
x86_64         randconfig-2000-20261219    gcc-14
x86_64         randconfig-2001-20261219    gcc-14
x86_64         randconfig-2002-20261219    gcc-14
x86_64         randconfig-2003-20261219    gcc-14
x86_64         randconfig-2004-20261219    gcc-14
x86_64         randconfig-2005-20261219    gcc-14
x86_64         randconfig-2006-20261219    gcc-14
x86_64         randconfig-2007-20261219    gcc-14
x86_64         randconfig-2008-20261219    gcc-14
x86_64         randconfig-2009-20261219    gcc-14
x86_64         randconfig-2010-20261219    gcc-14
x86_64         randconfig-2011-20261219    gcc-14
x86_64         randconfig-2100-20261219    gcc-14     cocci
x86_64         randconfig-2101-20261219    gcc-14     cocci
x86_64         randconfig-2102-20261219    gcc-14     cocci
x86_64         randconfig-2103-20261219    gcc-14     cocci
x86_64         randconfig-2104-20261219    gcc-14     cocci
x86_64         randconfig-2105-20261219    gcc-14     cocci
x86_64         randconfig-2200-20261219    clang-23   smatch
x86_64         randconfig-2300-20261219    gcc-14     sparse
x86_64         randconfig-2301-20261219    gcc-14     sparse
x86_64         randconfig-2302-20261219    gcc-14     sparse
x86_64        randconfig-r2102-20261219    gcc-8.5.0  cocci
x86_64        randconfig-r2109-20261219    gcc-9.5.0  cocci
x86_64        randconfig-r2303-20261219    gcc-10.5.0 sparse
x86_64        randconfig-r2305-20261219    gcc-13.5.0 sparse
x86_64        randconfig-r2310-20261219    gcc-16.2.0 sparse
x86_64                         rhel-9.4    gcc-14
x86_64                     rhel-9.4-bpf    clang-23
x86_64                    rhel-9.4-func    gcc-14
x86_64              rhel-9.4-kselftests    gcc-14
x86_64                   rhel-9.4-kunit    clang-23
x86_64                     rhel-9.4-ltp    clang-23
x86_64                    rhel-9.4-rust    clang-23
xtensa                      allnoconfig    gcc-16.2.0
xtensa                     allyesconfig    gcc-16.2.0
xtensa            nommu_kc705_defconfig    gcc-16.2.0
xtensa         randconfig-2000-20261219    gcc-15.3.0
xtensa         randconfig-2001-20261219    gcc-15.3.0
xtensa         randconfig-2002-20261219    gcc-15.3.0
xtensa         randconfig-2003-20261219    gcc-15.3.0
xtensa         randconfig-2200-20261219    gcc-8.5.0  smatch
xtensa        randconfig-r2104-20261219    gcc-8.5.0  cocci
xtensa        randconfig-r2108-20261219    gcc-12.5.0 cocci
xtensa        randconfig-r2302-20261219    gcc-8.5.0  sparse
xtensa        randconfig-r2309-20261219    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
