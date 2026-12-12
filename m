Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797118782;
	b=TV+2GDxUxlf9fc5+ni+eaeChPhiusvxRV4iHsYn6C4cK58gKUqBS0XoFjFUydeWLHMZ1
	 vLnmnD4WrUMCt+IcJWv2uNs8sdH76SJXA+rLlNgimpyTPOOFhX1Yts1Ps0EQ34IcxY9Oq
	 2MqAIdSfFJASalNdFPwHNbRY6bQZfgCOPYqxi8TJOHUxNWf/ZucZt1H7ybXTTeICSZ4+2
	 ZU7XLT5DglSVbTJqtSSps6p9UPhNePiUhob0dklGFNi62fOvMpJ63s88Ezox8hvnQPyOc
	 ekiI1uZs9rHCyZRdvCY6XU5kJfTSO0ku8pfOOyHD8YcX7Q6/V0m+TkbW+9uW3nV6t+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4PxbuIRq/FJfKtbe/HdP3UN7eH6kAAJ9XzanAMUpdNw=;
	b=lP4ZkOYZ4lSNEkamwmqlb6rPvFPAZyhMVxesIe9rS2ooUy8tIvfkHPGqL/wjdyyrKQIM
	 CtGUw7d+0WY0v/GDBZhUS95AUIEbMu6slfomGR2Vw2L9/pJktToPOksi1RyQpV9L/o8yN
	 ErzAvj/n8an86ZO3pIAj1LD5B4GWD0nkvyO/Mrocz7G65LRbODLmM6vseoKIwRZkpJRqO
	 3z9Q625d2qzFVWfKZIG8qUMsq2LiNq39Yg0Dwg3vvdORBv8n9YMueeY9GRoqcwuRAB8MF
	 BZ/X6i/23pmOL+TQYnYxkLd0lGipw7iY+KWgUvu8BRX26mqFefDJDSgEX7tqz1LsuQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yTv3W7+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4B5606A31A
	for <linux-arch@vger.kernel.org>; Sat, 12 Dec 2026 23:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C4B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yTv3W7+
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94b0361b7cfso42986485a.3
        for <linux-arch@vger.kernel.org>; Sat, 12 Dec 2026 15:39:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797118781; cv=none;
        d=google.com; s=arc-20260327;
        b=SDk5BHR1VnpAUa+1ed51fzjCg/nilAdUSRNIReXKpVA7nDDcQrV5MCJXHy4N8Qeylw
         HSn0+rwPsX6GJ5sILrOugOaoxJPMnGUdZTZEEzM6PpzlUjmM6vEVTv5lqksXZScdMkUY
         Kp0JeOrt4L7O9PG6pRvujVrh8jvKw5BfwgSBrvo5JsCzIFipLT+apMfZ6XHtsXhwkmrd
         rWmgONe0TtoV4kJE/vdu9KlBJ81qxQfauiJXktKkwNDsZVxtjXgNJFam90Hn9ua4PqXS
         zsLtCI+M+rgVYop5v0aPonggOKQ22dD+OxN+JRQiitMzz+5M+aBvfIIoxAx1m+57gA33
         0u1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4PxbuIRq/FJfKtbe/HdP3UN7eH6kAAJ9XzanAMUpdNw=;
        fh=YAzpMdQ8rBUlM/hNCFTbhunO+741H2X4OCnTuFuYEsU=;
        b=ir6GQ0aknSGkDpNooLOT4sPxJV3TAuhMEbdKtfe2CYbBinaXYuusPvD3WOB29sguND
         3XlzYBr0e34eP9W8cJx6W7ro1t0a0kJCESR2kMADd+xj4WFg3q3LkMPErK+mQcSfQOd5
         3sTnZOo24QuvaMiKJC5OZXBYhwZWmAy5ZSpp5HeFkRZ/aOYAF+wbW8UC1cw0mJVVR4+4
         9IEXTSzTKMowfuekYaa9Vburw7V5V46i2IJIV0bmCv+eM9hePstzYzl98UNYSih79wOG
         ozIlMDsBzqIpYOp1ouX4ACx/Uu+X62dZUGgdkIkWMQ7R4e7x8ExTYCn7/vs43kOG4OOw
         Tuzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118781; x=1797723581; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4PxbuIRq/FJfKtbe/HdP3UN7eH6kAAJ9XzanAMUpdNw=;
        b=0yTv3W7+P/b8f1gxSO65PR4EUFY3gnwN3U1IR8J+1oCbCdhmlFNSBi/e/0UgwmNyc3
         YKfLjk3u2l5a/PD/oJn2TNffYbujuR3jUeFcllJuzGkDxs3k08Ib0imGTqfJBnnseJsZ
         hEHEWALcKwquCY7HpAb3HY7p0k9e9/X392/2M+1qeOu7nyWccxDT51PLSvtOQubnRzbp
         s4S8A4E0cAb6Rn/2Zkdb67UeT3b/cHE0NJpDXXAI03a0gPnNWpj8PMNPrixrscvwor/f
         G/sWnda/FxSjdgFcpbMREoMPY3Jb9KjqvXOmleAmqpmjCWj3n1jCTr+S8sLK4UPbVIJK
         CLpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118781; x=1797723581;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4PxbuIRq/FJfKtbe/HdP3UN7eH6kAAJ9XzanAMUpdNw=;
        b=BZ1BARBzM3dV6L37AlkAslQj/BRF7M0dKWx4XuSqjQThQAZ0nURL71CQ9haBmQnjXR
         K9cpuE9qULbBPA+qLGVCa7uxezTQ1OSSi5DfRjEOsRcPecN0LLlrFJOlMxZjZJiuW99f
         eI+qUbLdgjjR8a0CIkQGH4A+UtddBOasE/hCU107fCvmc2bCMN7TM1M62RyTCA3geJV1
         AcQqXBFpCylQo7bdCId4oZ6To4fPxpOVF6dUtHzijN8MfCbMSMss/In+svWDjvvlzI09
         fE+Ifc+eVXWqKTFSPzIU9G59A9Up59p6q83gjO7a/hecMRKwbtVcgyUWLQh3mTMyQi/9
         +QZA==
