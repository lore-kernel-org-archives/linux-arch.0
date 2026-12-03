Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322416;
	b=U6NzytLGjA8UdowztVWgobJtkewMdNgbB/rdafnlryklvughc8WSHrj6fKb9WiBQ7Eo3
	 ogbfli6GQRKV/S1hJmfzSmgQNVT/KDc0jKb5684+a9KLEi6/NgLO+k7/4kSs6bvDbPzza
	 VHYqGOKpFw7tPbW96FeV3UhKSrtYgx7weiUNgxpgnrpz28b+ZVsCtoFcWFDwBiyATIQP3
	 McwCHxTxc6dfRNcTQ2nvYA2aZSlyR+uSlD9xAIgyqDagn963R9FbtCq3A5GP7qkOSVpMX
	 N/yquOqjyfgPJbWhimfVKNkkF+GFv3dYKLEUzFjlZtcGJPyEiBuAMQzaPm6X0GeRSVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mvDJ4eBVE2HO8VRrQZnMKX6ipreCNaZ92Ao9d46hd8A=;
	b=5GuWccXmmjoV5GXCSs9o9SXcVN0pbwr9RniNpzQ36Vm8LeieDp4t9YDEF6Y+u27aPoOq
	 FwxgxTQj45APfrweHPaj8Y2BZzXuRykNkCNQq5Hv3kXexOES9cGGFphlKP4CuY+XGdP/H
	 Yq71pudPDSF9T9elRzry9+vn95D31px8m824vUR+ovghtphUVxNH5u/hPU+ep5OZ1EqDd
	 KXkFp1H2Q/yKh1J3n5LcMYoz5EZVuvUfmVwhR/XSQD+gWwqiVcEIE5/PvzxSsajlJhNiY
	 zyu3dRSzsIwJnHqR5vZhHaGj015+AQ9WivNkU0oTYIFTzYRbCjH1NKSHHpIE09ntUyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d34kon+O;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109DB606A32D
	for <linux-arch@vger.kernel.org>; Thu,  3 Dec 2026 18:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 109DB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d34kon+O
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4ab855a8c21so134274f8f.1
        for <linux-arch@vger.kernel.org>; Thu, 03 Dec 2026 10:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322414; x=1796927214; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mvDJ4eBVE2HO8VRrQZnMKX6ipreCNaZ92Ao9d46hd8A=;
        b=d34kon+ObiljkmxELs4jJ8+Tq5wwGsb3t+smWdI0N5SpLWdbNL8y2BUMCO259+V/t4
         V+C3v508RbWLcmOnZct6q77egWw3moDDVlEoADs/HxLQQHsF2m6FDMa6O2fsHR8J6oBI
         PFhxuFRYkcGVWf1d7NGYDFEmlQHZ3n+udSvgxdng8UHxzi+dGcGMsPGTcoURxbOMHRUJ
         bvUwNMYvD76Jwl+rXaWEksbVYeSiUPjFGh2CB7DDm7L3mm7pvTjEnvq4fQ7gkGFXU13w
         2v1fybDSfsS28gJS9YEqs6T4nPHJUnFBY5lkjK4ttoZ10XQQHYObdhVUyCO2Zh/n1RD+
         9c6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322414; x=1796927214;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mvDJ4eBVE2HO8VRrQZnMKX6ipreCNaZ92Ao9d46hd8A=;
        b=Mrv7YyRuWxKHnfCJjv0W7nc+28tqN6K5j/ug+Xno6t7wbze8O7xvyEYzcJKgZrhyRm
         pcberYSg4LHvbFrbuVQuNTFTMtQ0Qgpk9TrCuX8B9M4dD++gxNL8P79LV5frGcPEc9Xj
         4J/FJD9hZW6+yNHcbQ+ujmCZV5Xn9mo9PI3XRQrRojuF7IQ1GfUWXYYCXEKrFFfQdZMw
         x2/7And1cYFyFalN/+N++21mKuQuKN1f2YiB0W59l6e439dkihb5DcVnk/Xct0JmA98L
         5dxFIiH8RMS0lDgoJtkCak4RkApiOfrDVpYDOIwsclZc4/l2/1L3muJ1UYd77b4s6RSX
         6ZXQ==
