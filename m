Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324902;
	b=g1Uj8eOXOrT9RLYnrUCqxbvnB2zQ8HSc7bihNDDsiGxYlNZx3ntqS5Sa75kT2+Im+bh6
	 v4NO6ax5ywt4kGVoqNbg8HUVjw48p5szMN6Ob8W6YuIaGCfVtGQ0XoBmEC3Hpe0yjqVa7
	 qloeyd0OeNCucM0+sP1d+jsEyr6dflEI7yReeTAzqlUt+vd72Uw5j4p/EXHIo0mdIcrXE
	 uOED50cjeWNNvbVW+ANDHaVuEgwJwXXkxOvRiAOA02d41cEM3ijbz2EjC5+UEuLqQhP3e
	 ZYUSp4+BLTVDGuc8YXp1eUylALT2uLMlndJHW0U68wgxPkgsAA7Rn3YpfLSCuHZ6+rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324902;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y35j3teAxnmfSyA+25UEXyYCOb6l/I+JgQgjTJv6+J0=;
	b=w3pcMI2LIz37xkNfdbOCaYeazk28j0VFKTc9wtNn7Ze3kpRE6baH19izzyxIhtLGmuGq
	 PggHMi/NPhSFc9KOxxU09OwrYxuhjdRadkLBfW+uGFKsjvOvDnB4DA3U/u6JB3dNbbZur
	 MJ5BswivTkUN5mXsI+CQ4Ln1Nldu0lVwv4ds41SOZzMW38Q2UhTF8tHZvHjrPdGDLU5Jl
	 ep+j1HjGGJJnNypoZem7FKdZxa9s+rmFWQdu+jOgIBtXetqAtyYc7z9qiT+/JC89c8B8b
	 Tp641zo+bDpIwJzaPR0jxnGMTpcU7yb3O970Woq70Qhe5xvu3Ht4BV69JdMHB3J/4ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OCyaqjhW;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E6D606A31D;
	Tue, 15 Dec 2026 08:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60E6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OCyaqjhW
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UBdn1815579;
	Tue, 15 Dec 2026 08:54:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Y35j3t
	eAxnmfSyA+25UEXyYCOb6l/I+JgQgjTJv6+J0=; b=OCyaqjhW05p5WznHc59tbh
	FJVcb0pB7uwlQQafJFY4AZEuis5k8FcAGodReUgx4oKXUpsoXYW9DQMZlQZGje+a
	SFAtaAwlJ+J01/ymwvkH3bgsXHb5590HMhmFzFZ5+xIfChuW1GP2d80RLcmZj6kQ
	DAynhMtxSJ5IoMXBz9B8KqSzj2In94QgOYDo1MgaL110vnFxUtxBj9+8daLZMkUw
	gREpabugN50S7knpu3fLtdDKhaquDahuVSw58Nv0gnQY33BPVZfSxCnVMdLTlhtF
	4yexjyYVoP4qWVQnj+MxQBSk4E8aIMw7dsNLDnsQi6zWd+ksu0hAFEjLkysZ9lSg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemecmp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 08:54:20 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF86O3R1867331;
	Tue, 15 Dec 2026 08:54:19 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ygd53-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 08:54:19 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BF8sI5T8061364
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 08:54:18 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F064F5805D;
	Tue, 15 Dec 2026 08:54:17 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8F9215805A;
	Tue, 15 Dec 2026 08:54:11 +0000 (GMT)
Received: from [9.68.10.25] (unknown [9.68.10.25])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 08:54:11 +0000 (GMT)
Message-ID: <cf578bf2-672f-4e60-93dd-a4b59343d1f4@linux.ibm.com>
Date: Tue, 15 Dec 2026 09:54:10 +0100
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v4 06/15] x86: unwind_user: Support Minimal DWARF CFI
 user unwinding
To: Ian Rogers <irogers@google.com>, linux-kernel@vger.kernel.org,
        linux-trace-kernel@vger.kernel.org, acme@kernel.org,
        namhyung@kernel.org, dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org,
        mingo@redhat.com, tglx@kernel.org, bp@alien8.de,
        dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
        catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
        linux-arm-kernel@lists.infradead.org, pjw@kernel.org,
        palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
        linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com,
        agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com,
        linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org,
        shuah@kernel.org, linux-kselftest@vger.kernel.org,
        linux-perf-users@vger.kernel.org, wnliu@google.com
