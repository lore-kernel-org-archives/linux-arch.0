Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007115;
	b=mtL2EnJAWHbEWHlZaMdWLnulzIwPedTJwf55gP/brmZ9wgv4/ppjF5BFM2XHqxhMqMCQ
	 D07GHLya6GizyaQFVdaUNBfJBi56vMqSTeekS6DT+OL/4CCwrhdB0mErTnColUeekSh6s
	 /XXYF8Jj8bwhJlzdBgZTO+a1bQz3PZoML9fAurAK6IU8f/lwxL6kI7aL1tuHRIbsbNm2Y
	 aM8k4yKomh/k8MtAykFvum6RtpvPKxlDKje++w/VHia1MEfq+jXY19GESTwf/fW9vyjbR
	 uJSn+NBAi1n7zaxYZ0Ovplo5nOjZwViaowu7917fN6Ct1I/iiiyphwrFjrtmg/CKPzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007115;
	h=Received:DKIM-Signature:Date:Message-ID:User-Agent:From:To:Cc:
	 Subject:References:MIME-Version:Content-Type;
	bh=YrUaiYbdGiapyZ+wXDLzXjRQlHTA7veORQg2ZZ9d1yo=;
	b=pi3tyVX39giHhidz5VpU8PiPFCLv0zCmK05c1Wvp91KVitZ0B7nBjGURxOJlU+08lIN8
	 buYoyLtm/14dcfkBRI+8UO1bwc1qeY/3jrlhlbWp9yansCCxyg576FgbRproGsN85G7eH
	 nKeQgerqMYYo/i7wYCXDt7iWv+pYAP6GUbc3qKdrhnUI2afj1qczaappLwhXCCC7URW0R
	 TQut06ZJkEQ5O7cAE+60OZm/Z2YmL1HaWC3uPX0uGLMgNNE0HgAS+BQy1jSohVJ7C+z64
	 vUO15n6zuE8usx6jj07BsTcJ12PwDOrT0xsH2Y08IA9WFGnEOjM7I+LixH76rbOJM9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hy1iRKcA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36A6606A327;
	Fri, 11 Dec 2026 16:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hy1iRKcA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F8E41F01563;
	Fri, 11 Dec 2026 16:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007115;
	bh=YrUaiYbdGiapyZ+wXDLzXjRQlHTA7veORQg2ZZ9d1yo=;
	h=Date:From:To:Cc:Subject:References;
	b=Hy1iRKcAOjLbsPyZI/5Lsc3a9qfDxHW1/ay6vQ7lFifDx0r9uShIjuE/CePa4jw1A
	 lvFq/56DwI7jZcEdMEctK4Dk7E1grkIbOYuH/GMlwJDLaZaulBNyg7+8C+ssFzM6eF
	 Fn6yMSm7GvPyHvYRSZONy+VfQLKgRNfOynWMfP8Ngw7qukO9Cee05A0A33T0DJyyk3
	 /ZcyQWtjUli1VzesAlsIL0VUm6clrKhGwam8+nZjRbsNQKmHSSSwXSrbGe6Lj7ig/t
	 PO3aVWWolwzWIOCzWB3AnPVT+eScrnmRiOQfCIj90I+b4ucmXznuy6OP9l/AXKeOEm
	 FrtrLTidgzc0w==
Date: Fri, 11 Dec 2026 17:38:32 +0100
Message-ID: <20261211163655.911058663@kernel.org>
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
Subject: [patch 4/5] Documentation: irq/irq-domains: Document setup/teardown
 ordering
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

Signed-off-by: Thomas Gleixner <tglx@kernel.org>
---
 Documentation/core-api/irq/irq-domain.rst |  211 +++++++++++++++++++++++++++++-
 1 file changed, 205 insertions(+), 6 deletions(-)

--- a/Documentation/core-api/irq/irq-domain.rst
+++ b/Documentation/core-api/irq/irq-domain.rst
@@ -1,3 +1,5 @@
+.. SPDX-License-Identifier: GPL-2.0
+
 ===============================================
 The irq_domain Interrupt Number Mapping Library
 ===============================================
@@ -299,6 +301,209 @@ with the hardware managed by itself and
 parent irq_chip when needed. So we could achieve a much cleaner
 software architecture.
 
