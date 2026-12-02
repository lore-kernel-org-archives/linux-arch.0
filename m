Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222216;
	b=xVkTCNXfgpdblB0RIqSYo+uVEfJkrKYWezhPbzUduL1hx2chRhHKcKW3Jx8cuOau0Yhr
	 EnXA3vjWD2HH5/59MgFgAMySrd+9EiZFaBtm8WfayKmVOj1Z9F62PKcR6bxYaRsEm4w/4
	 pNJsdsEsvi468hDdOQLzLRhWvf7IWf5SuPtvfo5mUDO1WeyYkA/mnS/yOK3B9FjOsTETu
	 JNPnbCCIxIRTYFmhNt+UhhwlEZnsfRtjQeNyyquFMj6+ecXMxJPxCI2uAB8KHmmi32UmR
	 iYWO2l3yHTxReuv9QMJk49XZOLVQa9nWi3wpZYT0kyLLZR3KStpA5uJjMVr9Wq5PO/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
	b=mdk4L6HJfk8cPnL4ZnPHbDgSlSPAYQxDi6ciEZKpES22AMozgXDmCvhtgTOblL+Pmsiq
	 lSsF94P/2UiK2yx5R2xpbtPUV62lqiKFiHmRW3zApyJvFNOYVzdQNn+p6AkwNeguR6EOJ
	 15nwxqqpffddRZZn95H2pko+zAWDIaZN7gVTyWuPFKWn/FqCRNgslN7WAu7AT4cZgA/EC
	 YIJ9nCZB+qYXETbh4x9UCZ9Znd6i//PS7DOtg0w6sC9LuO26EXmrtcipZGd9FbyaYVNFv
	 g8+DUmSc11pmhC76nBIBGsuKSRPpMWJ3pAUP9kU+yKDpyJeRrGfTdq+ULQfDAQJYi7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=ZlDTa7KI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAEE606A323
	for <linux-arch@vger.kernel.org>; Wed,  2 Dec 2026 14:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BAEE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=ZlDTa7KI
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so87223335e9.0
        for <linux-arch@vger.kernel.org>; Wed, 02 Dec 2026 06:36:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796222214; cv=none;
        d=google.com; s=arc-20260327;
        b=J8nq3CzlpiT8cf7iOIzCyqUPMLzkTZnmytOxxAMiTWcK+wlBt1yEHhSn4laO++X3W5
         p8wx7QYLzUdKVNwnWJLOK7xljJfPsQL7YqTzeu9JB1FCRLTloTcuYrKzgj4W4jDDgUX4
         pmIPCZBoMrvYaYsE2A+Rfq3J2dTQNi3tkT4vH2FO6f6YrQxyhmFAGdLRDM6FqfJo/0oQ
         LFTQ4/JOKxqjGCzAjZmV7I6iwWeQq8I30XmqvgkWv0cKgTFZmTmI3Yxr1MGpmF4XnHQx
         AZcGDvaWbR4BFqpEo5W0KqjjveoqxzJ3eZ21GtGEN29xQVr8fu3b89AKS6JiRWEowLbK
         H1cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        fh=80rSxXvnkJ3PWxtXBEKndY7CFewbSsiydnAFWrFu//g=;
        b=Pqp51wMkwEAO/ot4qH446SrIxz85m873DWKA72TW3NZsKR8B5HVSb8cmLgm/VkhH31
         EOzNdh6/ipKLzdhZ0C3dDi+LeyAeCSZM89fjboek4WIW60Q/2JCdPMuKxzSVMlNQ6RLd
         znjRs4E4Y/LeoCAy75NrimZrMqKZ7Pk2mr5kTOG1oZI88rYREcAMPOfp33oeUZQnnX63
         eQStDDcSCuD8Bw+Mk5jKoin+j0AOYn4wPbj5SZ7MgQ78PyQZeUizNjn2b/QOH4kzNPx+
         JTtNgv5Tb/w+XR4kNLd3qOZ6HE2w88CCQH396xRZkldPV3oy+hnjHh6yTVQa5ftkPJ+X
         0tAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796222214; x=1796827014; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        b=ZlDTa7KIu+eeSRtbSPGbuH4qvwnyOCtF9ZOR3/+b7BlsU293nWqC8c1K8RVZ/IxYzJ
         0aD1Gy+yk9fsNplmALPhD5HlHMk28TEp2oABD38C6NnTGYr9vVN4UzUoVmIyaHHznPzM
         pG7fS6XOIYAJm6xZTOzCENBXvWTCw1pPPFCw63YBBnzv0b02+tbDCbNjNN0oTjpi7F+j
         t1SUxw/mEB68M7Ds9f3Zgim+puauPCD0T/IjrD0PfDG3UMVuLK7ON49zLL8H2axlHcCl
         8/7T0rLhlVdYgZBpgrmsap+myzdiP+sPmS9CU0w1WWDK72ipwmI8m7vGdp+CfURqHHHQ
         OESQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222214; x=1796827014;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        b=da75eD3mM3zUFShWPgxdKP9u11cqI07wg2ZSnd4JdnqxiZKcra8C7/G0fcw9C37N7S
         0Ned8yc88J/ny+/nIFnfM5mYGnPbc+E7VFf89YLyjzRC+LGstqKUwLehV75Ir9sijsZW
         cb846GetqandDdwNjrex3jWgQl/07+OmAtnMm6Q07hJcoqIhI+5vLcBh2HnOAXXglmwg
         940gXGUg72BfM42L2m2I+O8mNvV5i3bU5GSHTGC+v714MlUPKHLlZZYaTwci18wGEIOF
         UC7T53Oljcl1S6ko5d+WJyZvnZ36H9XYHM483yC011+fz49USh8YO8grJTQ0cgP2Zrt+
         PUYg==
