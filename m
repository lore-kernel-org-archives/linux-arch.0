Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304349;
	b=Fqy3MOaxtXnFJKDsveXYFpIZ+TxqNvwwj1kBwGaZZ23zQhvAugIplSSfdsuRbQlemJZ2
	 abXtVdU188C3/ltnvEYv4VhaBFau/U4/QGN8Dw4Iofy7aktRSrChM6Yp/Ozxpf2AbjGsi
	 56Kpif0rQpytX+rAAX9i4aPwjEji3kN8+XC76LZiwUN7yphJQk7vPkvnf3fVbHpC1FGfT
	 UV/28Ye/ZQyf3yshDL5RhvHmf7fWDEwhjak6lA+GEsGaRelWSglZkBTinonGDgCHHCVog
	 pPru8cfJjx3eHsC4dMCDUnr89CSq2vxZ552pO79lb6ydR8ijhe+whITRxl7tofJA2OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cpBXWWwXNi/f5xrzmRlT4ItLfDI3QgqUdKM4k0vsKjY=;
	b=b7bU/cm78LxtBbU8oMiWRb9PDLTQ+XEX7mUazqjC6xDhsEfwW7pAkpzJV3ToNtyYzxFQ
	 oE/CZvr7cn6GuZWKY59fT8/xDLQ4jl4W6rgiVmxcQDk2DNmBImXosQdOnbJy9s3Pj6JCS
	 dvBcYpgqFKoPCnYLxiKGQOPY6ZG1ikw0vn3TnzSHFn7XWvrcIN+GEQOhOJW95SAeaEcf7
	 n4NWsy1BEOXeGuEVTkWxFSthfwPgVEl+vK6vx/zehdZZ9N/idWvNNzPlejKd+8SUpp1JX
	 ZM8Ta0A1TJjVppfxPt/YYELl5EZgVICPkjp0n32T5bTGeOKRekdzvtPprGnRVMv5zWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MC+1u9op;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19931606A32D
	for <linux-arch@vger.kernel.org>; Thu,  3 Dec 2026 13:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19931606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MC+1u9op
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso6069562a12.2
        for <linux-arch@vger.kernel.org>; Thu, 03 Dec 2026 05:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796304348; x=1796909148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cpBXWWwXNi/f5xrzmRlT4ItLfDI3QgqUdKM4k0vsKjY=;
        b=MC+1u9opBxEvK5Rzbl3hmLUb55cT0Zm0uauBYOshgHui3AOpXxM6TCAKDOTVbnJRdz
         uzFtgn5G/kvHA+5nSLvTVKernIX3t2J5fhcSCPHDBRZOa6IOy772ZhxG94+F0XR0KXwS
         MR9LgaRkhGka1ATgbWTNJOMHY7GIsJ1nnI8g0nr9Hrc2waFKtSAQ5NajDWOhvOaUxVZ3
         NpxJKEHw38bWE9XjCV15kCpRIkiOGTmzxL+VMURfWL653SBXgsOiJ6LJVrox8omNAZ+O
         tNhQxgm7jR9jCZc19pL3hrBVgBVUMA6yjt7n5Z3c1R5eN8xAzGHIjRd0C9EhjCvAY95l
         ATkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304348; x=1796909148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cpBXWWwXNi/f5xrzmRlT4ItLfDI3QgqUdKM4k0vsKjY=;
        b=dcoAloE/BlavpE9zFRetiycquiNlH9lAxjBRgppPMXI1B7cEbt+lmeV3rHZ/9NqQtO
         zfJ/Iu1TsM0RDoHYo4UvwNv7z7GtDejnfmkJzK3WPq4eZFiJn5YBdtM0z9l7Kkl21vEn
         4xXuVw7YwGoJaLivgRt87aWqkk4vuxRwZsp6AyJxV6gPlIMQCjVvbXrRBWRA8iK5neEo
         nGmBKbF9suv685ON4cjVIRhP4wMTo34tLbFaKEKFB/HrrlBqHsEXJ3l0P9q/P+OhWATs
         5EgGVxv8zfGvCTtw05ZuvO9yvUxp8/6SkuTkDJ3j6N4LffJ9mloCAtA9QmvqqjSVyOnZ
         eSQA==
