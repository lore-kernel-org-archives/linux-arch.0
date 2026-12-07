Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658597;
	b=3YTe4rcY5STg0+gPDKsSoJIDcYUwaoYwZwva9yM5nxF27TVm6ha4N8aDmqPCT0dp+bqz
	 ZAohUDYTWEMUjYqfKwEgObOmnj7SLOzNg8C5yUw9FUJZvDGF6fVqW3uWt8FPwp1IqZAit
	 tqKwMBiADmdFJUq4yb6sfSIlK8GVsHgVnCSq9Q1Bc+PVv8GMTm051vc3SckFNKcP1VaQ2
	 TSGgJiVgNrLUUZAvgDEVdvgYMxCqY/sLY3Imv1OSWgwV7LyVeRJ0ptOHLhMXII6Nxbk6Y
	 dsUDJWckaY7CoNmFe0LahbFH+hqfbJ8CZ4aUvzGSqEDxWi0qwCiTY6oFrTkers4pvGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658597;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZwphXG+lMY0nXpyLt84+IPz/lrIJhRBk5W7Me409zUY=;
	b=RxxdXPl2R/blW4wdbT3g8VoGxWZg7LoLrHBxI3ZzZE7kvH6W0tI+uqJHdXljdxJ3TW0Y
	 lywNJOSw0ZmwG6slDL89d8zndw1mkeM5Iunfq5PaXtizea16YrRMFHs/t6fWzsgDkDWJd
	 rzv0f0jtl04ltvfpRYRBnEZe7ozGyrTMSrnpZ5bWUgogh38gwDlQSJfAAt+QqAnaec3Uh
	 +nQkZvLFE8sbQDUKyLixz125ncE6imDE7L7Dfk4Qvdvcj5B2PBWaeUDB7iSvudMehnDfM
	 /WPuKLWxfrq2g1QP1f1m/aRa8I/3LUNF0mWuG+q4lEtMPYZX+tE7fE1R1mTkPqP4LVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AyZZM6Vd;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10928606A31D;
	Mon,  7 Dec 2026 15:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10928606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AyZZM6Vd
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FUcRw2536822;
	Mon, 7 Dec 2026 15:49:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=ZwphXG+lMY0nXpyLt84+IPz/lrIJhR
	Bk5W7Me409zUY=; b=AyZZM6VdTxWvI1Q1zdZaXjnntisAusb0XdrLPO++mV35xY
	WKZSLow167f89LP5F3IBmSeVokLRn/UBS3/3wz3wcUuFxj8zi6tpMipvdb9+ieZb
	QRgLBET2M3euQ4EC5qb+KcMSAyHSCMsWzsE7F/g6nG7NG6evwVtCfE/Q/z/0PUKW
	BG7aWWlaFVGA5np8mZt3Gda1NO9esxfcGceTwLOn5MQVrhD7ekAW1eht/PueQwGQ
	u5ucjRNMbvXhbBYzIKH8e7stlREhUVTbNkuhXF1rvdsGy0rg7LIBFNNr7VSU5CtW
	LeptqAnBlcmGLnbGgWzjgJsbH1NuGalmh8FxxArQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s1frp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:49:18 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FYKtF1982968;
	Mon, 7 Dec 2026 15:49:18 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavnxyu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:49:18 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7FnHMb31130160
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:49:17 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F420B58052;
	Mon,  7 Dec 2026 15:49:16 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6685E5805A;
	Mon,  7 Dec 2026 15:49:11 +0000 (GMT)
Received: from osiris (unknown [9.87.150.138])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 15:49:11 +0000 (GMT)
Date: Mon, 7 Dec 2026 16:49:05 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, linux-mm@kvack.org,
        Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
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
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <20261207154905.27838Ecc-hca@linux.ibm.com>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
 <20261203104925.77590A0b-hca@linux.ibm.com>
 <axF9BESVLl_aMnLm@kernel.org>
 <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
 <axasUJOknSdOWZfc@kernel.org>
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
In-Reply-To: <axasUJOknSdOWZfc@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b16d57f cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=WvPB427MvLEKnGw25_YA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: UQ4jd3J9oLDq-_mt10TX8-MNWeBrR_J5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfXwOgN7H52hPjB
 Vi87ruG3FHMP//xd7+F+0F156TbIhLKV1yXlF4yGhWJmj05tAz2qFJuOgZttMi8drEqLOoWux2u
 YuooQsjMrWq3fbi+X9BslrpdVTIU7AJWGQTRVYbFt+F+r6dnLOdh3sduzj+8ouTBrarQWTl9VlM
 wWs8Zv/ahdzUFGGJ5w5adBmvd8+cI99j6efHtF6/0mRzCBPGWxhB2c3cOvU7/agwsmI8jeHxIrG
 +9ksxjHuiZRzKax4r9vXqv6T4XxIPYRe+SwBUZDm0X5XOjFzjI7zF01Ff8OLbSL3GDp3Z2/MyDO
 9b+Jr+z5KsS04GpTZMz6YTPHMHCZnr4rTtfCr7EcFWRkGggIsaMwheRBr6joM4tTVB3RHINoeKM
 AlOU4jcfDF784VaHvJsMhVoGfqtPN+yxu9go658C4qVkgsOqGYPf3FUZxFAJlA+8E8lSHXFaaB5
 UspnbF1SwS/TSV0+c7g==
X-Proofpoint-ORIG-GUID: HHwq3ROejxvb8_O10jb1_7-hHstY7LlS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX5Pxls9VQxhlv
 I4+cjAJ8Krmq6sPTFhjX+hG2JPS+cGhpzx8OGCw5mct1bT+9777iRyEoQVgbopQoSc2NGBwD/d7
 sGcPUEkyy56Kecp9iqI1xeo6ZJyesoQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051

On Mon, Dec 07, 2026 at 02:53:36PM +0200, Mike Rapoport wrote:
> On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:
> > RISCV names it set_memory_rw_nx() not set_memory_rwnx().
> 
> True, but the essence is the same :)
> And I like RISCV name better.

s390 would have named it also set_memory_rw_nx() iff set_memory_rox()
would have been named set_memory_ro_x().

But maybe it is only me who sees some inconsisteny here :)
