Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007111;
	b=dLc1Qu8bWBwRFbFFlrarCc53hnJ6Mr82t8qVrSLzvOrBz72Mtc3NQzT7Z4mtDgVYS6Rk
	 uDO7JJqnDkGD0g7Fy5FDHkuaWoZvZzXJReCu6WRp0pjh2duCuoxHW+IjQQxj5YmVUY0y1
	 yYZdt8Vnl+cJeZA7t943EE+5UjocxVPAzU91+1OWbxObJGLqwuyZ/E3uY+ADw211C2jEy
	 xbqdHvcVeL0sgzjhu13/shm8XtGivhbIOW9SOyNpp0HEteQCBaHIvFIVrqHGQp29sxlrq
	 fBzitJdqLjM3eCqFsd46bi+BUsMPgOWQWfl/bZAsDHsDxn1Du9va1JJxVzNWf17SSbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007111;
	h=Received:DKIM-Signature:Date:Message-ID:User-Agent:From:To:Cc:
	 Subject:References:MIME-Version:Content-Type;
	bh=pYSZDD7+t4DZA4uxbJtByyAYU/GhA3A/trCPb8dOfSA=;
	b=0ZXQnW/98aP3WnFigVg/vs+7Tl/+jaa0Fjbnvt7x+zi9/daxf2SlTfXTWc6L5+WFRJQv
	 HqyRBAFB9Sly+jh0fmcDzLMiDERoOBqPtL24f79V1Kbmb0+npcZaK23/kXb2+h66XhWAN
	 LGTngwuydSTqxFTYvhFRwSxCjyWNFQLQ9ZxwnM93KIY1yncK5ngKb+G2tT6c7YJyKBn4Q
	 FiHaJ8T3opwlZlCjjMRALQXOSValp0YuLuY7vhIjhipKIUZ7C6jBmhmz08iHnkLIKeiia
	 8YDOyCFFjeHENlYX6YZSzqcel4g1fKaydHS3jcFv9twJ7zR4uDCVtiZAveHPaTAx1XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Jc/Ib/y0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB3F606A334;
	Fri, 11 Dec 2026 16:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jc/Ib/y0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D0B91F0180E;
	Fri, 11 Dec 2026 16:38:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007110;
	bh=pYSZDD7+t4DZA4uxbJtByyAYU/GhA3A/trCPb8dOfSA=;
	h=Date:From:To:Cc:Subject:References;
	b=Jc/Ib/y0u8rUGdU78123QJZQ0dKOBT269QS7NjrXc6AaJh6Tgi0uiU6fJ3HOHyfXS
	 4CPA6wnqeCy73za5P+IptioMGJbpJ5/0Of32Ky9Em6ZuK3KqVwSIhvtrXJv0xs8b5X
	 DpuGlgmnOhth5RHVijQqeHmWyrh7IX0lbalN0Dk/mR4uRm2SlI4L2O96Dk5bCPBky/
	 UBY0ra0bFMFHVsS8mmKjpuug3W9DBDMSFoI+eiiZY002CM9OXGXU0I+OulXBSEaqCl
	 Qqju+4F9N4+x+kJbe/U1WbKrPMV13+lkVH5S69ELKAk5hR2SjS3Nlta7UlbSf/bkhi
	 a7Xw8cZ+NJA9A==
Date: Fri, 11 Dec 2026 17:38:27 +0100
Message-ID: <20261211163655.872885687@kernel.org>
User-Agent: quilt/0.69
From: Thomas Gleixner <tglx@kernel.org>
To: LKML <linux-kernel@vger.kernel.org>
Cc: Marc Zyngier <maz@kernel.org>,
 Gregory Clement <gregory.clement@bootlin.com>,
 Radu  Rendec <radu@rendec.net>,
 Alexandre Mergnat <amergnat@baylibre.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
 Alex Elder <elder@riscstar.com>,
 Mark Brown <broonie@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Talel Shenhar <talel@amazon.com>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Herve Codina <herve.codina@bootlin.com>,
 Johan Hovold <johan@kernel.org>,
 Jiri Slaby <jirislaby@kernel.org>,
 linux-arch@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>,
 linux-doc@vger.kernel.org
Subject: [patch 3/5] genirq/irqdomain: Document serialization of
 map(),unmap(),alloc() and free() callbacks
References: <20261211162752.390735087@kernel.org>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

Quite some drivers have internal locks to protect domain local data,
e.g. allocation bitmaps. That's not required because the core code provides
the required serialization as it holds domain::root::mutex across those
calls. domain::root::mutex locks the full hierarchy to which a domain is
connected. So all these operations are safe throughout the hierarchy walk.

Document this in the kernel doc of struct irq_domain_ops and the irqdomain
documentation.

Signed-off-by: Thomas Gleixner <tglx@kernel.org>
---
 Documentation/core-api/irq/irq-domain.rst |   12 ++++++++++++
 include/linux/irqdomain.h                 |    8 +++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

--- a/Documentation/core-api/irq/irq-domain.rst
+++ b/Documentation/core-api/irq/irq-domain.rst
@@ -277,6 +277,12 @@ For an interrupt controller driver to su
 4) There is no need to implement irq_domain_ops.map() and
    irq_domain_ops.unmap(). They are unused with hierarchy irq_domain.
 
+The irq_domain_ops.alloc() and irq_domain_ops.free() callbacks are fully
+serialized in the core code. The core code acquires the mutex of the root
+domain for such operations so that the hierarchy walk is fully protected.
+Drivers can rely on that serialization when accessing domain local data,
+e.g. allocation bitmaps.
+
 Note the hierarchy irq_domain is in no way x86-specific, and is
 heavily used to support other architectures, such as ARM, ARM64 etc.
 
@@ -318,3 +324,9 @@ functions.
 
 .. kernel-doc:: kernel/irq/irqdomain.c
    :internal:
+
+Related data structures
+=======================
+
+.. kernel-doc:: include/linux/irqdomain.h
+   :identifiers: irq_domain_ops
--- a/include/linux/irqdomain.h
+++ b/include/linux/irqdomain.h
@@ -94,7 +94,13 @@ void of_phandle_args_to_fwspec(struct de
  * Functions below are provided by the driver and called whenever a new mapping
  * is created or an old mapping is disposed. The driver can then proceed to
  * whatever internal data structures management is required. It also needs
- * to setup the irq_desc when returning from map().
+ * to setup the interrupt_descriptor before returning from map().
+ *
+ * The callbacks @map(), @unmap(), @alloc() and @free() callbacks are fully
+ * serialized against concurrent allocations from a domain. That's even true for
+ * hierarchical interrupt domains because the root of the hierarchy is locked
+ * for them. So drivers can rely on that serialization when accessing driver
+ * local data, e.g. allocation bitmaps.
  */
 struct irq_domain_ops {
 	int	(*match)(struct irq_domain *d, struct device_node *node,

