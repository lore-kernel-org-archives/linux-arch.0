Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231523;
	b=DLiCN1cXyfGGGlbiTGkLywfKMlGPgsH555dkdbxWVzmxrtSjvTd4POu0Ock4CBzmRW5r
	 1eQEKL9SdQp2PVyiigSb7hbi08KFhrnMAyCw6DV/A42Qv2crxTFezXZYi0IaQMkz6CKqP
	 L+QjXz+NwJWeQgPd8E5l4kiyGbYYLC/nbaAhsCzE3qPApPj7ZxonEpFXjAj2cuhTs6heg
	 /exSZxAKZKdKfiX/hvGIAeg9es1/KRq3lbDDAsqBOKPXY3XkrDKMcVGSa5zjeghKBHFbN
	 pyVfHesfmWlbatr/tiB6MNM3yHS7ij2iIkG9j4rhw80i0z4/W6a93vLK29HK7XeP5mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231523;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=6hkX7dY/HM4A8LuXvW5Jk2n8fqRTqWKmVEFg/i/ABIc=;
	b=kuQXn3+ObTcdvOGs5svkvDeoasHHdTKxK5IL2mk/uS92yzT1ncyHI47facoyMAMzvbTo
	 XQkGWoUTGsDi6h4C4QPa623ct+jNxPWV2XuKczPPj8im/KO8DAMjGtjki6/yowOwzTSgd
	 L4fwL1fC6WRABOGROXvdD5iveYOWlHpChyKYNq/VBiasE7nYWDVVZNItiJWj5B4/KDorm
	 C9hue8lrwZ2sV3XJQP3YEdpnorHSQus10WrN+qW3KIUzqSyM9UPCd7VaHVmi46Zri8QYE
	 TrpnZhCA2aRC3ENbysWRyd8HkINq/nW5xGpMT4azr7hj/wZpKQ3o5GCugjnKpTikksQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b="R/A/mwtR";
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C11606A31A;
	Wed,  2 Dec 2026 17:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36C11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=R/A/mwtR
Received: from omf17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3BD031C3AE3;
	Wed,  2 Dec 2026 17:11:58 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf17.hostedemail.com (Postfix) with ESMTPA id 127D817;
	Wed,  2 Dec 2026 17:11:51 +0000 (UTC)
Date: Wed, 2 Dec 2026 12:11:50 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: song@kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
 catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org,
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261202121150.15e37fc8@gandalf.local.home>
In-Reply-To: <undine-1796219381766788557-2cd50063816d16a4@undined.local>
References: <20261201042201.3199928-1-song@kernel.org>
	<undine-1796219381766788557-2cd50063816d16a4@undined.local>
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
X-Stat-Signature: aumesp5qus6icxxdr5fbn3zny8wucrak
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: 127D817
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/I9orv3ODgPdqgkbrSoWI1G5xtk9eTO5M=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=6hkX7dY/HM4A8LuXvW5Jk2n8fqRTqWKmVEFg/i/ABIc=; b=R/A/mwtRaBdvyU+cB4bgKAi7sEfgEFxV/cX6dEK3ImUozcE4u/ntn+bSTD1WnQY5tNjHcgdz9Ray+iF5vS4CY85RJhIR5jDifnOyaq2cDXGGbAaLjuS9QqQ44wocYU4aYkyg7+/kJNi1STnYrKkGVcLOaLlHHC3FaU4dE8WVG48=
X-HE-Tag: 1796231511-709100
X-HE-Meta: U2FsdGVkX1+QVsedUy7e53rD0l1D/CsVDsU7yPgYE/X4cAWVBK+siMt5RBvzzB5h6F1jLvBnRzlsjz2GIZ66AGEc5sObykStFZ6u/3dDNXZh6FMhZoiblTkdvBoLxfOT0pluCJHesDGws54gh0QGPsOmER/ZqACJghBr4OdV8KHPBDe/1hif8URNPegVHuCnICOcJgnpIDePwsi7kCXM8mKLsIuNB18KCwR0AgkRSMB+/ISCW6+vOLpIr+ik357Imx8OcLOQEkKsiLOVxxwqKfyPYla71TmcdjTerSrhwOp8d0oGKVuUDfwiWJS1LzDUcQ0UnjDQKGwtcSA2jFETtKAbayFNf8u1

On Wed, 02 Dec 2026 22:49:41 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> More importantly, there is a structural maintainability problem.
> It is impossible to know in advance whether a `static inline` helper
> function will actually be inlined or generated as standalone code.
> Unlike `noinstr` on x86, there is no compile-time check tool
> (such as objtool) detecting - across different architectures -
> calls from a function marked `notrace` to a function that is
> traceable.
> 
> So, I am opposed to making global semantic changes before such tools
> are in place.

Could simply add a config to make all inline nops. If you really need
something inlined, you use __always_inline.

-- Steve

