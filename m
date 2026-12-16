Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397219;
	b=pvJGjujlvSO6pt43afQdopcsA8ZOLoezL3I9obd3X3hiSBK2useQdHzbSxIYSI3oqIyb
	 xRG2exBSjew1u8VstAnQ3Mz1sfsgBQqvqpFO/JZTWVd7xDHLZIMLiGwwD3z8lNSb0PEbm
	 AzoxWZcDmBHObonBsCS8lpwoYHIVN8AIjS80hvbxBXFcdWI4hIXAXY8xb8wTgUhUzCFme
	 G48A227l7p8Gv4XLPnwbQDWnR7h01K6ro1UOtxKqVI5GZMd3GLgzBRJoksqCsGcQb9MDs
	 z2JDxZGweONXzkA2F+KpzWxg2Ok8Lv2tGjkEx8V6ma+hyPR0YwyIeTFWD0IcPyYLIbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
	b=Igqoh+FYd3vKNfwqOyryJnwkO42NPmpmGgEBeZ+xBBnfutyBzn5Nzh8Yb6B9/hP/Nhq4
	 Nc6NkE6rs6tvxBfskvr6CdT5oZMFRj6AW2uQvkT5YkkpN5fNAhHnUi9mZSCLzyeLu9uKe
	 gjvxaxO5CqWOzwoFkR1ppfFCIsykERuqUuNf5Od02ZRmcNC+CjQYq+Nt0JdkF5iGubme5
	 6QjvK0KhcWbf6GNWuGLpfRKwGzTOkks87vCmN/UD7xf7sW4B3MFa4zRZSANL6r6PU0yTV
	 Z/dX20KsU/tbPahDdl2W5RAVhfOJx5qczIl47SW8axeLrNge9W3KknbdrZtUSF3xzTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZ2txz7s;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A49C606A31D
	for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 05:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A49C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZ2txz7s
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-9a17dd36cc2so85362241.2
        for <linux-arch@vger.kernel.org>; Tue, 15 Dec 2026 21:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397218; x=1798002018; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
        b=hZ2txz7ssUGDxfNsebWB55qH6uelE3Pr9UTivW6+KVHAcDdluitCVFbr6C4b9OzXns
         ir01wZwajVLgio8hYV8cVXKqDRBIo5fUDd9RekoHjOt7TJSVP0+PoO61KE/FzyKMUdl+
         r9hod+RB1gXhCJVmEivR9FMgce0UJ7Y9gAL/XJuA3wmn8iEBadWYK3YL4+B6DTX+zIct
         Av5KGu7xqmI2vBz9P8oePeuSmG0GxjHKxT7f7uKenJyaMew/R8XkikiN6ge0qK42MVs6
         2Yts77iOnoqUAWLyhJRTgjyulI8RYcvXTSEIgd/xEqPDrgwYfYfMtDFfrmpxoidi/8rh
         9TlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397218; x=1798002018;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
        b=ARaMMK9Z61wnshcqKXy3zYj3se2CZKoDct9EpgdtJB1nN3/c+Kzr7wKqd8MzIwJxto
         vw6HlLskX/GGpJDqJyDtKMpeRDQU/TqCmYNQOaWUQrHZbZrz/OnbMRIRjFT/UjbMB3jj
         h8kSQln9f1bmJl8gBKodvSg0dvWOjQvzgFhKWJTdCT+tpSQJ/180oC68Dg6v82PkGH3b
         NW3yYw7SZqnFAQc8+KP3s8nU1khlx6RO8siWb8iunqlKBJqtmDacK7VoztlCHsP5K1u/
         O8WZN+9JQpOX67iYi4VXjRDnHwrUzeix7f0o+UQCxOO/Dfylpe38s2PisM0/BPg6wbeI
         GrNw==
X-Forwarded-Encrypted: i=1; AL+hErHa6SXC2ot4alnjaAaSv0uQeqUqOKCIEVFU/c1ooEKfLKaHgYadP9UNazsHwU2oKkavJnJwdBRjZ0sU@vger.kernel.org
X-Gm-Message-State: AB4q+uELWVnbAhNnYibX1pBkTSKR+odK8XsIuD0Lq541wjxfrOzTVtlc
	2h36mdQV3DVe8nIyL+yqG5jbAqFnuCoFvILHaSncd0nU5uFK6/N6b+/w
X-Gm-Gg: AZFdTZfU6udsAaACVkh3O+V8bmbOKp6uYe0uBCOSkAygBP4TluTTDe541Nik/+PFrSA
	Az73BlGVi4t9LRwVv3EOp9d+L8khi7VicXFW8xTf6firscCp9ALKltyGLhdPj9t2Syil9G3+ER8
	wuuQgjahMP/QWSz/rUx/mlxdS/KLULlcz84jemMBQeC9bOM7YV89ZtAmb+cOHUrduh5fUfMD9Op
	Vq4r07BjyB/6/7TpWzA0lORfjWOD7aoy/fy329I4XwRU01N+LUOf1YMbbksGINL2kw8cROlNa4O
	vakwIVS+cC0LWTVFBIQttUeL7kG0Yv5G6SXOPWb4A8vUW4yzpKDWNatibSWwgX3mPB5N85Ymk8T
	sQyDMN08Xvwx0tw2vdxMpHvmDTnxk5/m6v2sSD2lDSGf2PcoPQNHLSAo8DKi8sOqxYrJADW7LrA
	3DwfLU11wIQRd3QI+aPrEjjJlKAQNhssDWLNqw+XcJxFpRlDefCyo/ZtjJjcUg0GJ2EiBuKBkDz
	ff3LHHRnK8155AHOWo+tHM4inn5WLQiXAeiDjPKKK4xFukjQAn1GIlwA0HBV6kxihOJfiMExp3I
	F7V3y/p2PjW+0wzz9KE3k28J9h1sfHEWn0MT1iatUAGVoePC8TZtdmtF+CfsaRhWjbE4L7/aofA
	nkDJAP/Gww1MoR3Go1G1M/JkcPHMpNAs8ze56/Yit7BV0da79G2mMjyyV
X-Received: by 2002:a05:6122:3113:b0:5f0:3ce7:832d with SMTP id 71dfb90a1353d-5f1adcef952mr361969e0c.22.1797397217841;
        Tue, 15 Dec 2026 21:00:17 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1ab0e5c5dsm519517e0c.6.2026.12.15.21.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:00:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 20:59:15 -0800
Message-Id: <DNLW468JDIFA.1WY25HFR76SKA@gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, "Andrii Nakryiko"
 <andrii.nakryiko@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-arch@vger.kernel.org>,
 <linux-debuggers@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-kbuild@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-modules@vger.kernel.org>, "Aaron
 Tomlin" <atomlin@atomlin.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Daniel Gomez"
 <da.gomez@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen" <samitolvanen@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>,
 "Song Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>,
 "Tony Ambardar" <tony.ambardar@gmail.com>
In-Reply-To: <8733ry3tz5.fsf@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com> <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com> <875wwz4oxu.fsf@oracle.com> <DNII7QHCS1SP.3BDHHU8GJL9WX@gmail.com> <8733ry3tz5.fsf@oracle.com>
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

On Tue, Dec 15, 2026 at 05:16 PM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> That sounds good to me. To sum up what I'll do for v2:
> - Put globals into main BTF, with a boolean Kconfig default n.
> - Drop DATASEC from the main BTF.

All makes sense to me.
Just double checking that you're not removing
.data..percpu DATASEC.
Only dropping your new DATASEC.

Send it to the list asap. The merge window is days away.
