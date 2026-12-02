Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233532;
	b=jhCauYmXKFOlnHx7IhdN4+3kkgjiSK+HlR++q7BetqoSGniyer/OkNt1qmoJtQye0jBD
	 RChtaiJtJ9gLkBaRMLo/QcKBx9foh590P8kNxuFtwJVluUqsDKypFqew8ROZKTXQvBcX1
	 qC+IE4aiPC4egkoiFc8JlIm9yOxAjhffAoK/TrrgQinsMtTWfm9/Gkj3C++MPqsuqqWRk
	 y0nT7aqfYiBsfViRjX9/CUb1baWTWTXDvNbEI7Qi8WaOj4cVTfPQ49P9n7+uCdxgFoB9q
	 Fm4Bxy7PDN2bGZIkOiffw27ce1TlZ6nr0gJvKZBvJiPHPTSRT62PwHY0nghE4sHgKhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/HCnfct9IyxqDpBPd74+CXnE4R6N3C8fwGo026I2bCI=;
	b=b3PRJ3OFX+5ccjMlfCZT8NkZZdb5ApGOMaAsrveZRUvle5EjPWNxRaTntMggfbveQqCl
	 DHNop2Xw0h1G5PlxfNeGbupnwiyL8Ijk/TneyKsEHac1vfV/AwThDzuTpQWjiFDXONR/Q
	 0WkLuesDT+xMk4/xiPse5qFhdFBD0+pUmB7CZkYOEd24swggS/Q6+JJCEwFkTyzdwkA49
	 yCvLmx3yULliN+Pys/AFuHmdXK7peK4vAYPSovF5Gd+SIGRcg6n1tbR56isCtMGpqkeI9
	 0r3JgXwDam9djl48KrO79vo+06tMzS473ojwL64QctZuUgbH/q8f+152zAHWUc/BEcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7BaYnKR;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F23606A32D
	for <linux-arch@vger.kernel.org>; Wed,  2 Dec 2026 17:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F23606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7BaYnKR
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso136138435e9.1
        for <linux-arch@vger.kernel.org>; Wed, 02 Dec 2026 09:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233530; x=1796838330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/HCnfct9IyxqDpBPd74+CXnE4R6N3C8fwGo026I2bCI=;
        b=o7BaYnKRZZ72fVSyIWGcPWaF4J6rloFtaDmVtUzJAyCBu+NZqdmb63FP5LnuTz+6cQ
         BDmOoTxZaMdRdUgf1X5QiXfNOE88W6GHKfzAnKaX/LXGo1zXgOSR64PVmu0D2I9eBL+Z
         ALnXm6GwWsUZ7DXy5hzPkG/I1X+EtpGXefLapSBQaRvKhSCY/z/Rba7zrWTKU1SbQ4Ix
         mMFDtJI2ujb0lCPBYUIXNz2PwGo3zGj6+VpELiHz3D3ae7jHJDevxTgFe/6gBxAbFl6s
         V2+4VVD3eC29uUKq0GRF3y+7v84dpO7PjYyprU3XyNpE7zoPu8K4ygDQxkZLC4vtM5u/
         v0SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233530; x=1796838330;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/HCnfct9IyxqDpBPd74+CXnE4R6N3C8fwGo026I2bCI=;
        b=rH3uxLvbElbzEvXqeIaxtoQQnmPPy4L4mdSjS5mDcUuMQnrtvFBmJp5lZKSHjDmJib
         Sxhy6fDzjoSSG6jYHRDWwnv7J3hCMIKZ+ELUBnMAvUeUzfXHg0ISFHv8Zmsmw5KA41x4
         KVGSby3ZH8Ijp06Yc0trIROs0eleK2a8Ts3Ia/jgh4lteVGacj4TUJxr82QJD1zEMBva
         KIRMBlxTCL+Ijx4XAFB8fBTq3QiqjqH94CSle0Z2L8gt3VRND0/fcFVFYcIxoGC66mCG
         SCRjJclgTqLf5azmsj+FQD6pETqcIps0wqUGwDvFDwKXs0laEThY3pnzlTcceC3MvvOe
         j6XA==
