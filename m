Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937592;
	b=Y073/KgXa6Sqa9q8YRMAHO50sKPWZ7AwlfXTp8tjiW9YQNt6SrdnKQs6D2rZnD5bG7Gd
	 6lmtVSiogtFUeNSsqyzPqqixVXaqtA9BbQX1IwPISFUAVV2b29GMFN2O+UGYa0k0hGpec
	 +Payb/xgITq20bWCs+MDBYY3hSmZvubabK6EtPPblRHryAZn9aIGWCoIFoV01dB3brGng
	 JyWiCN2RfKZSV6X57T8wHM10H9z3IDCCCnQNP6Ldpw1P08OdBHRj3YwFdEc9AxKixKgD8
	 yu7403SGNpBhCNxNEJIE4kr1Lvvi6EyBCKzH5TORxz7GbK6nKD6rB12FRwEEx8YFoLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
	b=Jd78Thejsizz1pmLx9j4AcJxBVyJv5ESh5QFN82VsDn7KGnmeasV/z0jssfm6UK8LFQi
	 synF1gz7wvG2ombjNshCzMLNJgRKG+vA2qylf37Jle4ehmZHQLvLngcKye/Ep/tajNlFA
	 f9mjD27Np+PS+x5ttUw6Kro/NCqLLY2Fylah/NkxBrvVzbVlyIMkv17saWolFGF9MgeFC
	 1jz2yNW3lD8zT1M2/uV5BMmIYzB1ki5NbzxDx5hl+NsVXSsSjxj3HU5HJFPpzirIIJSUB
	 cugIpaioFp4U2gClZEw9FhEJJ/ixpepPa8AS+MNtOzjUfclQWZZ0f2l0ZP0aB8Vln2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XQZL3EOw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D502606A325
	for <linux-arch@vger.kernel.org>; Thu, 10 Dec 2026 21:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D502606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XQZL3EOw
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso85890f8f.2
        for <linux-arch@vger.kernel.org>; Thu, 10 Dec 2026 13:19:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937591; cv=none;
        d=google.com; s=arc-20260327;
        b=WB6kRA6LPQ/AagCWfbEFLs7c4rdVrtJu+E+nnBdJ9jc5MEf6mqVpazn9+tIg9eHGry
         USXSHSHYqaDj2FlvJiyhBU6kwqKlrkSoc8bFK1lSeaF7HY3vzOdzkFzdIcLShFevZSSn
         EV2ZNKDbb+95I4Wh76DS1s2bqWwswkdghzf4uq7D1pO8pLajjxqzSVaqjVHreVgiw/Sm
         YeAut8Vn4/0Hh3L5J2PnVrnjU060zeksfBqz2lthwE3w3Uc1hoQi0wrkotzHtVlr+Psj
         BzFwIGjAveONr8LNXtb4dBjn+OTUa4dGm6ARt6Zx1MqjN7GjWpD2f0VFYnWK/JDPIGtu
         7SUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        fh=TEgFXvencluUlSMhuCUZlu/nFnUX9nKkX5ZNPncxymQ=;
        b=hv6ALGtbtgXjit9Zx8FQW+L/vvwKMJk1e34UD3l2Dh5aTtytaL6/Qu785pLUfhXjl2
         mjGEjeCgbxuPAfww+jV+u6tbYtpkhMAaSYg8rfci8ufgmagCUPCwxXej+JbeZQQMKJd/
         fktGRFWTCwg6qPdu1Adt842lGeCJn1SFu9o1m/zRVtmf31vBljKPJG6SxuE+TIRseGYt
         3q07q8za8s19YV8l+Z0puZVt8mBW8QdSg9bsVFvmC6/2an0vs9aEXw6Se+oaTsosUP0q
         lActhRqitL0vhKHVZg8ZTCryLDCYg3MRlZaddo6RBl6IN+TH7m/qqt/ob7gY4a21f/9g
         FIFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796937591; x=1797542391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        b=XQZL3EOwN1ysXu9Qt3oyr8vSzTMAQVLn7QSwrvwjlOSVqFd1poF3ozn4MavMvz3ZoJ
         0EsXiF/mC5gt2Sp5TIqOU4oBfS7w5gixjtwzeAM3s8xKQA3tZlhxv5JkAvQl/g5cSkeg
         3shyR5zaOPH6LKpYdp/egAIUNDhFQX2Se3+rrFccXCp9Nmod5/bUT0TSRdppi3MGwBlO
         6SpWhkbArmLYr6fX1xYCBUbtm3yZd0AGqlIvTG677LHZQmQOAJ2DP0e/qIWnrtgKRS5n
         GDKcwdPx6+RmX/S8TBcvte1UQ9NoseSb6+5ewYunQ8ox31f2WpiS6s2yOOjPAEaRq9gE
         SrnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937591; x=1797542391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        b=G11Ntv1kwyfa9SyeL1UKwa81uiWj3k8ZeR7ufdtsA2jN92elm58Fg/CwPA91ECcnBB
         7xah4urBOql8pAHUtFhXil/qfNxZjszj7ZMTxqJvTnF050Vlub2TOYUDYSTmjBh9qUnz
         ukYASOjjdJnMSyNM1XiJhlxh/1Hd35r/CBxEkxlLf8KtSpm2vCJKYT1Y4bsNVgMJHgW+
         1OY2lc+kGMJUut3FTUZOtS+T2dVUKt+tRZWeVWPTQOSJSyPBquASeKM2uilVRflQOCI4
         RW1HK5fqKG3DUpeeeBm/jxTYomATKIFcnctdQvAqTldRABfajOPvNUyQvbzi+X1a53B+
         ddSQ==
