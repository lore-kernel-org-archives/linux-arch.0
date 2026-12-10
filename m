Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897916;
	b=UP6ZSUE6i3vQAuMX9MbQdwS8rhQPWyfAkD5LawPIa4z8eEXeIa8hYAjv5OZAP8f4t7sM
	 uaXzStRKR5f1YtmrmXyxiaYU+6HHSmBCP8M6OAnhS0v1jyJ+uQwVUP7CjObtUG66jpD5L
	 j7EgXOwp/97mLkhTgQNRP3100bofkXT5Jd7ALYqz9IFHi5mwJDroIsI9vQGOz4womXHUK
	 qKg+HBqeM5dYKnygdX5sZZjrYV5da7wb0kh0t4myHen+txs0JR0APtVtYNgJC/4yBaaG+
	 rJ123+YeDGWEwgukoYQZjvANR0nYHFAQrYwU4fWZZ21pCUc8s9KgWp/pmRZ2N+q8TOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897916;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=EG4xXgWnhkDqdKVKLYTsLOGqXQv2u33/juzeeFU3qBk=;
	b=35LA0LeGtMf6ZXi/MiZYzrQW/0UAA1n7QXP1edv/+IRPXMr4Czu+qHvO9h7iRlOA17Qo
	 Y+gt5QIv5/uM/U+5a/FAcdOrQqVnOK2YFZ9BNDpETIqjFJkgnPGTozJ5UqxhKCTqd/7hy
	 5F7OlyNXQGuYfSeABg2eHT+lK2g7BpJYrEjym2X8ETdcH49G5w2wPttIUPTYb9t8bmRFc
	 3aWJL52qnCjcLtuPJQVJ/ycC8P3yTVrqt5MqeBF5f/az2RDP5dCNQMHy7xoUrg9JSRoDy
	 W8pg5HmwdRlEDPHEXEz3ZurinJyRYRsfdEYIimQDXohPmYWSlv8CP7k78qIrnL/3UQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUDZUfcp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0DB606A33E;
	Thu, 10 Dec 2026 10:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUDZUfcp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B97F1F0092B;
	Thu, 10 Dec 2026 10:18:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897916;
	bh=EG4xXgWnhkDqdKVKLYTsLOGqXQv2u33/juzeeFU3qBk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=WUDZUfcpG3GkIyFD+51xR8ZHcenuhdRjOAGsm0eBhuA93+Se8ATJk5h6OlI98kbGd
	 /V2YyzxA3Hp9Yf8WfDmcJ8AXDmFkkytu0GXdEor0Z8hsE4qkjLkkje09qUfijJj23m
	 A/aOjPoOWmBhUjGu/G6Jx5AGP13//kA+1nfC6wWFAl3ERF56FdGFAtAC1dNB63nlJE
	 PLC1/GjcGCxfO75SMtf0s+QeaKoNhE5ReyZ/pcfzpZgIJehpLK637gc67/RvxO7Jk0
	 5RRs5IGayDPMbFBUvXt17ySFSXE4fIbkJc9dd/e5UyXZdWiBXORKXQMtVJlpxLvybe
	 nI0YkPnXwvFkg==
Message-ID: <991b57d2-6d62-4bdf-b718-50bd049b0e37@kernel.org>
Date: Thu, 10 Dec 2026 10:18:26 +0000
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
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module
 BTF
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Andrii Nakryiko <andrii.nakryiko@gmail.com>
Cc: Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-modules@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis
 <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>,
 Jiri Olsa <jolsa@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Luis Chamberlain <mcgrof@kernel.org>, Martin KaFai Lau
 <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>,
 Randy Dunlap <rdunlap@infradead.org>, Sami Tolvanen
 <samitolvanen@google.com>, Shuah Khan <shuah@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
 <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
 <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 2:23 AM, Alexei Starovoitov wrote:
> On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
>>> Let's put the VARs into .BTF.inline instead.
>>
>> two different data sets for two different use cases, is it really a
>> good idea to lump them together? I'm trying to understand what's the
>> really disadvantage to separate vmlinux.global set of BTFs, and I
>> don't see much. why not?
> 
> In my mind BTF for inline and for globals is for user space debuggers
> or in case of inline for libbpf re: Jiri's series.
> 
> The kernel doesn't use them.
> So I don't buy size concern of combining two together.
> 2Mbyte or 13Mbyte mmaped is the same thing for user space.
> 
> Also if we start forking such inline vs global now it won't scale.
> resolve_btfid, sysfs, build system even packaing would need
> to be aware of such things.
> Then CI test matrix and kconfig multipliers
> I'd rather rename vmlinux.inline to .extra of whatever name
> and keep adding all future things to it.
> 

That works for me; probably best to do it soon before tooling
starts to make use of it with current name. We'd need to do it
for bpf tree not bpf-next to ensure hits 7.4 too I think?> 
>>> Also drop DATASECs. kallsyms has the addresses.
>>> Without the offsets there is nothing to dedup, nothing overlaps, and
>>> kallsyms can stay where it is.
>>
>> for static globals name is not unique, so having offset/address would
>> allow to disambiguate them, no?
> 
> idead of encoding file/CU in BTF makes sense to me.
> 
> I mainly didn't like datasec because of dedup special cases.
> If you feel dedup concerns are overblown, then sure.
> 
> but vmlinux.global, vmlinux.macros (I'd love if we could store
> #defines into BTF somehow), and all other future BTF extensions
> for debugging and for userspace should go into one.

macros would be great; especially great would be if we could
convert numeric strings into numeric enum values and get CO-RE 
support (as we have done manually in many cases).
