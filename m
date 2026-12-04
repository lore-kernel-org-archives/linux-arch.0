Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351192;
	b=Opcmd5bim6znEbGmlE8agJHULAekdUSEIUnVPs6sFypiOn+YIpA01V3SOwlrJKLC24aA
	 BdLqstOPHKx3PcBDd1eaE4iJw/HZO+eOThFwFshX8AK7ML84YmR1imo2W9k9EHDdDMUT4
	 H3V3maqAd2dPcKxzwqeGwrW1z5QeKmWz3SMdrJ3vFPQquyOlwnqPXdq/286f65BRQuZBv
	 jO0GpHASxGmQLxyrYCTCM0DO5G9THfMLPTG50mdDf9tqV5VWOrZwlkzxpAizBCNxNYKWt
	 dkUMAR4KHuvnCjYyJD9d8bw+XdrRuGGcXC86748VmcJWbPzipUKxyZ4ByNb3m85yzFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351192;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5fJvAP+cfBbSEO/t0oOf5NyOQ1lbNLWZ32jhwfDtzeU=;
	b=Sg57a4vTzZZFHwwFGH5wb5rwDCSdbuUbDAYV6Wk2aypXHzMs7InePtjBWGZ5ZxrF3d27
	 Z2K93rGC/kZBHTzhyVlgtFVtLSO47HUo16/UVCDNe0un00uWk50Vbt0UBqJ7oa2iWn249
	 49ihZqU3op/Cqgo1qdf9F/n4sICg256+c56Obu99Zr5qftKVak4l1BIdnsqY68RnYMliz
	 7Jb6gdLKbEucJubEQnJWen9UjnAD6oyFSappzUD96IxrNw9H8XOs1XY6BDetj/gicZHrv
	 RpGE09/SzbxRoXkdZXOE7x2BvfUhhoK8hrFlKb9lnBvJ1J6NXrcXeynpqi2OkdSWXPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKg+NreA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96C2606A330
	for <linux-arch@vger.kernel.org>; Fri,  4 Dec 2026 02:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKg+NreA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60E4D1F00897
	for <linux-arch@vger.kernel.org>; Fri,  4 Dec 2026 02:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351192;
	bh=5fJvAP+cfBbSEO/t0oOf5NyOQ1lbNLWZ32jhwfDtzeU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PKg+NreAVQrHszU5rcXFYIPBZI3xLFv61MDL8LiBV1ivTD+TN74ZJNzkk//zYEBcg
	 TDeGMyzdJOzfCJaizf2w7Z5ggtNf9v+Lb9VY7t9svxkCCG5XSX33kPQpra9ZhPvzYJ
	 XWNxV4/yOR+IYPgkLvqGeAZxwZ6CufzPHm9rkZmGbDIqKAOQm9QlOw/1V43ZxCKek7
	 pLLagijNOeosP5U/5pcX1q7vetEySTxpFJlfX1stVWm9G/n/5QlzRo8Tj6liL0FsIh
	 UHesOCTPBAqtV0OZ2cwYeKUe3g6x8sPyxlTxvhNj6vWxBfF5jQ8GmRwFJZ1AvKE1uC
	 vfMMpOiGE+HXQ==
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so630735e9.2
        for <linux-arch@vger.kernel.org>; Thu, 03 Dec 2026 18:26:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEtSubhUVDMBXh+L2RAE+0ybG289sXQYZqPGGHJZ7JQpCCcEzJsBijLfGUy1i9Arw19l6pHcMZnJENz@vger.kernel.org
X-Gm-Message-State: APuU4Z94ULqBRSSOdTqaslBi1eks780IRlB3jVDnHiWmopMxrSMQN4aS
	7K92pTVKpAVJD13k1oXKqB3HyR8vMq11RSnyVh+JCHKcpQiqq3P3q7OxMjkS0xFuBsU7ok/9zT7
	ixxuJDpLOeB1SBU2O7rCQ93HVvvYeq0M=
X-Received: by 2002:a05:600c:2289:b0:4bb:e25c:ea10 with SMTP id
 5b1f17b1804b1-4bbeb8f6cf9mr5067285e9.32.1796351191167; Thu, 03 Dec 2026
 18:26:31 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-write_once-v8-1-3e98413e2d4c@kernel.org> <awztAhy5Kj-EhUUe@thelio>
In-Reply-To: <awztAhy5Kj-EhUUe@thelio>
From: Guo Ren <guoren@kernel.org>
Date: Fri, 4 Dec 2026 10:26:17 +0800
X-Gmail-Original-Message-ID: <CAJF2gTThuyvU1qoz6JdDUG1+OfJkMr-tOO6DQrst2nY9t565mw@mail.gmail.com>
X-Gm-Features: Aa3M54rfbTT1FQoJUawAob2e1O3VYUZr738PPluJTecMdxrtC-WCUP6XGHPpN_w
Message-ID: <CAJF2gTThuyvU1qoz6JdDUG1+OfJkMr-tOO6DQrst2nY9t565mw@mail.gmail.com>
Subject: Re: [PATCH v8] riscv: errata: Add C-SKY ERRATA WRITE_ONCE fixup
To: Drew Fustini <fustini@kernel.org>
Cc: Han Gao <gaohan@iscas.ac.cn>, Inochi Amaoto <inochiama@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann <arnd@arndb.de>, Chen Wang <chen.wang@linux.dev>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, sophgo@lists.linux.dev, 
	Alexandre Ghiti <alexghiti@rivosinc.com>, Leonardo Bras <leobras@redhat.com>, Yao Zi <me@ziyao.cc>, 
	Chen Wang <unicorn_wang@outlook.com>, Xiaoguang Xing <xiaoguang.xing@sophgo.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:27=E2=80=AFAM Drew Fustini <fustini@kernel.org> =
