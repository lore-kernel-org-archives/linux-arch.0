Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694568;
	b=j71EQO0eryGkRZNG/LtsIbiTZiA4/mXZ4xiaJpQDRoy/wVDtRtvD8HDLqsTXW/SNNokn
	 /UyzJfDHa8GDAJZ2I0BAcYMxwU5Ha2exiH1NgNuGhHxTp8aywOTZmVjUBWCdnmZj5Jpdb
	 pN2aNhUmK568UQNnyvYBJvuy0zeKReS2+w5P5U2oYo+SetM6Ck0TLzI0phiWBxtO884/d
	 KWRXQ9A4BoBquDrx0nLNRPBsaQNFkXQZJ7K6oFC0raOv/9Y6jM4QDMnNTye9i7+S6MZKc
	 n0JNOF/87/AAkEctHsarebk7XPouwB9IFGYVsk5TQ7bZuy8/qFOEJO2HZbb+VaaaAZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694568;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=WsXokDkeRrItwCUGNs3hiJ0PJ6qT78R3dP95B8xCtnQ=;
	b=iSg29OMoZx2pb+puZyy9mey2suipD69/0Xuv8PQ4K3Xg3rZQI4u+jR+TqU4W2d10kf+x
	 qkwdOCvIcubWP1c2B88SVMrdA8Suoz2kRI7wgZVHP4HCZVe0OiQ6KDs1w0vZfJto6nUKQ
	 4YNxZ0933M2VfKVIT6L7MU8ZpQ+sY6tTnU0FHqycc+tdQ/qDBs1+tkBkn+lkpKRdEOjD8
	 Lnjz/FMnOlePsfPL7hCco8Pg5V32dUC49nJhN1x7ZmOanNWbMy64v/6b0/ACUELUAU/GN
	 OMFNJD0OQuktp/k9HoUshzzkir4I2RJ59YoXstF4CvY4ci9q0xcOGacTjDxJ1O8LXGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkSHxfFS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADA2606A31D;
	Tue,  8 Dec 2026 01:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkSHxfFS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 339801F0092B;
	Tue,  8 Dec 2026 01:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694568;
	bh=WsXokDkeRrItwCUGNs3hiJ0PJ6qT78R3dP95B8xCtnQ=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=fkSHxfFSprt+0Gv+6Yy1qQFtT1bBZ3e1MYs96JBWAzSxIpS/qIZP7EFXVk0E7HOmL
	 1rPw3DrQi6MggquIwmRrvD++IzKygCVSa4sPojbdXbBB35nZyK+V/ZNd3QIMUK+MZi
	 4V+i0ATxwwp2KMEYsfhzgZAN4iNoaJ2NyB6mOOCt7forWdREU63YFH8BdpaoJbwPI/
	 rhJhgYT2CeZcLdRZ9fkhOX8+0qXLpUWZ5uRmEiW+ytn37yP82dkG678M8GLmE8Y33P
	 IFr4TQaG+sWniejHev06vM5QAJnIiX6Fn+5+Xc46DismMUrt+vHuTL/okCdlwkqc9J
	 Ht51DMRsxXBlA==
Content-Type: multipart/mixed; boundary="===============7534714861185836303=="
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <9b1c4bca38daf1234599e12225a5575502aaa57bbc83e3348e038918d3ccbbb9@mail.kernel.org>
In-Reply-To: <20261208010400.2462647-2-stephen.s.brennan@oracle.com>
References: <20261208010400.2462647-2-stephen.s.brennan@oracle.com>
Subject: Re: [PATCH bpf-next 1/6] libbpf: Deduplicate VARs, respecting DECL_TAG
From: bot+bpf-ci@kernel.org
To: stephen.s.brennan@oracle.com,bpf@vger.kernel.org,linux-arch@vger.kernel.org,linux-debuggers@vger.kernel.org,linux-doc@vger.kernel.org,linux-kbuild@vger.kernel.org,linux-kernel@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-modules@vger.kernel.org
Cc: atomlin@atomlin.com,ast@kernel.org,akpm@linux-foundation.org,andrii@kernel.org,arnd@arndb.de,daniel@iogearbox.net,da.gomez@kernel.org,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,jolsa@kernel.org,corbet@lwn.net,memxor@gmail.com,mcgrof@kernel.org,martin.lau@linux.dev,nathan@kernel.org,nsc@kernel.org,petr.pavlu@suse.com,rdunlap@infradead.org,samitolvanen@google.com,shuah@kernel.org,skhan@linuxfoundation.org,song@kernel.org,stephen.s.brennan@oracle.com,yonghong.song@linux.dev,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  8 Dec 2026 01:49:25 +0000 (UTC)