References: <20261214233628.2800829-1-irogers@google.com>
 <20261214233628.2800829-7-irogers@google.com>
Content-Language: en-US
From: Jens Remus <jremus@linux.ibm.com>
Organization: IBM Deutschland Research & Development GmbH
In-Reply-To: <20261214233628.2800829-7-irogers@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX176h9VeMTq6p
 6SaX1nj2+BK6vKukqJxDLBuhedDtkRiDzmzH6LFVscn0+91rQCdQReaCWmxDW6MTvSImssFG8b/
 cTUyykJmiN/+6M5zX6OLtF/vqJ6MBJo=
X-Proofpoint-GUID: anEmqS2gLnxjViRmX1wsqG1bCnS0zeth
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b21003c cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=1XWaLZrsAAAA:8 a=MqONNTMzmT78Hj8QwZMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: ho2K4tVbQemR2IcWsKBSbUPTNFEeHSDI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX9KuJ2xog/++l
 1DehBwiktgnPsJk8zhjY7767A9EldOnvaTaEEA849wLFSmmR3WBV8Ve6fkD436obKxySYqTqJTt
 i+lZlV+rDRXeGiX8wSKVkZN8xLsxifnzOQcaTbfasErgEQvERiCWhRlRIgPP3opaISPa76l4ADf
 u/0/ADWsa9J2ZPrf2x0SueQ6BstRQFE9+OE4zgfaMZqhSvoiI+kvd6tJXKCI2bwZBHx16zTSp/d
 AikBBmTwDqVbtX4eOQOlwncjaiptgDR6+YTiEkdw/Bjxeai7UwBmODRVQz7hr7jdU9rdQk5GW8x
 1ewGvrVyOOXMChJmscqFQbl7H2ULUjg2C3uqbKErG7QVwD1jRRFuna2ubkl53amEnPF/C8X9DZT
 iNAD9f3WkxO2/2ySSHjay1fB59inNvDq7K6+HOn4GF5GSPCwKKhOSy4csboOKQPE/V2FN5lvUAh
 5lpV69z/wnXuK7ZFucg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

Hi Ian,

just as small nit found running b4 shazam to apply your series.

On 12/15/2026 12:36 AM, Ian Rogers wrote:
> Provide unwind_user_cfi_arch() in arch/x86/include/asm/unwind_user.h for
> both 64-bit x86-64 (%rsp=7, %rbp=6, %rip=16) and 32-bit IA-32 compat
> (%esp=4, %ebp=5, %eip=8) user tasks, select HAVE_UNWIND_USER_CFI on
> X86_64, and implement unwind_user_cfi_plt_frame() in
> arch/x86/kernel/stacktrace.c to recognize canonical 64-bit and 32-bit
> .plt0, lazy .plt, CET/IBT .plt and .plt.sec, and .plt.got stubs lacking
> linker-synthesized .eh_frame FDEs (e.g. ld.lld).
> 
> Signed-off-by: Ian Rogers <irogers@google.com>

> diff --git a/arch/x86/kernel/stacktrace.c b/arch/x86/kernel/stacktrace.c

> +int unwind_user_cfi_plt_frame(struct unwind_user_state *state,
> +			      unsigned long vma_start, unsigned long vma_end,
> +			      struct unwind_user_frame *out_frame)
> +{
...

> +	return 0;
> +}
> +#endif /* CONFIG_UNWIND_USER && CONFIG_HAVE_UNWIND_USER_CFI */
> +

Nit: Move the tailing empty line before the #endif.

Regards,
Jens
-- 
Jens Remus
Linux on Z Development (D3303)
jremus@de.ibm.com / jremus@linux.ibm.com

IBM Deutschland Research & Development GmbH; Vorsitzender des Aufsichtsrats: Wolfgang Wendt; Geschäftsführung: David Faller; Sitz der Gesellschaft: Ehningen; Registergericht: Amtsgericht Stuttgart, HRB 243294
IBM Data Privacy Statement: https://www.ibm.com/privacy/

