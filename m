Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499323;
	b=hv5Sp0AUSy8CjK+4r+iQelAvPiGHvoRRSOfL0B3drXUw/wloR5r1M401iwsOi3PSLSYs
	 UKZ5NpifeMP5gGbirKUNv/FUmgDsg0+eJ79m6X92j0XW7PRIaFVDY7UHDcdlWb3pq6li3
	 Z/8MpsHluJtMaSwKATtd7k0k4VeU0Gv1Qo+JBFqgp4kW4JEG3P1pj2jlLDk0egsk/oP+j
	 EbuVOP2RwFQiS9ZLxoD2HTzhI5eBi4A67QDwS/K68uS8wDQVQ1zr6LMEzDZeAS6QOvyC8
	 a+xCaXp/piNcxzna44ckFKCdGLnu0aXPsbB7Xd7TzYqK07TdvzbtX2EzgEMXv9bbd5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499323;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=NqXsQn/s3xJaF+8/Moy0kR/X4J4kNToUycF1dUlWBdM=;
	b=OJS7Fr2BgAuD0QaP97zeYe275LjdGK/2ohIhI/+Ruq9foTMcMmSC1qSW++MOARvin3we
	 IR4MRGTtiNOKCqG/aFciufMd1U7bkHZzmOlnMRNXd9CJctLWWAn1jMlEtYli/dejmlM5w
	 7aYJ+JYqv0RBG2ZK19WQSeKYWXM934hWCqsdA7CET0SNmjQPAVcMyvELf1NSZpUr7OMYB
	 Ul7ejUOQgdwV0qHnXKIs9XtCfuZFkivttL2vGfOrwHPPMnZlqbF7BWUUazrtzzKVz2GnX
	 R5cydGucBGXOWx0wR86ZgXp0K/lIuOrRMA4rp3KGxfAs0Q2FLSMS1Hf6zfcb4qUxiWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kOuZ+cZV;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A590606A31D;
	Thu, 17 Dec 2026 09:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A590606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kOuZ+cZV
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 74B141476;
	Thu, 17 Dec 2026 01:21:59 -0800 (PST)
Received: from J2N7QTR9R3.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BA16E3F86F;
	Thu, 17 Dec 2026 01:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797499322; bh=5kQgXnV12jayKpaKjdItCvJTCLJkdEVTKyl2g/HFouw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=kOuZ+cZVVDXdlq99WtC6VU4Lp8MHLRiTK6Z3lT2lDXnt6Kf0JtyYsUfqif4QmFs7s
	 uVYz2DKO8KtR4k4yJ+TXKGP0Bz/ye3tafdoD00ikkAyJ4mUqKoFJ9xxlmBDQ+lMj0V
	 OPmft+G78R2K9zyFjqrF4mlmp2hiVcjsuo5RBxFA=
Date: Thu, 17 Dec 2026 09:21:51 +0000
From: Mark Rutland <mark.rutland@arm.com>
To: Ian Rogers <irogers@google.com>
Cc: Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, jremus@linux.ibm.com,
	rostedt@goodmis.org, jpoimboe@kernel.org, peterz@infradead.org,
	mingo@redhat.com, tglx@kernel.org, dave.hansen@linux.intel.com,
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com,
	will@kernel.org, linux-arm-kernel@lists.infradead.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, linux-riscv@lists.infradead.org, hca@linux.ibm.com,
	gor@linux.ibm.com, agordeev@linux.ibm.com,
	borntraeger@linux.ibm.com, svens@linux.ibm.com,
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com,
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org,
	arnd@arndb.de, linux-arch@vger.kernel.org, shuah@kernel.org,
	linux-kselftest@vger.kernel.org, acme@kernel.org,
	namhyung@kernel.org, linux-perf-users@vger.kernel.org,
	wnliu@google.com, dylanbhatch@google.com
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space
 unwinding
Message-ID: <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
References: <20261217054630.1711222-1-irogers@google.com>
 <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>

On Wed, Dec 16, 2026 at 09:59:52PM -0800, Ian Rogers wrote:
> On Wed, Dec 16, 2026 at 9:52 PM Borislav Petkov <bp@alien8.de> wrote:
> >
> > On Wed, Dec 16, 2026 at 09:46:15PM -0800, Ian Rogers wrote:
> > > Overview
> > > ========
> >
> > C Dec 14 Ian Rogers [RFC PATCH v4 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
> > C Dec 15 Ian Rogers [RFC PATCH v5 00/16] unwind_user: Minimal DWARF CFI user-space unwinding
> > C Dec 16 Ian Rogers [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
> >
> > Stop spamming!
> >
> > You're sending a new version every day!
> 
> This follows up on today's SFrame meeting and was requested by those
> attending. I'm happy to drop you from future emails.

Ian, that wasn't a universal sentiment from the people present in that
meeting.

Steven had said that since you planned to delete stuff, it was worth
sending a new version with that deleted before he would review. That
didn't need to be *today*.

I requested that you wait until January, given that people needed time
to ingest the series, and it would trivially take days to go over one
version of the series.

Going forwards, please wait. This is on my queue to look at in January.

Mark.

> 
> > From: Documentation/process/submitting-patches.rst
> 
> You are quoting guidance on resubmitting the same series or pinging
> reviewers about the same series. This isn't the same series as made
> clear in the cover letter. Indeed, your quote above shows a differing
> number of patches. Anyway, don't let the content of a series of
> changes get in the way of wanting to shout at somebody on LKML. You
> may want to watch the youtube talks from LPC on AI code review where
> the expectation of slower feedback was called out as being
> unreasonable.
> 
> Thanks,
> Ian
> 
> > Don't get discouraged - or impatient
> > ------------------------------------
> >
> > After you have submitted your change, be patient and wait.  Reviewers are
> > busy people and may not get to your patch right away.
> >
> > Once upon a time, patches used to disappear into the void without comment,
> > but the development process works more smoothly than that now.  You should
> > receive comments within a week or so; if that does not happen, make sure
> > that you have sent your patches to the right place.  Wait for a minimum of
> >                                                      ^^^^^^^^^^^^^^^^^^^^^
> >
> > one week before resubmitting or pinging reviewers - possibly longer during
> > ^^^^^^^^
> >
> > busy times like merge windows.
> >
> > --
> > Regards/Gruss,
> >     Boris.
> >
> > https://people.kernel.org/tglx/notes-about-netiquette