+Domain creation and removal ordering
+====================================
+
+On domain creation all resources, which are required to publish the
+interrupt domain must be allocated and initialized before the domain is
+created because the domain is published immediately when the irqdomain core
+code successfully allocated and initialized it.
+
+On teardown the reverse ordering of the setup has to be maintained.
+
+That can be easily achieved by using devm_*() functions to allocate the
+resources before the domain is created with a `devm_` prefixed variant. Then
+the driver and irq_domain core will take care of the ordering.
+
+But in some cases domain creation and teardown requires extra steps
+specific to the domain, which can't be handled by core code. To aid with
+that irq_domains provide init() and exit() callbacks at certain points in
+the setup and teardown flow.
+
+Domains with Generic interrupt chips
+------------------------------------
+
+That's in particular required when using generic interrupt chips in a
+irq_domain as the chips need to be operational before the point where the
+domain is published.
+
+So an initialization order like this::
+
+	struct irq_domain_chip_generic_info dgc_info = {
+		.name		= "chip",
+		...
+	};
+	struct irq_domain_info d_info = {
+		...
+		.ops		= &irq_generic_chip_ops,
+		.dgc_info	= &dgc_info,
+	};
+
+	domain = devm_irq_domain_instantiate(dev, &d_info);
+	initialize_generic_chip_data(domain);
+
+is wrong because drivers can allocate an interrupt in the newly published
+domain before the chip is initialized, which means any related chip
+operation will access uninitialized data.
+
+That can be avoided by providing init() and exit() callbacks in
+struct irq_domain_chip_generic_info::
+
+	struct irq_domain_chip_generic_info dgc_info = {
+		.name		= "chip",
+		...
+		.init		= chip_init,
+		.exit		= chip_exit,
+	};
+	struct irq_domain_info d_info = {
+		...
+		.ops		= &irq_generic_chip_ops,
+		.dgc_info	= &dgc_info,
+	};
+
+	d_info.init_data = ...; // Optional
+	d_info.host_data = ...;
+	domain = devm_irq_domain_instantiate(dev, &d_info);
+
+The init() callback takes care of initializing the chip. The domain
+specific data which is required to do so, is available through the domain
+pointer in the generic chip. The init() callback is allowed to fail.
+
+The exit() callback can be used to reset the chip into a default state. It
+is copied into the generic chip from gc_info. The only information
+available in the exit() callback is domain->host_data.
+
+The ordering on domain creation is:
+
+1) Allocate domain
+2) Allocate generic chip if irq_domain_info->dgc_info not NULL
+3) Invoke irq_domain_info->dgc_info.init() if not NULL
+4) Publish domain
+
+The ordering on domain removal is
+
+1) Unpublish domain
+2) Invoke irq_domain->gc->exit() if not NULL
+3) Remove generic chip if not NULL
+4) Free domain
+
+.. _init_exit_data:
+
+Data for init() and exit() callbacks
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+There are two sources of information:
+
+1) irq_domain->host_data
+
+   The domain specific data, which is available throughout the life time of
+   the domain.
+
+2) irq_domain->init_data
+
+   Init time specific data. The pointer is copied from
+   irq_domain_info->init_data and cleared when the domain is successfully
+   initialized. irq_domain_info->init_data can point to stack memory or
+   other init time only memory, so the init() callback must not cache the
+   pointer.
+
+
+Domain level init() and exit() callbacks
+----------------------------------------
+
+If the domain requires to initialize data or resources before publishing
+and teardown before removal then init() and or exit() callbacks can be
+provided in struct irq_domain_info.
+
+The init() callback is invoked after all previous initializations including
+the generic chip have been successful and it is guaranteed to be the last
+step before the domain is published and available for allocations. The
+init() callback is allowed to fail.
+
+On teardown the exit() callback is invoked first. It's not allowed to
+fail. The exit() callback pointer is copied from struct irq_domain_info
+into the domain.
+
+The following example illustrates the usage::
+
+  	struct irq_domain_info d_info = {
+		...
+		.ops		= &irq_generic_chip_ops,
+		.dgc_info	= &dgc_info,
+		.init		= domain_init,
+		.exit		= domain_exit,
+	};
+	...
+	d_info.init_data = ...; // Optional
+	d_info.host_data = ...;
+
+	domain = devm_irq_domain_instantiate(dev, &d_info);
+
+The ordering on domain creation is:
+
+1) Allocate domain
+2) Allocate generic chip if irq_domain_info->dgc_info not NULL
+3) Invoke irq_domain_info->dgc_info.init() if not NULL
+4) Invoke irq_domain_info->init() if not NULL
+5) Publish domain
+
+The ordering on domain removal is
+
+1) Unpublish domain
+2) Invoke irqdomain->exit() if not NULL
+3) Invoke irq_domain->gc->exit() if not NULL
+4) Remove generic chip if not NULL
+5) Free domain
+
+For information about init() and exit() data see :ref:`init_exit_data`.
+
+Domain pointer hen and egg problem
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Many interrupt domain implementations require that the domain pointer is
+available in the domain specific host_data structure, which is used in
+interrupt chip callbacks and other places to get access to the domain
+specific information.
+
+This creates a hen and egg problem because the domain pointer can only be
+stored in the domain data after the domain was created and published. Which
+violates the ordering and consistency requirements.
+
+There are two options to solve this problem:
+
+1) Provide a storage pointer in struct irq_domain_info::
+
+  	struct irq_domain_info d_info = {
+		...
+	};
+	...
+	d_info.store_domain = &domdata->domain;
+
+    If the pointer is not NULL irq_domain_instantiate() stores the domain
+    pointer into it right before publishing the domain.
+
+2) Use the domain init() callback
+
+   When the domain has the requirement to have the domain pointer already
+   stored for domain specific initialization then the init() callback then
+   it can do that carefully::
+
+     static int domain_init(struct irq_domain *d)
+     {
+     	struct domdata *data = d->host_data;
+
+	int ret = __domain_init_start(data);
+	if (ret)
+		return ret;
+
+	data->domain = d;
+	return __domain_init_final(data);
+     }
+
+    The driver has to ensure that the data and the contained domain pointer
+    are not propagated or leaked when __domain_init_careful() fails.
+
+
 Debugging
 =========
 
@@ -324,9 +529,3 @@ functions.
 
 .. kernel-doc:: kernel/irq/irqdomain.c
    :internal:
-
-Related data structures
-=======================
-
-.. kernel-doc:: include/linux/irqdomain.h
-   :identifiers: irq_domain_ops