X-Forwarded-Encrypted: i=1; AL+hErHqvkffU8zp0BIx1dqWfCxMRagORddH2sLJHjhfxqeV2UCufiOFidXy4TL/CsLBFKIZveeEunCVspSl@vger.kernel.org
X-Gm-Message-State: APuU4Z/i9oA0eCC7zqLtoX9CbBzsIx4NNAwCzzafC6YPCfLMndZ/hgx/
	vxDvWlR/r+AqnBVyPON6GU+lOeQVqvbbY1UDnZWcnZnH50wbFx/9iVHQVi8p6dLqd0hNdTraZhe
	kyCsfxTz6zpuSYXahIvf51dXgUAP4oQR44BRq4MoMQg==
X-Gm-Gg: AZFdTZcDZ6i8AUE8vWbWwg959vj9/5Y33B4dmAGYV6tNhMKT1XEWWKLSTJaDQjs3xLm
	bmOjA60LyMg8Cw7+Ixl43m+FlCTTliMHQvZD8wzwJxKX8ChK28St6pHeJ8WudPERPq6Xlqrw7Wx
	rtWzxF6mkOcMdXbyGveDLSqXJfc+B1vyfK9smruuaGU/mP5PnBxJFBve0wq+pkytoUqKcVV8dMR
	epq3kqYY1wfUr11ct3SEV6zmbmgfetxwXmqgZC3QLk/Vfes8+hTqSqtmKpdNEipAClVn8mtmtqc
	v8So/zQ5WxXSF7nJgC4yRJ7X1i3UOV2DRgSQsNKrM0E3+b7l/vmlX0n+kO2P6D/gx7o7zyzP6Ll
	wnAFjcNvW14PMktJ7P0EY2GjY02Npkw00QVXi3flDGTEwyx5IiOlPmYJcV/imeZ0hJ1jZZ2oxOQ
	GY9c8vuhU8pOLtXK2ZUqDv692uu7gXayBDFKHXBGdPwUZMW2YqDF7wUA==
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id
 5b1f17b1804b1-4bb887ffee2mr767556035e9.9.1796222213652; Wed, 02 Dec 2026
 06:36:53 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com> <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 2 Dec 2026 20:06:42 +0530
X-Gm-Features: Aa3M54pao9K9wql_N45GKeyc0PHc-VugHBlfJcqDzi-GKBAvUpWGWCjBhnlcoDI
Message-ID: <CAAhSdy3LNa884g5rLf6azM2VdU_oat04kwxtqdTeAS-8iifczw@mail.gmail.com>
Subject: Re: [PATCH v4 09/20] RISC-V: KVM: Don't pass stack copies of pXd to pXd_offset()
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Russell King <linux@armlinux.org.uk>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>, 
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Jonas Bonn <jonas@southpole.se>, 
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>, Stafford Horne <shorne@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:38=E2=80=AFPM Yeoreum Yun <yeoreum.yun@arm.com> w=
rote:
>
> The behaviour of pXdp_get() will change with generic compile-time folded
> page tables. To prepare for that, rework get_hva_mapping_size() to avoid
> passing the address of a stack copy of a pXd to pXd_offset(), so that
> the folded entries' value is ignored.
>
> Replace these uses of stack-based pXd values with pXd_offset_lockless().
> There should be no functional change.
>
> Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c=
9@kernel.org/
> Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
>  arch/riscv/kvm/mmu.c | 20 ++++++++++++--------
>  1 file changed, 12 insertions(+), 8 deletions(-)
>
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 738d9ee1eac9d..5d5225f006ee5 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -450,10 +450,10 @@ static int get_hva_mapping_size(struct kvm *kvm,
>  {
>         int size =3D PAGE_SIZE;
>         unsigned long flags;
> -       pgd_t pgd;
> -       p4d_t p4d;
> -       pud_t pud;
> -       pmd_t pmd;
> +       pgd_t *pgdp, pgd;
> +       p4d_t *p4dp, p4d;
> +       pud_t *pudp, pud;
> +       pmd_t *pmdp, pmd;
>
>         /*
>          * Disable IRQs to prevent concurrent tear down of host page tabl=
es,
> @@ -469,15 +469,18 @@ static int get_hva_mapping_size(struct kvm *kvm,
>          * value) and then p*d_offset() walks into the target huge page i=
nstead
>          * of the old page table (sees the new value).
>          */
> -       pgd =3D pgdp_get(pgd_offset(kvm->mm, hva));
> +       pgdp =3D pgd_offset(kvm->mm, hva);
> +       pgd =3D pgdp_get(pgdp);
>         if (pgd_none(pgd))
>                 goto out;
>
> -       p4d =3D p4dp_get(p4d_offset(&pgd, hva));
> +       p4dp =3D p4d_offset_lockless(pgdp, pgd, hva);
> +       p4d =3D p4dp_get(p4dp);
>         if (p4d_none(p4d) || !p4d_present(p4d))
>                 goto out;
>
> -       pud =3D pudp_get(pud_offset(&p4d, hva));
> +       pudp =3D pud_offset_lockless(p4dp, p4d, hva);
> +       pud =3D pudp_get(pudp);
>         if (pud_none(pud) || !pud_present(pud))
>                 goto out;
>
> @@ -486,7 +489,8 @@ static int get_hva_mapping_size(struct kvm *kvm,
>                 goto out;
>         }
>
> -       pmd =3D pmdp_get(pmd_offset(&pud, hva));
> +       pmdp =3D pmd_offset_lockless(pudp, pud, hva);
> +       pmd =3D pmdp_get(pmdp);
>         if (pmd_none(pmd) || !pmd_present(pmd))
>                 goto out;
>
>
> --
> 2.43.0
>
