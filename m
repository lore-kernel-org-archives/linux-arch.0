Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656402;
	b=0hCj+ID1ztpZRJsbe7PhtjHWxDBS6Z4Ti2WQQjkfikKKY1vAcByPDzBQAZS42dk/GxrT
	 Iv6igizkLo1kH+0thPjTjtW87GRORv1ajluEjX1chGsYHVzcgqepSFH/K9EKb21u54QYa
	 TQ5EXLyk24Stvtyg7jP8irHmegU5Q7JXBo2vpeCFD5NYsimsGs4l79f6pcnqxxZHuy2c9
	 iXaW5fwMSOUx0nihv91ncNpghPNJ+db9KrgGvudNbJrKccpC9wSpBSlP9iKBEKiwe3i5r
	 hNjI8Y4BAm8oMxyxT4y4rAyJXDH4NotxGClEbhhHvVCm1Jt91pNvFhE2S2QzAluwU8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656402;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=ohcki+DT1Og3VDV3y+TFP8EiVH59Obg8Vv18Wlqc7AA=;
	b=DwcDrwodHa1ljnBNbHYfUp2GSrA2sSvHSGd9DGfWOF6zFzTdWKOpsZoCBi09FG0RaMpq
	 7jE/YrOlZaTPfF7LzcVG3LgWgLB1ZaWQ0wOlWSdxmzyML9yBKSvGhv2Xfzb34Q6iQB9Co
	 KpBNNBCWdDeiVcl2MtqoTl5hGoGKVPq1UPqL5LGLjpPiE/OvbxxLkraLl+zyLdk583j29
	 Uh9z+pc6oUoy1aIUBCfFusINt8Shk917qVE6lngXSNygDSJk5hWK6XOcbG/qjRsgrWvgb
	 efwUTIlzJ5uYqU1GPEXSNDpJBuRfEjwYGGjgyf4HpUh5VyrcSjioNR8FR6czDEpf0aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=jGGu0U6J;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D327606A31F;
	Wed, 30 Dec 2026 18:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D327606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=jGGu0U6J
Received: from omf17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DC1961A0B29;
	Wed, 30 Dec 2026 18:46:36 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf17.hostedemail.com (Postfix) with ESMTPA id B52F218;
	Wed, 30 Dec 2026 18:46:27 +0000 (UTC)
Date: Wed, 30 Dec 2026 13:46:26 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Ian Rogers <irogers@google.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 jremus@linux.ibm.com, jpoimboe@kernel.org, peterz@infradead.org,
 mingo@redhat.com, tglx@kernel.org, bp@alien8.de,
 dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org,
 hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com,
 borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org,
 luis.augenstein@tngtech.com, maximilian.huber@tngtech.com,
 gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org,
 shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org,
 namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com,
 dylanbhatch@google.com
Subject: Re: [RFC PATCH v5 01/16] unwind: Add Minimal DWARF CFI bytecode
 interpreter
Message-ID: <20261230134626.02271a9f@gandalf.local.home>
In-Reply-To: <20261230134448.5ebeb40a@gandalf.local.home>
References: <20261216053228.145757-1-irogers@google.com>
	<20261216053228.145757-2-irogers@google.com>
	<20261230134448.5ebeb40a@gandalf.local.home>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 9dse54tu65si8hqs73rwqo6z7q5fp98c
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: B52F218
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/OOF83CtEaQlpPh9KShlOyAxmPzKLlUDg=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=ohcki+DT1Og3VDV3y+TFP8EiVH59Obg8Vv18Wlqc7AA=; b=jGGu0U6JgcmrrDNmo+trfEDgdtKMd9L08vfQemzmRJOUZXRRnvSpwRgD9VQFbvkYaY+p0E8sSPdpEEN4w2W8O2nFBB4hrbkI6rh0PkmNGgOOVUa98bum6NhSmyMJFrTyW1ymhcLwro3+HNuGWu9IJcSgzH7xolg2xsTvyryz0Hk=
X-HE-Tag: 1798656387-42498
X-HE-Meta: U2FsdGVkX18soajUR/8Hujqf0x/hSOYycLw7Z/lGqIGNuoQj3zkYEo+11Shav2+Ab72GMmrOts1//DSfZXJbiHMCKSos4mTvrFCZEB2yXL/lXTybinKEOaFJKPM71VAKyr/j307ezYM7O/CtD7J7uF1y0uhTYSDi2uihDU6FbadbkIlX6Bf6PgW0G0XrH+T+dz+vi2cCIpfvxwEJn4Avu9LB9tEpKzU4ZvPS/mSEMByOOMVlCB4lbI/vSjspJWmtRxeyL1OP0iTLd3Ra9WF9YMV+UrUDoBgoWAjNebstjXVmPLiv6y2ZvHEobKIPrDwI+Diebw9kdyqfuJPxVYKwY1EycORp+hvPLwN94Yyw6wNC2Br0bmh1JhBQ6+6X+3IkGTTyow/9o+mp505PEa93vy9fis5r7FzJFiimVrzuovM2gwSag3RopA==

On Wed, 30 Dec 2026 13:44:48 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Tue, 15 Dec 2026 21:32:13 -0800
> Ian Rogers <irogers@google.com> wrote:
> 
> > Add a strictly bounded DWARF Call Frame Information (.eh_frame /
> > .eh_frame_hdr) interpreter (CONFIG_UNWIND_DWARF_CFI) matching SFrame's
> > stack-unwinding state model and security properties, without requiring
> > new toolchain sections or duplicating user-space unwind metadata.
> > 
> > Instead of implementing a general DWARF expression virtual machine or
> > tracking arbitrary architectural register arrays, struct dwarf_cfi_row
> > tracks only:  
> 
> Was AI used to create this because the below looks very much like something
> AI would write, as it's pretty unreadable. It has run-on equations that no
> human would use.


I just realized I replied to v5. Yeah, you have too many patches :-p

Anyway, I'm sure it is still relevant to v6.

-- Steve
