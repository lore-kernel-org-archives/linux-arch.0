Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797454663;
	b=DKVXw/2TBpAymZhfLwZ6s+GCMH1tjCLm1/cq6h0mX9DKqQho9sUuNiDEsSc1//C/1W4/
	 fdN/eJ6fqe3YIsLn2RIqdlTvA9O2Wjwmomc1CehV5i+soILl3fm1n+pTz6XTt9YsDx3+D
	 pC7LJndrnDXUOCjYMRfnHM/7eBGa17jKyuuz9nkoWwMyQzWlTTcCj8teq0c97XzImQUGJ
	 z5yKUHsJlnQBZvnP7sWoyRfe5RhXdHJgQs9839clRzVC8wwU+MNN7C6WY3G+fBVD3jF97
	 3OcXyiUoSgWXpngOiyv5Sb/KXp8bPhDjLaPetw95GrLqDS8QwrZZJ+/MofQjpzmTFYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+75ci1aANvO2do3cNYeZRmb6SNAI942BwTVDYg0tpGA=;
	b=p8q2EuQgGZIWIj4Adt4HZLOPBfCM9WdmKWOBPBvH+icP5gLR7lKyKoPTMWOH3nnulldi
	 fOMUWSXQ8dgg0kFmpE4/zWs8lVcYXOryg3tThFg3uTcjaMLD3+XUJVqy1PV7OnY1GD5lx
	 RlqHHHhMFO2Ja26AD+6sQ0OzzqLw2yKlfqqxhEKh1pFqa2Pe5ya4+vAwxQK00iERpU5Cy
	 m42C7PEjflD2CXKylqxVrPw0oqBYI7qRtSKTNlLDOXAoFtC8kAtV4KxYVhLKqLsMG3ZQb
	 Hzp9BzC9w4V0jiyWNb4Gtiw1x+ctzgOx/k5NP6eybxjefKtUMGRbFdhKnmerIzyLp8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+ZqjofD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E341B606A690
	for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 20:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E341B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+ZqjofD
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b7c4178744so10057b3.1
        for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 12:57:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797454662; cv=none;
        d=google.com; s=arc-20260327;
        b=QZ0MP43Sx8q/eyX8Gzd5d+wEcQoVhfo2tcPvUTUt/WJcW9e9NgwRyg7LF+gIbQbley
         XqGKmnCEE3pnUjxI2tpY656BoSwrOzoPTBZUOLsO6cyUQb3TLqTkpDPsfh7Q0tDzwvPS
         gjlraizOYre+HyHC4F7R7nFPkuH+ix0Knk4d4DvZFZNRwJX+Ts1dR2sycitlvAiDfB4s
         qxTrcA4XKdCMDroqojP0/Lz6R8BV6GFT10DyPsA6PV2FAph3dnfGZolEbU9rXPPCBGMc
         ul3LxNZN49ZCXYwPUiRzNnFmpHs6wQAEaaboAnEHimFmiPNA1YJgclGEj9qmD/wL77sD
         Qqlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+75ci1aANvO2do3cNYeZRmb6SNAI942BwTVDYg0tpGA=;
        fh=6O6l9rBWLSKmfAKPmqed+GeST4rfVCjRIxkTgTRV0e8=;
        b=sFHC02wx2t2igLtZd6QPbjKeS3ODdW6wz2yPa/365CCOT59rGdK/6/g7KMaeJar4U/
         ERRwtzM1WEFO92EVRTxmFCb3465E8uD9tOG1U2qO8X0iugwtFmaengWVS3GLC6HkMU0E
         pyywlrFE95jI8PXgIx89H+BsNEVBetF3/7pwjTl3q7l7Vg1nT3IaqS1RtdEhRD02sndc
         MundckktYYSuwUwqq9IbUgXPC2qIKER/6t6FxbjRrZc/JS1C0y3MIcBmLj2/MvPYDFCl
         H959ZsrXpTLuWa/kyl5ZUWU10cTsixiz4ifaljBjy1KPc3+tgqHlj8Q4kBDlZuDxvras
         SY8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797454662; x=1798059462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+75ci1aANvO2do3cNYeZRmb6SNAI942BwTVDYg0tpGA=;
        b=E+ZqjofDlIdP4NE0V/lg6gTCQKmUdRLZmyra/2cTS8+VUo5YGtcv1qphf4w8maWUdZ
         GixNOF5hh67SvVHctxJYXE1deGOIYsHz4AJFqBgX1EPKjvl6JRhOKG/2fwYjpE9Ngh/B
         maukroUNhgpubaZ1kdgYIg5w3COOT3U1aDnAh1LgRKU/XGGMUu9Jh6+ZlPWcMzT/JOi6
         qgeNrg+Oivmqal+4QKLHBVCIUoVhPlAhXX3zJOuIEdebxtW8E+q8q5w5TJSJ0+ERqmid
         kE/5r/+xnQ22Pf7Y5CKFgb3ROf6IkWhHifvTtxXto10zPSGNtC8URkEhUnatADWRdvxr
         u29w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454662; x=1798059462;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+75ci1aANvO2do3cNYeZRmb6SNAI942BwTVDYg0tpGA=;
        b=zBd4Z5g+IAwcQM0/ti6jGl3e+LkBLjQNhLGFy6aBrJEyB9qEoCV1Yxa1YpVeLA9DKb
         f+nKYb9uyvuHntiXq+5anYCTAf7mekMaHLohMiTKid2fsRkK8347WUwF13+BNe3LVP1M
         xUk/3khbF10Y4zcaN2sjdO8OzYTdRdQaHpGVmEcWhWs1GI3FJX+Gf/f6Q+gNB/p/9dDu
         wSEJr432t6TjjTm5kWztQS4eEBOrpIjWq0iPsZyxrDghGlwc3JMWwYJUNp1tC8iudWx3
         LB3z0Uk9AB73Oi6H2aqorEpgW1s3qBD8E5brsxpnarLGypw6hyKruyS0ZBFcIUCKEwTl
         FQYg==
