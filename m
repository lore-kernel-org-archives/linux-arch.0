Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796752562;
	b=jq5hPfECjmpy8KBQJCbeqP6cPDm5hM2kkojW0c+Vm0QCtLPK2T+4gwakP1ed/Gn8qRJg
	 za8erB7Bu0V/8CN24NuBgA6Z/stiQNptpYvDU7A9B+FxRpa7QqEeyM7XmOoY62fyJC7tO
	 C77JxN/R2aBE+b6N4Gyjr9TyeAY78nrAV8VMnd+k0937Q3YdP5Hc0EawswCHOItm3u0n7
	 NcZI5k1bolXViiuVF2lbg35lFkAjAROPrN3I8i3wx9zC/DBrGHHSoZji6GvVvm9iBtAPA
	 a2U+H0FdeLK1f+dxYdtzs55tAoTVxgPMJQpu65uEkajMhTBjSm6cPmr5jjFm0eIVXbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID;
	bh=0f/UbjLuwGXPoTj7PQ5pRVo7HWIToK6Po12qriOHCs4=;
	b=aqFj5TdrvGsbur5lI49u3tQHtNCjacfionR7W/+82z86VAvpxiuX9cvR0wNaMWeULUqE
	 jhKD7HjCMl6VDdyefuGTUCsZD/F7ULQZzrls0GOxs1wxf9uLri651iEY9aCBWj7yBPic8
	 bT/lZGlCb8fFeAY0lDbWG/KOPFKNERbslGL7KEm/a9YHSNjhTTYH+e9njlmBbXDoyc2Sb
	 85os06JuOkn8RqSYWNQO00THnhby+X+MBzzBZ/Vr7GXRgAjhJtW3+WafVhkO7U+/NVX4o
	 l1UBfD50Dh8CU1mdF7b+VUH/vEey6gS4rc9gjWsWTM6RMikSQXuD9ZoOsLfHH1S37mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=K3GeRKpX;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Km7An8gk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DCC0606A31D;
	Tue,  8 Dec 2026 17:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DCC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=K3GeRKpX;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Km7An8gk
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8C6XXd994210;
	Tue, 8 Dec 2026 17:55:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=corp-2026-11-19; bh=0f/UbjLuwGXPoTj7PQ
	5pRVo7HWIToK6Po12qriOHCs4=; b=K3GeRKpXGf0XUfQ7DOl/2is/CcrlGfC+yG
	mnYmJNbwi5xuwXJvLV6hCvPlk6r3swMqp/WADKr328J3xen8MwDkT3trGSsFS5yt
	+T/1Gzrb7gN0PmhEKCzStkkk5V2qC7QqaznChpfM/iCtJmpo5d37lFTYQkywIXFU
	FoAdAqJSjWz3erCo+s4meAIGGiWEIRpgDZ4aXS3exd/HmQ1Fp4b+1p42fhsgu/hs
	IAb+NaWDUxfKH1AwBoA/hrEYcG0fc8E+B4/uyKq422YtDWDM35ofMUlY/rW7v9/5
	gPalSm5umYumPTOLQgCCKFZ0viOYbm8wrZk34Tv+vX4S7iq7ti2A==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jca7qw3na-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Tue, 08 Dec 2026 17:55:19 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HKDQR3748334;
	Tue, 8 Dec 2026 17:55:19 GMT
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012014.outbound.protection.outlook.com [40.107.200.14])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jemrw52pf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Tue, 08 Dec 2026 17:55:19 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PQDdBY/cNOr2z59E6VS1oVG8QhxJi3+uzBjhw+tvGRey+07zOwqRVgPPGpsm/V4r1SpCSz192q2fjyhV2NPr4D6uCN+OybOybuZG2rOUIZYUhgC3hZEcPP/bjY7/931+pLaNcjSIlOy/HG6oZD0plt9CJdRQRj84A3fN2wcOFceHZxlKDVMCA13JdY2e8N2TC1LdMXUdt0/qAzlsoe8P7Ab+CkUJ9IUyGv6q5hlc71q/ccOArJprYkf/NcCHA9MgIKU8f1OQc7IZ44LW5GSnDk4G5Dn0qmWsjpxyvadIL/i004BIr4WjuxA/3LvMZjFfo4ainC0VjJ/hfFzxcMVu6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0f/UbjLuwGXPoTj7PQ5pRVo7HWIToK6Po12qriOHCs4=;
 b=If93T+mC4sPeam9ZaoIYvoqpv0Ig/L+opsrP/NiHlhmlSUA+Q06+Grp56u3wae2qtAby6r9P5QYduaAzRfisVk4fvmEpOcpPeSwdkC0SrpM8Nz5qe+MKVYaFTUno379t2z/j0MdHqAmmn2SSr7iDgzceGh6eq3WYE1SmipcTV/xlEKqp4guQRpKNsLE9W3FqVot869S8dLFrCzexrSXAsnXkLPon0M3CSrmrsixPrgeaYSDof27FKQNOya+kputl40LHgKSOdlfuANJxOqrAO46ActgniN493e0BFZEaxaXt8Nw5bV8Qw2XZT3lwIfF40rFkuEGNwQpW1zXN4wHHXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0f/UbjLuwGXPoTj7PQ5pRVo7HWIToK6Po12qriOHCs4=;
 b=Km7An8gknp8fMvekNQQwHS39lSYwIv/mZsw/UGi0l47okuT1tQrovGadyEZvd5P4H9o+HrEZxK1RfTSZULwB1Js6yQlVc9YfDEEoAbpe2PtXLRcv0ZSENFAmVTQesPFFE2aEDv61L/xK16ZRkb53AsWXsPLmSvUa2WAJEwClBWw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by PH0PR10MB5660.namprd10.prod.outlook.com (2603:10b6:510:ff::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:55:12 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:55:11 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
        linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-modules@vger.kernel.org
Cc: Aaron Tomlin <atomlin@atomlin.com>,
        Andrew Morton
 <akpm@linux-foundation.org>,
        Andrii Nakryiko <andrii@kernel.org>, Arnd
 Bergmann <arnd@arndb.de>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Daniel
 Gomez <da.gomez@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Emil
 Tsalapatis <emil@etsalapatis.com>,
        Ihor
 Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Jonathan
 Corbet <corbet@lwn.net>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Luis
 Chamberlain <mcgrof@kernel.org>,
        Martin KaFai
 Lau <martin.lau@linux.dev>,
        Nathan Chancellor <nathan@kernel.org>,
        Nicolas
 Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>,
        Randy Dunlap
 <rdunlap@infradead.org>,
        Sami Tolvanen <samitolvanen@google.com>,
        Shuah
 Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
        Song Liu
 <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
In-Reply-To: <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
Date: Tue, 08 Dec 2026 09:55:08 -0800
Message-ID: <87pkvb4pz7.fsf@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: PH7P221CA0006.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:32a::19) To SN6PR10MB2557.namprd10.prod.outlook.com
 (2603:10b6:805:3f::22)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|PH0PR10MB5660:EE_
