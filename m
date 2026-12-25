Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798225700;
	b=0qJVRmK1x3OrD0cQGBe5pP15SB96+BRMCpzi9JQm+iogNGbTX7cafsjtmW7jJGXrBL8Y
	 yolAxTOwOzdFHo1bdq0wofTw1uzhd+ubLqCQE0JeGlMkgAu7MGovFQg3NKEEJUZntrcYv
	 pSsLu55FRbbn/DfMUWsPU8V7s3WnjDd2N+/azUmCfbqFPg7c7BNVe/tmdJlVSDXDE17IG
	 xqKjydAAVEX9Wj8Bis9jDISZheVujrDMHogAkA5sK6pmXN+vWYEZ37bgL1eVLD20Mz2NC
	 110CDA4OYoryJ6dv/76GSBWvMa+RJXsHtkKtB18JevfyVOi+n/1ntjNsK8++ORALayQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798225700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=OifBIpSnI18b6xHCVc92+CZeDK7sQbsxS6mVQWjVxxk=;
	b=PNafF3QWtxylE3vXzHXJyJextzlQcUpWKXRwyqX10pucrHpAKpdEA50I9MdCQ2EjZpVz
	 aCTBggW6I4neqivWme3gsSANtNTeN+rASulsAKI+dv6EizccshZGlCRx6/NQxdCRi7tz3
	 5Ik6dYEZ/n4FOir3TzrGU3nmCgUQAtv+RU9MFK8qX6mWlPXbxhqqTzVEY3A7l8BE0d/GV
	 I6+66Sq5hIvYQgrttyW08sHe6qHjFcOjsDZIwJQTgKE06n/kymjrvtxzBoxAZ3LaNW7ZM
	 cI6i9yWTDQWW7Y8AF6RR+zYTp9bE8aI1+qyTZ1NC/RIzRhnfR93HLPZ4IEf0zk8zEUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tUf+ELTJ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2308C606A334
	for <linux-arch@vger.kernel.org>; Fri, 25 Dec 2026 19:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2308C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tUf+ELTJ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so230170f8f.0
        for <linux-arch@vger.kernel.org>; Fri, 25 Dec 2026 11:08:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798225698; x=1798830498; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OifBIpSnI18b6xHCVc92+CZeDK7sQbsxS6mVQWjVxxk=;
        b=tUf+ELTJDHxCOe4XOGBce2FCe7PN3kRIvY7WRlaVLiJblPSIIiep39yIrTtHOrb0uD
         nld8XP1XpW3+UURkZLEElV7yDcs81tc+YcnnAm8F1BKDZV8kqw7dnELHesgmu8dTImjP
         +InmV50jQpSTm56q+weI3K0IHAndB9Wu2u9jo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798225698; x=1798830498;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OifBIpSnI18b6xHCVc92+CZeDK7sQbsxS6mVQWjVxxk=;
        b=ni01Zk902IJTino+HmCwOlWcpDXGLpctq/jbSElszGdANBXr755dZSl3niorxKipHA
         b8bBC6PAWJNvTWQ3l2iD157DoY9VV1VfjkaCZR83VtJDFTKV3yjoXtUITBDd3rkC0SH1
         EtwGwORZirzW02IZQ6jdss1FM9CwTYuYAtZDnNSLpIaSfWqWB2L6h1m3AjezV007YWde
         p+De2qj7uuh2dmeFSbwxxrAJYe8aDA7MC8Ys9Uaq+Efh3QCM3+do3inNDSj3cAhpProZ
         dJmSu2pbCcHepYoFcIBABayfmBjqbD4VBmN7LEA/tN762CGhmFIdxUi/Tiv21SIJPZAv
         Qi3Q==
X-Forwarded-Encrypted: i=1; AL+hErGE0tNr6LAmdn+xa2PLjaVes1VR1ukig8q1o9uqsH0MIPBl26eF9/ELeheOjo5DKOl2i6wQ8pMeLhAK@vger.kernel.org
X-Gm-Message-State: AB4q+uGdHkv1urRbGs/1pURfkzGlYbBch6r3/toiZWJuxPrCPtzDLm+W
	S6Jl6hqaEmyCBLu/SCjvkztXFSgs00fyMGhv4/cs7WGeOeTHXsnmV5XLDfNvuxzfJss=