X-Forwarded-Encrypted: i=1; AL+hErFV+h3Z1bO3+pdhU4eBk0fPECeWLT3z85LTZWhxCAyvXdahgOKHdpRTwpBCN9JY2Pl5BczB45BiGlgN@vger.kernel.org
X-Gm-Message-State: AB4q+uEsZq1dx1N4frbv2w5O2d/BauVSrnkVcGu4v5A4Ci35r7kni28n
	AZt4kZwREHT3mB+Htv8AYDLIMRGrjY4709wTQQ5LL8GBDv4aEnuoEaNQM6nX9qmrRupOCX/pvTl
	w6goGR2kETyaeHt59y6Vr4okyFlDXMw0=
X-Gm-Gg: AZFdTZdNkwNmLKCjvKoSRZofQYWuYyTzJv+J4NmhPFAkmS0/e3TTh2nG3gWkFGdkyKA
	V6hZ58dtgHYjOgXNhKZ1D47EloiIbInyLlFm1suTvDBAWr5mHQhZgVJY6naXnBMoYZozR3qia5F
	ugCTDugm07lLs8NIPJMgAl6gKxBxt0mUPjels4pkDf59mcYzb7ym8mPt7UtY1dx9LiRz/hIKYqT
	81JVG/HflDezrWV5XWXyEMaft+xJNcazS/k4/n7VezqTpv2gg3o6Y1GnPtf9uYKrpCXCz0Vqzj4
	NAjXh18655gjm5IF6JlNM8tBUfNVOpQERqXef9UhoD552XMhm/ihWTfUICOzXSut/NtWPOCTUVj
	5h5CIO54ghn7btvWDKulhnvM6onKEORFjN85n/r5An9QgXAUqW7k39e7eddBnVbzjrEozZyZiR/
	YDzAMjX1EQHSpnP/RZ+4nkH7wy5m+n2dmWRKtvVA==
X-Received: by 2002:a05:690e:47c8:10b0:680:4750:926 with SMTP id
 956f58d0204a3-680a59ff641mr1039220d50.18.1797454661944; Wed, 16 Dec 2026
 12:57:41 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-vmlinux-lds-v2-0-6f608abfa042@gmail.com> <27fccf72-7642-4a16-83fc-fff7309b6fe9@app.fastmail.com>
In-Reply-To: <27fccf72-7642-4a16-83fc-fff7309b6fe9@app.fastmail.com>
From: jim.cromie@gmail.com
Date: Wed, 16 Dec 2026 13:57:15 -0700
X-Gm-Features: Aa3M54oKSI9p51r4C7GFjQBqpA1LAyqjTwqgzjr_pyWzw1dGeYoZAaLvO4GOy20
Message-ID: <CAJfuBxxihhbnwsSqu3oKX=k5sM-R_hu5bofcs5e-kOr0843xFQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/6] dyndbg,vmlinux.lds.h: fix i386 section alignment
 in BOUNDED_SECTION macros
To: Arnd Bergmann <arnd@arndb.de>
Cc: Jason Baron <jbaron@akamai.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-modules@vger.kernel.org, 
	Louis Chauvet <louis.chauvet@bootlin.com>, Joe Perches <joe@perches.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 3:35=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote=
:
>
> On Tue, Nov 24, 2026, at 02:30, Jim Cromie via B4 Relay wrote:
> > This series fixes a latent i386 section-alignment bug by adding
> > explicit alignments to the BOUNDED_SECTION_* linker script macros.
> > On i386, struct _ddebug_classmap is 28 bytes, so without an explicit
> > ALIGN(8) in the macro, a following __dyndbg section inherits 4-byte
> > alignment instead of 8-byte alignment, causing a NULL pointer
> > dereference in dynamic_debug_init().
...
> > Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
>
> Acked-by: Arnd Bergmann <arnd@arndb.de>
>
> for merging the include/asm-generic changes through some other tree,
> not sure who would best pick up the patches.
>
> I can merge it through the asm-generic tree as well, but in that
> case I'd like someone else to properly review the linker script
> changes.
>
>       Arnd

FYI,

this passed lkp-robot's many-target build test.
Im unsure whether that includes a boot test for them.

the report never hit a public list, so I cannot share a link.
but heres the top of it...

[jimc:vmlinux-lds] BUILD SUCCESS 01f970f1c2fd25fbf8763e57b4976d82a690422e

kernel test robot
Tue, Dec 15, 8:24=E2=80=AFPM (17 hours ago)
to me, "=C5=81ukasz

tree/branch: https://github.com/jimc/linux.git vmlinux-lds
branch HEAD: 01f970f1c2fd25fbf8763e57b4976d82a690422e  checkpatch:
generalize linker script macro exceptions

elapsed time: 3081m
