Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523194;
	b=Fq4L4etE1JCb5D1YOaqG95Dv+J2EQs6V6KhWrA9DybZEGF/m+aZh4HynOEmtK10g4M8s
	 5Lz0zrL4eaw0+9ukp5+EaEwpu2uHgc9kjnZtxUeylgeFIbJX02FVHeEnxeoepWCIEfL/f
	 bM7bC/HdNTgG09VvJBOP2GDsKn3otXf0PVJIpyYh5QZSXLu1FEgYqU22I56N8KocSuEoL
	 xKyxutWFGaUnHczlaXrUIoFXUjDbB3lwXQnsJUkXNnpfoffj9HIAdYlhIF5WJGYD6Lipr
	 7z8x2SdL/SsvGfYiAtk3p8FHEyrs/akY5TkgdalZNajyiy9XNmcX/jz6/ApZynkfr+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523194;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=T06SnPUU9PmRQLF6vXDRDKK0BwJ6CZ7DwB8ahaJY3os=;
	b=30dlB9W4MIN5UEOIjfRi3W3TqU6crHH5rQrGSSiYZIpAi5uZUnEejS3xArG6kVRzBgje
	 y5ecmmoImo755H2eT6dGp/GAxZ4mD7nczHRA+bghWfgROnNwQ6A5cfGTmPkEemo+sD5v5
	 uWm+A37g6fvDtRxXma8l5TglkKfgQ/CkFrCyPbiMLcF9C2ipPbwHUuR7AmnO4flbroolX
	 Eea5dwofG6yeOEezCb8ZfSuNY93aUtmG0U8jT5tv1tdxqOgOe7ydu3B6y+NGgTps+F5+W
	 u3o06ZYVILTH82ZQB5H6RFEJCEn/jEJBCdDd/3gzRTTzyYiRbalvBmH03nFgXhQnvCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b="mVv/SrVv";
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E9C606A31D;
	Thu, 17 Dec 2026 15:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=mVv/SrVv
Received: from omf19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1CF98C0221;
	Thu, 17 Dec 2026 15:59:48 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf19.hostedemail.com (Postfix) with ESMTPA id D4FF320026;
	Thu, 17 Dec 2026 15:59:38 +0000 (UTC)
Date: Thu, 17 Dec 2026 10:59:37 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Mark Rutland <mark.rutland@arm.com>
Cc: Ian Rogers <irogers@google.com>, Borislav Petkov <bp@alien8.de>,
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
Message-ID: <20261217105937.13df4392@gandalf.local.home>
In-Reply-To: <20261217085607.24ae69f8@gandalf.local.home>
References: <20261217054630.1711222-1-irogers@google.com>
	<20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
	<CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
	<ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
	<20261217085607.24ae69f8@gandalf.local.home>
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
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: D4FF320026
X-Stat-Signature: mkjktukwb5rejhcpbsi8exj43gzywwa1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+knqOprGFj+vQYnU75okT0oPvum9h6uQ4=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=T06SnPUU9PmRQLF6vXDRDKK0BwJ6CZ7DwB8ahaJY3os=; b=mVv/SrVvJ1e+fxQb9EDqGtpbbqNkz4zfkKCg/adCJtTRZ+jJgxgM3e9IIBDS5PSJHOo3qIUdEKBFjy8YmqVnx9lR5ApspfVScoOKReGfWfxB6F5xx8RrkCtXzewAnXaSP/Z8WoOA33U1GLenppxaMpwEdzNCdvtzmfwqD/72fYA=
X-HE-Tag: 1797523178-454504
X-HE-Meta: U2FsdGVkX1+h0UFZvMiL1h9Q5ptJZ5X17nUiiQ0PsSgfFaxWJHBwsjTyHKBlvQd1jcnXWKb6Hlgocy9nxfWRCjE4hOifm3sOEn+4JinzuNNFaTaA31YnaLz4jwnpCfOT7wI9AyNtiJXvGSd28HD53GXq6qoMmj+ASb2BTKKE69z8gzNjgfGNqfm/tpYT+B49WmQM5lWKsVa1LCU/K3X/FuFmeNbvlNB/Hkk5MiLNDCkAl7ujTDvw+f7iY0O0gDr3NZ7enO9igp3RtA6cNCwj92KpFZENF6E0t+AE173IINXPpxwMgE1FK6MNlKsLR9dPO3uX8gVEYGaY6gCa2URFZ7ED+T1CxcZn1xed9//jLK7HTgMeVzFBktSQvy4Fb3gTMHhzGgSCws2TqTt6ZGruCymfbaXh5s3gmWeNDz77CKlbbVt8XhfV8w==

On Thu, 17 Dec 2026 08:56:07 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> Ian,
> 
> If you do have changes before Christmas, I'd like you to send another
> revision. But perhaps trim the Cc list.

If you want, just send them to LKML and linux-trace-kernel@vger.kernel.org
and leave off everyone else to not bother them. That way they will still get
reviewed by sashiko and I'll have easy access to them via patchwork.

I'm surprised that the x86 mailing list doesn't have a patchwork component.
Well, I'm not really surprised, as I know the x86 maintainers hate web
interfaces ;-)

But what is really nice about patchwork, is that it only displays the last
version, so if someone does send 10 versions in one day, only the last one
is displayed. Hence, I'm more immune to the multi-sends than others are. :-)

-- Steve