X-Gm-Gg: AZFdTZfMekkFiA5kJ47pShO1MmHzuq6jl86xlJUTuH3Qt5CkH15X0lUmW+Og3pjXDri
	Wz0gN7tJdFLy1+pgL6b7lHbftas7KpkzKkfPHU11JTINM5ibBS97VYJ2J2dbcONKKCxSjDVh1VW
	8r5ab62Y5xNLwoAFT9JmldHMs8yUHMga7S6WKZJF02FKsCrqX0zPkhiot2Jxo3oOvcQFY/qPp24
	Yb5QSZS1l56vEQVrOyDMRb+QGBp1wQeuszQAAkNtZ/tjTo3fFFB+X89P0MeJWxT62o4u7NBKL4g
	TcgoGwOsr64/ldYE/8q92FD7jq3p9QapZ82/oERZAUDO8/WMdiPzA7SXB/6bu2CGRFiO+eqdhWH
	l2O6Vm2wbMWvm/igusA8x+GxYoG4UawlpvGo509cjN7JP11TM8PxUxXZnrHAaRQ1HPG2Mzjk48S
	fqB+fqbxlP8/0Wr8JNmBvD+lsBuqFtoAi+LbLF2+MgQrUOKxL0YzM0RGMWfTfjcmodhGbWtD/3I
	IBKpkjreCw/ZY4HNVanZha9jwLtEzOmyXYJi7ao4Y9QyQ6b0n7qQEsY+HWYNvBJJp3H2HQKcpTz
	vmDppKbrwo5glfLVzndgBPj3fUvWS540U3UfnHZyFl+IP9y14JpDvwNmeZmJz1UbPRZw0Dw7a/T
	7xwhbhaj3VacjTO4MpVVb0B1DiUf0MkbHnQVxoLlp8eC0BW8J2NRKqLwMCCX7UmrLguOkqtOSS0
	Nlak5TNUGqA1oihRvQA16YXA0ZwnJVDaNiI+3qJFVWMOcCUXX8z0W3aTM6NfEvLwJMgnTpLhXdS
	GN5f+lT
X-Received: by 2002:a05:600c:3e0b:b0:4bd:ca55:7194 with SMTP id 5b1f17b1804b1-4bdcf8e81ecmr209899195e9.33.1798225698619;
        Fri, 25 Dec 2026 11:08:18 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a372csm19653121f8f.16.2026.12.25.11.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:08:17 -0800 (PST)
Date: Fri, 25 Dec 2026 19:08:15 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, arnd@arndb.de, bp@alien8.de,
	dave.hansen@linux.intel.com, david@kernel.org, mingo@redhat.com,
	pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org,
	x86@kernel.org, baoquan.he@linux.dev, catalin.marinas@arm.com,
	graf@amazon.com, hpa@zytor.com, liam@infradead.org,
	linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, liveupdate@lists.linux.dev, mhocko@suse.com,
	msalter@redhat.com, nivedita@alum.mit.edu, vbabka@kernel.org
Subject: Re: [PATCH v1 3/7] x86/boot: skip huge page arguments without a value
Message-ID: <ay6_H5DMDhe04pJ5@chrisdown.name>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-4-tatashin@kernel.org>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224202839.438231-4-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>-		} else if (IS_ENABLED(CONFIG_X86_64) && strstr(param, "hugepages")) {
>+		} else if (IS_ENABLED(CONFIG_X86_64) && val && strstr(param, "hugepages")) {
> 			parse_gb_huge_pages(param, val);
> 		} else if (!strcmp(param, "mem")) {
> 			char *p = val;

"mem" has the same problem just below since we then call strcmp(p,
"nopentium") with p as NULL.

Please could you skip that one too?

With that fixed:

Reviewed-by: Chris Down <chris@chrisdown.name>

Chris
