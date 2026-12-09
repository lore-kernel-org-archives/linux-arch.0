Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794117;
	b=gLcTstzqTtXyPX5o+6eTUk5ZJoc/cfRBrG0HoI8NJ7a/XXKVpbuHAyB2Kk1t2ZgTCrKP
	 TtV2pkn1kTT0otrIKEHvobVKy6e+q3AwOamWPWakdHMkYuzCZ79Db1VHdeBqJdKhruUik
	 eSvL/hZWw9JpjO/UIQljmiSJ0p0O1UqRJPDcWX3GmMPf3fYI9GSVHA9PHcSTs+rYR6kkT
	 2B+TNIgLR1RRrP7MGxgm/SawQ/n/OfGV7Th4rP1qZHhT40wbILBw6q54bkc+yMmWXMSWL
	 mcpwMNxZAGiFfOfIa5UE0sQtnMZQYSjsdQg1S9Yq90g9AQHmCBnLK+wY1yk0H7RLd3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794117;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Subject:To:Cc:References:
	 From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=08WIkbfAhIljpWaA6V9tz4beE2otbaYxg3Bm6Bd5zQI=;
	b=yFRThzPl1rZZ8CBZKXZEiN2Mss3EDxRVgN77CyRco9uybn81BIsMJa4SMW/HUNZ55oOK
	 bCMJ9pWQWAUdrCA5Lw/SyKRQ5wwDkm18YYXyIFqO5tC6FJ6bXvoAileg0ZQKOrDNrtfE+
	 W+7qZ5qcXyXEtP/saj58LP5NjzoJAx1L72bXkrC3Vt0Y8EuyK82viwdxAQmHFKNFQbRFu
	 QYp9SxdW4EcWg+2audDFXzgp0vVhO2+IouFfY8sqm+hNVWDn1eQii7F+RS+AuPeT8RqeN
	 3Dklyeuhxd4OCjbndgsYP3iXCuUM5nOazmhEC4gB8ywbIjx/EHEo+Hd6hNTyVDBu8xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.97