wrote:
>
> On Mon, Nov 30, 2026 at 01:58:35AM +0000, GUO Ren (XuanTie) wrote:
> > The early version of C-SKY C910 core has a store merge buffer
>
> It is confusing to me that this now says C-SKY. If it is going to be
> changed from the previous revision, then I think there needs to be an
> explanation. It is not clear what the difference is between T-HEAD and
> C-SKY.
>
> > delay problem. The store merge buffer could improve the store queue
> > performance by merging multi-store requests, but when there are not
> > continued store requests, the prior single store request would be
> > waiting in the store queue for a long time. That would cause
> > significant problems for communication between multi-cores. This
> > problem was found on sg2042 platform with the qspinlock lock torture
> > test.
> >
> > So appending a fence w.o could immediately flush the store merge
> > buffer and let other cores see the write result.
> >
> > This will apply the WRITE_ONCE errata to handle the non-standard
> > behavior via appending a fence w.o instruction for WRITE_ONCE().
> >
> > This problem is only observed on the sg2042 hardware platform: it
> > takes hours of locktorture stress testing to trigger the livelock
> > once, and an interrupt can break the livelock. No user space
> > application has been observed to hit this problem, so there is no
> > need to modify user space WRITE_ONCE(). The vDSO code runs in user
> > space context as well, so its WRITE_ONCE() does not need the errata
> > fence either.
> >
> > Acked-by: Arnd Bergmann <arnd@arndb.de>
> > Reviewed-by: Alexandre Ghiti <alexghiti@rivosinc.com>
> > Reviewed-by: Leonardo Bras <leobras@redhat.com>
> > Reviewed-by: Inochi Amaoto <inochiama@gmail.com>
> > Tested-by: Han Gao <gaohan@iscas.ac.cn>
> > Tested-by: Yao Zi <me@ziyao.cc>
> > Cc: Chen Wang <unicorn_wang@outlook.com>
> > Cc: Xiaoguang Xing <xiaoguang.xing@sophgo.com>
> > Cc: Paul Walmsley <pjw@kernel.org>
> > Cc: Drew Fustini <fustini@kernel.org>
> > Co-developed-by: Han Gao <gaohan@iscas.ac.cn>
> > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > Reviewed-by: Drew Fustini <fustini@kernel.org>
> > Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
> [..]
> > diff --git a/arch/riscv/Kconfig.errata b/arch/riscv/Kconfig.errata
> > index 4f77b3c6d7fd..dfa99f1cfd4e 100644
> > --- a/arch/riscv/Kconfig.errata
> > +++ b/arch/riscv/Kconfig.errata
> > @@ -179,4 +179,22 @@ config ERRATA_THEAD_GHOSTWRITE
> >
> >         If you don't know what to do here, say "Y".
> >
> > +config ERRATA_THEAD_WRITE_ONCE
> > +     bool "Apply C-SKY WRITE_ONCE errata"
>
> Also, here it is ERRATA_THEAD_WRITE_ONCE but "C-SKY WRITE_ONCE"

Thanks, Drew, for the feedback.

To clarify the naming change: XuanTie is the RISC-V processor brand.
The early C910 (and related C9xx) cores were developed as part of the
C-SKY lineage. After Alibaba acquired C-SKY Microsystems in 2018 and
formed T-Head, the brand transitioned, but for these early silicon
revisions the vendor identification remains tied to C-SKY. This is a
legacy naming issue rather than a recent rebranding. Specifically:

 - XuanTie is the RISC-V processor brand of C-SKY Microsystems Co., Ltd.
 - JEDEC JEP106AB lists C-SKY Microsystems Co., Ltd. as the
manufacturer associated with ID 0x5b7.

That is why the commit message and Kconfig help text now say =E2=80=9CC-SKY=
=E2=80=9D.
The Kconfig symbol itself stays ERRATA_THEAD_WRITE_ONCE for
consistency with the existing T-Head errata infrastructure (e.g.
ERRATA_THEAD_GHOSTWRITE). I=E2=80=99ll update the commit log with this brie=
f
historical note and tighten the Kconfig description to make the
C-SKY/XuanTie relationship explicit.

References:
[1] https://www.xrvm.com/product/xuantie/C930
[2] https://www.xrvm.com/declaration
[3] https://www.jedec.org/standards-documents/docs/jep-106ab

--
Best Regards
 GUO Ren
