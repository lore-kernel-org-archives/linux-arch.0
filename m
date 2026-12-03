Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796301950;
	b=FjJnJ20mo2YABjYwvhrOH7x1GchrDIE/id8r+tN8PPUPxo0dWXijEpZYMuFlwSOxPQ03
	 UDlOh7raLeNiBwDznEAYqqCNADywuhZWH/TXNhuHFsSjT3mtccbf8gJrGpRn384QZ8/uu
	 SMgjcc7iUr7t9dfSJbTTdz7hz59UXNFMUsq9i4MxwOrbN8EnJEmYEIgQFYUzSsG+acTM3
	 RlhlVOL193QuPdRq9Tj3qFZdV+AGlqQUPdJczlqsqsFdwXSftrTHJYPBwFSNC85wtVHdl
	 02J7UkoSdB5mmSxbUd8dTESyDGFQpuGMef/9A7Uo05QVMc3lG6y9zx425gzLwpeoXbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
	b=ZZIk9yD/NMjd3aXOAnQqEgm0Th2jSOLtwD4V1yRPJNrvUiF/d5zL8qhpe79m2Vi7yucz
	 EPvaGKkt6/EW7Q8ApyeRmfJLM+IJa8sGGEUOv2eU1nP+8DX22fO3IH1SDLOGRDrQ7PYoZ
	 vxAOdec9OjIZgfYmx/lJr5ThnnMZF9MdUfUImLh+Y+3HSdlUJ1GLFljeMI1bXn9UhakJc
	 O8yY+bXpXshjArftVnUIkMhvIUcniwuaBDLrckkmOMuVzPuyXeWBXRtqF0RNlWjmXTLfE
	 +ZYq3olw42TBKpyAFnWHKAYw0W2i14uTDz8cPCvObfaAcWH5fxdU3NqJLOrdxK8AK8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=lLSGcWcu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588A5606A322
	for <linux-arch@vger.kernel.org>; Thu,  3 Dec 2026 12:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 588A5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=lLSGcWcu
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71b30ed75a1so8192094eaf.0
        for <linux-arch@vger.kernel.org>; Thu, 03 Dec 2026 04:45:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796301948; cv=none;
        d=google.com; s=arc-20260327;
        b=k+2TqW3gx/NUR+GEnsPh7zHB0QOuMx+rod/o85kzPo3RPIHl6xoE1m9hz9fmgRqxcn
         VKY2bt5JtKNMLFuju3PHegIPtdZQ7xgEX53pYzM7etejIsaLB4U9oqNB8cqz7TCcccWz
         MZDCXzxLRGK1GdvktDhBJwQAgGR+MtTpeeOIqfLS2Yvx6qy+Q1U1OxpIKJ4jMBog1xgx
         sifKJ6ryETgCXSYSSxWHZJWvFlrplmjlodRNtIWm4zlvcbgx/F0OwAde36Lvx1T5PfkY
         CyB1GlAq3cVe+OHyeQK9Wmt2S4LaH8OBcYqsYwFxg38QfZqkEhzKekeKxTi7BSC0BZKd
         09rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
        fh=/hfAkiSN8Sh8g4uD9bawmZvVlnSMIkJuayvr5QL3O4U=;
        b=jlTnSFSKE1LmbfCUQgLMzY3fGbyjdBenVhrGhX0l7XxwaIF/g47KKViLThSGi+DM1G
         POpQBBqKu+QLk6RwWQxSIH9X8Xcwq4WzxBksvPh6eFDw0BypcRhS8p37wi12psPcN52E
         41T0CX5R+NfOCLQ/dyAzaXp0gOklW/4YLuvmB0MvkWTURKQh/H7DqwxFpSy6OIgFH4rN
         tqfdZXKFkiFAbvbE/MMhm5Rz1r17X1T2PML1et/ROrbE8jRon4p+LzhCzHCh33UYO9Kl
         Z7AnpQcDr+RSe1L4SZZMJbS0mUH/8iMY5ViYak8VNER0z8qOGYkc24wEV6Bc0Z4vw6bH
         U1Bw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301948; x=1796906748; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
        b=lLSGcWcun3B587t6S1Xl/w5A0rQyxd2uTu4dklnO7rqA89QlyoQp76dV5LrLPa0HTK
         42CsAU8SZ9hoDZQadrnLxAhmDGRt1xCuALM9xda4VBBhd8j/3OuR83OPzYY3onyak69V
         HvlwGlhzbnak6JW9++eMDJDkXbT41DXa8Ikh7v6XPHd/EqISPZaM8mVZ4Z5tmbdfCY36
         MoTNCUW4H0IMwxsTCfGGoOs/RGasw7g24FrQXkc3zJpsPGZVaAhuVBWNA+UkyxYq1CoH
         NYhWcKpqqSA0YJVE79bpzYUGi6ou22L7RsDyUKAH8pUsCdsEGP9kzw6cg9MeAdoszQF5
         IQLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301948; x=1796906748;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
        b=WAgr9LMcI5kmRQPXfXrRRWB/zGZZ+4pwnsP/FB/QWvCRwoHf5KUDHUwmAVCKKWkrgH
         lWs/KyBjM+uN8pnZfsOQoy/Yocc45wgyHx7HCxJMshNURRSlfJuT5JUkG/jSyZ8csLZG
         jSVQd5Hh/L0uRW86r26Y72qEzwplVu9vaBGCijp5Xg3MdmY3VyHUaX5xJUXm4VymxHN9
         qw7Jo7FRgRNInBoMtxpQyB/cBvrfIk6qwNKoMC+9PyBnXNm7q0JBByW65ODI+UhUrH0F
         jgdtfw3FCiGAdeoVbmPNfrUjXujyrrkxStBg6GKeBGUP7fF+LA3lx3r6YBQtW0oP7zbo
         fxdg==
