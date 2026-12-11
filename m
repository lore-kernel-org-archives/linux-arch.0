Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007119;
	b=zm8GJZo5S0wiTEDMkVBFhOhrOLxvHlT+80kVt9cMegpOg/0uKyZwVf6jS36X/30OeGz5
	 E/RtNtalu6xuz84UqpgMCp7JrP70vOuEzQmZdmFEzKcpxOO1SaXknPc81L/3yDdQJa+Ee
	 CrRuoS4/O00wnWHhlhqRxYi+xiiW90o2kxCz/hjv5cqTtgv41zHbhA5TOC18AnIG93Ux0
	 k3C1Vv5Kmd/jhkWssZlhKAA858Vmy9kMjK3ftFJnpQ9sqwAkxhcLQ0LGX2DD7vGk0W/uT
	 ohTB83c5gn1N3hKUI4twzX2SfcbvpVU/XTjxKMRPpHIH8AWA433JqE10+UC3lCavPgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007119;
	h=Received:DKIM-Signature:Date:Message-ID:User-Agent:From:To:Cc:
	 Subject:References:MIME-Version:Content-Type;
	bh=5XEyM3fZE4K08dG7A7Szx7To28AUJZk6XRgcACg4/oU=;
	b=k7y7v90vRxWvNuyoP2FVVlg2ZQsv0Luz2ONHH2Z29+Plahshhifs8GrfBwGNI7a2RwfY
	 Rw0jGmKCeGZ1WCaY1IyXpc9MCIsJsj8Ywx3kruMfWjOs40CtE+EcRVu7lFNaBKqkP43HI
	 ul/+FIMwdx4x8wNSgAiCMqENF786qikr+lzWweGpZyFyuHIDM71pGGvLLEY3Dp1N739et
	 AQ+2tMfe4cgpdL4izBRj98qlDCsrFXz/eMSIY89M+GjMosmjWLGCBs2SwSZYkWn1fUvzT
	 yrrPFJ2WKegefN/EJ80IDvc3aEY4iiq9/TpWMk/1nbv5sNpyfDU7fKdiL7T9/aBbVAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2KYd3rc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A335E606A329;
	Fri, 11 Dec 2026 16:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2KYd3rc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D86401F01563;
	Fri, 11 Dec 2026 16:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007119;
	bh=5XEyM3fZE4K08dG7A7Szx7To28AUJZk6XRgcACg4/oU=;
	h=Date:From:To:Cc:Subject:References;
	b=U2KYd3rc3A+ahF1p6bDyu/nLUhKljtU9+ZEhVQn61bAHGcqxWCmgXSiXnURTDDKI8
	 ZtZuvGU+eRYp1zYPM669/xEuDr9qSC5Y1YC/E28LXz8MfNIRf2iXxYy/iA+3cg99Pi
	 owQPEmwUfR7dJEVKzQR9LLuUnobLGl8X1B/HpMjXmW5/HkigUDk5wh6hHwMQglsQVg
	 h54NXMrA9YslwLk4LzL4PwP8H4vTqyEhQliH+aGcqpB73NdeEIgToM2cZc+DYFXgHT
	 Dfke1aEND9EvX2g1Ig7VkoU+26TAFkec0rTjXjycyEQx0TMR/wjKh/IfdubxT7TqNN
	 vwgeYpB/b3UgQ==
Date: Fri, 11 Dec 2026 17:38:36 +0100
Message-ID: <20261211163655.960086988@kernel.org>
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
Subject: [patch 5/5] Documentation: irq: Document demultiplex interrupt
 domains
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

Demultiplexing interrupt domains are common and come with a boatload of
pitfalls. Debating those during review over and over is cumbersome and
tiring.

Add documentation, which describes the driver requirements and related
issues.

Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: linux-doc@vger.kernel.org
---
 Documentation/core-api/irq/demultiplexing.rst |  367 ++++++++++++++++++++++++++
 Documentation/core-api/irq/index.rst          |    1 
 Documentation/core-api/irq/irq-domain.rst     |    2 
 3 files changed, 370 insertions(+)

