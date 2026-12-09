Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849814;
	b=38Ll+F4XmXxL6WAeVRyzLZ9ZEyjivT8035LoARWD5CkWxrnZPQcOiD3gG2yUBx0HNUMI
	 e8btpQQkJmqblbCKJtdgGgn9hLweEvQIeVzciwO2wLpLR1qwPz1n0CFMtkXDv6V3kerLM
	 HwlN104eWiB2vdUs5AAd3yIkgchdqD2+rBSd0A3KwypJbb5tGjXDgQgB1Db2XkrVezBa0
	 qXX7FzPAJrziTNjlT7WvjZQ2cBJHEbtW+5dFbfqU8t49sQRQhkySB1meeIDYTVLydSTi5
	 Ctf8RDC1pjl+caq2+KOhcD0CGzbSE7oFL4il7lCGAF+EMdKf+s8uYSA41PDoJAQS5Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
	b=LfrgSgfFRMPSp5YGbvi0oJYbB2ZP4BL0DIh8l5zZV2odNVnnJSDh5660de7X6LGF0Llf
	 mRUkGZKu6ht/dNNnJtIKaDFdCsWjBoycMG0OESXlwzVa3fErDUAPAQjHXk7JEw1hd6l3A
	 jEK7kHEBd685gpf5yFkIeXfV7J7PMh3fg5B4BmoRsNiisVmUuvfl0FXy3UrzuAbG8aP7P
	 c//CQogox6hqkDgCWMEDqMnYq3clJM8JWD+5h0DZYAa8K0e0yz+tT1u1AXDdojOHwJAKY
	 wq6ABHcCMcLWmnqMzUN6V30pMfAqGmkcWhHuFmVgJmqH6XMhJDTPvyViZs6cpQONaLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jHK6K7Wj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86AE1606A329
	for <linux-arch@vger.kernel.org>; Wed,  9 Dec 2026 20:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86AE1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jHK6K7Wj
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a9be758734so1128009f8f.1
        for <linux-arch@vger.kernel.org>; Wed, 09 Dec 2026 12:56:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849813; cv=none;
        d=google.com; s=arc-20260327;
        b=L5KCWH9nCxTUHZG9QnXRVYQeasmBAUvGfAKKiWKQvc01vuSwr79nHtM35arbVjsCvE
         Yaa90tLyHcsZ7IYiXG52qCdtHhehyM3NceJK0+yP9qOYlaOqYrPI8Rt0oudZqmADYG6l
         vztYFwHKGEWd0Q7zjAZoh1ZVejnDbtjSY0IcBjPJBhZ6Qu2DftkKLS+k4nI2yJ/VECap
         J6Qqxry/gBOrDAVMj70rgUrHY8DxujLhZ5BbKBUGeXVaNIdO5NtyzDsMIScIf5mwbvp7
         b3YXNmzDHXkKut0YiSMKo4+WhkVXivy2aN0+F06WUQf8U+PxpUnuy4HHw7OetY11blMQ
         Arrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        fh=Pr5k89wDkG/H+RhCiZAsVOyGLhp0KAaCiYVAiliYB3M=;
        b=HP21cCu3ArTN43INJi//bEcmonGvNjAyfWSFLcBa1IuPmb1Z1/OCxTZE707kwyVlC0
         2+vmeMy9DOP1TAz37i/B0OSpnODAVbo/mG2OIV4T/QhlCX51g+1ItDNetqMT1SmaqTIV
         hbMmtZO89/PiMa2ExHopoyzudTiEWnZh9xzw5WKj9Q+t/9358xSYtrirCFF/M1D7mf5/
         t5UMCnT9xLNwCoKealkFolB8+u/nYp3pK+iS55z5hUZ3ivobJRzknZop2CUqk2/8i4J3
         ++9YK1R/AGLi4WvNCnrgqOY7pBOYYaVv/o7zIOZ4l9j8G4XCzE42sez495iHPdl9Blkc
         uz2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796849813; x=1797454613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        b=jHK6K7WjmKDY7jUX4WSmarFmoJfbZbhWBshNKTX+wTkDfiF5Fc1TPV9OOllRMwNrRL
         q18BXETi07dgHbWWGaEl7AKMZKxHq9XOeDK2OicyheGxDWi7T3FD7Yzm18QqrMm0H+1f
         /i19odcr2Kprm9YOc2Pc7yiMZ7cuCw+RZ3BvIHbBCvYE5yE0gx/1/Q3u3jKxNWrcjNoS
         F9L/TvFW0Q4gDiDOfPEkVo3qXOFr7WuoLPSbxVvfgI3LqCwQ+WDZa4L/tLL+T59i2Lyl
         GuMm3OzT+WIJQjhrDa+irwaVyxKp47rsAkJbuKWpR5pR0e1FTXmv/Pkz5HKnQOdoOP/Z
         gcHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849813; x=1797454613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        b=QL08r3wRCCzeruU4mpEcBY8QZ9+UjBXIXxe4X4KfKVMZB0UAnIjwm5IO6lj4aQ4Cot
         J2VYZZxk/l5KQLqzYVuC5ZRHrYWu/y2V2pI/evywiVbUSQXYrpgBG5UanlXliG/Nl03Q
         PsSfwI+Lu27Hd1cSeK+XUsNUqH3RQhcw627XLI7BnHY9QXMAS9ItLk2yShCQgouIBDNY
         FnDBnj2WnfmS8BGmFhH5q33jUuuC1p4xnOt0uj9vHBGtL5umUFNo6jAPkfVOCHhwgZaH
         MZSRzbCvsiZNM+vw70M9+WbfeEN8lzMa+adR3Ci1/wWVz5rycXYw+T2I7DVavsn4edcM
         n2UA==
