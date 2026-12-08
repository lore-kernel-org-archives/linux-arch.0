Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747242;
	b=clGE+7ervp82JsrGm7fLW7+R3Vj1Y05sapjtdN33WLuoF7dQkHL1xNSfz+VkMWf5j1te
	 VuXQy+ujNrQ2bAsa8rRfP5xrz2Cgr70Z+RNGF98UeSpzxEp/cdqM4EDBQMiK980fd0thD
	 DSroALYz4wWB0hyMG5bkYVxyOpzJI2H0SpRjgTDWz1mHhWw88uOKjYLf9gWfzlpNA72tl
	 tsUIRjjSl0VHuwgzqDgy7rK6cyBK65XDbUny2wk3W9b/sKXiQeFhpRC0Wvmk5BjN7HFa+
	 ZXxdf1wnAh+spf1TJgOWfwl2f9ytbFoFJddtWESCU8cuidYxm1pTu+sV9ddZFiw7sLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=dAK4E2W+nmhFMygf4Wo0l0H7Pcwmhl43e6lT7+HvPJE=;
	b=Kr3wpTgUB7hPd4TwZsVNgdbRciH/echhumMxBkLkBBkF0PbkVES6iEBpiNbJL4U2xD4r
	 AivxO7HavWIYnZR484rcVtFd55AbK5+I4hobwLOJhZTFSxIqb9LAA+gnBfIOJIbXq9lhg
	 +hCJh1v9HYfDbuiBBAGa0wMFXKzgM67WT7Ev3Ag6iwdmAfJhfzOIrTfINqNj1RApLbN9A
	 OhrT8u0eJaOUgDIlsEb+tTeIi9H5f89QhAHDB7c48JagnH0VONv0opGbkYhzfOxsmKyyN
	 i96FAHFNxFlVquJzBwCWzIWN7ZQvp7wdLBD25GQZM+OIISxXfBwxfjmFKXzRL6sizIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTYyHbpp;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4959E606A339
	for <linux-arch@vger.kernel.org>; Tue,  8 Dec 2026 16:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4959E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTYyHbpp
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-99ac154431bso801699241.0
        for <linux-arch@vger.kernel.org>; Tue, 08 Dec 2026 08:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747241; x=1797352041; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dAK4E2W+nmhFMygf4Wo0l0H7Pcwmhl43e6lT7+HvPJE=;
        b=DTYyHbppuypozEzpz/JSJ/EtoZJmqSBPTtcIWPlsaAhfN+aL69LvqVt9wCGLTMfIBs
         aLD6UlRhYd5ASLe5VRhqC5Zpv399WCDc+IfsxpKq5RlRGg+voHM4sycCoTjHRlgpYIVU
         wNn60E3Dys1qMRpMDcILNkC0AiXZ1FyPvM/JGZtCmLjFqeIQUoVAWDa++T8iNQdj+tZ9
         J+hBlSIB/UGAsmQ3zY6sBXt1UhYFRbqheRQ9u75qCfrIKkdyXJTfJAPB2WmgYN3JdFUp
         Pm6N0n47UZHDKPOBi5snMRY1W7vh2Q7JLOaCT0XuAvc6uyPr3+hMYlPy3GJ0qO9LudG1
         inMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747241; x=1797352041;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dAK4E2W+nmhFMygf4Wo0l0H7Pcwmhl43e6lT7+HvPJE=;
        b=WLvhrtFDfMBGJBvcTeNgT4PWtmplP1Hf3thWNxYFu2tVIYnxsWmTo2R6uyaqqv2y1l
         Yh2lU1sU4yHZhGlTyS+2frR6sq4P8fJpgcM6YX7+NqhT/Sq6v7k/Dh4+mdWCiWGpYFTh
         VZYdXaw+N2o3Q4jF3afbgjjEEPzuh3G3I0khP5dPZQd9ICtHq9Nbyhnr3TtAOQNdOazu
         lvg273qyEj+sVRCb5L4RYdeVs0LAH77mmW2UlCn94/ZM+op7BLzB6undxBj7aVsoBXE1
         y+edKg3+kTxDF9ec1ml88ZynuzahGzkf4j6k+CAof6qWo8hPR6XgPQgwPxEW8H6ndrMC
         9cUg==
X-Forwarded-Encrypted: i=1; AL+hErEWKPemF5Oh4INRF2wWsuS5NBwXo2/0pFZV6tOuGdsPNj/VtsxnJeveaHsgI5fHV+ksyFAdO9aYVqBm@vger.kernel.org
X-Gm-Message-State: AB4q+uFifTeQtYDQbit1KmTWQpGmEp7vVGGJBn3AkJpySWrOUkHakUiH
	f9/9YTQVCoWmyojBn3F1UyBKYXHrB3+91ULIgc2I8VFc4MzdOFCzg7fx
