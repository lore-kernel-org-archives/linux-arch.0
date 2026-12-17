Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530758;
	b=djVgMSmjGKBPYBTlwBjeIjfB3Qcke9FGe/p+JDi9A8RWTQd1tSqYheHQglb/VbUdlDiA
	 91w0MY3sHuN0KynWKJw0bWNkqHm3CBdeUnW0iKfr1PMIR2EckxL7crOpTMf/V+7pJy9yj
	 QB0is86sUkKH4xa+RlU/E1l0Ki5QqXjSTBgOeU5JxWdK9Apt8sIlGCGqzZf9h5XgX2eKo
	 gvzvZGpyJ2vfG82Ikni3FjiIRaFyFjLaxF43cEjEa2LPaz3e/V5YmdY1Wr1vOo2jk3KEd
	 ugp2knMvgUhsjN40ZKuuErc1f5BE67ByQjUM8RqN3vN/F6g8DUgq1aTQPkno+puVaTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
	b=XBoHDQ2pcieCh2Eyb1/cI9EtDfx8qiXkXnEZy8AD9mcnzxFuMxfjgYGNuOGy+EcrJbup
	 Ff/4KLyGUFhTne97BjHMzvRP+2bac5LktDP5ofdNmJ+19Y9BddUpxcdOlPRi0kNRUTqWt
	 TYxF6c9L/Oys2VvseONSw0aW2r8snLHDjnWEDhx9LMD9LmJGDvPOxpkXFWjiPymvIwe1p
	 x4chApOUPPuj9nP7XTuojJJkUleeahV7gKM4m2ZDJMYSyUYSiRZdXxT62lJPDTP+Omxfi
	 jyhwEcjaZB0caBvQmJU6bCGC1+PRCYjfkQf+6Fzedz91bRC1F+wwJXRVW9TST0Q4HBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KXzXT6GW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8ED606A331
	for <linux-arch@vger.kernel.org>; Thu, 17 Dec 2026 18:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB8ED606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KXzXT6GW
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-560369c1dbbso3071cf.1
        for <linux-arch@vger.kernel.org>; Thu, 17 Dec 2026 10:05:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530757; cv=none;
        d=google.com; s=arc-20260327;
        b=oGRYmRn5ubtLIzZqTrCyKd75NDOt5kgcYZ/i9EJtv5DwijPIyFjqhpD605i4Oqx0o9
         +5FikqKxyTrRsHSbHRgQ11/4GwzGDwAjF2DSJCXhq1/l6e6HBiOXi5nmQlwI2Tb9x80f
         gVTJR8oMHSbiVyzpMWZDyuyGYnB/V+pMJYbPuF1sgGvIMq02zcOPGrDr2FukBubPveOJ
         uDEv8ZTNQjX6DQMju3zwiFkAPHVMnDqmzzA9RDoVb4HlTqMNoKHsXyFRRThAiPzGdW3R
         Pug+ZvS+8TJ67mUytL4UwZj+7OqQUIXzRlGvp7FHr4eE8zMTrNdYkRMRhN2wWv1+xKbj
         ZAig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        fh=zBB7tHuNAgHBuYMAMbYSoP0dNul8LOvFZ32cwbbZkQg=;
        b=pvDE3sDTCv7g0ASVdjkpXgCmh98dRaI24XRuKPSMvliJMnQ6boiMqPDGVcYLxu6PMP
         TsPSRtjcr7PrCv+MwYp9M6f92ijBn8HwpBfiJyX66MiFTHaH6uGHUhx83/YxSOMGzOBd
         dvQleim/ujiv05lxLqEuIHPW+nV/xzjuNJ/lj+RTRUjtL9X1+NF5LsBPdUrbnf/mNogt
         bM4WUhOges3GexceqcHszMPRstDMshjtel44Qs6XLxsudELLUnDMRoKyy8AfWhSJwKGM
         LT+iAMJD9Pg99zG/pExxoCkgwtNd6xhU4FA0xhp/3jrYJuWZ7sCz0Hgq8fuT2pQlJ7F6
         MVRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530757; x=1798135557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        b=KXzXT6GWTZzpOEuJ2rtd0v1JH7NovUCB5RAC5CYFvXtRkZAnXWSUZUtegyaC48YuRk
         EIpzNW+9umsXzftYSs9QysIxybeGCv83O2X8ljPLXZQL00bFsmXHiZoBkAXmjzGZaKqh
         7Qw7Etytkyppi5h3vDds8vWfpGz93KtFniPQ/tk9ejLIch5ohuGpD7+rxCz4P6s5yJ24
         15lBIAs7JUTKWpffe7+otCto9udakpZswTPNQuc+HU7XlSyc6xhZ72GI6l2o+yiVarsb
         vP8jwHUNL10cg3aZKp+wknY+fywZdtD8M4JKXg1yV0W8f2HwFKdAZ5a75Wlv5MPoidSV
         Hwyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530757; x=1798135557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        b=uXiOjP3l2aRh+UgOpKsqPOZ2BZMUNijmuAavZ9vgU2MJje+d14tPrGCb3FSsagrkdz
         HXLlbsXxilCRExVnieVLGuFnXg4Qc7TaufZt9iXoOEgrnEu3KiQdSK4W3A7NSo6U13uL
         VpiapAfX6cdmvab6jKzaL5BC1O8+u6qJEUU4ys4K1shk4WHWyRRYNs1EN1dK1dX2Pzt1
         C9yl6PiHDf1Qt1FM+tpke3mYLrOo6zn5ydk18HvXZgnoO7WvtvWp99YGbRZdJEmIU2bI
         2ATcCxCHQKTiNW66Dn1bnUoTv6t88wI9JEesYsO/i0L/GQbH//xvC7HLg3ahGAZTHAz1
         8tbw==
