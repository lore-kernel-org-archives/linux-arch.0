Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514658;
	b=PrFiRVYQxCWVOOR/KuLuhYUGWvR+aCqikpe07uJRb+pJsru3hbeUmIST16FGPeRQVUCY
	 aN4TE2KPeDtz5Uh8i/zzBM2pjvxlojMWhzG9Jr057eYSHTnKmT6sEchmG7JlZJb+faixS
	 QvorJeygzzY01wx+cmxWRhxpOZt8ovH825XoWam51Uiudhi+/4T3dvLfcXRLWn1tz2eWe
	 ZVhO6OwSpcurkGjW87ewF++cwPVYYc5UB+DuXUq9bSM4qESNoxZh4WJd9Tbnz238xx1ac
	 GZ+owXmPSbXyPOiasdUEgq4Z0UadZNzKBkibfW3+PxASTKATimmuWXrZQU42630sxKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514658;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ixOt49fcF6iULwHyWWJGUyPWC4bCoYky4zr3IzJpU/0=;
	b=Jm4XY4rkfsk0GNlZVJk3Gdod6MglvLNhT/KGdcA28D4tKubAn0T6nUVnHjMzGjd0UsIe
	 GxZ9XYdc+0utghwGnRhzIZnPH+OYP/Xf0SVE1lI7CTxSpVSH5s9H35yqp0dcSVyYFWFvP
	 zXXAWppZNp8JYAsCOx1Q9j5AQ+4hLZl30ZjcNiWKOGlYo++Y7Vm6LQ+rae+qq7SqLsCPq
	 kU+MKBOhunYvFU6S+gr6PLTKbfNSJdSGjsiU3V9OlhjhC5qoseUPpACCG38KrGfStyr39
	 HXYbe+ZkLP6OqkV0qk77YbR4D7lWV0uyxtleVz8+2uwrz+exPORw5nU+O4FKma1gj2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsRNDFYM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2732606A32E;
	Thu, 17 Dec 2026 13:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsRNDFYM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CF6B1F00936;
	Thu, 17 Dec 2026 13:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514657;
	bh=ixOt49fcF6iULwHyWWJGUyPWC4bCoYky4zr3IzJpU/0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=bsRNDFYMSI8QcAIFTilQdMwKZ/yJAd5WfH9nK4O6i4PH00ltoSm5d802hxsqBZLLC
	 V8iYkXj2BOrV0clo0ria1uuPFuXTyC4SyPhbciVbD6iSzPrIyglbk6HMdLk4abXEgz
	 tJ1++q7iN0Zs2AH3yDby2cRr5m4n8DqiDitSDFxNyQft2EEuPqDkgueDy1nJwrNmME
	 5KBaVTjcrDbYc0qs4IZliOXoDxBcVuYu1zeM5rkbbh49rgfRBTn3y8nmdlhv9gPnhT
	 Vxdfde/4yqFRR+iedy/TFZrcuid6FUhvsSz5UrzKtwRz3PlzJNeB4nQoYWQbrd85ap
	 PHU0jw6imMjcA==
Message-ID: <00151f39-6685-4a05-9074-e092b1c9b442@kernel.org>
Date: Thu, 17 Dec 2026 13:37:29 +0000
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v2 2/3] resolve_btfids: drop non-percpu DATASEC
To: Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org,
 linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-modules@vger.kernel.org
Cc: Aaron Tomlin <atomlin@atomlin.com>, Alexei Starovoitov <ast@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis
 <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>,
 Jiri Olsa <jolsa@kernel.org>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Luis Chamberlain <mcgrof@kernel.org>, Martin KaFai Lau
 <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>, Omar Sandoval <osandov@osandov.com>,
 Petr Pavlu <petr.pavlu@suse.com>, Sami Tolvanen <samitolvanen@google.com>,
 Shuah Khan <shuah@kernel.org>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>
References: <20261217083203.680771-1-stephen.s.brennan@oracle.com>
 <20261217083203.680771-3-stephen.s.brennan@oracle.com>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <20261217083203.680771-3-stephen.s.brennan@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 8:31 AM, Stephen Brennan wrote:
