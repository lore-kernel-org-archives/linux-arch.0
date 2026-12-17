Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532083;
	b=bxrdbDJtx0g2jV1jNcqKPNnIKWSs3RMlxZD+7WZeohluxZj/Q3zmQCLsxLPTjigbMNc+
	 hFbRSS57uggWWD7Mmmj6QwhWZp5GmRSVjEBt2Rp1WRXzjtAu1vIoCrrewVcX5MsGbOApL
	 0xPa4eCELlnebDTZs//vNqMLmlVRBfj7uh/hyMCPRLaTGL7hNGaLZoDhDq8Bbxbu2iPRl
	 MVLMz+GNe0XMuzjnO6h3C2V8U+klIB2NJzasKt5Ij1OnqAPsHP0dj7gMDXnbW2Hu9J8wA
	 M5QogJHFqN47/DUMlWgdT29LeNwHydYJGDjFaR6/7YiPnrkClb7b82VaPlhYhm2o9ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532083;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=UxBV2kq7qR5+hiIVPqypXQGnNS0OGiYPIourg8hTOHg=;
	b=JucsbQD+KjMmXPLnUT1KlAg3SNYzxTiON+BIsdSC3XkQQQkBzXPLVe0ZY0Rs+j8cz4M4
	 Vxy/LeQ18LsNtUJycyWsWKe59nC9fLrIVgMg60yZ3XEVqeuBkRWZd6G3R31rYcKybkqBE
	 mYiKZ64pr3EmHD0VQb94U9Ie4ovorXvT7+TjTuzo63OsUuFOya9LpPV4LJhMG31vgSzua
	 9RBMuK/Z5alJugMIFDKPfgFULLQH6wkmJJHWTvHXWtnmArtuvpXrVnfEvCSa410PfvNyD
	 1t9yHFTxNa1kP1XFqdW45yJU8PI+hZOcLjUTXc5G1gMFQnX+z/AgUsP97J1Py5PWf/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=boK52bU3;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB712606A323;
	Thu, 17 Dec 2026 18:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB712606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=boK52bU3
Received: from omf03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B60E04038B;
	Thu, 17 Dec 2026 18:27:51 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf03.hostedemail.com (Postfix) with ESMTPA id BF6176000D;
	Thu, 17 Dec 2026 18:27:40 +0000 (UTC)
Date: Thu, 17 Dec 2026 13:27:39 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Mark Rutland <mark.rutland@arm.com>, Ian Rogers <irogers@google.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 jremus@linux.ibm.com, jpoimboe@kernel.org, peterz@infradead.org,
 mingo@redhat.com, tglx@kernel.org, dave.hansen@linux.intel.com,
 x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org,
 linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org,
 hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com,
 borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org,
 luis.augenstein@tngtech.com, maximilian.huber@tngtech.com,
 gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org,
 shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org,
 namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com,
 dylanbhatch@google.com
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space
 unwinding
Message-ID: <20261217132739.1f01d599@robin>
In-Reply-To: <20261217172403.GAayQas_WzDvCvkfjs@fat_crate.local>
References: <20261217054630.1711222-1-irogers@google.com>
	<20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
	<CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
	<ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
	<20261217085607.24ae69f8@gandalf.local.home>
	<20261217105937.13df4392@gandalf.local.home>
	<20261217172403.GAayQas_WzDvCvkfjs@fat_crate.local>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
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
X-Stat-Signature: xknrcs4bs6xiajdmspz45s4514so5w6a
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: BF6176000D
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18JKpvjpNCHiv8/752sfuWYzbzJP7/DC/s=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=UxBV2kq7qR5+hiIVPqypXQGnNS0OGiYPIourg8hTOHg=; b=boK52bU3DkfidkTWNmwtt62vv7rVrdBQqIj4Wb6yN2UTta7OSj+p9YNULbekACF++jWKI4FT6qaoRdZqK+UlQNxB1+iJDgSrERkJRjo4vTv6JwmuUHuOiENcHuIe21hN/Kn8DgANtDpnKJrpJH9RzHGtxM6wE9Z7DfEjcmhRheI=
X-HE-Tag: 1797532060-188240
X-HE-Meta: U2FsdGVkX18d4YIvQk9HBvk/yu8pSw+ubbhC3QGjx9HB65O3ej2YCswHwsve2RqGXj63D0JhZuzYcGD0FaAJXnbRXVljRR0372Dk1K5FLPSM8nWiJzNgA5V3mAfgoVGG/d10tlzkvm4VeRHpw44ShiGx4G7fo3ZGKCcP5U17aYqNtqzH7LD1QsPlvUusz85YWmb/CyPk4AcNymm2mFXfeL0dJXVKIn1BJb1eSUBq18S028ht83TMY5DUmWgrDMYtudwo3jM1makAHbVGvzuuGGKJt6yFn5i20IR5ohMqDkt/123Gl76W8hXZzz6VzfZ+aiw0er1dNdrX1JhiDuh6qanKlmPOwQo9Md3WUxFwnQMbaTR34C5mQL7qZ3DklzQ1

On Thu, 17 Dec 2026 09:24:03 -0800
Borislav Petkov <bp@alien8.de> wrote:

> You can sell that new contraption to me next time we meet over beers. :-P
>  

New? I've been using kernel.org patchwork since October 2022 and my own
personal one since 2019.

Are you going to FOSDEM? I'll be there and we can discuss it then. ;-)

-- Steve
