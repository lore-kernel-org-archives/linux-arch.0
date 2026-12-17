Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515789;
	b=UD2/YLy8/H5hGW8mJ4Ek0b1dTiCudqVba9b6mw4q83Hltd7KCCXaW5C7i1hbNJTlbGWv
	 nFQLpAqWYu3bpbZuzmjesnyDcEHPEeeBCSKLuaIdGEQQNsCSUDFhsPL52LMl0iWwvRl+n
	 Oc6ZJBgtThYI848YpemQcYNSTuua/qrcvqd8mmIrJqUIxVtQDMS4wsF9C3f4U2G5uhoSG
	 YRom8YoLnuQDHSpFgMEP3trhhoGBCsEKjvZWnrusXRIGaYK8so9w65OEQuPQjuaHyrRNw
	 o4R1YQUwdx8rBQQwO0WO+owLuBv5nDqyOg8Mm9oxxeeWPDJDmJCuxIv/er7ly6x8bXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515789;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=tHhiCqerAglPy5c/EPJpmdVaMRUgMR4XOdozlTmhvLY=;
	b=ZrN+OzQq39jnGjC2BeDnAC1jFjGSpPvnm20lLUIn0/JyIYanGP/fx5qLkS3kEeEaPWdN
	 YwDPQTHoBpT2rhlrJM2/sOlHCIsQR8jwV/yC1s0sPoDDpv6tFjPqXlFzGJyRfUEcAt5hd
	 N7Pu1DNU0DlJ5cEJYopuSEpDW56tdBHYX+vBx4TJWDizuaN6zFtxRdO+euWmwiZ+9JNO9
	 TKZFiN9StMLjYNttenEuOq0E17MnCI2H/nDQ/GnIbZ3niRzbzdIitU7Dbkm9vwaEdhKi3
	 Qqz6bj9mB2LpPTtlEmtvts1U8CTTTv53HxGXp+OPg9jKJp+1Grk55/+WRqhyddofJkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=6RipJbD0;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A820606A31D;
	Thu, 17 Dec 2026 13:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A820606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=6RipJbD0
Received: from omf04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0BEDD1202B8;
	Thu, 17 Dec 2026 13:56:17 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf04.hostedemail.com (Postfix) with ESMTPA id B330C20027;
	Thu, 17 Dec 2026 13:56:08 +0000 (UTC)
Date: Thu, 17 Dec 2026 08:56:07 -0500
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
Message-ID: <20261217085607.24ae69f8@gandalf.local.home>
In-Reply-To: <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
References: <20261217054630.1711222-1-irogers@google.com>
	<20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
	<CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
	<ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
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
X-Stat-Signature: bywzzihzzf4nruu5xwdc1mx4jiisqg3q
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: B330C20027
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19V4Rc9q1PVzfKsddUeueG8ADn+vGnBpxg=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=tHhiCqerAglPy5c/EPJpmdVaMRUgMR4XOdozlTmhvLY=; b=6RipJbD0mUqdiaEFI52XvlXECRFt6GDHl/ieN1k1qh53HQmq4GSH9z3MJfGzcJT87wQ0tdQKldlsNZhYQZDnE4GY2SZmYtCBkcZ9v+nmq9B6sEvZ2hm/NHIpcNxbpcFlkbatWln0ArMQlZArwOqIfih2O8xFkj4vPwf40A1o5Vg=
X-HE-Tag: 1797515768-479139
X-HE-Meta: U2FsdGVkX19vt9Ok6ke/454aTNjqAvabXvolTDLu3RcCeReRgWPpFQiF0uViQwv7tDIMY5QQ6aihr1RMtIaXpVqXMc+mad7avhMTswe8UW06y7Fe78FGKU1Fx+l8rtZ1hgep8U7FNwJcMfGNSeo07oPcVskTSay6sUYEtE3dcyu+TZvZZ43VU8aQAAhGZQwGj2euQ9gQM/Snb2O/s0j8gnL5rASov52D9BANRv7tI3/QRs6qRQ4PhHQx6CRNFspjfy7OTXFYLswHXMYWNw/k8FjzNfq5GajEfEqtbqKr89S9NRBSCjdXF6QSuguOWv5oHM2gT0D+s+de+oMwzAwY92ORWASyQ1IBYyR3pjQc9DWIwkSdDQPj8Cgtj6X8zU5E

On Thu, 17 Dec 2026 09:21:51 +0000
Mark Rutland <mark.rutland@arm.com> wrote:

> Ian, that wasn't a universal sentiment from the people present in that
> meeting.
> 
> Steven had said that since you planned to delete stuff, it was worth
> sending a new version with that deleted before he would review. That
> didn't need to be *today*.
> 
> I requested that you wait until January, given that people needed time
> to ingest the series, and it would trivially take days to go over one
> version of the series.
> 
> Going forwards, please wait. This is on my queue to look at in January.

This is my fault. I did request this to be sent as soon as he had it ready.
Most everyone else is busy doing other things and then they are going to
take a holiday break (as Linus requested). I just started a new job and do
not have the vacation to take off so I get Christmas and New Years off and
nothing more. During this time I will be working.

Since everyone else will be off, I'll actually have time to look at Ian's
code so I asked him to send what he has now. Because I want to be reviewing
his latest work and not something that is already going to change.

Waiting for January means I'll likely be swamped with other things by then
and will have wasted the time between Christmas and New Years. So I really
did want him to send it again now (well, he could have waited until next
week, because I won't be able to get to it until after Christmas).

So let Ian off the hook this time ;-)

Ian,

If you do have changes before Christmas, I'd like you to send another
revision. But perhaps trim the Cc list.

-- Steve