> When global_var is enabled by pahole, DATASECs are emitted for
> non-percpu sections. The percpu DATASEC is required for the verifier in
> the kernel, but the other DATASECs only serve to provide the locations
> of global variables, which are already provided by kallsyms.
> 
> There can be ambiguities when there are multiple variables sharing the
> same name (e.g. static globals), because we don't know which symbol each
> VAR is associated with. DATASEC can provide the association between a
> VAR and the memory address, so there is an argument to be made for
> retaining DATASEC.
> 
> However, even with DATASEC providing that association, unless we know
> the CU where the static global is defined, we cannot meaningfully
> resolve ambiguities between static globals. In practice, there are quite
> few overlaps in global variables that debuggers care about: the naive
> approach of matching a kallsyms entry with a VAR works well.
> 
> So for now, filter out non-percpu DATASEC entries. To do this, add a
> color for types to be dropped entirely from BTF. Use the existing
> splitting and remapping machinery when types need to be dropped. Special
> care needs to be taken for remap(): now that types can be dropped, it's
> possible for a type_id from the source BTF to have no type_id in the
> output. This error (filtering a type which others depend on) should be
> caught to future-proof things.
> 
> Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>

Apologies if this recaps some of the previous conversation, but there
are a few cases I'd worry about when we leave out DATASECs for VARs. 
From an LLM-based investigation for numbers, there are a few situations 
where added DATASEC info could help.

Situation: Same name, different types, same size
Example: max_cstate, dev_attr_online, generic_device_ids
vmlinux: 7 names/14 vars
modules: 9 names/18 vars
Does DATASEC help?: Yes
Notes / alternative: Wrong type layout. For structs, reads are fault-safe probe loads, so
  no crash.

Situation: Same name, different types/sizes
Example: energy_perf_strings, erratum_1386_microcode, ops;
  module: aoe.ko:kts, ccp.ko:dev_vdata
vmlinux: 72 names
modules: 42 names/93 vars in 19 modules
Does DATASEC help?: Yes
Notes / alternative: This one matters for safety. If libbpf picks a larger VAR than the
  object kallsyms returns, the verifier grants a PTR_TO_MEM larger than the object, read
  with plain loads.

So in other words, we can match name to type via DATASEC <VAR BTF id, section address offset>
pair for cases of identical name, different type. Now this doesn't help a tracer pick which one
of these to use, but at least the one picked can have the type layout consistent with its address,
and a tracer could display the address/type mapping for the above ambiguous var cases if needed.

