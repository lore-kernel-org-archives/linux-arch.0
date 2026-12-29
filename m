Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577983;
	b=PzIs4SP8ewz04oIrYR7nf/pLcXD1XFMrb1ufKNA2w8dlHCpQtAC2IDckJV8aYcmhWaxE
	 7c4otPj1eIjI5dXe/q610YUI+fuQ8JV2X++flsjv6dYjn882CIKYcms9iHhuLQdXjLs8F
	 K8Cj/c0+e1IY7buZ41pwcaJk/mCRoPcXnUHmWMbeKlRXOllPC6kgbpns4vArJBmibmeVZ
	 Qo+ejuZXjhJ22qhtpjM7r98ufRBQOJOfL2ZlvYF8HdERs1J0grglqsN5b97mAl81HRCEC
	 kRvyPwT04SbLnEsJJTSHGVVV1VLqpEr08h2PiyBs3CI/PvgxMlKLOEVhkZI8YY1zuAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577983;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XQdZtqL97D1FrrjKXEnQb/ThVm5jJ5qfCyKsmFToFCk=;
	b=XF74bdBTZWUu78963AIXZz7OEIHdnb1zOwDTmj3MWXOgF6IbRY8KbOqaWa2GdCIbzRRA
	 VHTtcmKywUoisDvH5wYeLtWUJ0kQEo6Jdcnz5JmDLBdTBUTV4Axd7NCG0NlIWwcWMXQi5
	 8EMtn3YK2iSe1RXZ/5s6Asb1SdHYHJ6wpb+Jfn9kb3k9R/pkbYnRbMqv/jC3NXBJg5QIb
	 uHViXbPrBrbQ3Xfb5KjfYNwSNevXTDE1gnJCTRYJw3WISyumVX2UinAEgnN9/9k86MCxs
	 CKR5KmcLpJdACXOmcq1Shm5rchmmjNGQnBu3ibAg36huZ6xHE5d9vJ5jOCGNIcSEkog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKDMQ2i7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86AE9606A31F;
	Tue, 29 Dec 2026 20:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKDMQ2i7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CC2D1F000D9;
	Tue, 29 Dec 2026 20:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798577983;
	bh=XQdZtqL97D1FrrjKXEnQb/ThVm5jJ5qfCyKsmFToFCk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=IKDMQ2i7XBxnrR+T2KSu1eQZxxizj2EYhs1zh3jQsuMkdvUzQ0yDVFQQhISlv2AoV
	 Y4zjApJl1Vd4Uys31M1NxLYbc/xY5abWZKBj87Y03kEMGDgdJCg5aeayQ4KggMYyYs
	 VaK22dvTQGsVVK3Db5l/hxG4gTrh6S90ZPjo3+BtLtLhh/DIGTlx2FZ/fDb2KBT4wX
	 ONJhMQmoNP8cq9WADUpFIKsGKvuNEaLmGeZE3Y6l4tQHtmrjLu50EwCrBRDQpv0O29
	 deXvM1/0TSaqM0l9wRqGBjcbd7uSJsJWCR78l0PwnyuFW0xs974//H1s2TaV9tG18J
	 oYr/ORn1p0Zyg==
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 3/7] x86/boot: skip huge page arguments without a
 value
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org, 
 arnd@arndb.de, bp@alien8.de, dave.hansen@linux.intel.com, david@kernel.org, 
 mingo@redhat.com, pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org, 
 x86@kernel.org, baoquan.he@linux.dev, catalin.marinas@arm.com, 
 graf@amazon.com, hpa@zytor.com, liam@infradead.org, 
 linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, liveupdate@lists.linux.dev, mhocko@suse.com, 
 msalter@redhat.com, nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <ay6_H5DMDhe04pJ5@chrisdown.name>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-4-tatashin@kernel.org>
 <ay6_H5DMDhe04pJ5@chrisdown.name>
Date: Tue, 29 Dec 2026 15:59:40 -0500
Message-Id: <179857798018.942462.980846065312020988.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=582; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=Y82LPiotOFbC00S9lhmiOP3xFYoES26Jwx0nlf4FvqI=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrNB88ERtT94tLPt+/Q9HMQL2bnwygAHqvhlkuy
 I9aaY6rlAKJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazQfPAAKCRC7dyhM23N6
 3g8eD/wI6bhVM84jrLDtwRrz5UetN19fh4uPRVrevU0b6iLd9DF+HB2AqBYfWXSA0a6T8Rx/6B6
 jTGGZMs0tsG+uHIeZ5hl72mJ1bdTFDk4IBHr5uOScpCKWdF61d6Cz5LSm7ol8YhVyVLYlNR/R2w
 aykCbvFSfQIA6fs1ln0D13gN9nJUTCfZT30UM7h0oXzAawIU7wEar7nJKnYHpJAq+lmlP+LA3Nu
 a0YLZg4iS0MMELWpSN/bExcZ5kZeyKFNxwHzvmK6qtTx0yBsM/9U5lTWwfZQ7tTKf4/0Vd1sXiZ
 J7xWmbZZjULeY7aUSG9zImBEoUzEYgUTT8YYS3CtYMqbJ7XfqUDqeKYVtZpJM3/lOOKjl3mOIGD
 45kYyeZLmtjHRsGVRYMYD/ts3IHlT6dGC0F3b6Yi9JQnnOskiNP0JxE/C5nw+ITJG2nMpJGI/yi
 IpG6hV3KaWZwcX1VHX5MZ3iUo+/XFAoEdlouRKq4EzkGPlAgqEwur+cTI9oauqBlmajWhkwAwRo
 2fsRpLCzemjY/mV7WLq0bWsWNPX4bK9gSxsVYr8IUlwSUMkmQqlrbWCIv+oph5/yvXwNKksZ0o8
 HG0J14K5/wNl5h2jRwfEhdMraj2SYRCaFEL5pP47MGd4Y584dA0o5eBH3dEfH50MniPgTIv1RxI
 w1sCD332ouTPODw==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On 2026-12-25 19:08:15+00:00, Chris Down wrote:
> Hi Pasha,
> 
> Pasha Tatashin writes:
> 
> >-		} else if (IS_ENABLED(CONFIG_X86_64) && strstr(param, "hugepages")) {
> >+		} else if (IS_ENABLED(CONFIG_X86_64) && val && strstr(param, "hugepages")) {
> > 			parse_gb_huge_pages(param, val);
> > 		} else if (!strcmp(param, "mem")) {
> > 			char *p = val;
> 
> "mem" has the same problem just below since we then call strcmp(p,
> "nopentium") with p as NULL.
> 
> Please could you skip that one too?

Good catch! I will do that in v2.

Thanks,
Pasha

-- 
Pasha