X-Forwarded-Encrypted: i=1; AL+hErEoaNTIlQ159YwuKMoN5TQMsW+g4F42mIpNrnNZaDrUgKkfLT0KQ0KszwvAeVQlElxNjyLm6QHtN7Rh@vger.kernel.org
X-Gm-Message-State: AB4q+uFTai1iDiOehtz7d+uO0KJ4PwOURVBoeLy+xYP02NBb48ghU28n
	87qiKHTx3SVwCvfrcb8ZZNny1aANq96lRN4/J+wfvlGjLR7PdjsbJuXPbGz09FZ6vV5g0mlLRqF
	9fNQxmD6ppnRCfJi98XDq6Vg1bndobaoB2238dM7K
X-Gm-Gg: AZFdTZcNphI9P6bl8T8YGfFBBzrAnvrDiEkoSAWHHQRIaq1yXCQ74f1P4rZWfi0KZ4B
	hldhwnDgEl5Fi7TLU9uY8SBXZtWth4v0v9eWVXnydd9mXiUPJ/2+UTTOxYDDf8CQTHkdJlDB+cB
	RpMMPHFmFaCf43JFEBHfGuGDjkEcwmfACNPksnVVFwiQo2Uq3GDZjeSKDYtqXQCaPRUDn3KnwQW
	9UiOdhD/DaqqA0W4RYdnXJ9+WO1I3aU26Ue2Mox/5Its9qGzk+Q0Zob713xidfohIiikTNXfTrg
	vbDte42IAO8/wJsx12TQDu3AkwUnpo2KfKbEnjLdMjzrxj8cFstgMG10q0UJ5jkkT+YV2rZarfS
	3MXbtEQ81Mlqm2Kk1S7lE4+/AjX1/Em5IPpruLEJVPzI2zQKbF+N1KHziSqUoeCWVpj8kA7stb3
	P5B6inoyiitH+C
X-Received: by 2002:a05:622b:3cb:10b0:531:282:6560 with SMTP id
 d75a77b69052e-5605aa5c4f6mr1627751cf.15.1797530756333; Thu, 17 Dec 2026
 10:05:56 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com> <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
 <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com> <20261217085607.24ae69f8@gandalf.local.home>
 <20261217105937.13df4392@gandalf.local.home>
In-Reply-To: <20261217105937.13df4392@gandalf.local.home>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 10:05:44 -0800
X-Gm-Features: Aa3M54oF9UaPOV2K_ILjc_RhiGFdV9-zZLFpET_u2QDRhJ883n39BTmCWUeo7Ew
Message-ID: <CAP-5=fUD1XVa8s2i5pBSm+n1cjV5cLormcvBYUnUxvazK6PxFw@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, jremus@linux.ibm.com, jpoimboe@kernel.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 7:59=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org=
> wrote:
>
> On Thu, 17 Dec 2026 08:56:07 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > Ian,
> >
> > If you do have changes before Christmas, I'd like you to send another
> > revision. But perhaps trim the Cc list.
>
> If you want, just send them to LKML and linux-trace-kernel@vger.kernel.or=
g
> and leave off everyone else to not bother them. That way they will still =
get
> reviewed by sashiko and I'll have easy access to them via patchwork.
>
> I'm surprised that the x86 mailing list doesn't have a patchwork componen=
t.
> Well, I'm not really surprised, as I know the x86 maintainers hate web
> interfaces ;-)
>
> But what is really nice about patchwork, is that it only displays the las=
t
> version, so if someone does send 10 versions in one day, only the last on=
e
> is displayed. Hence, I'm more immune to the multi-sends than others are. =
:-)

Ack. I will drop everything other than linux-trace-kernel@ and
linux-perf-users@. Often times it is hard to know which exact list
someone is subscribed to when they complain about volume. I'm not
trying to flood anyone's inbox and care more about the content of the
patches than their delivery mechanism.

Thanks,
Ian

> -- Steve
