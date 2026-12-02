Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229096;
	b=A11R1CQX9bcA6h9+OQdl+heum6pGom4saA8sA7b0FN7ns5sllEn0GZPnumyBc3QrRy02
	 wpIdywfxt0L8/jDJSCdz39IsnbA+RyfY5nXibHHGlC0FFQUDH128SaWTtMJqHhdNOEHMn
	 mfNxZwtr5kK+c5FP7haJOzBdot+Qcp1F1/X6zoSmQ3Qarwt7dwPhDh0n3yMyfFZLbuWuu
	 0wi3GG40oiMSpcfh9kc/VTmGWUosHDNFkH7Vex9AgdTbU6wOw5tsz6qFzZuVc3dhUk83d
	 yqNlhCXBWaOe35yRM2eBRROcPZ+WTr8gFlsJE2o58yBlZvdmHV9PNec6UAzchRd7K9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
	b=s7hobZZed0BWeeHM60Tnh8bzZEUlLl2V9FrzCzWWIjFmWXQqwSQRA5EpqBwWRtP+j0Ew
	 PoxqOlSNLOX+tgCPwFtKtOHIkU5NBLCYy0If4zw4fiOzzh0vA5oRUxZKb88EIJf9fuoKB
	 kZv041bBAzDC057qUWRuQR3q892E67Rhj0u6wuBFdpVd6Er2gSWFITaJMo4qgTyxGD0/q
	 avaXTU+25CoZH68jQPJbUE/YmThdTMYDtY72syUSC+xEyNwk8V5unD571+WeFeCxhPD26
	 YgkOjOvArIDqnYp4wuExEChuOVNAyem5hACxgxMIqDDUAhQ3Ss/41hCodJYPh4Y9kcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9508606A330
	for <linux-arch@vger.kernel.org>; Wed,  2 Dec 2026 16:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9508606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4d581da0aaso1796986066b.2
        for <linux-arch@vger.kernel.org>; Wed, 02 Dec 2026 08:31:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229094; cv=none;
        d=google.com; s=arc-20260327;
        b=GFiOB/nmhxoLk0S2OHVuNG9cBi2UdpQS15sPFFAjmWJsoLDdCf5cyG9Ay9Re831hHW
         MWoOyG5YgJez6Z3z0mz41NXbqr28yKxvMxp2UY8HahePIvaOCPb1+7Srapub9sV//d5j
         z93wkrnV5rMVlYniv8iYywUntMH9P639NEoTiahsgdoF3zPp32nkS6AjZIKYmuu9sLld
         t+8zWBZyu5Jeo7k/pQZBknACAO+Gc8Hno2U2mvvh3Leq87v7naON+VEagb52p5/I2BkK
         ICCKG4HVP8b/7X3kN+keVJ2IlEhY1DgDU1wFrkUQwPN0tnLa//Wdj37NXLDsDttq3X95
         u/UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        fh=X6CeY77dcCQbqi/k+6VAWHQKu9RAM52inN9PYt7GjXU=;
        b=VjbQotW8y+bXsvau8+SilUFCcWHFd3HryLcII9MJKP/B3JDOa5y7t3Ug1Om52iGRSr
         C8XfRzx0Xrmry+Sqa/jsRfYJncwI0yNuyk8xm+g8i6DBoTwSiqOoAmzIe7IPAAI91ZWN
         qT214z1joFJV+pgJDMGQyZ5P+A7Ycdv9V09YmQAvvabO4+ZcRQmaP0WZtrFz8XRNVbz4
         NfoGWJFJfzX/1i7WvGiprGVjbEd8Ma+ITq7UFqqQNmdrE2ag+2MEEvv9JMZICAPfWlXq
         VKNVmIln5MV9qmp/1J6+IsQ4xVM/IEsdbjGuMuHRHz8zCwJoayJyZOowiU56B6ONvllS
         sMlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229094; x=1796833894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=lYb7vWw5K+us0RpAfin6vDglY5oMTp5H6+xkhFh60bUZAePxeeAvZoR6jVLT11hAwn
         funNd8FxtVkrP5arMdQ5ZZxrTBGit42JuXyyrKqZRtruKKDGnvNQTne4GNzn46gSLnQG
         S68JV6Vxvm/bZV3+ZPbqTe4o+axDSiiy4yb14ztAoJG0N7eBwDyTshxoXJZamhWz82xM
         k9XhnSKBIkGEyu61UliCKgmL20+5FZP+gU11UOSUO+g5SIotlYUDf2FcGhJv4xfxSWEL
         8B30Tqt+YnpzgXo4yc3hqjgSLkmZ1mK4ov0lHI6ZNNyAMsJ9qogDJAuGI9CAEPTTC3xU
         prMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229094; x=1796833894;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=05qw2lZ59uBkQofwSFW74+eKGAypqFfEymMF55+yq+9v3W/cW5CVhB8eSMr2tg6lCV
         eYxW9VTfA6/Fbs2j2mBIanJuTXQyER+QlsiAKkfScgtx7GjDMTiafTzRbR5nQyiq6OcI
         i0ANtYGDylgm8x+1OJBrRnKoUZpG4YEU07d9F3aqG2yeBNJHyeEzd/Ms2k6VyZUhckP9
         p5jZOy4rJ6bU9O9PioZ0V1NdP7Fwj91axlcjjIoj7ggM7F2F2QYznOO/tL/M4G2bPzpu
         xY4iXehNLpVFiFg1y+e+SYdj3lA/G6D6A941bByr9B3kGFVXngCSf6rDvRkLyiP0ZO7q
         8d/Q==