X-Forwarded-Encrypted: i=1; AL+hErHFR7mNTLubwlScjbV/vI6hqa2BCJobi6LovWLV3NZTWhfP8AqKmnu31grLFImRX2J523NghqTPNbZ4@vger.kernel.org
X-Gm-Message-State: APuU4Z+/4QdhpIhtG0QPdBikafwY+M4oIRvpv/XOVrqrSeuKzAxz7gYm
	lQY5c7d0BcMhGIpOFCE9XpOnbnirQQWtcwqwA+5Ap339hrEagVCMDIZRkGj24yR36RVL0Bt2/fX
	OtdTgWHNPULtAQApNnCrNr0fzHRQQTRU=
X-Gm-Gg: AZFdTZdoF4uH8KQvM5+CNKIeKSIHYPCM8V15SwJMMDE3L+4uaPR3EESDUaP46+iiYw4
	1jOZsAfcHb1cna1w46qKAuqyhZKDNmM685u6LnzgTfaEkBoiNbPwsXi6fbPAXk7v/7uqRoiVbQx
	X9d5QODd89/m8TwCdbgDSRxSQYzEZldTsd5Syi4XX2OQEziXC8B3QesvDgKUSVqcEMOljDrG+Yu
	CyjXQ+SaIO+dBr89imsmd4PoT7iQQYaczoyJMNmyc9cWma1PX4gF3KodoaCz0lFN2j8DIdSTybW
	AufGzVtbuub/nPcJma8aneNKX0N5kAQ+EEKLhDAveHKOsE1dKcEEHxkIcluIMuKEhbKvQ67QY+s
	XCc0cAGMXAVdupiO558w7y4Uqd2IoE5fmCyFGhLkuCQsDEitkbL+EhyWQAPfIVTR9hGOkVZ1PQq
	OEGHw44ELyJQyON0gqNmlWYgvScHIyJYQBLIgRv7DHu0MNcn+K5TR089hxnX2V4GufioAnu/NcU
	JMA
X-Received: by 2002:a05:620a:298c:b0:93f:2eaf:64cd with SMTP id
 af79cd13be357-94afdef8712mr468540685a.50.1797118780737; Sat, 12 Dec 2026
 15:39:40 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201142253.1986402-1-shingekinocore@gmail.com>
In-Reply-To: <20261201142253.1986402-1-shingekinocore@gmail.com>
From: Max Filippov <jcmvbkbc@gmail.com>
Date: Sat, 12 Dec 2026 15:39:28 -0800
X-Gm-Features: Aa3M54pzKTbyRbKnruJKtFxxbodhVnOKMKvsODfjC4K4fHlE6EGRp98PXax7BE4
Message-ID: <CAMo8Bf+EU9G6For20ekOX+qYMAU_3R_m06UAsm0BhaeOV1W+fg@mail.gmail.com>
Subject: Re: [PATCH] xtensa: bitops: use the builtins for __ffs(), ffs(),
 ffz() and __fls()
To: Tzu-Ching Yang <shingekinocore@gmail.com>
Cc: Chris Zankel <chris@zankel.net>, Yury Norov <yury.norov@gmail.com>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 6:23=E2=80=AFAM Tzu-Ching Yang <shingekinocore@gmail=
.com> wrote:
> The builtins need a GCC built for a core with NSA, as the rest of
> such a kernel already does (entry.S uses nsau);

This statement is not correct, currently the kernel builds
successfully for cores
without nsa/nsau. All uses of nsa/nsau in assembly code are under the
#if XCHAL_HAVE_NSA.

> with a GCC built
> without NSA, this patch fails to link (undefined __ffssi2).

This would be a regression. Implementation of __ffssi2 can be ported
from libgcc.

--=20
Thanks.
-- Max