X-Forwarded-Encrypted: i=1; AL+hErHfGLodU7Q1HQCEOgzX9suNld0urju5li6nlCRd20+sXCrK5zZLv8cbMO4c1JRFRFdxDQzDzBwWNSSp@vger.kernel.org
X-Gm-Message-State: APuU4Z/xjolv41S8ff4pf3kTFJYlcVoqzVtaAlIfrw56UdqGfw3CMZ4N
	H8ZVSrjLePdu7BoDYhYokCRf1tbvtjs+XAOMBxBLYJakBF0Pcs2d/NKRlg1LI7hyvyO7BrgjNnV
	QZtZt0JsPwCXRctDFKA==
X-Received: from wrhm4.prod.google.com ([2002:a05:6000:1804:b0:4b8:1610:67ea])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:adf:e014:0:10b0:48f:bcdf:6f7d with SMTP id ffacd0b85a97d-4abb3c37b20mr66869884f8f.34.1796322414143;
 Thu, 03 Dec 2026 10:26:54 -0800 (PST)
Date: Thu, 03 Dec 2026 18:26:53 +0000
In-Reply-To: <20261115203413.eaa54fcba43adc22@chrisdown.name>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-15-tarunsahu@google.com>
 <20261115203413.eaa54fcba43adc22@chrisdown.name>
Message-ID: <9huza4mmnrte.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 14/19] liveupdate: Add feature header to struct luo_flb_ser
From: tarunsahu@google.com
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, 
	maz@kernel.org, will@kernel.org, David Matlack <dmatlack@google.com>, 
	Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, loganodell@google.com, 
	arnd@arndb.de, dwmw2@infradead.org, baolu.lu@linux.intel.com, 
	Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, alex@shazbot.org, 
	gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, kvm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	skhawaja@google.com, sagis@google.com, linux-arch@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Chris Down <chris@chrisdown.name> writes:

> Hi Tarun,
>
> Tarun Sahu writes:
>>+	for (u64 i = 0; i < fh->header_ser->count;
>>+	     i++, fhdr = (void *)fhdr + fhdr->size) {
>>+		struct luo_flb_ser *ser;
>>+
>>+		err = kho_ser_validate(fhdr, luo_flb_ser);
>>+		if (err)
>>+			return err;
>
> I think there's a problem with returning this error as it is. For an
> unknown required feature kho_ser_validate() returns -EOPNOTSUPP, but
> callers of liveupdate_flb_get_incoming() already take -EOPNOTSUPP to mean
> that live update is disabled. pci_liveupdate_flb_get_incoming() returns
> NULL for it, so instead of panicking, PCI carries on as if nothing was
> preserved, even though those devices may still be doing DMA.

That's good point. After looking at the error tabe, Does -EPROTO sounds
good when kho_ser_validate fails?

>
>  From a quick test with an outgoing kernel hacked to set an unknown
> required bit on its luo_flb_ser entries, that is what happens after the
> kexec, in that the PCI FLB is never retrieved and boot carries on.
>
> Could you validate the entries once in luo_flb_setup_incoming() instead?
> They are all written with the same header by luo_flb_serialize(), so
> there's no need to check them on every lookup. Going by the code, a
> failure there would panic through luo_restore_fail(), like a bad
> luo_flb_header_ser already does. If the per-entry headers end up going
> away as David suggested, then this check goes away with them, of course.
>
As per the recent decision, collection entries will not have their own
header instead they will rely on their parents header. And this
validation per entry will be dropped.

Thanks
Tarun

> Thanks!
>
> Chris
