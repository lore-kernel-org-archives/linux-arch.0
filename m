Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184427;
	b=IxkiAMDxNEwpHPJDNU7hqvRz7szjNtNwtt2CTMzeel3jtgZSso8lh5nxYK3A875ZxIUr
	 1+tQmSynJm1dbBu+6P30Vo2xcnSP3r7/zPlvj6jAVn1gnUwGjAwS/5qLX93WmB681Kjac
	 7XBkqeOJVNFF1YPiOK5ZlmJsAa92gq2nTXi88H7ZvyQNxHj3mIqgsdmc18IFycA6ETSTW
	 5DPf5bazf8WNM9+it1/jlGJPu1+yREGXXtrbHDtjwKC5rp22+gqJOLNXnqY1Iibe3Xjf2
	 PGxuY/zS1LRXfCVO6/Pk8bLAKpl31XNsIfsLDwLukbA1ZhIK9rdwwyiSGT0ttgAc60w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
	b=EimTB6Yn/UcXHbE8rjQoA70eEdfIJnn/vp+9hIPtltMaYsllo6ypcnV8WOqu/7ySjXrE
	 Qb/WYJMQJmnz5vncsGXZsOCKwMQjeJ0ekAnw7DgtfZJlM+B68SIQyGIpB/5Bm7CgPBTvU
	 9lE8taJuIHvhBjZd9S0xo5RrvjuSuuv8WTyhEkkeMjNKWE5JqHvsz5fOA6oyqzeupUkpj
	 roJkfwTmAWwkafBWXZqrQ0WuXAtH2TyhRW3hLa43P4SKNC/MSph+NTxEY3cFt42HPzTpF
	 nhxoZNQFQYrisMtaPTVaV8ZXvZ0Zg0NK8xaMVTuSD9G6t2BFCxun5nm+8si/7fPWEAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHjqw7LS;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1615C606A32E
	for <linux-arch@vger.kernel.org>; Wed,  2 Dec 2026 04:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1615C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHjqw7LS
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8d1aec63541so2378760b3a.3
        for <linux-arch@vger.kernel.org>; Tue, 01 Dec 2026 20:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184426; x=1796789226; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=XHjqw7LS97Jf6ow0mBEQacQDjPFfNoOCJ1DEpKaIWdZbjptrkLaKjWCTLMQRA6Jiqs
         GvhGHMRibNLz1l0tN7yeme5B8HFYdRuK+jl2EbPwbrz/9ighFcY6vD3UJJbsrBpFy5Xj
         JYGb99XVJs5sWaN9K/4NLt7RPuZlvBRyo+6jrJ6NzWDnxCdqx1DG9hAeASSv1Aay/KRa
         mIxOkOb/fOjTSDgn05YvOJoyN7aaNAyBTysiP66wOY1biU/D2c8lPSMygyxYmKQzWDEK
         kFrwoTILFkjwzLVCdNaDLPKOyyQjBh7JC0HjxQHHb3qwz/eO/ZWm1rD5Li7BlrS4z6pE
         ngtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184426; x=1796789226;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=zfJX3aZmtqzwgCjN+sgjWTfomfc1nZV8tsrhl/lsxLxjUSQRg5b1KspoD5iw/xzYJU
         KK/Hel0fys2bP3vT/4P8ruLGDoxhESpnLNsZXld8t7TuyZvlh2vqUosjc8KcMzsR4gRA
         cUy+4Gsg4OcEdFGK9tA1/IWMBFsYJZHqLwuO2/9fhxDP+UjAqWgX3DlQpRydjkqOVnXe
         y+t7jliV9hx0N7/qmSSsxvu8yHjgAT8iNlVjjsF5MNvvjttY+Ws8FdT7s/Wviw1ixAyt
         1chT8pkJydyf9ebv7zGV+lXAKNtsrHSP+O4+29j7i+GY/iLOERhb+rCLhUwdQ+AWrW+e
         hxlw==