X-Forwarded-Encrypted: i=1; AL+hErG/JwxSOs2tXcF6At/nDGhCIx+AG5Vo223pF9OmHVcw/A7LMGJoi/VRjDopK6hmudDPBgaaRw8NuWeD@vger.kernel.org
X-Gm-Message-State: APuU4Z+sVJLRHuwkhUOEeruYc2JcsY1Zr/GJbRMeFxwuSN4d+0q1Op5Z
	Tj/xDcXJrOCxd4unB0vliT3hH5mt9yfsjuCqXaGWngfnS6WoEY4TmbeQ
X-Gm-Gg: AZFdTZf7EpyNKTcnTQE8Rn8kvjXQe+Fb/bSG4MIBcAdRvlm4rob21TByxBxRzjejO0r
	2KACwZPy82cnSJ9XacONh5mnIJNQVMnSSm4BS4pvw6okwFi+cSts8ofN+XrSF++hIEgvwRzI6MY
	pbBjuvPE4XXj06yknt5gkuS6szrrJIagVZEWCB5N718qNJN8c2BWRmNmYGcVPDFsC3OC4J0hLUo
	Ese2kNqa5bI8CT8GJFQKBy3ZK7my5MzkBb5U3pTfetyXld9OTujfFHWsCHcGVz37wNVWFGnmyTg
	nbuNsnkG5smnKnG5w2K5cQL0w1Md/cGXl9qmkFvdWbA65+hYl+kRTf/XYh4o4qDHOlmmirBfFLc
	rIPkYoWqoofGcyz8GFzxqjz/5+/ayteKj0afBFSjeww9+pkytClGQgcY0BZ4fm/usJIlQPB/Z7y
	0DZTG+BfmwSOgK06CSnCV0mh0U2U2Kz7kXTxRWT2XUBZYW5Ns1b10v8fe4Dp+dakD8VzOhVNkWF
	FD9DDosDk0qEniXy6ZR6I+KYt8HA4itF+aO3BI5veZ4mSGLws/OjVySmmxteJ5jq9xGUX/ps2V6
	5j7urMmMII46w2PFLx/IiH0q40hsD/MiB0ELivto//HDgPNlO5Nyn5Z2JefeVU6W
X-Received: by 2002:a05:600c:4504:b0:4a1:9078:911 with SMTP id 5b1f17b1804b1-4bb888284d7mr841005575e9.31.1796233530119;
        Wed, 02 Dec 2026 09:45:30 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0032c82sm4056485e9.1.2026.12.02.09.45.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:45:29 -0800 (PST)
Date: Wed, 2 Dec 2026 17:45:28 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: James Houghton <jthoughton@google.com>, Andrew Morton
 <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Arnd
 Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo
 Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens
 Axboe <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert
 Ou <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh
 Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Steven Rostedt
 <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
Message-ID: <20261202174528.6b8c9ee5@pumpkin>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-13-jthoughton@google.com>
	<aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 2 Dec 2026 17:10:38 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Le 02/12/2026 =C3=A0 03:39, James Houghton a =C3=A9crit=C2=A0:
> > __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> > access_ok(): they rely on the caller having called it earlier. That
> > earlier check may have happened in a different context, e.g. KVM checks
> > a guest's memory slots when they are set up, and then accesses them
> > through __copy_{from,to}_user() from whichever task happens to run the
> > vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> > these accesses.
> >=20
> > Add uaccess_should_fail(), which combines the NULL current->mm check
> > with the existing should_fail_usercopy() fault injection, and use it in
> > place of should_fail_usercopy() in __copy_{from,to}_user() and
> > __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> > should_fail_usercopy(), so only add the NULL mm check there, rather than
> > start injecting failures that some of its callers don't expect, e.g.
> > __wp_page_copy_user() warns if the copy fails twice.
> >  =20
>=20
> Instead, shouldn't we try to get rid of this unchecked user accesses=20
> completely ? Linus started already to try and get rid of __get_user()=20
> and __put_user() completely. Shouldn't we continue in that direction ?

That and the abuse of those functions for accesses to 'dodgy' pointers
to kernel memory.
I think bpf does some, if the pointers are dodgy then what you read is
garbage and IMHO you shouldn't be doing it.
I think the problem is that it allows arbitrary code be added at random
places in the kernel - where nothing has checked that the types match
at all.

David

>=20
> Christophe
>=20