X-Forwarded-Encrypted: i=1; AL+hErFSifhDXcnQiKpDDgiynsnX49QyW6SGgRllMy+vWcv08y63PwGInlUC8iOHAioYb35WWxjLSepWd4Tf@vger.kernel.org
X-Gm-Message-State: AB4q+uHswj5+1lmB4pcGM1TlRYbiyzxfgwvSEk2dCkEgEI9EqW/CvL4E
	ucE81+9fZv9YGBChTOgNp+hqpbCLWzQainDN/sl5LoLM9Kq23hi3T3wSKSk7aJQemL3elEDE/wV
	32pZTlywFEH/oO2xSNmUVXU4WQNn/aOPWGbPopCA=
X-Gm-Gg: AZFdTZfUxjBnYAXn7VEGfn3ulu79yKVQTAIfi0pv/OpoImXGaXpsYLGZ/fF2OB/y2io
	2Mqtk6aRCp0QTQSt/1prz6aSOR14cnKbjATwoxZvTf4UubYMvrB5SrJ2JrOGcsDIIPXswMqxXSi
	DXpOD0Z4KPhmmv6L6720gskAW2ZhQQjGvVc7++fF0bbMYGVtQ9cUZq1lgQtCRpP4K97eBJElzMH
	/pCvytDY8yn6FSn/f17DsPPmuJ8sYzp+A7QB39CiP6Z9udff2oMSDcNo1qanVLXrUxFAMBbMKaV
	KeDbtxjIXxNdkoPxutF2LQv+qbKs3V9QkL20km10gEfm5Q7DlAfcO+XJ8Vt8Dc6ZoYYicaRIhKh
	+BnWnKyhpGEJb3VozPrl91HmO4Xn0CDOiTUtbQ3li95b8tvjqzyDD2HQ6Gnkmphp/9XhoFQ5YoR
	hE9myBmtDURFHWhNLsSUHHY6ySUTQWO5RzftGSL+2ywrq303YhlZ2sg5xFSqBATKosPbRJooOe0
	aEptuVvNRHB0fRDdGpfetWvCUlIlppWsCtNtgNccxaGrNKjnr3Gno4YQRcsqsjkP5MHwdhh98E=
X-Received: by 2002:a05:6000:4b06:b0:4b7:75cf:37fc with SMTP id
 ffacd0b85a97d-4e047fedb77mr7690642f8f.52.1796849812470; Wed, 09 Dec 2026
 12:56:52 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w> <20261209183228.1312235-1-liam@infradead.org>
In-Reply-To: <20261209183228.1312235-1-liam@infradead.org>
From: John Stultz <jstultz@google.com>
Date: Wed, 9 Dec 2026 12:56:40 -0800
X-Gm-Features: Aa3M54qQSDL843Tl_WeqcR2vmInQQ3twCF1P94l5iJdM2U9sVP8VZAR3Lkmoxgs
Message-ID: <CANDhNCqPNt9bYZeOOu5TLQn1Xjxa8TQ08P3_E8jdqt1EGcS9qw@mail.gmail.com>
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

On Wed, Dec 9, 2026 at 10:32=E2=80=AFAM Liam R. Howlett (Google)
<liam@infradead.org> wrote:
>
> The volatile ranges RFC [1] wants a cache to be able to give buffers up
> to reclaim and take them back before use.  The replies pointed to
> MAP_DROPPABLE, userfaultfd and MADV_FREE, but the only way to undo
> MADV_FREE today is to write to every page.
>
> This series adds MADV_UNFREE to keep whatever MADV_FREE has not freed

Very cool!

> yet.  It marks the folios dirty, which reclaim already checks, so there
> is no vma flag, no vma split or merge, no TLB flush and no change to
> reclaim.  Pages that are already gone can be found with userfaultfd
> missing faults.

So, my involvement with volatile ranges was about a decade ago, and
the userfaultd work was just landing back then, so forgive some of my
ignorance!

I suspect it might be worth adding some extra explanation here on
expected usage with userfaultd, since a source of contention with the
old volatile range series was around the different semantic modes it
might provide so that userland could know if it needed to re-generate
data.

Initially it was just a binary return value when the range was marked
non-volatile (UNFREE here) if the entirety of the range was in-tact or
not. So applications knew if they needed to re-fill the buffer before
they used it - lets call this the "simple" method..

Then folks proposed an optional "lazy" method where you didn't
necessarily need to mark a volatile marked range as  non-volatile, you
just used the range and we'd hit the task with SIGBUS if it traversed
a discarded page. From there in the signal handler the application
could mark the range non-volatile (which still would return that pages
were discarded) and re-fill.  This method seemed very useful, but also
was also pretty complex to explain and seemed to give reviewers the
most pause.

It looks with this series, working with userfaultd would require the
common usage be closer to the second lazy method, as (if I'm reading
it right) the UNFREE doesn't seem to return any detail as if a page in
the range was discarded.

This may be a little more complex for applications to utilize. As it
seems to require them to always have an async design around the task
being stopped on a fault (potentially even after UNFREE was called)
and having the userfautltd thread to id the buffer and do the re-fill
(or I guess have SIGBUS handler with UFFD_FEATURE_SIGBUS?).

So I wonder if it might still be useful to have some return value from
MADV_UNFREE to signal pages had been discarded?

That might widen its use for folks who are more comfortable with the
"simple" method managing things on a per-buffer basis rather than the
more complex page granular "lazy" method.

Though, I may be just reading this wrong, so apologies for jumping in
with a very out-dated and foggy memory!  Either way, I'm excited to
see efforts on this sort of feature continue and very happy to see
others make progress where I couldn't.

thanks
-john
