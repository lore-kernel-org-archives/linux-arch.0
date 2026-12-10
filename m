Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869407;
	b=soZdEzbxMEnUB8QPaKMdYRhP4nLrP2GF35D3p61nh07SDViiJLCkuKNFLTdpD1UdzSDj
	 Uhfc1GqadXHynEQSCq1TWkb+nU0CHrlb/NWtH2fIHSkSpyfnFbgdRZlw6mkV9qQ8eZrVj
	 BAmSN1OyPhLzTFnPoHYfDlwb+q1/kzvq8ABRlu6chDYaiBWPuirbuZPYu0Qz4zHQveJNj
	 cEaDSq/2zVry1Bu9fIUGayuPI4L+pTpTtkxAvJ7jiHx52w8WsPWzFiLud2cLDR0VYkuXx
	 hww5Wxy+p1s7qSz/Z3qdrhgUiG88P1m10O3zPjHUEevnYHQ0pHazgKwMgYowaSI1vPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
	b=j1gTi6BKXM4HB5uV8oWynCvj0fQ+gB5Q3GLHEkmLDXNSZPuzJa+sWYkjo+FIEfWGA5xC
	 XGcWG05Daxjglh63oLX6scdC0IobxIqDQGr2+gItXlMaBYyuMWpfM6BK/QfDKB9wXMwtI
	 ZZtZDmQc1aI1JurM7l2c9glNcVZHXWMpQWviC6wse7quGxYshY8flOpQTG2wgFqdo7TGP
	 8piOSfEAqUqRtG+teOYtQFadAr7IsvMcan6xLyo1QQP8yHGpFo4JbmYUWKZ5Sf6ecH239
	 20fLkHIIGMbISJUrvjazr89DrP0JYTOkuiTUXLObWG02Bn/RGeib+Gkw8ApZJg9YBhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfXYx3UP;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C213606A31A
	for <linux-arch@vger.kernel.org>; Thu, 10 Dec 2026 02:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C213606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfXYx3UP
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0414c1062so10896895ad.2
        for <linux-arch@vger.kernel.org>; Wed, 09 Dec 2026 18:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869407; x=1797474207; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
        b=CfXYx3UPW7jaUMua71x774VQTIRXDa4u4KhiEMtPOXXVCy+lBPo0nxzTdN+i/s5jo4
         IBcq4szqANYQ4ryuDpNM31FQTLLLCIAB+AbIwEfF2SQAPU6h2IpfE0n2bANhrM5RDtRx
         lFUkl0JOiVz0P+kZMY6vnr291sYt7W5vFtsfntqLCDSpgHNTC7bSygrmu8EkYTqJTZ9n
         SgUKKCb4uPeluvJ8lnzyPYGD+BRz4+tesykzlO2iN00Je5FVP2l1yn5TuVE3oRNflTjV
         +1IH8sWFGTCrWmIbh+fzrBetLNOT0SdsG/j9pta8ylvcAAoplo2NCfO+qqiu+YI8pBiA
         Hqaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869407; x=1797474207;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
        b=Kjljc+sAJ2pAVpBDjKk5my7n9cvqjiahcPCAKwyqF+kltMuQLUd4zzfaVrXxdSaimA
         RuyqsFF0JZdSK3KL/K/UTMgIK17iknxAoClZYXK2KHBD70NRQnG0FljJGRLkU698V8rY
         ARRWYhzSNh9gQYgLrp48an0foeWR2EEpRonMBm8gi64JQMS23YJ3jRVCiv7t4iI/ojJg
         Yjox0aBUgXKlo94u174RqRez/NwccK9xSfvkYtcqLV3sBQVREs8Q0hQ+zhTw3EKxGYNY
         m1+Qj5kOBU/jgN/p1kpttYVvi9KD05l1myCxDtbrjI/jkOK/yXq94YC7RZhKE6Lyv5Qv
         nivw==
