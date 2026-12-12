Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078401;
	b=ZoKC8TsP7g1ocu71tKeyb84aw37tpSYl5/xsoDRTwQAVDMuk77T+sKHLZhcws6BVxogF
	 RYa9ii60TulDPSjhKke6MHZtcjjPNPMwlGRK7KD6yfzSenOJPQ4xx33U4TLGWMF+6fF7K
	 FT4mzsNUrlCtM4quBQ91ZzIQHyI76Q1oxFFYl46SW/VFEj2eI8rszpBxkCD7vH3jb9Y1H
	 rzZzl/Fv2r6eIxe8gNtufuZqTO29IHZnmx26Aqv45KhioJpap9OQJ/wUbsjrwqip2T1dj
	 81w2X69JuDofLl4mL0k5ToabX58ZXt0TTCbJvujAv7e2Cq0jh4B/vkGfUsWSvyBlIJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rctG4Ke3me+Pwuka+mMrO9oxYiqDoVdbW4dqI1rxTJI=;
	b=cvPmqMYc77uJh5tfYrB8c//qYLftlmE15msFuC6C81vlC0tkExWfzG9tNLEru/Rb9QIB
	 wzYKFHRD4nrOOU4xioa0OpvrS+spcGhHxo3ADwCJ+s9ATbHDzr8x2bmV9nJe1J9RTeaD0
	 J84S+EFnFyXgLJsfM7a8DOGyjTrLxR2xh7LZhIf8amueVEiKXzgF0YvSe6+Nht7wOdiDR
	 g56WToCzZn0L2DbEtOM0gheP/i+rV81kb1KMpUfsx0Po+37PyUCOQ8zVUxUMt12xMnSvS
	 3C31FLnZAaRmECQTfSJWpgpiaQ68DvLHX7BF3uu25P4EBYDq0rRHdUTEWhsHl2Trkrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b38rHPgs;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE3E9606A31D
	for <linux-arch@vger.kernel.org>; Sat, 12 Dec 2026 12:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE3E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b38rHPgs
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1156702a91.2
        for <linux-arch@vger.kernel.org>; Sat, 12 Dec 2026 04:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078400; x=1797683200; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rctG4Ke3me+Pwuka+mMrO9oxYiqDoVdbW4dqI1rxTJI=;
        b=b38rHPgsTSYeyIFSIK2jns6s5WR2bNV0wehvby90rJZXdmsACi23zLYFhtgASMAD+F
         MQJ2Fm06MWnoB6c8i/bcf9oqjEhdQA+DtolYh9dGKBxcfSuQ2e97CDTIQoQvvviqmElI
         G0gFflrnVhJ2rOtAbxTtlGgJFeyfAIEEbekDo+EkI7W0s37uPrxKz37TXd5Oj6pnBVgB
         NkhsInCDwDyXzHh481DN3aQynA4g4pDa/SEke3GA+/p3FLkza4HfGXG5J9JqBuSSXORU
         D1m1D5fIQN+E7jbVEMLyIj+yRBM2lsE4Dhz8YD1USmZXcRpsTnDLTALfr5lOyUimMXiw
         GtjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078400; x=1797683200;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rctG4Ke3me+Pwuka+mMrO9oxYiqDoVdbW4dqI1rxTJI=;
        b=mLsn8GnqZw7r+axP8eiGBTpA/8XsyLeGzDLsydpVFMCm0r2fN5BKKBfEVqIqJC6HsY
         X+6THWRbbFZibbjqjTzTJoaCP5Otmbx8JI6DjSHrU79exo0gp0+1JA5EOOko8UfCq4ZJ
         wj+ijRdqv20LkL9Qcwn8MccDgbCAYZEKvBnqH8jmNEzVvbJUALbZLrcUB/eTY+UEKmn6
         VVY8ECdQnEQ5lFHmtB8X5mGJ9Q5OUlvGRpF60EWVBCpELWz3rGRutkS4brUhtxDg1uvq
         jXKbg1Zv8HVb54QAAeiK6UDYGiHsUPfeleiEAip+Wx0vLnzb8AI0TW8WHYr2jFODfLkq
         Iabw==
X-Forwarded-Encrypted: i=1; AL+hErFDxhj30CBGUxzrfvaKDBMQbUfplLF8egutWw1u2GD8/mb6QB0gqqDi4K+tcK1JdThpHtFErTPQk4An@vger.kernel.org
X-Gm-Message-State: AB4q+uGdJDx1zXu9LtbM7Sa7FIbEjuJqvLAXKzk/Lnvf0SeT1lAWdkaM
	p7YpdxPoiH4ZvNlGnEkkJMFlvX6OKn2QcxEZAkFRMt7+swnW/5woO+vI