X-Forwarded-Encrypted: i=1; AL+hErHqBxbRmQw7JZO8pwIkLYi+5qsvQTbDuCbqIoJFL3D967XfWQtvWq34m7fI9gZe8iEOHIJb1eA4N/J8@vger.kernel.org
X-Gm-Message-State: APuU4Z9M+8WOq729FtcFZwMQurknuCfJ+YEmZW4sKu7yTY44XL+GN9TL
	BZhg9nRYRyv+a0ox8o/CAGedDJ8yC73hQInCn2R61Xe7FhnoPBCcBVKv5SUiukdxK5tNRY3OCpZ
	ncFgCAxVHwv8ftIJm++VxIdFZ2oG91qc9pRDa4YsS
X-Gm-Gg: AZFdTZd/wd+L5MHgJMGlN7MEaya1YK6zyTzyB/ZkHTgtXTY3CazmdRX1DQhcjkGUHtp
	u5xPXOxAPRxOT/I9rMAkbQoUIQa7hCFskATTS3M2efkPmmmiJHhUj5Snaa4BSDeUjgIrlaVUX9n
	BPAghWwVFnadOs11P+FLF3bpnzDgpaUiCJWD2FX13FozbAZU2x9FtrGCI8rkiZDhwLoF0+4rScM
	o9x69zfVzb/Msi8KvVLugbN+TYb5JGGFn78Nunjpwmu6gZ+P0vM0m7XlvKKAVsIoyAOdb4xULoo
	kovJZLMHKKylm+tnEj2N/rXFDv6rkmUmV0Q8xKR8T94IIfSbBQdNN4/8JxEAHZ6g3ZrZb6aFg9K
	6PUNZXHsoywisn9VFpauTRjwVkA4i9iFaNXJ835i6Ah++kqB4rrhx5uE1HQJ+zOKkuZgBpqyigL
	NYafwx82KXw0PCwTA9gpySm/EDKRMZLa4AcKwD3zxCPlDHdhSBF1gpxxUik2peIoQJXICpC7Ke8
	CKR0ygqXqqE0i1EG1lIQmUVFED6Sg==
X-Received: by 2002:a17:907:3e28:b0:c41:7e99:c6c2 with SMTP id
 a640c23a62f3a-c513ac99405mr3465982866b.44.1796229093630; Wed, 02 Dec 2026
 08:31:33 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-13-jthoughton@google.com> <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:30:56 -0500
X-Gm-Features: Aa3M54oQS7w0Heyity9UJMp4S69cBzFqeOLfKo2j1KCm6uehEmXFE-ZtTfarWAc
Message-ID: <CADrL8HWvH1C954Z7QS+CM1cBdS_xB6=8nfRMkfGZoG=Ly65m9g@mail.gmail.com>
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:10=E2=80=AFAM Christophe Leroy (CS GROUP)
<chleroy@kernel.org> wrote:
> Le 02/12/2026 =C3=A0 03:39, James Houghton a =C3=A9crit :
> > __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> > access_ok(): they rely on the caller having called it earlier. That
> > earlier check may have happened in a different context, e.g. KVM checks
> > a guest's memory slots when they are set up, and then accesses them
> > through __copy_{from,to}_user() from whichever task happens to run the
> > vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> > these accesses.
> >
> > Add uaccess_should_fail(), which combines the NULL current->mm check
> > with the existing should_fail_usercopy() fault injection, and use it in
> > place of should_fail_usercopy() in __copy_{from,to}_user() and
> > __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> > should_fail_usercopy(), so only add the NULL mm check there, rather tha=
n
> > start injecting failures that some of its callers don't expect, e.g.
> > __wp_page_copy_user() warns if the copy fails twice.
> >
>
> Instead, shouldn't we try to get rid of this unchecked user accesses
> completely ? Linus started already to try and get rid of __get_user()
> and __put_user() completely. Shouldn't we continue in that direction ?

Yes! I am working on this (Arnd suggested it too[1]). From the cover letter=
:

 - Patch 12 adds the check to the unchecked accessors,
   __copy_{from,to}_user() and __copy_{from,to}_user_inatomic(), which
   rely on an access_ok() done beforehand, possibly from a different
   context. This is the path KVM's guest memory accessors took. I'm
   preparing a separate series that removes these accessors, as Arnd
   suggested, after which these checks can go away. I've uploaded a
   draft here[3].

  [3] https://github.com/48ca/linux/tree/no-unchecked-uaccess

The series itself is quite long and touches callers all over the
kernel. I'd prefer to tackle it after this series. :)

[1] https://lore.kernel.org/lkml/32fad21b-5bad-4640-97df-ef0f638cd9e9@app.f=
astmail.com/