X-Forwarded-Encrypted: i=1; AL+hErEJP0w0fK0icPct59u9vvhl8EybZBoex8mAUC8/AIK0Ndwun8mNCmJYlng0VH865CrqQZE/ux4KzA62@vger.kernel.org
X-Gm-Message-State: APuU4Z937BTNdm3iM+kbuz+2Bh5mErDT7HvIENaH8sSmFH/p2Xw0sQ6H
	0kHgNbLBoso5YE+Pq1f+ZFD+ECYdI8gz8SUaGDcCQbRYM0ILkREoh7QOdtuI2dKy4az+UmMbtHw
	razg3ZqUtS0mzsRToKWkIo13S1gDA9583fGR8zOnc+A==
X-Gm-Gg: AZFdTZf+k7EIO4/E4JqEGdrJKthxJbQac9WfeNSFHb2lEmc8YGNtw7MJf3SGUmzZb2d
	W2Lvo7RpKe4m5JAc0etacwB7muDq88o2cUorYaakzWBCMFiFU4QVtzoA9vFKOSNyPoW90HxJDRH
	Sy782mAIdndFz/okiRJPsx4tqr4e37RQv8yM+MchrtAcJlmjSDNDjT+rw4rXZ9tDdOl1cppzn3o
	Xieo09x8AIKQewAo6TQdZQfIdb2Xy9jAnsMyBdE7cToEBwejcbwBd+a/j/DM1j9ZKK2+NY/z3ox
	snQ3ZdQSJew2J8HS0KqGDZBYH+RP+DAp6Pm9OF32qQTN63Nl2hFwJl5snu+dkYgEyA4OeG9y5RR
	3TUIW5sKy5n3GQJKCKsmaie9cGlZcRsI3o2ysJXC7gMTI
X-Received: by 2002:a05:6820:3284:b0:715:2787:e1e3 with SMTP id
 006d021491bc7-71b39404b4dmr33133352eaf.14.1796301948128; Thu, 03 Dec 2026
 04:45:48 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112104149.38589-1-cuiyunhui@bytedance.com>
 <20261112104149.38589-6-cuiyunhui@bytedance.com> <20261112120928.24145d44@pumpkin>
In-Reply-To: <20261112120928.24145d44@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 20:45:32 +0800
X-Gm-Features: Aa3M54plKhhYTVJv5jmYIaYHbKPbZrSy2_OlDe_1GLCODGHVOQ5_d20XSOtwK04
Message-ID: <CAEEQ3w=cKqHnV_dntSLMMBBhB-n88YwmybK-KMFx17JNbBhUrw@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v10 5/9] riscv: implement preemptible
 this_cpu add_return operations
To: David Laight <david.laight.linux@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, 
	thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, 
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, 
	debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, 
	menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, 
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, 
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com, 
	justinstitt@google.com, qingfang.deng@siflower.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

On Thu, Nov 12, 2026 at 8:09=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Thu, 12 Nov 2026 18:41:45 +0800
> Yunhui Cui <cuiyunhui@bytedance.com> wrote:
>
> > Apply the recoverable per-CPU address handling to add-return operations=
.
> >
> > Native-width AMOs return the old value, so derive the new value require=
d
> > by the percpu API from the operand. Use Zabha for subword operations wh=
en
> > available, or a masked LR/SC sequence that returns the updated field.
>
> I can't help feeling that some of this code is the same as that for
> normal atomic accesses.
> Can they me merged?

In next version, this_cpu_add() and this_cpu_add_return() share the same
implementation, and exchange reuses the common AMO helper where
available. The exchange LR/SC fallback and the compare-exchange
sequences stay separate.

Thanks,
Yunhui

>
> David