X-Gm-Gg: AZFdTZdQ+FO4uWBIsf6pa9mNtpInK8bIXJ+dE2Kek9+tcNp/T76My6UVtQvkor0s8ZT
	26xsVeEuu8l6NTIbTP2QLZj4ewa+/4BQsCRe+dm7rcMCQnzlvBSaxGDh383Exd+Fmzk7j1JMRXj
	bw+UviA9Fse4e/UKLT3Tqotx6Q/4eaUq57BYl9AEgflZqb0Ai9uOlX+biyPgEMWs2ZQU2JKRAxM
	Qf+sXmTNIQLNmHewCKlJHdSv9nB/naWBshPu3ybvdjSij9rN/OZu7EMkk27iWTWFxWa6K6ArMi7
	WwqfCKBQCayaqVH/gpJ3no5NnpYAuaFfJbndeXS9yfh2wpbbJ8d213b2TGeJ/loIDLDsXqMJW/0
	To/+LVavJVpv305KDQNbgREPimgAuBlh8PoGrQIjusLKhusk6+MecuYl6PhBzHD9vgQHVNSfLdo
	Dd/i6FEHhiwVJ1Vv8ym9GNl0WtqUZScupvjx9DXccJQoH9pmfTkQbpCtO4TLMhSRT0spZjvIoXl
	P2ABysv5oa7DtAs2jJ7kb+KJHEKjzsaFsn4E3GNnNYOiRPknYQh2ln9LlhZs2Y86TGNaq6KJDQy
	guB/4w1NI4NF5/sOzGkaKzK/VQlRTN9NmPkc5hrX8CoDiXHlfZvDS0cuL/ttRhEmiBycKlfTY9f
	t/gLF9HGQAUmofHksPCbpG8tfTwF3pxGFMChLBInRx4Qefhu0n2FRHqNm5A==
X-Received: by 2002:a05:6122:6b08:b0:5f0:3994:62e9 with SMTP id 71dfb90a1353d-5f03994665bmr6469933e0c.11.1796747240863;
        Tue, 08 Dec 2026 08:27:20 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22dbbf48sm6655979241.8.2026.12.08.08.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:27:20 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 08:27:18 -0800
Message-Id: <DNFHQMBR5QZY.SLQ8NNJ50PN5@gmail.com>
Subject: Re: [RFC PATCH v12 00/30] runfd: Staged PID 1 execution
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, "Jarkko Sakkinen"
 <jarkko@kernel.org>, <fsdevel@vger.kernel.org>
Cc: <bpf@vger.kernel.org>, <containers@lists.linux.dev>,
 <linux-api@vger.kernel.org>, <linux-arch@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <linux-integrity@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-security-module@vger.kernel.org>, "Aleksa Sarai"
 <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov"
 <ast@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Andy Lutomirski" <luto@amacapital.net>,
 "Arnd Bergmann" <arnd@arndb.de>, "Baolin Wang"
 <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>,
 "Christian Brauner" <brauner@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>,
 "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "Georgia Garcia"
 <georgia.garcia@canonical.com>, "Giuseppe Scrivano"
 <giuseppe@scrivano.org>, =?utf-8?q?G=C3=BCnther_Noack?=
 <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James Morris"
 <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe"
 <jgg@nvidia.com>, "Jeff Layton" <jlayton@kernel.org>, "Jiri Olsa"
 <jolsa@kernel.org>, "John Johansen" <john.johansen@canonical.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josef Bacik" <josef@toxicpanda.com>,
 "Juri Lelli" <juri.lelli@redhat.com>, "Kees Cook" <kees@kernel.org>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "KP Singh" <kpsingh@kernel.org>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart Poettering"
 <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Matt Bobrowski" <matt@bobrowski.net>, "Mel Gorman"
 <mgorman@suse.de>, "Michal Hocko" <mhocko@suse.com>,
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, "Mike Rapoport"
 <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov"
 <oleg@redhat.com>, "Paul Moore" <paul@paul-moore.com>, "Pavel Tikhomirov"
 <ptikhomirov@virtuozzo.com>, "Peter Zijlstra" <peterz@infradead.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Serge E. Hallyn"
 <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Valentin Schneider" <vschneid@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Zygmunt Krynicki"
 <zygmunt.krynicki@canonical.com>
X-Mailer: aerc 0.22.0
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>
In-Reply-To: <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>

On Tue Dec 8, 2026 at 6:57 AM PST, David Hildenbrand (Arm) wrote:
> On 12/8/26 15:44, Jarkko Sakkinen wrote:
>> This is an outcome of my own analysis, which I'm quite happy about after
>> all this, as I could understand the role of Cells finaly, and harmonize
>> the architecture accordingly. My personal take is that the sum is better
>> than its parts.
>>=20
>> This is a pretty good ending for this season. I think, despite the mayhe=
m,
>> it was good that I took this to the end up to this point. I would never
>> have been able to understand Cells as well as I do now, and get is
>> value, if I had not gone through the rabbit hole. I'll just leave it
>> there.
>>=20
>> Hope this provides some insight, regardless of standing point on this
>> matter. The definition of Cells can be freely corrected as I just wrote
>> down my informal understanding of it.
>>=20
>> Thank you.
>
> I think you now sent 5 revisions since a human last replied.
>
> Please stop sending new revisions until you received some proper feedback=
 on the
> approach from relevant maintainers.

+1

Jarkko,
pls stop cc-ing me or bpf mailing list for all future reposts.
None of it is relevant to bpf.