So it can always be future work of course, but I think DATASEC would definitely help for
cases like these.
> ---
>  tools/bpf/resolve_btfids/btf_colors.c | 60 ++++++++++++++++-----------
>  tools/bpf/resolve_btfids/btf_colors.h |  1 +
>  tools/bpf/resolve_btfids/main.c       | 56 ++++++++++++++++++-------
>  3 files changed, 78 insertions(+), 39 deletions(-)
> 
> diff --git a/tools/bpf/resolve_btfids/btf_colors.c b/tools/bpf/resolve_btfids/btf_colors.c
> index 92d23dc3f8db0..56e76c1e0fd38 100644
> --- a/tools/bpf/resolve_btfids/btf_colors.c
> +++ b/tools/bpf/resolve_btfids/btf_colors.c
> @@ -56,7 +56,7 @@ static int cmp_loc(const void *a, const void *b)
>  	return 0;
>  }
>  
> -static void remap(struct btf *btf, const __u32 *id_map, __u32 src_start_id)
> +static int remap(struct btf *btf, const __u32 *id_map, __u32 src_start_id)
>  {
>  	const struct btf *base = btf__base_btf(btf);
>  	__u32 start_id = base ? btf__type_cnt(base) : 1;
> @@ -70,18 +70,22 @@ static void remap(struct btf *btf, const __u32 *id_map, __u32 src_start_id)
>  		btf_field_iter_init(&it, t, BTF_FIELD_ITER_IDS);
>  		while ((id = btf_field_iter_next(&it))) {
>  			/* Void and types in the original ancestor are unchanged. */
> -			if (*id >= src_start_id)
> -				*id = id_map[*id - src_start_id];
> +			if (*id < src_start_id)
> +				continue;
> +			*id = id_map[*id - src_start_id];
> +			if (!*id)
> +				return -EINVAL;
>  		}
>  		if (btf_is_locsec(t))
>  			qsort(btf_locsec_locs(t), btf_vlen(t), sizeof(struct btf_loc), cmp_loc);
>  	}
> +	return 0;
>  }
>  
>  /*
> - * Split the `src` into `main_out` base and `extra_out`,
> - * according to `colors` array. Relative ordering remains
> - * the same as in `src`.
> + * Split and filter the `src` into `main_out` base and `extra_out`,
> + * according to `colors` array. If `extra_out` is NULL, no split
> + * is done. Relative ordering remains the same as in `src`.
>   */
>  int btf_split_by_color(struct btf *src, const __u8 *colors,
>  		       struct btf **main_out, struct btf **extra_out)
> @@ -97,17 +101,18 @@ int btf_split_by_color(struct btf *src, const __u8 *colors,
>  	int err = -ENOMEM;
>  
>  	*main_out = NULL;
> -	*extra_out = NULL;
> -	id_map = malloc((type_cnt - start_id ?: 1) * sizeof(*id_map));
> +	if (extra_out)
> +		*extra_out = NULL;
> +	id_map = calloc(type_cnt - start_id ?: 1, sizeof(*id_map));
>  	if (!id_map)
>  		return -ENOMEM;
>  	main_btf = btf__new_empty_opts(&opts);
>  	if (!main_btf)
>  		goto out;
>  	btf__set_endianness(main_btf, btf__endianness(src));
> -	/* Copy MAIN and SHARED marked types to `main_out`. */
> +	/* Copy all types that belong in main BTF. */
>  	for (i = start_id; i < type_cnt; i++) {
> -		if (colors[i] == BTF_COLOR_LOC)
> +		if (colors[i] == BTF_COLOR_LOC || colors[i] == BTF_COLOR_DROP)
>  			continue;
>  		err = btf__add_type(main_btf, src, btf__type_by_id(src, i));
>  		if (err < 0)
> @@ -118,23 +123,30 @@ int btf_split_by_color(struct btf *src, const __u8 *colors,
>  	 * Copy LOC marked types to `extra_out`.
>  	 * `main_btf` types count is stable at this point.
>  	 */
> -	extra_btf = btf__new_empty_split(main_btf);
> -	if (!extra_btf) {
> -		err = -ENOMEM;
> -		goto out;
> -	}
> -	for (i = start_id; i < type_cnt; i++) {
> -		if (colors[i] != BTF_COLOR_LOC)
> -			continue;
> -		err = btf__add_type(extra_btf, src, btf__type_by_id(src, i));
> -		if (err < 0)
> +	if (extra_out) {
> +		extra_btf = btf__new_empty_split(main_btf);
> +		if (!extra_btf) {
> +			err = -ENOMEM;
> +			goto out;
> +		}
> +		for (i = start_id; i < type_cnt; i++) {
> +			if (colors[i] != BTF_COLOR_LOC)
> +				continue;
> +			err = btf__add_type(extra_btf, src, btf__type_by_id(src, i));
> +			if (err < 0)
> +				goto out;
> +			id_map[i - start_id] = err;
> +		}
> +		err = remap(extra_btf, id_map, start_id);
> +		if (err)
>  			goto out;
> -		id_map[i - start_id] = err;
>  	}
> -	remap(main_btf, id_map, start_id);
> -	remap(extra_btf, id_map, start_id);
> +	err = remap(main_btf, id_map, start_id);
> +	if (err)
> +		goto out;
>  	*main_out = main_btf;
> -	*extra_out = extra_btf;
> +	if (extra_out)
> +		*extra_out = extra_btf;
>  	free(id_map);
>  	return 0;
>  out:
> diff --git a/tools/bpf/resolve_btfids/btf_colors.h b/tools/bpf/resolve_btfids/btf_colors.h
> index 311795492429a..89f3d34a623b9 100644
> --- a/tools/bpf/resolve_btfids/btf_colors.h
> +++ b/tools/bpf/resolve_btfids/btf_colors.h
> @@ -9,6 +9,7 @@ enum btf_color {
>  	BTF_COLOR_MAIN = 1,
>  	BTF_COLOR_LOC = 2,
>  	BTF_COLOR_SHARED = BTF_COLOR_MAIN | BTF_COLOR_LOC,
> +	BTF_COLOR_DROP,
>  };
>  
>  #define BTF_SHA256_DIGEST_LENGTH	32
> diff --git a/tools/bpf/resolve_btfids/main.c b/tools/bpf/resolve_btfids/main.c
> index c2709becf3e03..109c5e1c14ff0 100644
> --- a/tools/bpf/resolve_btfids/main.c
> +++ b/tools/bpf/resolve_btfids/main.c
> @@ -1829,19 +1829,50 @@ static int color_btf(struct object *obj, __u8 *colors)
>  	return 0;
>  }
>  
> -static int extract_extra_btf(struct object *obj)
> +static bool filter_btf(struct object *obj, __u8 *colors)
>  {
> -	struct btf *btf = obj->btf, *main_btf, *extra_btf;
> +	struct btf *btf = obj->btf;
> +	const struct btf *base = btf__base_btf(btf);
> +	__u32 start_id = base ? btf__type_cnt(base) : 1;
> +	__u32 type_cnt = btf__type_cnt(btf), i;
> +	bool types_filtered = false;
> +
> +	for (i = start_id; i < type_cnt; i++) {
> +		const struct btf_type *t = btf__type_by_id(btf, i);
> +
> +		/* Only keep the DATASEC used to identify per-CPU variables. */
> +		if (btf_is_datasec(t) &&
> +		    strcmp(btf__name_by_offset(btf, t->name_off), ".data..percpu")) {
> +			colors[i] = BTF_COLOR_DROP;
> +			types_filtered = true;
> +		}
> +	}
> +	return types_filtered;
> +}
> +
> +static int filter_and_extract_extra_btf(struct object *obj)
> +{
> +	struct btf *btf = obj->btf, *main_btf, *extra_btf = NULL;
>  	__u8 *colors;
> -	int err;
> +	bool types_filtered;
> +	int err = 0;
>  
>  	colors = calloc(btf__type_cnt(btf), sizeof(*colors));
>  	if (!colors)
>  		return -ENOMEM;
> -	err = color_btf(obj, colors);
> -	if (err)
> +	if (obj->extract_extra) {
> +		err = color_btf(obj, colors);
> +		if (err)
> +			goto out;
> +	}
> +	types_filtered = filter_btf(obj, colors);
> +
> +	/* Skip splitting and remapping if it will be a no-op */
> +	if (!types_filtered && !obj->extract_extra)
>  		goto out;
> -	err = btf_split_by_color(btf, colors, &main_btf, &extra_btf);
> +
> +	err = btf_split_by_color(btf, colors, &main_btf,
> +				 obj->extract_extra ? &extra_btf : NULL);
>  	if (!err) {
>  		obj->orig_btf = btf;
>  		obj->btf = main_btf;
> @@ -1947,15 +1978,10 @@ static int finalize_btf(struct object *obj)
>  		return err;
>  	}
>  
> -	if (obj->extract_extra) {
> -		err = extract_extra_btf(obj);
> -		if (err) {
> -			pr_err("FAILED to extract extra BTF: %s\n", strerror(-err));
> -			return err;
> -		}
> -	}
> -
> -	return 0;
> +	err = filter_and_extract_extra_btf(obj);
> +	if (err)
> +		pr_err("FAILED to filter BTF: %s\n", strerror(-err));
> +	return err;
>  }
>  
>  static inline int make_out_path(char *buf, u32 buf_sz, const char *in_path, const char *suffix)

