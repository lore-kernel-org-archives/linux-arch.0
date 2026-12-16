Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434057;
	b=UhcOgdIQt+dbwSuLXaQz+WOcVTLYq4L+OiXJaF0min5RRVDA/au5C3XnICQYasqVrSgx
	 Gn57zV+jEjgtFlu39py7gD6oB685Aqc77703dkTYfYyMh97moRMjZKopLjSDaqLQPOtxk
	 4BZ8Zav1+3+SFiDm1Ex8FZBb2nR5i8wknkVF7+qgJk9NkqimjXcrq/tUFKrQR+7SQVlTN
	 20svr53cONHZw6sAaNk4OfaQH/opOLMlIldzGV/8oYuz1h46HGyFKcDJ5mt1DY0Wy1qN2
	 GuahmFDYf2ZHFVG2iJHdYC4273VGpCz+AFlvvNwAO600Ho33CIDxR1Jsov3yWo+UieQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434057;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xPp+tZdsezzB/VTb8Q0WgjHvoLEsvBgqN7XihSxMZo8=;
	b=T+T6eCt7v13RF9d+yrPCg909U30a+/dyCDcHmwL+YC71A8gLCAo7C2E8XKQ8mxH2rS6a
	 t2T1Mvq61hbaxSQD2yAJJgbThRKf9Q848VhSK1r74eJuXzoXkaGK/NYPGHk9KQjlNV50U
	 wdoBwURKyc0e7Zh8VCI1KeRuUUbFgvUZ7badOt76IaEXTGZ4Vhrfo8d6ix26cAutO8Yuf
	 ojxC9bQkFdEfOJLnf6xfDjS9pF2u5/DdITtxshgV8wHzVIPwNxz0la1mR/u5jkDE42apw
	 No6eiISegeo9HZcKmBIBE1mzJKTR7zOEKyYhxzGfd0Kb3qCEnUXmiChMKyjN6y6jVpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=I4NP1yvc;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D3B606A31D;
	Wed, 16 Dec 2026 15:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86D3B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=I4NP1yvc
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGC0MBC2360757;
	Wed, 16 Dec 2026 15:13:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=xPp+tZdsezzB/VTb8Q0WgjHvoLEsvB
	gqN7XihSxMZo8=; b=I4NP1yvcYAiyidp51g67YbNCuR0ABzSiKdrtkHncma67zJ
	1MJx9KtoORLzblaHp6HBkIKJhXnFHHk2TAffMwDxcN0YMuGKlP2iGAFv2txV3qtI
	SXONQo+HAl/AXQ+AOlGUhK9k6/d3hUxiAqNu++HAtF4ROKu3KhJew3Ccj5v3FxnE
	EyK79ClNCg2QPRuj48aop28ezHx2IhjH4Wq9V06roB7APeDHvNNIzDOkE87z+t7G
	dkEIxLYREYV/2Iy2aN6Kl0RPxOb3RZZZcGOtDAvQi+6SwaZ0Aaf/zdPg0R2Yx+7/
	sGwS0zoiTBqXgooEwLaikRc6dWageT4pQ6uFUT0Q==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfwngc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 15:13:57 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBnaMK944160;
	Wed, 16 Dec 2026 15:13:56 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h6u5x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 15:13:56 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGFDtpE40567298
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 15:13:55 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1855858056;
	Wed, 16 Dec 2026 15:13:55 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8618E5803F;
	Wed, 16 Dec 2026 15:13:51 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.68.17.117])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Wed, 16 Dec 2026 15:13:51 +0000 (GMT)
Date: Wed, 16 Dec 2026 16:13:49 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Muhammad Usama Anjum <usama.anjum@arm.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        Ryan Roberts <ryan.roberts@arm.com>, Will Deacon <will@kernel.org>,
        Mark Rutland <mark.rutland@arm.com>,
        Anshuman Khandual <anshuman.khandual@arm.com>, Zi Yan <ziy@nvidia.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Samuel Holland <samuel.holland@sifive.com>,
        Peter Xu <peterx@redhat.com>, linux-mm@kvack.org,
        linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] mm: distinguish HW PTE pointers from SW PTE value
 pointers
Message-ID: <393da0d3-d6fd-4a52-a926-5b9a1e8bc5ce-agordeev@linux.ibm.com>
References: <20260922-pte0-v3-0-5670b8cb9059@arm.com>
 <avtAQCkvRr1xkxMF@arm.com>
 <959a843d-f579-4aa7-8299-c6e9c5d03812@arm.com>
 <awB57BlYzicAJzqr@arm.com>
 <a979ee95-5cbb-44f9-b6c2-b86a0a350abb@arm.com>
 <ayKlLfTTNqEuKocJ@arm.com>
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
In-Reply-To: <ayKlLfTTNqEuKocJ@arm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: ZZM3LA9C_zQjyRyWbpxoh_8zeVX2EWI_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfX4IBn92jULYci
 9t1uxrnwzmp4S5wSM6699uFP74I1fNWGhYbGkzpJo7+eWtYoMzUZHGI0XaW4IWyNZ2juW7g6+XN
 d9JEstNy5S5+icvpl0Zt/rr2/4BWpr8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfXyi/GwpdNedMm
 U97Twbougw1lh6NYIaoHEmQEKmySQQHRQM7SpPCoPv4caaqIn1NwbirmfvcnlCE0m06VYICiDfP
 CgkcoMldo3f0CRrDRp5F0yM2Co0ryTiKYHFIjWEQYEI5QwnOTPWGKxUs5R5Uu21BKN5u0j8TWC/
 QDh2d4WsJBF2tRFuqXw2KlSFCQ6H/eF5YkZ+kVmQOG5tYtFlmEtkFrsNISj4sZSaAacuiekklwV
 C9N+rzvNnIikDQEF10+5jtJpWH8a6nELsUKFwUYzWoOfqLB/clmA9rhoKvu/hPGoT2uXeVANgUx
 X9U9tRwRKSQkUYypie/zTSR/Pv3c/tn3Rw1SwKGa3oTygcl9rql/gGEp1jmtFgIJmyl726O6liI
 9zbwZe0OZTFkh5bUrVQkntXE14+jcODd2PTMBQHhVCIE+yNfO3L4xbDN8T8K49doCuZrINu0s6o
 B3kcrbgSd6//q/I0K1g==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b22aab5 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=RPAguUmqI05RnhZpHS0A:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: ZZM3LA9C_zQjyRyWbpxoh_8zeVX2EWI_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160059

On Wed, Dec 16, 2026 at 02:50:21PM +0000, Catalin Marinas wrote:
> > > Anyway, that's not my code, so if the mm folk are happy, please go ahead
> > > with the generic series. I may wait enabling it on arm64 until the
> > > opaque pte type discussion is settled.
> > 
> > The arm64 is going to be the first user and then others would follow. Generic
> > side maintainers are happy with the current step by step approach but they
> > want the arch user first. We are in a deadlock right now.
> 
> I don't think we are. s390 seems to be going ahead with this and it
> doesn't depend on the arm64 patches.

Yes, we could be the first user.

Thanks!

> Catalin