X-Gm-Gg: AZFdTZcaQxbldGKd+yWpv4DTJbKym+SY/Bey23QpLh2IjE3MALEuJXWts5ec4KYPG8S
	Ngq/wRxFIW08Ak1yKk+jLyUxLHWVxFOKv30Bd7DM6OWivPG5TXfRVJcfU/ribHgxqYQcgeRJO0o
	8ZBMD1xJPHQMtlcgqbwJC/4//iGgeRGLWJ6YAThb0fy4mQzN+6XD5sYVLu1QCtX8eA3vPuMZywl
	CtIsDhCVrN84fUFwu6huiDfp1Z7YygFa5YIstdbo/zWnt06hOG+wox8+4V6CHxFPOxCGLE7l2+h
	9fBJK96/ktob6mLVQ5YppYWiAfYRR6zvHYDDvudFh8gV/dUv6Jcr0nQja9TBy6AZ4ANFlc+Edo4
	ZhW0lyB9CkF9ab3Qgu6Z6I/mGIEnKGw9auGd7bT3heCVpJDGbzfTHcWpzX9jB/XAOyEdM8twzC2
	0dCUmunBv6EBscUgmfMa9rm4YjjF5V3xyZPEceekgyc9rdmHWLVfaLodFp1mhq+wTBoVnHuudot
	S5y6wCcaAP/++xKkk+GPiKvsGefpNy62oFrfrowttloGDniupR9JFl71X9N6VA5TyWtonwnjLdO
	sm4IaJ+M5Ca5Mf9Sn0WWhz484SyFfuo37f5OJClKsEQluVSD
X-Received: by 2002:a17:90b:2f4e:b0:3b3:b704:118c with SMTP id 98e67ed59e1d1-3b8ea03201amr455897a91.65.1797078400134;
        Sat, 12 Dec 2026 04:26:40 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b927fbd8sm5351647a91.1.2026.12.12.04.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:26:39 -0800 (PST)
Date: Sat, 12 Dec 2026 20:26:23 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, 
	"GUO Ren (XuanTie)" <guoren@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>, Han Gao <gaohan@iscas.ac.cn>, 
	Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann <arnd@arndb.de>, Chen Wang <chen.wang@linux.dev>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
	sophgo@lists.linux.dev, Alexandre Ghiti <alexghiti@rivosinc.com>, 
	Leonardo Bras <leobras@redhat.com>, Yao Zi <me@ziyao.cc>, Chen Wang <unicorn_wang@outlook.com>, 
	Xiaoguang Xing <xiaoguang.xing@sophgo.com>
Subject: Re: [PATCH v8] riscv: errata: Add C-SKY ERRATA WRITE_ONCE fixup
Message-ID: <ax080dxTYlvCgB95@inochi.infowork>
References: <20261130-write_once-v8-1-3e98413e2d4c@kernel.org>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-write_once-v8-1-3e98413e2d4c@kernel.org>

On Mon, Nov 30, 2026 at 01:58:35AM +0000, GUO Ren (XuanTie) wrote:
> The early version of C-SKY C910 core has a store merge buffer
> delay problem. The store merge buffer could improve the store queue
> performance by merging multi-store requests, but when there are not
> continued store requests, the prior single store request would be
> waiting in the store queue for a long time. That would cause
> significant problems for communication between multi-cores. This
> problem was found on sg2042 platform with the qspinlock lock torture
> test.
> 
> So appending a fence w.o could immediately flush the store merge
> buffer and let other cores see the write result.
> 
> This will apply the WRITE_ONCE errata to handle the non-standard
> behavior via appending a fence w.o instruction for WRITE_ONCE().
> 
> This problem is only observed on the sg2042 hardware platform: it
> takes hours of locktorture stress testing to trigger the livelock
> once, and an interrupt can break the livelock. No user space
> application has been observed to hit this problem, so there is no
> need to modify user space WRITE_ONCE(). The vDSO code runs in user
> space context as well, so its WRITE_ONCE() does not need the errata
> fence either.
> 
> Acked-by: Arnd Bergmann <arnd@arndb.de>
> Reviewed-by: Alexandre Ghiti <alexghiti@rivosinc.com>
> Reviewed-by: Leonardo Bras <leobras@redhat.com>
> Reviewed-by: Inochi Amaoto <inochiama@gmail.com>
> Tested-by: Han Gao <gaohan@iscas.ac.cn>
> Tested-by: Yao Zi <me@ziyao.cc>
> Cc: Chen Wang <unicorn_wang@outlook.com>
> Cc: Xiaoguang Xing <xiaoguang.xing@sophgo.com>
> Cc: Paul Walmsley <pjw@kernel.org>
> Cc: Drew Fustini <fustini@kernel.org>
> Co-developed-by: Han Gao <gaohan@iscas.ac.cn>
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> Reviewed-by: Drew Fustini <fustini@kernel.org>
> Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>

Hi Paul,

Gentle ping, is this patch OK for the next rc?

Regards
Inochi