--- /dev/null
+++ b/Documentation/core-api/irq/demultiplexing.rst
@@ -0,0 +1,367 @@
+==============================
+Interrupt demultiplex handlers
+==============================
+
+A common scheme in hardware is to use multiplexing interrupt chips which
+combine multiple input interrupts into one output interrupt, which is
+connected to a CPU interrupt or sends a Message Signalled Interrupt.
+
+The output interrupt is handled by a demultiplexing handler with the
+following properties:
+
+1) Handles the appropriate flow for the output interrupt, i.e. level, edge,
+   eoi...
+
+2) Reads a status register from the interrupt chip to retrieve the active
+   interrupt sources.
+
+3) Invokes the interrupt handlers for each active source.
+
+4) Handles spurious interrupts on a source when there is no mapping
+   for it.
+
+Demultiplexing interrupt domains are disconnected from the hierarchy of
+interrupt domains. They have no parent domain and the demultiplexing
+handler is requested through the normal mapping mechanisms from another
+domain.
+
+
+Interrupt domain setup
+======================
+
+The setup of demultiplexing interrupt domains has to be done carefully to
+avoid common pitfalls and race conditions. Many of them apply to interrupt
+domains in general, but some are very specific to demultiplex domains.
+
+General initialization ordering
+-------------------------------
+
+As with any other interrupt domain all resources, which are required to
+publish the interrupt domain must be allocated and initialized before the
+domain is created because the domain is published immediately when the
+irqdomain core code successfully allocated and initialized it.
+
+See :ref:`Documentation/core-api/irq-domain.rst <domain_creation_and_removal_ordering>`
+
+Demultiplex specific ordering
+-----------------------------
+
+Demultiplex domains have an additional requirement. The demultiplex
+interrupt is not allocated through the domain hierarchy to which the
+demultiplex domain is connected as the demultiplexing domain has no parent
+domain. That results in a hen and egg problem.
+
+When the interrupt is requested before the domain is completely set up then
+it cannot operate because the interrupt handler needs the domain specific
+data to function.
+
+When the interrupt is requested after the domain is published then devices
+which allocate interrupts through the domain before the request can end up
+with lost interrupts especially when the device interrupts are edge type.
+
+A similar problem exists when the domain can be removed, i.e. for modular
+drivers.
+
+This can be manually solved to some extent by requesting the interrupt with
+the IRQF_NOAUTOEN flag, but that does not work for chained handlers and it
+also requires to have a proper shutdown mechanism before the domain is
+removed. See also :ref:`demultiplex_handler_selection`.
+
+The ordering issues can be solved with init() and exit)() callbacks in
+irq_domain_info::
+
+	struct irq_domain_info d_info = {
+		...
+		.init		= domain_init,
+		.exit		= domain_exit,
+	};
+
+The init() callback is the last initialization step before publishing and
+the exit() callback the first action on domain removal.
+
+init() allows to install the demultiplex interrupt at the right time::
+
+  static int domain_init(struct irq_domain *domain)
+  {
+  	struct domain_data *d = domain->host_data;
+
+	d->domain = domain;
+
+	return request_irq(d->irq, demux_handler, IRQF_..., d);
+  }
+
+Storing the domain pointer at this point in the domain specific data and
+handing this data to request_irq() is safe because:
+
+1) The domain is set up and fully functional
+
+2) If request_irq() fails, the interrupt handler has not been installed
+   so the domain specific data is nowhere used and visible.
+
+   As a consequence the domain will not be published so no drivers can
+   allocate interrupts from it.
+
+exit() ensures that the domain specific data pointer, which contains a
+pointer to the demultiplex domain is not longer in use and visible::
+
+  static int domain_init(struct irq_domain *domain)
+  {
+  	struct domain_data *d = domain->host_data;
+
+	free_irq(d->irq, d);
+  }
+
+So after that point nothing can reach the demultiplex handler anymore and
+the domain and it's resources can be safely torn down.
+
+
+Interrupt demultiplex handler variants
+======================================
+
+There are two mechanism available to set up a demultiplex handler with the
+above described ordering requirements:
+
+1) Regular interrupts
+2) Chained handlers
+
+The main difference between the two is how they are integrated into the
+interrupt core subsystem.
+
+Regular interrupts are under full control of the core interrupt subsystem:
+
+1) Do not require special knowledge about the interrupt flow as they use
+   the appropriate flow handler of the demultiplex interrupt, which has
+   been set up by the relevant interrupt domain
+
+2) Provide re-entrancy protection
+
+3) Teardown is fully synchronized
+
+4) Provide interrupt storm protection
+
+5) Are visible in /proc/interrupts and /proc/irq/$IRQ
+
+6) Affinity can be set through /proc/irq/$IRQ
+
+Chained handlers are a brute force take over of an allocated, but not
+requested interrupt. The flow handler, which was installed by the domain
+which provides the interrupt, is overwritten with the demultiplex flow
+handler. That results in the following issues:
+
+1) The demultiplex flow handler has to maintain the flow semantics of the
+   underlying interrupt. That's guess-work at best and "managed" by
+   assuming that the underlying interrupt either needs only an ACK or an
+   EOI. That violates abstractions and has led to subtle issues in the past
+   when an existing driver was reused on an interrupt for which that
+   mechanism is not sufficient.
+
+2) As the handler is directly invoked from the low level entry code there
+   is no re-entrancy protection. So it has either to take care of that
+   itself or rely on the assumption that the underlying hardware protects
+   it, which is true on UP. On SMP systems it has to be ensured that the
+   affinity of the demultiplex interrupt is a single CPU and stable or it
+   is guaranteed that the handler and the related interrupt chip callbacks
+   are re-entrancy safe.
+
+3) Due to the lack of re-entrancy protection and state tracking it is not
+   possible to synchronize against a in flight handler when the interrupt
+   is torn down.
+
+4) There is no interrupt storm protection. This has led to hard to diagnose
+   failures in the past.
+
+5) No visibility in the proc filesytem
+
+6) No affinity control, which makes them problematic for run-time CPU
+   isolation.
+
+
+Demultiplex handler teardown
+----------------------------
+
+Regular handlers
+^^^^^^^^^^^^^^^^
+
+There are no issues as long as the above described exit ordering is
+implemented.
+
+Chained handlers
+^^^^^^^^^^^^^^^^
+
+Teardown of chained handlers is problematic. The reason is the lack of
+synchronization on teardown.
+
+Regular interrupts utilize synchronize_irq() to ensure that after disabling
+the state and masking the interrupt no flow handler is in flight anymore.
+That's impossible for chained handlers which causes the following teardown
+problem even with the correct ordering::
+
+  CPU0                                CPU1
+  domain_remove()
+    domain->exit()                    interrupt()
+      set_chained_handler()		desc = resolve_desc(irq);
+        lock(desc)			desc->handler(desc)
+	  desc->handler->data = NULL;
+	                                  handler()
+					    data = irq_desc_get_handler_data(desc);
+					    access(data) <- NULL pointer dereference
+
+That cannot be solved without introducing the same locking and state
+tracking mechanism which are provided by the regular flow handlers. Similar
+issues exist with other parts of the related data.
+
+The second issue is that chained handlers violate the guarantee of the
+interrupt core code that low level chip callbacks are serialized by the
+core via the interrupt descriptor lock::
+
+  CPU0                                CPU1
+  domain_remove()
+    domain->exit()                    interrupt()
+      set_chained_handler()		desc = resolve_desc(irq);
+        lock(desc)			desc->handler(desc)
+      					  handler()
+        if (!handler)			    chip = get_chip(desc);
+          chip->mask()                        chained_enter()
+	  chip->ack()                         chip->ack()
+
+That might not be a problem for a particular chip, but there are interrupt
+chips which rely on the core synchronization completely.
+
+Spurious interrupts are a reality. Firmware and especially virtualization
+are very helpful to introduce large enough delays at the right place to
+make it happen. It's just a matter of propability, which means at scale
+it's guaranteed to cause failures which are impossible to debug.
+
+.. _demultiplex_handler_selection:
+
+Demultiplex handler selection
+-----------------------------
+
+Chained handlers had been introduced to handle non-removable demultiplex
+chips with a mimimal overhead by avoiding locking, state tracking and
+sanity checks which the regular flow handlers provide.
+
+That argument might have been true back then when the concept was
+introduced in the days of UP systems running at 50MHz, but with modern
+machines that argument is flawed.
+
+Locking a mostly uncontended lock and doing a few state checks in memory is
+not necessarily measurable slower than avoiding it. The MMIO access to ACK
+or EOI the underlying demultiplex interrupt have the same penalty as with
+regular flow handlers. Especially when the demultiplex handler requires to
+access slow off-CPU registers to determine the active interrupt sources
+then the "overhead" of regular handler vanishes in the noise.
+
+New drivers which use chained handlers must provide compelling arguments
+why the chained handler is safe and actually superior under a real world
+workload and why the downsides described above do not matter.
+
+For modular drivers which can tear them down, there is no argument that
+they are safe as discussed above.
+
+Using a regular interrupt handler is the safe and future proof choice and
+provides better control and configurability.
+
+Safe usage of chained handlers
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+
+Chained handlers are relatively safe to use in architecture specific low
+level entry code for dispatching if the underlying CPU interrupt which
+triggers the handler is guaranteed to be affine to only one CPU for the
+life time of the system unless the handler and the related interrupt chip
+callbacks irq_ack() and irq_eoi() are re-entrancy safe.
+
+For modular drivers which tear down the chained handler there is no safe
+usage due to the lack of synchronization.
+
+Generic device drivers which cannot rely on SoC specific knowledge are not
+candidates for safe usage of chained handlers either.
+
+The general advice is to avoid them whenever possible.
+
+
+Interrupt demultiplex affinity management
+=========================================
+
+Historically the demultiplexed interrupts were affine to the underlying
+interrupt which causes the demultiplex handler to be invoked.
+
+Since Linux 7.0 the kernel provides a mechanism to redirect demultiplex
+handlers through irq_work if their affinity mask does not contain the CPU
+on which the demultiplex handler runs.
+
+That has a few implications how interrupts which feed into into the
+multiplexer have to be treated because contrary to local execution the
+redirected interrupts run asynchronously.
+
+The redirection enabled handling has this flow starting in the demultiplex
+handler::
+
+	active = readl(d->cause_reg);
+	...
+	for_each_set_bit(bit, active, ....) {
+		generic_handle_demux_domain_irq(d->domain, bit)
+		   ...
+		   if (demux_redirect_remote(desc))
+		   	return;
+	           handle_irq_desc(desc);
+
+demux_redirect_remote(desc) has the following flow::
+
+  	lock(desc);
+	if (chip->irq_pre_redirect)
+		chip->irq_pre_redirect(...)
+	if (this_cpu_in_affinity(desc))
+		return false;
+	irq_queue_work_on(..., target_cpu(desc));
+
+The important part here is the irq_chip::irq_pre_redirect() callback:
+
+1) For level type interrupts it has to ensure that the source interrupt is
+   not retriggering the demultiplexing interrupt before the handler
+   completed. That is achieved by masking the source interrupt immediately
+   so that it not longer triggers the demultiplex interrupt.
+
+   That's not different from running the handler locally. It masks the
+   interrupt before processing and unmasks it after completion. Just that
+   with redirected ones the masking happens on the CPU which runs the
+   demultiplex handler and the unmasking on the CPU which runs the actual
+   handler after it completed.
+
+   The mask() operation in the irq_pre_redirect() callback must either use
+   irq_mask() or irq_mask_ack() depending on the requirements of the
+   underlying multiplexer chip.
+
+2) For edge type interrupts it has to ensure that the interrupt does not
+   become stale in the multiplexer chip so it has to be acknowledged right
+   there.
+
+   That's not different from running the handler locally. It acks the
+   interrupt before processing to ensure that another edge which arrives
+   while processing is not lost.
+
+   As a consequence the irq_chip::irq_ack() callback() can be made a NOOP
+   because the interrupt is already acknowledged, but there is no harm
+   resulting from a redundant ACK in this case.
+
+   If after the redirect ACK the device issues another edge before the flow
+   handler acknowledged then this second edge is not lost in terms of
+   interrupt handling because this happens before the device handler
+   runs. Ergo the device handler consumes both edges.
+
+
+Redirection and chained handlers
+--------------------------------
+
+Using the redirection handling in chained handlers is possible. The above
+described issues have no implications on the demultiplexed interrupts.
+
+But installing a chained handler on an interrupt which is redirectable is
+inherently unsafe due to the lack of reentrancy protection.
+
+Due to asynchronous execution the first redirected interrupt might be still
+running on CPU A when another one arrives and gets redirected due to an
+affinity change to CPU B.
+
+Regular interrupts which utilize the re-entrancy protected flow handlers
+are not affected by this problem.
--- a/Documentation/core-api/irq/index.rst
+++ b/Documentation/core-api/irq/index.rst
@@ -10,3 +10,4 @@ IRQs
    irq-domain
    irqflags-tracing
    managed_irq
+   demultiplexing
--- a/Documentation/core-api/irq/irq-domain.rst
+++ b/Documentation/core-api/irq/irq-domain.rst
@@ -301,6 +301,8 @@ with the hardware managed by itself and
 parent irq_chip when needed. So we could achieve a much cleaner
 software architecture.
 
+.. _domain_creation_and_removal_ordering:
+
 Domain creation and removal ordering
 ====================================
 

