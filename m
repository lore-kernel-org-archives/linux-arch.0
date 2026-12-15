Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357307;
	b=UiSSYSRuw9vphzjadN5whqh4babQwiKC5VjW8oz+xjhQnbyyZIt/zXgWwEb1gX+q6xoW
	 XSjoSkHLHQAnJvNpHDnvOL/WZrWjqJC5Xq/FdbyhTGluP7TpYFGgMit93l4ZRbmtwL+E3
	 8Wp1sc15JOwhtDQm8jE60A9nufpGlkyx77FDEyEYuID8RLOWuEXGj+Rr1MROvzmWphEu8
	 UQIT1ZhdTQ+QGdovc/UiDnfT44QZWYMYOiQrviuhI41aNFKaTqorA8f5fjIqMVcsM568C
	 yXzdsNuu7XxMmZ0WkZ9gRnZlL15hIggO1/FIJTB8/HssRZvv5Trsa1bzbmj7eUVdQWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357307;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UZ1kCRChQoq94Cm5oI+crrH031INtYO81oFt6IsQ6iU=;
	b=O8Rh1pIZJXQIEw7ZdwU0R+GpHF6uFn7vrbHY0ONPWRBbHXdnGtKgizhe/tlbeCzW1u4P
	 Vql+fNMZ/VXiyvzRsZ8HRwThi0NDM6xu04tUxJopQdmtf1RmcFSTIgA0c0ExK9+hcUxcv
	 Sqnlj3+e2mqkWbS1ZGwA1tSbgXMFamazT7Ix0QfVBipPIbv0k08jh0J/mu7WdIoOzQm+Y
	 QfYRByHS2Q9s1sI0g2Ue1vv+MCnFDHu4zBHKGljGurgRFo6KoDwahrsXgEvd9ldxaPvBI
	 VA/rMc4CUWBxU3QOs78ww1lk7zTJ5CEJ6NDjRac/OYS3ZxgkCVqeA1xh3X7KWVbRCfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1fm09wM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CDA606A321
	for <linux-arch@vger.kernel.org>; Tue, 15 Dec 2026 17:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1fm09wM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D32B61F01570
	for <linux-arch@vger.kernel.org>; Tue, 15 Dec 2026 17:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357306;
	bh=UZ1kCRChQoq94Cm5oI+crrH031INtYO81oFt6IsQ6iU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Y1fm09wMzitA+6oid3ywoOauO31ioX8G5rLNNDWwxOwcA1Owaz2z9R64k5GVaec9e
	 2U6vv6HUxQ8Lzaef30OmcQxFWoEykQ1xzrvcU1o5Xgqx1ub2UkC1dxLglsFFSFTLVw
	 a5lWF+5zNZxwaY/Z/ZaZgAl7VLIw/h+8ZU/hNic1UTxIFW48WgygEg/kxJDw1YC4rf
	 QGNWZy0lHRfJ1Js11X81BTP67S7HgyQWltKbWcw7mdKLW09tIYylcTwWKAGH06CYxk
	 jtxFuXPmZwaZPM0G19z+pWj+TIc+E21dCp83bHfKt5uafX/5SOwEyNKELh+YlqBmtp
	 NN9xakGM3YWLw==
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-923d573f6cbso6263036d6.3
        for <linux-arch@vger.kernel.org>; Tue, 15 Dec 2026 09:55:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE1t4UM/uirpxfT95Zo4pAHhha1PQlgW2PRFfiYtP6/xwtf2ro5xHc127zTstZ5W4l/vS4BSrtkZbgA@vger.kernel.org
X-Gm-Message-State: AB4q+uGKkwx6hzj/Voz1rW535AD4Ba6jl/Y1Xz9okJBNwzr8LBPOlJwN
	SMClS+rx0TU+jD6RTpcjyc8voFYGujxse1CgE10iElsXA7vT3cIH0fH5DLdH7TMAIDbC+OXd0E0
	Lcix+m7lOYCi7f/7XdVlEONm2VYlHj6Q=
X-Received: by 2002:a05:620a:1a08:b0:94a:7e2d:e0bb with SMTP id
 af79cd13be357-94b003638b9mr1992318785a.40.1797357306062; Tue, 15 Dec 2026
 09:55:06 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <20261208212023.2149318-17-song@kernel.org>
 <af934a96-156f-4d6e-9a4e-44e79d4af21c@paulmck-laptop> <CAPhsuW62u8YpFYpmd0oKoua911i2853YS0G=ocdFkp=BXDrYig@mail.gmail.com>
 <CAPhsuW5QUCO=+yxdEgKW56Bz81TyxP9hrL7kGidnY5RXgLQ5=g@mail.gmail.com> <3b87cdba-5f41-48f1-b8d7-a9825026979c@paulmck-laptop>
In-Reply-To: <3b87cdba-5f41-48f1-b8d7-a9825026979c@paulmck-laptop>
From: Song Liu <song@kernel.org>
Date: Tue, 15 Dec 2026 09:54:53 -0800
X-Gmail-Original-Message-ID: <CAPhsuW5TVhuOSme0f+wbfoJPj0y3GdB_RgtMHpu38r_q7_aozw@mail.gmail.com>
X-Gm-Features: Aa3M54pz5kgyj4yLAZ1WiEj5iW0W6qJsJEnPTymtdEVm6LWT5E4VBH86_wGMGpQ
Message-ID: <CAPhsuW5TVhuOSme0f+wbfoJPj0y3GdB_RgtMHpu38r_q7_aozw@mail.gmail.com>
Subject: Re: [PATCH v4 16/31] rcu: Make the Tiny RCU rcu_is_watching() __always_inline
To: paulmck@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, 
	peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com, 
	kernel-team@meta.com, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paul,

On Tue, Dec 15, 2026 at 9:27=E2=80=AFAM Paul E. McKenney <paulmck@kernel.or=
g> wrote:
>
[...]
> >
> > [1] https://lore.kernel.org/live-patching/20261214152708.56270e66@ganda=
lf.local.home/
>
> Just to make sure we are in sync, these two patches are to go via RCU,
> correct?  If not, please point me in the right direction.
>
> https://lore.kernel.org/all/20261208212023.2149318-13-song@kernel.org/
> https://lore.kernel.org/all/20261208212023.2149318-17-song@kernel.org/

Yes, these patches should go via RCU.

Thanks!
Song