X-Forwarded-Encrypted: i=1; AL+hErFcHvuVJBZUfRE/dJfACmisrWnjpu8Ahnswf7LNxhvU/bb8x00+ZjL+IwgzWkugtBam3hUvANnxQn5e@vger.kernel.org
X-Gm-Message-State: APuU4Z+S6xB6HgfwajKOfTGjWqhtGHPBiXNZKsJkaTlNbc/XS5QsBV6w
	eYfrlbQBufswfPsqijvTjjHowk+CZNbPvx8i93BAcuZqzIVplq+JvVxUrW6GcQtmlbao7wWe7cY
	EdrjO9I9bn5cCsbDoJ5Up11QQPX0eBQNmkiEYxmo=
X-Gm-Gg: AZFdTZdRRv97EW4mMYtgVC9zMtmn8vutE63MbJknjRxcXr0usHax2aH82yQNGnIxI3r
	53S3loolDouX4rAr23V9rWeTXcj3qEFkQ9ONaE0oPriPiZ4hBPuuXiPu185JL8upQ9+UNLTS9nD
	b6E2yePRzg44dlmCmK09IKKYk/Ztdc6RtXyCdKQUbGeZCZOTHM1gTDdZYSm9qaeFLtENU6N3/OH
	2jxejg3JKMDlPrnzY/guGI44ZkMWr8u2XHI/Y5p8OBdSv83We1xecqeQTW947oxqO4/LeNj0jBw
	LNqBINKy8TUeq2cxkzpop0OkoiFY9MYbOtCnZaFWbVQsb59UzbktOzPzdVR6r8ItsWP7hL4AK6A
	Bj6bkpObJ9CHdrf3xeuMPdnBuATZt31b7rT2Eqm9aJIg1rP3DaJWk2pfm+edKA9M7e+rx/2lBmj
	PH+yK1gTodgrHUGGO0xCtL6lL4T1J5A1xk5x0h/KusJW3B2LHSCikNe5HrHR3SUFsTOj5YVMcr2
	Iu1slxnbgKIibUi6TN9872/zu13OrTfING8qqkeKM2xxtaQPqSAIxXAQcPqg6P0tM/Fr8U0Nb0=
X-Received: by 2002:a05:600c:4e8c:b0:4bc:2633:65a7 with SMTP id
 5b1f17b1804b1-4bc279fdd3amr11000565e9.7.1796937590409; Thu, 10 Dec 2026
 13:19:50 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org> <CANDhNCqPNt9bYZeOOu5TLQn1Xjxa8TQ08P3_E8jdqt1EGcS9qw@mail.gmail.com>
 <ap45rgsbojf3e7hh5lb3bdjnfn6j6b5svz3fxc6pxkvq6ctmde@qnl3qykjs56k>
In-Reply-To: <ap45rgsbojf3e7hh5lb3bdjnfn6j6b5svz3fxc6pxkvq6ctmde@qnl3qykjs56k>
From: John Stultz <jstultz@google.com>
Date: Thu, 10 Dec 2026 13:19:38 -0800
X-Gm-Features: Aa3M54qRPIYIu7CCymqXbUPG3MIA5Mv4VkGdTywOCwmiVFHqvLKnd4ULa8FFjWY
Message-ID: <CANDhNCqB2dmF4sHE1gY3peFVUBJwQ_ed6NpJy9p1BgiLTA=6Ww@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/madvise: add MADV_UNFREE
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, ljs@kernel.org, david@kernel.org, 
	akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org, 
	kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, 
	hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, cgroups@vger.kernel.org, minchan@kernel.org, 
	raging@google.com, ishitatsuyuki@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 6:51=E2=80=AFAM Liam R. Howlett (Google)
<liam@infradead.org> wrote:
> On 26/12/09 12:56PM, John Stultz wrote:
> > This may be a little more complex for applications to utilize. As it
> > seems to require them to always have an async design around the task
> > being stopped on a fault (potentially even after UNFREE was called)
> > and having the userfautltd thread to id the buffer and do the re-fill
> > (or I guess have SIGBUS handler with UFFD_FEATURE_SIGBUS?).
> >
> > So I wonder if it might still be useful to have some return value from
> > MADV_UNFREE to signal pages had been discarded?
>
> I don't think this is too difficult to add.
>
> ...but the migration of entires will delay the call return.

Not sure I'm following this bit, I assume it's the cost of actually
evaluating whether each entry is still there or not when marking
UNFREE?
I'll let others with better context comment if that's a problem, but I
suspect its not a major dealbreaker as the old volatile ranges had to
do a similar iterating over the range.

>
> And never written pages would be reported as a lost page (does it
> matter?)

I don't think so, you have to re-fill either way (or intentionally get
zeroed pages).

thanks again!
-john
