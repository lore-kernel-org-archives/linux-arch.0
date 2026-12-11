Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014617;
	b=Mhs8vSa4FAifBuKD2DrK44FuF1vEwxlA7gxXBRhljZ018U6rD/sBEmuTjtgQjAJzVymD
	 xzkNiVYCsotzJKe9ZSo7hRQvdtjVnL6EwH3J15KfUEOik8OS7dyKAGRQwKkeZdc3ymhRG
	 ja0pYg5Mmk66ncqoTDGSj/kPjz+D6GElOR5sUmhSt72baaMEDASWPnD3cLtz+mWBmhpk1
	 SRoqbysNbnyGBcFjhE33gafQGl1ZsMtommNclryib0fEW6DOCQOV5kwUJGWnVBMSVCio1
	 FuV/DuqJKELdbWm52Bsz1h30n15j742bSGhbIARi7Rc3HlKxkJaAm8WM7yLUyoQXK0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
	b=pZ46IZ6qJhPZyfGXSz2H9JxFNULJn9bts++xMUkeRiwgPgLfaDj/0tCedrkDRe+h+tyL
	 BIlo60tNhpLLhhhdXOGcgOUbvHjsva2Ndx6sthu4v4mmLpyP8q22vUoxSdYj5wVwzNSo7
	 SsDP8qsjKWvX5Ztw2J2vgJpGwQGr/bVKFa2phZSAVz02kRgS/l/uSCJX0Z6gxjTY7Uwlt
	 zhbdfCkheY0np3aLA7sEIwJepvjCeR1ADiA6NelgJ1MY5ImKCuafpKXWZtbR9nSAws9ih
	 +B+h5yFcFaDWansqkskT7EhdBtgBMSVgeFrB/AxlQQx7ctL8itH1YVRtfuj1u3gpiXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqPm1e1d;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF01606A684
	for <linux-arch@vger.kernel.org>; Fri, 11 Dec 2026 18:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF01606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqPm1e1d
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7db2122e74dso810112137.1
        for <linux-arch@vger.kernel.org>; Fri, 11 Dec 2026 10:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014616; x=1797619416; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
        b=lqPm1e1dWYdAHT93V0CcvZjnTgS6J44qtp7ctZ+ZWGWrV65k3KqKLePiHXRSha/8uw
         UZ6IsBbVeF1eI2Vs3vdchceSvCtwGjpWzgBHFjBIt+MVTF4BKdw7cb2jeRuDpC02/EsM
         CuuROQyvtuZWGntZqyE7xdfhonqhLUegiSZKbtTlczgCBPblEjCbX9Xn3ULxK80mrQW5
         Zmmi0QyFcWmcAezP2QyiT+P4LBRMsebTz3Vqfb1a9kTbNqWCgRW90IcnSQNfbfsYlKRj
         7mszKz//ONBUO1dHHjKANb16v4pzzZfY+zXwGVLK6fRVH8hbDxHdZOhL6dzirCPDM3DD
         In1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014616; x=1797619416;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
        b=zH3zQ9/xEG5JLyvOEMSRa+XAIVahFwyNw7QoUrFfmwmzGWLcL+OD9g1GykcsRmwAJT
         APglHGJuL4y+Rk6IjOXj1RhGhXXth9Qdzd5EG+kYHNJAlsf4peyQJO+JbTgfPzxVuFFM
         quE53yiKAB8SNeePXdiHkBnHZVlKOZ7LlKDVbmSSXnvC/UVH5sCPR+cLvInWXImYBQLT
         QpJ2C+II6HST5RUhjCIC7FdwTB6fzEr/IXic1cm3+ANAu22+8+ilyMRoF//zCizVAv20
         2t9e0vsqDSfAeQJhSk6OkYP3FVZFvM7tbN+DcXlN04D5NMwG52Gs6OL2QBwuUCtwtz6h
         DhRg==
X-Forwarded-Encrypted: i=1; AL+hErF6KFIwf/ANesJGWiCpC6lnr4WbTw9ZgM03nXeaws0WEVqhxSvQZj5zb5vMjDYTx5E733YAkIqSaXGl@vger.kernel.org
X-Gm-Message-State: AB4q+uHab2/eVPWmjc9fCEdezEKVZeQEqyvJqrtQxWDzmEV9gGr5cNm8
	Mu/DXeBjxfr17rFow/+FWIbD8JeH8WPQAAg3B/8uDBsNi00EXp7BjRx4
X-Gm-Gg: AZFdTZcknsNSv9OfYtqoLfGA5hpl/mNRpF58+Hzt4W09L45TB8fb5k+GfGaq1SSkRWs
	kf/oX64vFuZKsNWgQNeYuOf1lAhpU32rh7VuXYfpYnqpPS6FFeY56TNV8/wldgT5MveHbhTa53l
	k6I3kPWN/5h1YFRfruzsNeyoqrkBPHrVW/xumdEVSX9EhuVDJPW4XM4X2AYZKIkEgu7sDDl9a4z
	xGAYQSH4GUmDNuT5SVRHmqASiP3fShb3ViIiafkqCYvWj3sqRX2hIMoJlxHWlXmHsTF3VQbH9Qb
	HSMwESfP8oRaozH2kUBUqxlX/oclVp5s2DQnEMRM09CKzG9BPMI8COT2ewmVcYff93M2EKMx8ft
	isirsU0K05ui7eVYyxHaELaapGbBE6rAhU9R0FRMak7klLyL32OHDH/+Fu1bDeW/VbG8gIQsaHZ
	BuX/yM43fo7YXbtBY/fCI5J/7ZbhmJeJGKo0BS6h9XOOG5tm8iKRWnrJ0Z+BE1UGBzsPCgKE6VI
	6VWpxQV6cMat7ZSeUme2T7iQ7kcljfmtNnhcaQ5sTQEPFz5I4N3VEOhI1Wwul+a6V4mj8LZVdy1
	2IE7L0oT2tOv5utF2WI+sDem8CGrwCi9lluI4TsUmdc6Id6YRoBBWxHa/U3J7/jfhm1wrcvJ19a
	hOf34TT4CvvKyDAXfLa6qjHobi9ELBXxxpw==
X-Received: by 2002:a05:6102:4414:b0:7db:276f:bfe1 with SMTP id ada2fe7eead31-7db732960d6mr2983403137.26.1797014615386;
        Fri, 11 Dec 2026 10:43:35 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d148762sm1314599241.1.2026.12.11.10.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:43:34 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 10:43:33 -0800
Message-Id: <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>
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
In-Reply-To: <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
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

On Fri, Dec 11, 2026 at 10:23 AM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
> Seems like Omar and Stephen would really benefit from having ability
> to have global variables embedded, while keeping much larger "tracing
> extras" BTF separately, so that's just another vote for a separation.

I see. so the main use case is to keep global vars in vmcore memory.
Fine, but then there is no need for separate .ko, ELF section
and sysfs file.
Just add them to base BTF under bool kconfig?
bpf progs will be able to use them via typed __ksym.
That would be a plus.

If we go with separate ko then it can still be one 12M ko
with global and inlines and kdump service will load it
at boot.
I'd think for drgn run in kdump the inline func info will also
be useful to stack traces at least.

