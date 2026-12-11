Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953591;
	b=EeedL8J5KmxINQtOR3/DihfOezsvo3sTpjdLJ4YD8SQzsohUZ4ppameGE95MzFrs+gfs
	 j8wVgMZ2kNuwfmr95dVtd1CGJry05XsUwguKEdXlLVtVXGv5NVpnyMicBYVmw/C92Bwvf
	 Ub8YZWihYh5VKqoF8rw4Sf1cKTVM7piqvuPb6ECLoT8aDqzLSU8aXMmwuODdDStOfq3GT
	 vaMhpVHC2fY4BROQIjJUpL+YWc4HvyHYyN/BH82kSabvSy39MCdWW6vtnKsAKU9Q87/Mb
	 ra3dqegxpNiqXQ4sJjG0/7QJk743JdP7FywYuT/YJDjaxCTPM+BQ5FHSI6RLjEjaiXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953591;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=jsOFkVo2ZBnQjEpb3m99MR+12J3l/zWKT+JpCKw4GWY=;
	b=tEiRD1M1+bUI5cHj7d2X5osxcLNAUSt2PPcKNciWiBLnF/dtRW+hFsWdYGgdIxiTayRZ
	 pf+mnVQ86Vfh0V+S2ZpoVaERl+PQp+Clvq741dnDnOuxQW+xFWvdQs6ZlJO1dCtX9BeyB
	 M64u2S62KPeGWIb7PAkiMgLQrJ8iBng5OqlgMffu8Mn4qiSlPCt9IkOVgsw/d4xv4Pp3o
	 W/qbyZmBT+5iVspYh1nwlwhQwg1ubTxJVYJJsaiLIj+1qZEKqzBMdoeAWKFuEy6raV4k/
	 94+SnsSdSk2JiBRmxUUeIZoS5AoRAxIzqE6dISXF3ED2VI7SweBhv1cRlIok29hSAjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=gZqH3REW;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF2C3606A31A;
	Fri, 11 Dec 2026 01:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF2C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=gZqH3REW
Received: from mrdev.corp.microsoft.com (192-184-212-33.fiber.dynamic.sonic.net [192.184.212.33])
	by linux.microsoft.com (Postfix) with ESMTPSA id 9477D20B7167;
	Thu, 10 Dec 2026 17:46:25 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 9477D20B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796953586;
	bh=jsOFkVo2ZBnQjEpb3m99MR+12J3l/zWKT+JpCKw4GWY=;
	h=From:To:Cc:Subject:Date:From;
	b=gZqH3REWoaOh9GSdr08AROMwLL/Ey1+Wa7qcFzw9xYJowFDBWAugeoVZ2Pn80llO9
	 b7KA8L/MM7b9w2M+gGWO3kI3iWlaPqDxtwNUyiQ8gTKbcKCy1RhaPTOayJiqpNSB6i
	 mMoohwnp0vyuoN3eVCrNF61OlTthNqyfhJrg1b70=
From: Mukesh R <mrathor@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-arch@vger.kernel.org
Cc: jgg@nvidia.com,
	jacob.pan@linux.microsoft.com,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	arnd@arndb.de,
	mrathor@linux.microsoft.com
Subject: [PATCH V5 0/5] Hyper-V: root VM iommu kernel only driver
Date: Thu, 10 Dec 2026 17:45:51 -0800
Message-ID: <20261211014556.972667-1-mrathor@linux.microsoft.com>
X-Mailer: git-send-email 2.51.2.vfs.0.1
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

This short series introduces hyperv root VM iommu kernel only driver. This
driver acts as liason between the hypervisor and iommu layer. Details are
both in the actual commits and in the comments in the file implementing it.

Thanks,
-Mukesh

V0: based on upstream hyperv-next commit be0cfab740e5

V1:
 - change order of lookup tree deletions to appease all AI agents,
   carving out hv_iommu_hyp_unmap_pages() from hv_iommu_unmap_pages().
 - change unique_id to ida subsystem management so we never ever run
   out of domain ids.
 - change hv_max_iova_width to hv_iommu_max_iova and generate proper
   mask.
 - some other minor changes.

V2:
 - Add patch (0001) to allow gfp_flags to be passed to deposit pages
   function.
 - In last main patch:
     o remove hv_iommu_setup_skip to skip devices being managed
     o remove hv_special_domain()
     o Add comments around pgsize_bitmap and IOMMU capabilities.
     o Add to lookup tree before mapping iova in the map callback
     o Unmap iova before removing from the tree in the unmap callback

V3:
 - Rebase to rc1 tag 6628e7d4c6b2 which contains both pviommu and the
   deposit memory redesign patches.
 - Add a tiny patch to rename hv_iommu_init() to hv_pviommu_init(), and
   only call it for non-root.

V4:
 - Use gfp flag in add tree function instead of GFP_KERNEL.
 - Check for HV_STATUS_DEVICE_ALREADY_IN_DOMAIN in attach device.
 - Don't call delete tree if unmap hypercall failed.
 - Don't print error if map device pages hypercall failed with enomem.
 - Minor comments fixups.

V5:
 - Remove obsolete sentence in patch 4 in the commit log referring to
   "check for null iommu_init".
 - minor changes in patch 5 to address review comments.
 - Change prot setting in hv_iommu_map_pages() and add comment.
 - Return and don't free if delete device domain hypercall fails.
 - rebase to master:e844957d87c0

Mukesh R (5):
  mshv: Add gfp flags to deposit memory logic
  PCI: hv: Export hv_build_devid_type_pci() and change return type
  mshv: Import data structs around device domains from hyperv headers
  iommu/hyperv: Only call pviommu init on non-root VMs
  x86/hyperv: Implement root partition IOMMU kernel only driver

 arch/x86/hyperv/hv_init.c             |   3 +-
 arch/x86/hyperv/irqdomain.c           |   9 +-
 arch/x86/include/asm/mshyperv.h       |   8 +-
 arch/x86/kernel/pci-dma.c             |   2 +
 drivers/hv/hv_proc.c                  |  20 +-
 drivers/iommu/hyperv/Kconfig          |  13 +
 drivers/iommu/hyperv/Makefile         |   1 +
 drivers/iommu/hyperv/hv-iommu-guest.c |   2 +-
 drivers/iommu/hyperv/hv-iommu-root.c  | 607 ++++++++++++++++++++++++++
 include/asm-generic/mshyperv.h        |  17 +-
 include/hyperv/hvgdk_mini.h           |   4 +
 include/hyperv/hvhdk_mini.h           |  15 +
 include/linux/hyperv.h                |   6 +
 13 files changed, 688 insertions(+), 19 deletions(-)
 create mode 100644 drivers/iommu/hyperv/hv-iommu-root.c

-- 
2.51.2.vfs.0.1