--===============7534714861185836303==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> libbpf: Deduplicate VARs, respecting DECL_TAG

TL;DR: btf_dedup_vars() may merge a split-BTF VAR into a base VAR, which
btf__distill_base() rejects with -EINVAL, so resolve_btfids could fail
out-of-tree module builds.

> diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
> --- a/tools/lib/bpf/btf.c
> +++ b/tools/lib/bpf/btf.c

[ ... ]

> +static int btf_dedup_vars(struct btf_dedup *d)
> +{

[ ... ]

> +		d->map[id] = id;
> +		if (id >= d->btf->start_id) {
> +			for_each_dedup_cand(d, entry, h) {
> +				cand_id = entry->value;
> +				cand = btf_type_by_id(d->btf, cand_id);
> +				if (!btf_is_var(cand) || !btf_equal_common(t, cand) ||
> +				    btf_var(t)->linkage != btf_var(cand)->linkage ||
> +				    count != starts[cand_id + 1] - starts[cand_id])
> +					continue;
> +				for (i = 0; i < count; i++) {
> +					struct btf_var_tag *a = &tags[starts[id] + i];
> +					struct btf_var_tag *b = &tags[starts[cand_id] + i];
> +
> +					if (a->name != b->name || a->kflag != b->kflag)
> +						break;
> +				}
> +				if (i == count) {
> +					d->map[id] = cand_id;
> +					break;
> +				}
> +			}
> +		}

Can a split VAR now be merged into a base VAR here, since cand_id is not
restricted to cand_id >= start_id?

Before this patch VARs were self-canonical, so a split DATASEC only ever
referenced split VARs.  After remap, a split DATASEC entry can point at a
base VAR id.

btf__distill_base() does not handle that.  btf_add_distilled_type_ids()
rejects any reference from a split type to a base type whose kind is not
on its list, and BTF_KIND_VAR is not on it:

		default:
			pr_warn("unexpected reference to base type[%u] of kind [%u] when creating distilled base BTF.\n",
				*id, btf_kind(base_t));
			return -EINVAL;

btf_add_distilled_types() has no VAR case either.

This sequence exists in-tree.  scripts/Makefile.btf adds --distill_base
to RESOLVE_BTFIDS_FLAGS for KBUILD_EXTMOD builds, and scripts/gen-btf.sh
runs pahole with --btf_base vmlinux (with the 'var' feature, so per-CPU
variables are encoded) and then resolve_btfids.  In resolve_btfids,
finalize_btf() calls btf__dedup(obj->btf, NULL) followed by
btf__distill_base().

For example, an out-of-tree module with a static DEFINE_PER_CPU(int, x)
whose name, type and linkage match a vmlinux per-CPU variable would have
its VAR merged into the vmlinux VAR.  The module's .data..percpu DATASEC
then references a base VAR, distillation fails with -EINVAL, and
resolve_btfids aborts with "FAILED to distill base BTF", failing the
module build.  Any other caller of btf__dedup() followed by
btf__distill_base() on split BTF would hit the same thing.

The commit message does not mention that split VARs can be merged into
base VARs.  Later commits in the series make this more likely:
5b88780736e3 ("kbuild, btf: Add global variable BTF as a tristate")
enables pahole global_var, so common names such as 'static int debug' get
BTF, and 8d41401d58da ("resolve_btfids: Split global variables into a
separate BTF file") allows DATASEC entries pointing at base VARs
(vsi[j].type >= start_id).  No commit in the range updates
btf_add_distilled_type_ids() or btf_add_distilled_types(), and
finalize_btf() still runs btf__distill_base() before the split.

Should split VARs only be matched against candidates with
cand_id >= start_id, or should the distill code be taught to carry
referenced base VARs into the new split BTF?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47961478421
--===============7534714861185836303==--