X-Forwarded-Encrypted: i=1; AL+hErFK5o1aFWuwk09vSoS0hpPQVIcxoabhUJRdHpSO2j0l/DhAFJswtnhFRG5NotUci0as1xc3/CUBKNMP@vger.kernel.org
X-Gm-Message-State: AB4q+uH0IU9IjC5yifeN1RZ1ucUWnWo1Yf1XfTdGD12iVQ+XEPcw2/um
	poWYOKdavJ8geRRnqnC43PNE/UU6d3sx+XNaZeD0fTEtQkhx6jcaFPbz
X-Gm-Gg: AZFdTZfpO9/D7GhX/OaAVoWMz/29CSYL30m0TdxNiNxiiLFlDk2X2OPAn+cPst00FN+
	b4LJMEsUUF8ejqFzi6NDoWEP2weEB5hC29LwFpAaUaTKa1c647bwNqHVF6bq8qzZ93SmFic5iS7
	WN/L22vucb3MJwbk67t2r6W9AxxAPVr/ZJ1tqYe2MIZxPKAuPJTQKNhDdjZfrfEbzZFIwodcVnw
	e8RuLO74K0f4iQNUC2sTCxWsT67Ro1F4PT8NYmLZIQO4zEJKXKfPYMFlwae8BVlrlI3VBpjEI9k
	iQAr1R2fkRaXb3EowM+yVpvGu5Gktr/q6WCXEkcDbK7qMKGeLZ3YdxWO6o+gDcxKvYGkXv3EhtP
	PcE1MdWNIKK+CAfN4WYDLv44UFK99zo8MXDM+Jb2+G4HulCgNrZNLaokD7UfAXCHhs5SdOibE2L
	LoHEHIh4CAwx+9F6IEwgT0oyg65epTKYgfiQz8uVEz64p5wRWfoPn0MuNJitiaQ7F5NtkaIJFi6
	WL6QRtrfiExXQhXBNAvnjwRoRM9jTshV6jf3PESPj6U8l5DyDwSvxmxIRofUT4kHUQLOMG6UVal
	I47vYzeJoC/DKGY0QLDMQnqr+I9JDlCeUk9uEWy3MnXah6YYRt1SnZFe/cJZ2Klvjmri/vMZBfo
	oYNl/Ibm4uBYxn0/EzOae1uzxB8/AIirD768=
X-Received: by 2002:a17:902:cecd:b0:2f0:e66c:4c3a with SMTP id d9443c01a7336-2f42c43549bmr44803245ad.48.1796869406684;
        Wed, 09 Dec 2026 18:23:26 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f7610sm27787805ad.63.2026.12.09.18.23.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:23:26 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 02:23:25 +0000
Message-Id: <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
Cc: "Stephen Brennan" <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-debuggers@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>, "Aaron Tomlin" <atomlin@atomlin.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Daniel Gomez" <da.gomez@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai
 Lau" <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>,
 "Nicolas Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>
In-Reply-To: <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
>> Let's put the VARs into .BTF.inline instead.
>
> two different data sets for two different use cases, is it really a
> good idea to lump them together? I'm trying to understand what's the
> really disadvantage to separate vmlinux.global set of BTFs, and I
> don't see much. why not?

In my mind BTF for inline and for globals is for user space debuggers
or in case of inline for libbpf re: Jiri's series.

The kernel doesn't use them.
So I don't buy size concern of combining two together.
2Mbyte or 13Mbyte mmaped is the same thing for user space.

Also if we start forking such inline vs global now it won't scale.
resolve_btfid, sysfs, build system even packaing would need
to be aware of such things.
Then CI test matrix and kconfig multipliers
I'd rather rename vmlinux.inline to .extra of whatever name
and keep adding all future things to it.


>> Also drop DATASECs. kallsyms has the addresses.
>> Without the offsets there is nothing to dedup, nothing overlaps, and
>> kallsyms can stay where it is.
>
> for static globals name is not unique, so having offset/address would
> allow to disambiguate them, no?

idead of encoding file/CU in BTF makes sense to me.

I mainly didn't like datasec because of dedup special cases.
If you feel dedup concerns are overblown, then sure.

but vmlinux.global, vmlinux.macros (I'd love if we could store
#defines into BTF somehow), and all other future BTF extensions
for debugging and for userspace should go into one.