X-Forwarded-Encrypted: i=1; AL+hErHrTVhtIqYStE4VbOU5f1C7JEXhqF3x8ssNVTetoPdpIw4dPrrHHJOE5bBY4NBwKuw/kn9IAsxhvN2x@vger.kernel.org
X-Gm-Message-State: APuU4Z/Hdja4MFVZDjPvQAUJpmUkrITDty5vR1IV9bMm8tlu8zaMLPEX
	Pfs8LfLsnxXg5C+6Zm3yYO2uj4w44ql33uW6fljYtViRbGfOxdhsw4AR
X-Gm-Gg: AZFdTZcNJtoP3+IG8Wxe3KQEix3NS74dZe7dCUQ9mpIauSemsd6rv3bNYuhlvYomjc9
	nQ/F12DkA6EBTxFc39US0V2ldj+9hvI7UvmsSZBUZrD0ujA9zDL0xfsKXk0trqJ6x+3Jt3h3zpg
	t+IZrCTo8ENnSUmR+Jf3X0wdemz+6+o2/3B5VQ1kXj15JjXSyxAW871/F1AWtP/jwJf0wUBcAQR
	o5aq8jT6/e9lBp/g/OE4JD6vLme54JZNj8OFyMbKQxlMlvUL3NnYHFEDPWU/xgdI/ulVC25FN6V
	e16OUNa1IE2Tj57ncDkS88IMXYNL0crdEGF0bbWz3q5LA58annu4ZLx/RZVHRur3fMXGHGuVyZG
	5sJ3BtuAIIiVm8zGPVy56NUqUBGp7Qf7D1afQd3SObLf4ibOdiDdsvxf2GWQDJf933/NfPBF4S+
	/TfUwAjZwlSDcMRMvDWF86hSLuhVUmJv4/o/UuzoVC0/EChS3LrYPa2KrVqnDF6U7bABIOvtJS6
	cyDJNtEzIXjKyUMDjKQHDBSr/+YkO+Thu5sQJrF+2eu9tU3GMakdsOVJ10evlP6b+6Tqt+DQ3S5
	KvtLeb5YitIVbTXWpIG7y/r08O/5o7T7WweWhjPopmHU4H6N7F1fkXUJjUTkL/+TZj1LCrSbftV
	g/077zOGZ8qDRDqkYH3yiGAqX/BtXBGz68X/0pEV9KeZiX+aX1LCg65w=
X-Received: by 2002:a05:6a00:10c4:b0:886:3bd6:fe65 with SMTP id d2e1a72fcca58-8c87b9d0526mr41994300b3a.19.1796184426014;
        Tue, 01 Dec 2026 20:07:06 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm20735054b3a.14.2026.12.01.20.07.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:07:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 04:07:04 +0000
Message-Id: <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Arnd Bergmann" <arnd@arndb.de>
Cc: "Sean Christopherson" <seanjc@google.com>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>, "Jens Axboe"
 <axboe@kernel.dk>, "David Hildenbrand" <david@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>,
 <x86@kernel.org>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Chris Zankel"
 <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>, "Dinh Nguyen"
 <dinguyen@kernel.org>, "Simon Schuster"
 <schuster.simon@siemens-energy.com>, "David Sterba" <dsterba@suse.com>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "KP Singh" <kpsingh@kernel.org>,
 "Matt Bobrowski" <matt@bobrowski.net>, "Peter Zijlstra"
 <peterz@infradead.org>, "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 <linux-mm@kvack.org>, <linux-arch@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-riscv@lists.infradead.org>,
 <linuxppc-dev@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
 <kvm@vger.kernel.org>, <io-uring@vger.kernel.org>
In-Reply-To: <20261202023920.595207-7-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com> <20261202023920.595207-7-jthoughton@google.com>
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

On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com> wrote:
> +	/*
> +	 * Tracing programs may run in any context, including kernel threads
> +	 * and exiting tasks, which have no user memory to read. That's not a
> +	 * kernel bug, so fail before the user copy helpers warn about it.
> +	 */
> +	if (unlikely(!current->mm))
> +		ret = -EFAULT;
> +	else
> +		ret = copy_from_user_nofault(dst, unsafe_ptr, size);

The nofault helpers exist for callers that run in any context.
v1 had the check inside the helpers. That was the right place.
Nack to v2.

pw-bot: cr