Received: from out28-97.mail.aliyun.com (out28-97.mail.aliyun.com [115.124.28.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7361606A31D;
	Wed,  9 Dec 2026 05:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7361606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.346403-0.0276134-0.625983;FP=13616664638907748603|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=likunyu@open-hieco.net;NM=1;PH=DS;RN=22;RT=22;SR=0;TI=SMTPD_---.kJmgGEi_1796794101;
Received: from 172.18.25.145(mailfrom:likunyu@open-hieco.net fp:SMTPD_---.kJmgGEi_1796794101 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 13:28:22 +0800
Subject: Re: [PATCH v4 05/31] bpf: Make the bpf_mem_alloc fast path helpers
 __always_inline
To: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org,
 live-patching@vger.kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com,
 peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com,
 kernel-team@meta.com, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 bpf@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 x86@kernel.org
References: <20261208212023.2149318-1-song@kernel.org>
 <20261208212023.2149318-6-song@kernel.org>
From: Li kunyu <likunyu@open-hieco.net>
Message-ID: <07951c5c-b617-3d1d-9f6f-136b7b1bb1be@open-hieco.net>
Date: Wed, 9 Dec 2026 13:28:28 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:78.0) Gecko/20100101
 Thunderbird/78.14.0
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261208212023.2149318-6-song@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit



On 2026/12/9 5:19, Song Liu wrote:
> unit_alloc(), unit_free() and unit_free_rcu() are notrace so that BPF
> programs cannot attach to them and corrupt the per-CPU free lists, as
> the comment above unit_alloc() says. To take and release c->active and
> to update the free lists, they call local_inc_return()
> (local_add_return() on x86), local_dec(), __llist_add() and
> llist_add(). These are plain inline functions, as are
> __llist_add_batch() and llist_add_batch(), which the llist helpers call.
> An out-of-line copy of any of them is untraced only because inline
> implies notrace.
> 
> Make them __always_inline, which implies notrace. No functional change.

Reviewed-by: Li kunyu <likunyu@open-hieco.net>

> Cc: Alexei Starovoitov <ast@kernel.org>
> Cc: Daniel Borkmann <daniel@iogearbox.net>
> Cc: Andrii Nakryiko <andrii@kernel.org>
> Cc: bpf@vger.kernel.org
> Cc: Thomas Gleixner <tglx@kernel.org>
> Cc: Ingo Molnar <mingo@redhat.com>
> Cc: Borislav Petkov <bp@alien8.de>
> Cc: Dave Hansen <dave.hansen@linux.intel.com>
> Cc: "H. Peter Anvin" <hpa@zytor.com>
> Cc: x86@kernel.org
> Assisted-by: Claude:claude-opus-5
> Signed-off-by: Song Liu <song@kernel.org>
> ---
>  arch/x86/include/asm/local.h |  4 ++--
>  include/linux/llist.h        | 16 ++++++++--------
>  2 files changed, 10 insertions(+), 10 deletions(-)
> 
> diff --git a/arch/x86/include/asm/local.h b/arch/x86/include/asm/local.h
> index 9aa06aa2644d..3272f2f64771 100644
> --- a/arch/x86/include/asm/local.h
> +++ b/arch/x86/include/asm/local.h
> @@ -22,7 +22,7 @@ static __always_inline void local_inc(local_t *l)
>  		     : "+m" (l->a.counter));
>  }
>  
> -static inline void local_dec(local_t *l)
> +static __always_inline void local_dec(local_t *l)
>  {
>  	asm volatile(_ASM_DEC "%0"
>  		     : "+m" (l->a.counter));
> @@ -103,7 +103,7 @@ static inline bool local_add_negative(long i, local_t *l)
>   *
>   * Atomically adds @i to @l and returns @i + @l
>   */
> -static inline long local_add_return(long i, local_t *l)
> +static __always_inline long local_add_return(long i, local_t *l)
>  {
>  	long __i = i;
>  	asm volatile(_ASM_XADD "%0, %1"
> diff --git a/include/linux/llist.h b/include/linux/llist.h
> index 413249764f7b..f6f94ddcdcc0 100644
> --- a/include/linux/llist.h
> +++ b/include/linux/llist.h
> @@ -231,9 +231,9 @@ static inline struct llist_node *llist_next(struct llist_node *node)
>   *
>   * Return whether list is empty before adding.
>   */
> -static inline bool llist_add_batch(struct llist_node *new_first,
> -				   struct llist_node *new_last,
> -				   struct llist_head *head)
> +static __always_inline bool llist_add_batch(struct llist_node *new_first,
> +					    struct llist_node *new_last,
> +					    struct llist_head *head)
>  {
>  	struct llist_node *first = READ_ONCE(head->first);
>  
> @@ -244,9 +244,9 @@ static inline bool llist_add_batch(struct llist_node *new_first,
>  	return !first;
>  }
>  
> -static inline bool __llist_add_batch(struct llist_node *new_first,
> -				     struct llist_node *new_last,
> -				     struct llist_head *head)
> +static __always_inline bool __llist_add_batch(struct llist_node *new_first,
> +					      struct llist_node *new_last,
> +					      struct llist_head *head)
>  {
>  	new_last->next = head->first;
>  	head->first = new_first;
> @@ -260,12 +260,12 @@ static inline bool __llist_add_batch(struct llist_node *new_first,
>   *
>   * Returns true if the list was empty prior to adding this entry.
>   */
> -static inline bool llist_add(struct llist_node *new, struct llist_head *head)
> +static __always_inline bool llist_add(struct llist_node *new, struct llist_head *head)
>  {
>  	return llist_add_batch(new, new, head);
>  }
>  
> -static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
> +static __always_inline bool __llist_add(struct llist_node *new, struct llist_head *head)
>  {
>  	return __llist_add_batch(new, new, head);
>  }
> 

-- 
thanks,
kunyu
