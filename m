Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296496;
	b=nFMprLwpXH8PyGgk59DniwpOzCFfwavJvY5qv8+v4WQjrCEf4dULIWBnbZpDz5PUrNlg
	 hM2qCmCl5SZRktWuMZ6gYWQTvbypu/X/77xKfMCuIbbfv3235R0l+wXcUvypx6tkSNRQT
	 /ebZ1AR+/JE0vAeL7PZeBgLCwi7syPkog/B0jGszrcwVh2iQ7L2tUfy3HOgWYJrhQ4KgT
	 RGZDOoa38elV2dkaKbJ28BrRCD6mQi4BFY+lmv143O8/9896JDfuWACymfdZ8Fg8C+TWo
	 5nirOj8jc8LAXHPyauU1gDGImr1yyZwKEBlDs6EW1PntsQH3xzf5+parjabdSLJ7QUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296496;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3/cdQHoEWvFKZj6VbUZyGXTzhHRwmHyBdxS+QM9QeJU=;
	b=oq4i5eTLml42VXSrqLfv2d2OZDggOoLZupRR94N3W5BnlusuiLNlQKw7uWmUE/u2nHv7
	 3BwpXH5/TYn3to9qvuNUzH5KArCqrUgEkjFDI0QZlttP+Ve2X1J535flY99ETsVKX2s9d
	 RIQz4myUfEvsWs2orf/9gahnMR+AlSlPOL2xsgSS+wIypuae/njqYlhKe75UPKJGgvZwL
	 KAYqH2qoIIpuvB7GDb1Zima3di9VjzLGbfbeNifxQv8+sH1gVS/1Z4Ecnw1hD2jxzzz0u
	 taQQkswhsUxEv5THTVbSJf4aN/ycd1R74GbKpcPNhc7+RskcccAXaQ8YZlD4zTPisnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CJfF8GaC;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793D4606A322;
	Thu,  3 Dec 2026 11:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 793D4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CJfF8GaC
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AZ1xt1893785;
	Thu, 3 Dec 2026 11:14:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=3/cdQHoEWvFKZj6VbUZyGXTzhHRwmH
	yBdxS+QM9QeJU=; b=CJfF8GaCFs/P9cD/oT5bBwjn+za+ymOhQiZcwXadw9hKJ2
	pW8chJojApupenDQFOxsfjc5HyT74UrFXA9vYqpUn0J/WamyDJQzpeGdTHR9hsCt
	qLLsxcRIKqTMkO8IQKZqTZIWfjrM88VOh9Oc4N2kB49ldbLV9d5104vffYRTZFqs
	dYa2lqWrRTy7DjKNL/70Xjiy1LIfHQ99tM6e03dhTKL7dTE8mvQItbffI4lynTBC
	xG7ObrGVLogQQ3W5Y0RFf1jAiMKYqN9cd3mK61cdKbdR8mVsYU2HFWaFpZO3zV+X
	rSaoznZyIPrQZ4E+zI+Q8+14gr8hL/OsRLTACUQw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchxn0p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 11:14:02 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJSjv3845762;
	Thu, 3 Dec 2026 11:14:02 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajsdw8x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 11:14:01 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com [10.20.54.100])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3BDvoA8323580
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 11:13:57 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A02E320043;
	Thu,  3 Dec 2026 11:13:57 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 31A7820040;
	Thu,  3 Dec 2026 11:13:57 +0000 (GMT)
Received: from osiris (unknown [9.68.31.201])
	by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Thu,  3 Dec 2026 11:13:57 +0000 (GMT)
Date: Thu, 3 Dec 2026 12:13:54 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: linux-mm@kvack.org, Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Borislav Petkov <bp@alien8.de>,
        Brendan Jackman <brendan.jackman@linux.dev>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Dave Hansen <dave.hansen@linux.intel.com>,
        David Hildenbrand <david@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
        Kevin Brodsky <kevin.brodsky@arm.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Lorenzo Stoakes <ljs@kernel.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michal Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>,
        Paul Walmsley <pjw@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
        Russell King <linux@armlinux.org.uk>,
        Suren Baghdasaryan <surenb@google.com>,
        Thomas Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
        Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
        linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 00/54] arch, mm: create a generic
 set_memory/change_page_attr core
Message-ID: <20261203111354.77590C3c-hca@linux.ibm.com>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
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
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NCBTYWx0ZWRfX9p5DtwnR3q9m
 07v9DoDAlVVVMd6y/iEtkSQYDGVyJAmGKItiMxeHsMYSHnIcTnUU9bzjXqvKzvgQ4Kfev/5ID6k
 ZUSaslzxtXNaAU2Hmwee6C1x/S1/5tmBPZCQ3tOstPcS7un345DgWlDJoLhkjCDMcWZMIrDMORV
 2oI9aVH41neejWAH9wBcbyfNSiEAyDFw79eifFA6HfQO7vHyzdzVKR3R46/eB/LDIh9+pUoZ1go
 zqiNStehK6/zo/bzMIgxCFpiXUyBHRROvKZxhgId8sTNKxyP4hKc/lOhIijR5JGfrSEMwkroA6+
 Nx7k1n9rvtTZqbhSTHbETJdvAhE0rm7m6Jnl2198CGCjb+xIjtulAbyV85HNhRVjEoxOwEd2lma
 aPjgt12hmFGhQe9orGcgzjMsfWUTprpDPmF7joPBS4dVE2ni11lyq1p36/6WvaLAAX5I5hlgo8f
 UD54QeyLUJQP7SsDDKw==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b114efb cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=gi9pKw_IaENn80Y67X0A:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: l3rOYz9QWP68eN7Kcg23TuKhmHyK5HOf
X-Proofpoint-GUID: 4svuNHnWjtfHs7eHj6udZl5FOSf9ILrQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NCBTYWx0ZWRfX0/C8h83HMCcY
 s0hXpJa1oNUy1Hqhkr4dehx4JF+tm+APy8JTGg/LBywS1oebMuAD4DN6xgBEuxJn6LYqe8H787d
 uXuii9H7yViAVcSgOkkYN37Sy8JZiXg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030044

On Thu, Nov 26, 2026 at 01:14:13PM +0200, Mike Rapoport (Microsoft) wrote:
> With the generic CPA core in place it would be possible to:
> 
...
> - enable collapse of large mappings on arm64 with BBML3 and on s390 and let
>   them use EXECMEM_ROX_CACHE
...

I just sent a series, which (hopefully) adds all the missing bits and
pieces so s390 can use EXECMEM_ROX_CACHE, and enabled that too.

As I understand it you will start (more or less) from scratch?

In any case I would pick up the s390 related patches from your series:
3, 4, 5, and 45. Depending on your feedback with respect to
set_memory_rwnx() maybe 46 too.