X-MS-Office365-Filtering-Correlation-Id: 3aafc338-fcbb-4261-edf5-08df555467af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|7416014|23010399003|366016|5023799004|4143699003|6133799003|22082099003|18002099003|3023799007|261021121427099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261009223027099003|261022075727099003|261022105027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	+ijGSU0Fx6ZCUZpKcRrwsX6vRoHunihqiMQzOagE08tjLrOLUtbn6Rx0CyUEDnDjrJ8BfDG3eoVZcZMoBIVE0CoWYrqnYSd0DP8IDt0Q9DoL7ovObCINlunl0CQRmGK4AAi9Q4wl1CXpvHPX/chcgvT2qJRZ7tpPlHsjzCYvPByQHVhyEOWEBqOjCdipfxlZa7lF6hiMH0DtvJ9XXXaxCZ6JAkO5+3pKc+j4dsGtRrvmV8/kYX7GgWaSoeJKPqMlJR0CAK7k+20D0Gz3tym8CsVEiknjpiP5jJ+F64Rkh8NNW3S2fLLL0ojUqoBYrnDZZs+RwKFYw0FbScjBNbNJzAsbkC6PypwRstso2Ol7hz47tfMmYgUBAHt3QJlIjOcA3V3wRhurWF3DEYF9CanF1aqlDOqSSPGtYUO65sG4xw3LVjQatv3PB6ZHNT8IY9Ysay8q/mw0u3PH6qIzcMmoEJlQLLJYaTXrShAsZajOiWwoZM5t6WGqycN1SskBIT4fJEWAXBVxof4cmzgjURl/5Xbriudh5MelABrTLwfN+aMfh2tavDTFe1vUYANQ2r69MsljeOuqNdpHJGsxtttaRWriLNdGptofsxSx6www093qw2JRTXNutNHMyOb/h4k8TjFDSGQBS6M8yicdeizkHT0zQwCOztxPk4YwJC8U5oI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(23010399003)(366016)(5023799004)(4143699003)(6133799003)(22082099003)(18002099003)(3023799007)(261021121427099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(261022075727099003)(261022105027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?MfUPXYyzMtN7Xy1voEIfQ8XayjpHWSVY95JbeRfU1Q0JctG8jg1ZV5dK+niU?=
 =?us-ascii?Q?HeyBCmeg4x+A5ELpLMjrG0G7xvKw3EgWJsemJYWD3KLyeH7MZ3Jh75VAEPlB?=
 =?us-ascii?Q?+k08eOrh372Gcz21TbpzD4Z8q8AUK/aFaAiqosRaT108Ln3O+yRc6kylaA2J?=
 =?us-ascii?Q?9c2gjOG2CqoVsL5D9hZ6HSO4Mp0WgqrrJTmoegn9BCEfcfGpQowMivlQFgLs?=
 =?us-ascii?Q?lMEJRyd4m5roTTle5iAK+Lgvxv7YYQLVT2KRUr4ZYkKWk3f85BLkUcBcQA+G?=
 =?us-ascii?Q?DIbT1Ll693ClOS/26Wsu86f1/Wkm+yVgawk/0YHAmssWOL0YypTeqoz92CF7?=
 =?us-ascii?Q?Ep7cnP4z3qHeByDsfdJ64uoj+R8Xh94GCXVuvlejRFSvm9Dab8ULK2g8+j04?=
 =?us-ascii?Q?mv5ycQBI5aSgWNTXlXdtH0pHsvkGfJn4JyGXq4Cy8/96BRYCxn5iErCG1+2e?=
 =?us-ascii?Q?ocJdpJAepn+YSLU3z9IwEB4EPzwL7MiBoxS8ivUfSZz/W5HUjFbGSAVzNjWR?=
 =?us-ascii?Q?loUolkted9jE+z54B338YlCvqolXrGcNUbaCe8jBSZzDGPHjZ93/uTgdau8E?=
 =?us-ascii?Q?cgqP55JDY3sEfo0AbVNE1WJv+PTUfZWs6jvwTJdy+xg5b6Xjo+dAdrOSanu+?=
 =?us-ascii?Q?SbRvyyg5xhyjQyudP3iTLTFkEcCG2ROC1cK6r5X76F4UsZBWN+/dFpj2ejmL?=
 =?us-ascii?Q?LRzS9nyQqWtGveR9pZFm+Z3npBTu5S+Nj7HxTyHVwjIxGe04u4tSo60oWASo?=
 =?us-ascii?Q?aL1QpPIYl9bOhBf2JlP1AbXq1jEf4J4VeB7rZyfQ5SE2ANVEL+L0ijJmxyKS?=
 =?us-ascii?Q?ozYVBHziimSf33jAh/WAvrEfTupaOApnVN/p0Ra62pZafSuSixT5VIYauZ0k?=
 =?us-ascii?Q?6FtOnWXi8yurZnMC/S7/jaYdMkrt6e++C+sA4rH7uE+K7GNH072FhyNGK2S1?=
 =?us-ascii?Q?xJum2Sz38i2X/auCgynmToZE1BGv1QKChMu4WQowREG3Re14l92WXrU6sim+?=
 =?us-ascii?Q?gdn+dvGFWZCFulLyCfLZqOcZlBgkzHaSb/y1ICQyroGPJPcpGUtFqf/3qufV?=
 =?us-ascii?Q?Jvc6lSEaoC9iOKDpHgQwpczQmtYXvNS+SqABTm/HowiVzHIU7NMyu9rDGPU8?=
 =?us-ascii?Q?Gin0R4ireLFv/aTjkPD3KcBc2Lq/ajdTQCeycypMoDT8RO0TEHlna/5+iZ/2?=
 =?us-ascii?Q?O5MzHpnE2yhjA4MduH9ZIo6h0RB104I7LO2lgnwoiCCA8N00fdUIx15LiEIS?=
 =?us-ascii?Q?Vu2QRcdvlDJ6fjgPi573X6bcxguU6eb1S3Cj4Lo1+T3MoGT1Go5WAFTC858K?=
 =?us-ascii?Q?fqiBI0m7WMvJslHGKyH+ZMQpD9R9gQsulhLnvbHoHt4GC3QONkFCSSeJzDFI?=
 =?us-ascii?Q?xCS2NABYlZ+z6WoxDAkmR9dR8rEZQBhlt6lVAPUq4Ui18GQl2WkPqRwXHs/8?=
 =?us-ascii?Q?xwQR/sQyCs7IVVsNpRrWQfHjOwiPhGRUUHwefA92mOIz1WKMZ4Smt3eM1Ago?=
 =?us-ascii?Q?KYadsMR4UJuqrWNdlSc/FQHST+5S+jP2UBYYWgVwBYW0sAOTM4nOWDOhYLjT?=
 =?us-ascii?Q?sAv9Il3Ql+660RZDokjy9xyWAC2SD6FhBmKtBT0OR1fbBE1YvlfcVF/22AXy?=
 =?us-ascii?Q?PWRcAAMl2MZjrHH/v2ig8SF+cn64FSg5vZ9Df9pqIP//ue20N9I4vnve7xa/?=
 =?us-ascii?Q?Sq5+a5PPviJEPD1CoCiOL83b3jpiuGNxkCQBX+Qjgha6NN84cywofAXRn/uw?=
 =?us-ascii?Q?cEEzki2fOwiodp4swR6Vu0FT7q0i7ws=3D?=
X-Exchange-RoutingPolicyChecked:
	OhoQm8rIBFjxNUfUozcNLA0C57BrB5h0Bsl234JZzuTkZItj7RfQrvmLsZ4XYuMgvqC6WZdBdM7Rln0pHA0AOJAVfOyRRlX/iWnRkvKL9M6vRaVQCeecYANoWSE7H8RHZSsP+Vvw87CBUgz38d3SMDNQt2TO+4y+FSvn2ZKr6BzRsHjFhOgkp33MKLAROYJWm3Ys08HeMrY5AL1eJ6zenWAfxHamd2kZ5noZNc+eNRxw1xXRpP1Qij/DDdUUOK/3lGDrS9RuuU9JhfILv9IgNBvFke10qjqFtgaT1CaqpU71Cex0TUIuH/oMAZZW3oz2Hr7A0sOcKqmtxMd0p1jY4Q==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	H46hOPiidLfB7JcvBNwk+kfasLq44uPpEJgqscCTbpVFFrUAALnbKRrkGkDkDNeNC5UPmiZ21svijIHgedgpsr6DklVGOok6pg4hkTUkc6KzOJrdGR1GSy84ionKLncRQtaTsoxV1JQVoPTBO2RoQ4F9oGXOfLGINi3Zg20y9hwNesePAtaNnDKCKyi+7shXjCWich8qOVIx4VdQAxlX0/2PxeMt2BxOlVey255eVQeAFuZa58TMiBzm3JrQBOV64dFwKUblmSfFs09C18LdIQOBQwfQf9Pcq6K/mQSk2F7goV4xAt0SUT3rTFWE36iy5TSr202iYiRPwrBSmUU7gEbSpIMd9rv10a4iPqwC8q6UO0oQ3LoYRlYdYI8YBw30qkxT2b+BsVjdz0VcR2AnCGhey1acGh8OtoEPxqvLJSh4DsANKGONvX1B6a3Aal21AnPehE/Uon4S2jWV9EPN8sZ6+z4/+fyyempN+vNg6fFzkfgxVkN8szL/5LMvDADm1yH9R1odD+3vlVZG54kBlns75zcZIDYCbGRJSuC/gDUaxYSTmLMkUMlO462tlDMPzexgpg7F0o6nE0PrBQq3M+oPmm+9M2fpG1H7pyLd0TY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3aafc338-fcbb-4261-edf5-08df555467af
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:55:11.7942
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U7fBBNZ1znrRp956GUMXlQxngBz/TINtE+s0EzgNsFSgvS+ND0N9fQQ8nFWC6HobnbxPY7O29WObf3n2i+Qe7TFFqVGGpS9MOHAPcIKY4Ko=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5660
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 mlxlogscore=999 mlxscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612080064
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NCBTYWx0ZWRfX6gIqKorEEH9V
 EY8LKCRc8myCa1JsLfGQu756CTetBrZcM3aM/6ZelW+QOuGm0T/fVf1SSPXxHcUtSVYsR7gY655
 VkW99REBIn6Rq0S7gs+9GPE34kEflC4Fp7Ryvk4eg120eIA08NnkKaRmDWf8Bjyq3eT4/8bhP+2
 1nrz9w7z+yh6dFdbeCSmlRP7mqNK6oRWKTzjOSx1tap4chrtt6bCLMSACeMNt1mwYH7KZO9ZQkS
 ypBO8R7VvG/TbrjIfnU2j63kuQldHqkNbA798rFXRvtI9mVx543uX0wcj93p3cYHMtpucK4AX9a
 4GiyStYzVFbg/EkFsE45V9ecEcZXJHfdDmTX1VYP17y8P3M0Mn0vCF+XIrXcnODUkJ36G3WsO/w
 Wlmu0G2XcW/hoBjzJwyojFdh4unp7hyv5ZSZYdtVZ7kBXpKCebI4eqtxbbcEneZ4Ht2yo8dBu9p
 rddGYm7rAwcO9XVhNo3m9VxMSQryiUUCexwBMxPg=
X-Proofpoint-ORIG-GUID: e9YuPQc3_Dhx94XlE-Ln-yTxW6Eyt6iq
X-Authority-Analysis: v=2.4 cv=V6zoQuni c=1 sm=1 tr=0 ts=6b184487 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=3I1J8UUJPc9JN9BFgKH3:22 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8
 a=3ximHrpOVyosAVjBrOQA:9 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:12101
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NCBTYWx0ZWRfX9z/UznK4Pos5
 gOhj6g2SjNTiL8Ti173MxU3bhNL7GhSoP36ssUc4q454HGjE6hJISr9WR1PWH2hT2SZZkzhpZcC
 Oh/FaWOJpsD/EBKZRKWOY1U3uaWywqqTkfj9kk9bRqQ0Ia4lcmZ+
X-Proofpoint-GUID: e9YuPQc3_Dhx94XlE-Ln-yTxW6Eyt6iq

Hi Alexei,
Thanks for taking a look so quickly.

"Alexei Starovoitov" <alexei.starovoitov@gmail.com> writes:
> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
>> Since this extra BTF data is not expected to be frequently used, we need
>> a way to have it enabled without costing much system memory. We use the
>> same tristate approach as was introduced for BTF inline call site info:
>> a new "vmlinux.global" sysfs file is created. The data itself can be
>> built-in, or built as a module which is loaded on demand.
>
> Let's put the VARs into .BTF.inline instead.
> vmlinux.inline is loaded on demand already.
> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
> The kernel code doesn't change, and the next kind of debug info can go
> there too.

That seems reasonable. I agree there's a cost to adding each new sysfs
file (especially per-module).

It is disappointing to lump it in with the vmlinux.inline data, since
users lose out on the fine-grained control over which data they keep in
memory. Put bluntly, it's a harder sell to dedicate 13 MiB than it is 2
MiB.

But so long distros are willing to set it to =m, then I suppose that's
fine. Drgn can even load the data from the module file on-disk to avoid
consuming the memory. Incidentially, in testing I noticed that Fedora
rawhide enabled DEBUG_INFO_BTF_INLINE=y, which surprised me. I wonder if
they will keep it that way?

> Also drop DATASECs. kallsyms has the addresses.
> Without the offsets there is nothing to dedup, nothing overlaps, and
> kallsyms can stay where it is.

This is what CTF does in Oracle UEK: it maps variable name to type, but
not memory location. We use kallsyms to lookup the location.  It's...
totally workable, and I'd be happy enough if that was the way forward.
For a debugger, it's ugly and a hack. But then again, debugging with
BTF, kallsyms, and ORC was already an ugly hack!

I chose to implement DATASECs because they did add some value:

* They provide a mechanism to distinguish between multiple same-named
  variables (e.g. from different CUs). Even if a two same-name VARs are
  both in ".data", their btf_var_secinfo entries distinguish which type
  applies to which memory location. This ensures that the debugger never
  confuses the two variables' types. (Though without a mechanism to
  associate one definition with a CU filename... users don't really see
  much benefit, because they can't specify WHICH variable by that name
  they want.)

* Knowing the datasec for certain variables helps understand how to
  handle them. EG percpu variables, initdata. In practice, this isn't
  really a huge deal though.

That said, the trade-off of that small value vs the added complexity is
not worth it, you're right. And I don't think I had considered that we
could just filter out the DATASECs in resolve_btfids, so this change
wouldn't even require a pahole update.

> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
> The name .inline doesn't fit then. It's new in 7.4, so it can still be
> renamed. The diff doesn't do that.

I can come back with a pared down version of the series according to
your feedback. It shouldn't take long. The main complexity will be in
updating my drgn code to handle the different BTF data.

Thanks,
Stephen

> It replaces the whole series:
>
> diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
> index 1d35a99..caad9e7 100644
> --- a/lib/Kconfig.debug
> +++ b/lib/Kconfig.debug
> @@ -430,7 +430,7 @@ config DEBUG_INFO_BTF_MODULES
>  	  Generate compact split BTF type information for kernel modules.
>  
>  config DEBUG_INFO_BTF_INLINE
> -	tristate "Provide information about inline sites in BTF"
> +	tristate "Provide information about inline sites and variables in BTF"
>  	default n
>  	depends on DEBUG_INFO_BTF && PAHOLE_HAS_INLINE && SYSFS
>  	select DEBUG_INFO_BTF_MODULES if MODULES
> @@ -439,7 +439,7 @@ config DEBUG_INFO_BTF_INLINE
>  	  These sections contain split BTF relative to the kernel or module BTF
>  	  and are made available in /sys/kernel/btf with a ".inline" suffix.
>  	  The information describes inline locations and how to retrieve their
> -	  associated parameters.
> +	  associated parameters. It also has the types of global variables.
>  
>  config MODULE_ALLOW_BTF_MISMATCH
>  	bool "Allow loading modules with non-matching BTF type info"
> diff --git a/scripts/Makefile.btf b/scripts/Makefile.btf
> index 8cd8c88..7c2513a 100644
> --- a/scripts/Makefile.btf
> +++ b/scripts/Makefile.btf
> @@ -24,7 +24,7 @@ pahole-flags-y						+= --lang_exclude=rust
>  
>  btf-inline := $(CONFIG_DEBUG_INFO_BTF_INLINE)
>  ifneq ($(btf-inline),)
> -btf-inline-feat := inline
> +btf-inline-feat := inline,global_var
>  pahole-flags-$(call test-ge, $(pahole-ver), 132) += --btf_features=$(btf-inline-feat)
>  endif
>  
> diff --git a/tools/bpf/resolve_btfids/btf_colors.c b/tools/bpf/resolve_btfids/btf_colors.c
> index 5d307d7..5f61d27 100644
> --- a/tools/bpf/resolve_btfids/btf_colors.c
> +++ b/tools/bpf/resolve_btfids/btf_colors.c
> @@ -126,6 +126,9 @@ int btf_split_by_color(struct btf *src, const __u8 *colors,
>  	for (i = start_id; i < type_cnt; i++) {
>  		if (colors[i] != BTF_COLOR_LOC)
>  			continue;
> +		/* VARs are enough, kallsyms has the addresses */
> +		if (btf_is_datasec(btf__type_by_id(src, i)))
> +			continue;
>  		err = btf__add_type(inline_btf, src, btf__type_by_id(src, i));
>  		if (err < 0)
>  			goto out;
> diff --git a/tools/bpf/resolve_btfids/main.c b/tools/bpf/resolve_btfids/main.c
> index 919b301..1ea5671 100644
> --- a/tools/bpf/resolve_btfids/main.c
> +++ b/tools/bpf/resolve_btfids/main.c
> @@ -1787,7 +1787,12 @@ static bool keep_in_base_btf(struct object *obj, const struct btf_type *t)
>  	case BTF_KIND_LOC_PARAM:
>  	case BTF_KIND_LOC_PROTO:
>  	case BTF_KIND_LOCSEC:
> +	case BTF_KIND_VAR:
>  		return false;
> +	case BTF_KIND_DATASEC:
> +		/* The verifier needs percpu variables only */
> +		name = btf__name_by_offset(obj->btf, t->name_off);
> +		return !strcmp(name, ".data..percpu");
>  	default:
>  		/*
>  		 * Ordinary types stay in base btf even if only inline records use them.
> @@ -1809,11 +1814,12 @@ static int color_btf(struct object *obj, __u8 *colors)
>  	worklist = malloc((type_cnt - start_id ?: 1) * sizeof(*worklist));
>  	if (!worklist)
>  		return -ENOMEM;
> -	/* First, mark all types reachable from LOC BTF entries. */
> +	/* First, mark all types reachable from LOC BTF entries and variables. */
>  	for (i = start_id; i < type_cnt; i++) {
>  		const struct btf_type *t = btf__type_by_id(btf, i);
>  
> -		if (!btf_is_locsec(t) && !btf_is_loc_proto(t) && !btf_is_loc_param(t))
> +		if (!btf_is_locsec(t) && !btf_is_loc_proto(t) && !btf_is_loc_param(t) &&
> +		    !btf_is_var(t) && !btf_is_datasec(t))
>  			continue;
>  		btf_mark_reachable(btf, i, BTF_COLOR_LOC, colors, worklist);
>  	}
>
> pw-bot: cr