X-Forwarded-Encrypted: i=1; AL+hErEdi8sK449l8SNQXtGmURD+zHK9N7LSMhEJYRPPghG+jQnHeS5sywFOHqi2A6vq5bhR84LRwvt/pOgQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+kuerrXJFul/KH+K8cfJpEkb2/6wv55VI8zdOMC4buFAQPmFt4
	00ZDqZ8UFdnd0i181wWjxjqUi3GLvGlc2rXBjKpBXhiwu+fP1LcPxN6S
X-Gm-Gg: AZFdTZdmVQcAWC5Km5iaxWA61y5cqMYHLKhVrhIq4MTxQtc+YlS0q1vm/hA0XoCqstU
	BMOqYA9uyPpKzv8RyUIxpYuuVzxlsd1fM0f0wXiPQp9VN7CQLiYYtlStuHDhNyJN9+7oOVOgvbe
	XEFHldPuM0FAUfygRTP72MHCnTohrjhkh5zEVqLyhQVz1lcHNCOHX9IApPXDPJRlKyYBFc+7k2Q
	7YLFz82BI35Jd6SESQM7qwGDtloNxXkjjHikAuHMp5/8IGiN7YMM/uUhpVXxrOODEEg/OLIQ85u
	UmK1EpHzjeSSMo2wPkQNl+hxpUb9Y8XXehnoFRWZ5xbhUHqW1Ekc44MMfTjRS7k03lWnt999ia2
	W3MAq8DnqrtNu1giSeYYrApWYqReVPbt9G12hnlomp2Qs4fOGwcdbGySd1gS7dwHk+LIUszkSqe
	mH+WKBgWC/ME5q8c4FcPYZ3TI05dXFFiZYb01fBYVFtppT3LMpa/i8PxvBArg1R+6J/Bagjy5Jw
	+M7SS7S/tY+LrcsjC18ro59sKm3X86wLfcx+3yErqzVI6oDJKenNLLUTSYdn6ItHOb3kdIeTHHS
	rSQX+CI3xHS9Fk+dstYziOZ5HPLmjl1U6Q==
X-Received: by 2002:a17:90b:2f8c:b0:3ab:3437:554f with SMTP id 98e67ed59e1d1-3b41c92a519mr43367317a91.29.1796304348004;
        Thu, 03 Dec 2026 05:25:48 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5d0e49285sm2426729a91.11.2026.12.03.05.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:25:47 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Yury Norov <ynorov@nvidia.com>
Cc: Max Filippov <jcmvbkbc@gmail.com>,
	Chris Zankel <chris@zankel.net>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xtensa: bitops: use the builtins for __ffs(), ffs(), ffz() and __fls()
Date: Thu,  3 Dec 2026 21:25:36 +0800
Message-Id: <20261203132536.3260535-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <axDUaobzJVd2s5nz@yury>
References: <20261201142253.1986402-1-shingekinocore@gmail.com> <axDUaobzJVd2s5nz@yury>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 02 Dec 2026, Yury Norov wrote:
> Your work is to read it yourself, make your own decision and explain
> it in your own words.

You are right. I did not state the purpose and the effect clearly and
briefly in the commit message. Instead I had an AI put the results of
several approaches and experiments into text, and submitted it after
reviewing and adjusting it. For the several approaches I had in mind,
I should also have made the decision myself, instead of handing the
data and the options to the reviewers. I am sorry for the trouble this
caused you and the other reviewers.

> OK... The patch itself looks clean. I'll take the code in bitmap-for-next,
> but not that word salad in the commit message. Please write better
> commit messages next time if you want to move your patches with me.

Thank you for taking the code change of this patch, and for your advice
and criticism. I have read the commit message you wrote for this patch.
It is clear and to the point, and it is what I should keep in mind.

For later commit messages I will take this patch as a lesson, and let
my future patches show it.

Thanks,
Tzu-Ching
