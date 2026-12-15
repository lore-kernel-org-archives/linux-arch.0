Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797321297;
	b=WDCs+xT+xV90Rzs8o1Y8DCSgwTwUVifwra8exWxpu4wXKzxyo3PBVoBY+RRbC2X/K1Z3
	 Py+zaxweDUm6Fz3wVRq8UzchT3WRPQXaFCeVcIKqdJSf19u9P/qdrWZzYz8xZtQji6nsL
	 +fGeZGm9XAt6O+xD1/hjCRQ9TOYr7qtv5uVtk04rGjCnhLA98fWStlz/FCzGeXOkz6ETm
	 ZgjmZAbtiInoaOMek4WmXsL9IIxpGryskcib6bmW6bMq7neU0MsNzDkTDo91JADWwdilp
	 nEyO/NDO1rdR4Zfa5WVEWyoniP0tGgrsAJQpeQFl71EOIpuoy5I8a6pG4YjGS6yizyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:References:User-agent:From:To:Cc:
	 Subject:In-reply-to:Date:Message-ID:Content-Type:X-ClientProxiedBy:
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID;
	bh=2H2zI6dRcbl65njQWUXMxWNHSnkZWL6UpfdSWs7y5PY=;
	b=1WRL1uR7xPpT+EjI247NwNbO0RtQZxaWtSMuqKBsWk65q9fiSdBwWAhYAT+GFvdAcYH2
	 yiNKrIqqS1M5RNPrjZzjhybYniMxr7uXrTcy9q8Vq87skadAsLi0nGU4Xzy/NKf+UKNay
	 ddj1A6ShXi5WIzc1FT4RJqwG/DSmvISu2y+qqTDlR9D3bc0RbGQz4t9dQzr19smbNGzIu
	 4Y5M32iRVQykCkjexVwJ2GxwazXo9KArq24Kqo/UX+X+FHJ7FszbUt454Yy0qbsf2k1XN
	 a4wEqYMhHPHxrT2O/sMgU/7pdhC6o0cC5tmQOjfiClEm/pQS0rIpmqwcWoMsD3SvXnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=2Dj7bkPK;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=luHi2X4d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F07606A31D;
	Tue, 15 Dec 2026 07:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=2Dj7bkPK;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=luHi2X4d
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3tam31914552;
	Tue, 15 Dec 2026 07:54:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=corp-2026-11-19; bh=2H2zI6dRcbl65njQWU
	XMxWNHSnkZWL6UpfdSWs7y5PY=; b=2Dj7bkPKJ3pSvhHx97Tj9u5RNrkRiafpmT
	dcV0jadnNYbHkjtt16dsyWaZD4eVLL/cqtJfmr6/eWoAx99aLdcOrlggiLHbdnwd
	gTkNlnkidqQUtnXDX38TVOaDkf49yIMEy2w8ztpu/PMDnDcwAfDh8+BkQPpuk2dy
	k2qy4dVInqkh6xL8W4ZxcoJmF1+53FVpgh5lOza/dD4V77nH8Z0VJmtNbjQra5C9
	ZVQ02NKc/SBfGr9O83z1rddGCHKQRdCpUQFVJbI2zhYH1lgv7HPBu2G96YAk8Ysb
	oBjkA1O5jOev+UZn6OHAfeFh5kdjMVMBlOkYT2bR6HfgvHExBAXw==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgypu3e9u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 07:54:09 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7motx568483;
	Tue, 15 Dec 2026 07:54:08 GMT
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012000.outbound.protection.outlook.com [52.101.43.0])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jjusmsff4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Tue, 15 Dec 2026 07:54:08 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YYZuIftQZiDirE0VOO+djjUs9fLTYKJZRCC+TIo99K+6eRSkH9zyz6XXW18siQeHU5/fuQN5STkfP7ajLqsi4Q5IQj+WUpu038Qrw4P8tKoLdjcvTp+IdGgon2eHqZO/uc/jtGJWagm9UHedWg18AgxGS08+Y0OXKNXCdHZ/kwvv9az4MTq+sEf9MV4hHbCI7x24lxNVuyalT2KqldZXpt9f7axuQGrYftC6yoJwpmAkEGooEO/zXS+MFTjQcLSlOhFRWruXIsS+GFvJjg9Ml5aL+GWwcj8mHsZfGAu5AWZt7Kh5ypzSBklXw2o3CH5myt9r3BQUvjT5oGJdTGRZyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2H2zI6dRcbl65njQWUXMxWNHSnkZWL6UpfdSWs7y5PY=;
 b=LUG7ABUyGq2Y5DzgZwqfyHPpsKxbqTnahHjvvZs5smOb2ADV3Yi/mRVcYYgdeAZY7p3bdflOkoVOS5OUqDZdd+j8ADZ99pMpDgTd2iTD8bls2cl9E2ift2fzcnZQ/1fSfI3aRHYnCUdW/mjqe9BcxJgtb0IaR+DBruVa0PwQvzNyje9Lxez260GYntIRnpKu7O5+rZ7nPCksKk04Q3DqSMzG83EmkNU1+ngbCni6G+cRJTktc7CQun4OHzxi0bRWcnBBOzxk/7UJRxWFdzlhnBh3E5xclF+DbKKCg0BhBmgPO0vrGM+gC0unPAeGXkwkPT6po2vq6xbGuwm4862smA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2H2zI6dRcbl65njQWUXMxWNHSnkZWL6UpfdSWs7y5PY=;
 b=luHi2X4dVjBR+KQT2D/HBSMH9729R20tb+xY1MM9Xc+0zFtMPZ3wtRbU0XaRgmGEUBQuymmYyBNVp4KoybsL8mc5uujC042KMw1nqpH4zr7iUkeN83PXSmVzERFWKOym+y22TnhU/k5Lsr5ppKOcdgLmGfnDxzq1CMkBZzMODRI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from CO6PR10MB5409.namprd10.prod.outlook.com (2603:10b6:5:357::14)
 by CH3PR10MB6713.namprd10.prod.outlook.com (2603:10b6:610:143::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 07:54:04 +0000
Received: from CO6PR10MB5409.namprd10.prod.outlook.com
 ([fe80::3c92:21f3:96a:b574]) by CO6PR10MB5409.namprd10.prod.outlook.com
 ([fe80::3c92:21f3:96a:b574%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 07:54:03 +0000
References: <20261116082437.66739-1-ankur.a.arora@oracle.com>
 <20261116082437.66739-11-ankur.a.arora@oracle.com>
 <ax_iz8RG14Qmookt@arm.com>
User-agent: mu4e 1.4.10; emacs 27.2
From: Ankur Arora <ankur.a.arora@oracle.com>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Ankur Arora <ankur.a.arora@oracle.com>, linux-kernel@vger.kernel.org,
        linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, bpf@vger.kernel.org, arnd@arndb.de,
        will@kernel.org, peterz@infradead.org, akpm@linux-foundation.org,
        mark.rutland@arm.com, harisokn@amazon.com,
        sahilchandna@linux.microsoft.com, cl@gentwo.org, ast@kernel.org,
        rafael@kernel.org, daniel.lezcano@kernel.org, memxor@gmail.com,
        zhenglifeng1@huawei.com, xueshuai@linux.alibaba.com,
        rdunlap@infradead.org, david.laight.linux@gmail.com,
        broonie@kernel.org, boris.ostrovsky@oracle.com, ashok.bhat@arm.com
Subject: Re: [PATCH v17 10/16] bpf/rqspinlock: Use
 smp_cond_load_acquire_timeout()
In-reply-to: <ax_iz8RG14Qmookt@arm.com>
Date: Tue, 15 Dec 2026 00:54:02 -0700
Message-ID: <87ecbj6kth.fsf@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: MW4PR03CA0060.namprd03.prod.outlook.com
 (2603:10b6:303:8e::35) To CO6PR10MB5409.namprd10.prod.outlook.com
 (2603:10b6:5:357::14)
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
X-MS-TrafficTypeDiagnostic: CO6PR10MB5409:EE_|CH3PR10MB6713:EE_
X-MS-Office365-Filtering-Correlation-Id: fb7b943d-23bc-43d3-bf88-08df5a809628
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|18002099003|22082099003|10067099003|261026121527099003|261009223027099003|261022075727099003|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	U/UL1mso3p/CsoTa2bbvp6/PI1uuRq3CjkN1L4wlJGAhQdR7tcvFLWmBGrlqvg+JflYi8mC1ygrO9aA0jTAPT2ffrqqZZiRpDOT1IwyJsxOFGHSLVxJrz+aE2lKcEiHD3w6jEipMJoJ9n/xWr1l1usGSVDi/jrCvSoM+nE2dGP8h/vzNgIHYiRISh6fGdqm2FWU7BQsnib52gFtyObplh7ITqNtfLoDs3r86HO6zICV8IJZCrUvfxaIcSYkps1qHxbl6uc0yNJc0GuMx8wKqzUZHF2dMvciG6W+vJggtE2bjTttx/ROHG+Wfi8Mxbris2TmEhMZtHlt5A1qFkHlASlaFSE0JdfkfMsbxR9KRJkI4B+SlL8SlJuTSS6hw0aPacHhOOudwqFpjWLqwRjzHrgjYloM83YDKnwLa0uKJHfB1ppQXqhHEgBrpkgIVmOusumtm2dszGgcma5uUMjgjXUAYKTRDbtiwlD6xh5BLHlw93NSzxw/fnk93lkAxe0cDu59Vsf7bB2iZztWp3MT5U08Q/A0Z7xuN3o7LNsdKg884VQcrF1RJhAT9ZmzCuzrcdiktpRNz8y3+MTjk4QiRXpnwrmr2m2Z/ca19LiyyJtykFVrPOmoEfJXHp4y3D679gRHNyznmLeOaPfDCYsQf3bdpanNQj1m0Y1xyi2i/G/Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO6PR10MB5409.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(18002099003)(22082099003)(10067099003)(261026121527099003)(261009223027099003)(261022075727099003)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?a5ZGH6DKwSRpyXmIpSBkSg2btxdUEC1FLpSpTALd319hQV5v5RQxFsAlNn2Q?=
 =?us-ascii?Q?yjqQzV6Mr6ZricNh2IQd8Pzd1B+zSEsJ0PfFSMCqnSxxuWJBefG25kw2Spvv?=
 =?us-ascii?Q?Fffp+i2MwcNCqvzSkrXL/kccNAGu5bwXfNZgz+rW48xwFdjd4PDNq6YK9EGD?=
 =?us-ascii?Q?9AcXFs7fzwIYsvKt7rucD8Us9FLCPaPR7GGVcFYNOjek4LxanuKeqQ21m5/a?=
 =?us-ascii?Q?QtqASCPh1fgjm0W7uoKyJ5kck2FZRgUPUbnwxWsvOPT3YCaUdaxQBu1P8pEY?=
 =?us-ascii?Q?hZWvx4pahGvmy4rarKuA+WUEqYfm86D8g6MsyRi+FSYhmRmt0noujn231JPE?=
 =?us-ascii?Q?1ZV0+A0T85xMPY4pA9FJIOwsahbfMlWG+Urx0DwvTn18hRT6HUzYlWxaKASU?=
 =?us-ascii?Q?r2I+WMDCWL9Ipj3HQgp1GNJfyXPjfXnPP+0AX32ocSziG4i3P6pYwNR9KUBp?=
 =?us-ascii?Q?wKEMwwjPlAZuTfGNelCynjbjWstuNAKI10XwPCDDafbQd/zYM3KXFTUwnGeM?=
 =?us-ascii?Q?h82FdyIxkPrEFClCG3bVCXeNVE8lozp5RXqbOWq8RKTVpDWd3VJUeeVNLLdS?=
 =?us-ascii?Q?66OMs5m0FaHVf8fUnSgMa5horNqV9dlabbf1zf22KBXO7Bc+ZvO61A2LJow5?=
 =?us-ascii?Q?TBE1QiYihKbabL+2Pu6cGWnbDiPQiNwSzLQwfcbOq/tgj6QYf19Q934fLj6l?=
 =?us-ascii?Q?GEpCpbhpCmYcgrZNv1Z0jj4bXM+TTnTmCxj2njZLATa3Lboa3KbbstzQzJoa?=
 =?us-ascii?Q?la1qHEZG9V6327kYUDXQ9H8IQbVh0+g1SX/qBNYqPG0lobfhs4MnF8MQA55C?=
 =?us-ascii?Q?KtMnaK/ututH4DQrtcGKtNenzIUEGWOPV/Pj5h9Mz74X7Ut8VIYuT1BHL95E?=
 =?us-ascii?Q?vqLvlJTFexxSxmTZ3FJNdIEhOtmRkvWBPV1SvDg84kah1oCAOt2PjED4wtmV?=
 =?us-ascii?Q?j9KYw4Ngi7xpRzr3A/VnKnqgzwRlD/SzN8m4ox+qW/BQj0Od+UbXOCr6MJuj?=
 =?us-ascii?Q?Jl4Fhrq59H1ZT45KUk3HIW5SZVdCjiRGtYw3vkkxqxk9YZYKOKoDlw9mvfen?=
 =?us-ascii?Q?xfDfbEFih9jstFR9tULRIKf3GOw7F/0GGWpmbkR26RPGz2wPqgcmCM74CCQ+?=
 =?us-ascii?Q?dkMJ4kIK71jD8iuTYVfT7dviZy7LISbh76PkQbJTNCUrwTx6BSJ24X3Ed1oF?=
 =?us-ascii?Q?9zpCd+ql++XadcbfAqzzu+k1QrPw3I+TsiWV4jYued8ilFJEO9KI3preTNjI?=
 =?us-ascii?Q?NqU9dux/iC3KyiVwdeXin625siRaYaorrPAscCcMB2lnbON8MjNQLbc9Oxc0?=
 =?us-ascii?Q?GlVpzihW+yi0Ri1PEMfIQpllovY2yGLJlYHFsaiGWno2LrLtmX78m5KTE4ol?=
 =?us-ascii?Q?ZnQ8K5UCJLBPLjDMy34HHw4YvQnak3pcS/ROCUIe/EVq2z+At/NuHH8jRxe+?=
 =?us-ascii?Q?nbM66iGCxSAvdUK2JwzRdLAS0EMy64TSK4AWHREkSENwBIOi3LyjC6mS96BF?=
 =?us-ascii?Q?K86xbcBEnlDMwwSUIWvNm58Pg9JKkDZEIIt3lOA8KUrg3DYGR3sqYqu/iGQV?=
 =?us-ascii?Q?HztbvTZTQgm8Rjt5XgGtvkfs3SY3qJl8SsUK9kj61bXrE4H6pXn6e0X576Hk?=
 =?us-ascii?Q?i7tz9yfOWJPkF7jLol++ppIA5lxs7NwHkbuntFZ09woljaVbeN2hPeeWuZJC?=
 =?us-ascii?Q?ixj2qihK4R/kH9a+E8GVgCHOe3rINl/hEbMBCEne+WLB8OOVoeNbEPy771j7?=
 =?us-ascii?Q?1DPnh0yY17f/4H019lDU8RO+M+j2S5g=3D?=
X-Exchange-RoutingPolicyChecked:
	Msr5j0NKcJcOqEWZbeSSUhxwIBrmiWPlrPKPDDjPMftz0/7TDaGno1IXB0R67DzNqByYxqPBII1BZbINwsyKDixMuz8toFS65m11jHuH7u/zT01rW4WTLBL6EXo19oUFFRtVXgdlS6FXWmh7ByZJnQ1DtgPmf/pyLNw+/QLImZDNgTdEAWc0693HqeARFpOsq46Jo57ToAnKvpY0475fH2BQKImpucwp6//n/6c30vMZnyJTOME2dNGlQOGLGsuhMaaO+isdQLY8SLIaE+D18BHqxu439clZ7vzw8ks6c79nmlZucwkiuZIVrPs3DuU4+nqoNVZgtUD2tdVxX64S0w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	QnWh8R6/OeDv9QRX5tAHlRi1ClVWLLpzYeK6/hmgSWlGn71967B3ZKSguL9Z+veQn4AgDqVYwzUVK8GW9EAhxqXcMbRHHc26Kt9vYXtQSZbG2jQNbd1jZQ/ik0+FtedLeflf59mVz6h6A8FpSUzSTzPHPQx8xP+RAeUdEcosDVBpZyntdHBgPNph/c3N4Z1RQWkWqPqH4UrNIJHQ+wOC8i+MReDmYRpIy30RGPOTTNOucH8TvAar7GAuO/Cjdp77JsVdULgmz7aCy67w3JXTIc6z/sSzvFWKMTxjZVsth3SKWNAmRUvB1O7BsESJsuMRQBZtUZM+Q0oav5+e6rupuxrWMzMCrTEBRqOK3LYLJT+PtVzt6i3i5dT7f+Pty0iq12cRhu2gQrSyboXkeOcBfWLks8XxyC0JounfWSokW8ZTSB8/HMNExhjPsFor7J/TSufddmCCt7x4CA2F6TJ8UPghw6GuZpbqEKigGzlBdJu3AIJSs7TrASvVGw1qdDAx5Zq+ZxUN08gzbQUeZB8Oj3MNWk2HOfGd6jXdalHyCgw5APz22kqNForWfC5mPgmroJjqHHRp/McBzQUXA3nLpGHID817kI0XeL/k/zbN2UQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fb7b943d-23bc-43d3-bf88-08df5a809628
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5409.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:54:03.6555
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v5Nnsjt7KsWHcrmYPBovKLWOhIeLnbhEDL8JrL+W7sRISOy5ojZ0hNBH5VI5eJWN0dPLRos60+33QzNE9dVZBsBRp4etpVo90VwaHbk1wNY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB6713
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 suspectscore=0 mlxlogscore=962 mlxscore=0
 malwarescore=0 spamscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612150031
X-Proofpoint-ORIG-GUID: T8Ki7DLXKVxkzICJnXzkKZEHtAvNITem
X-Authority-Analysis: v=2.4 cv=I5fw19gg c=1 sm=1 tr=0 ts=6b20f221 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x0eKOSpe3m1H3M0S9YoZ:22 a=7CQSdrXTAAAA:8 a=Z-u5HuD5-biw5g38nSgA:9
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMSBTYWx0ZWRfX0JOolSQW5Ter
 6IWtcJ0tiWVEiKnaRbo5Wguo/uE2eNBX0fDx9s+Ntt/Kd9DzsMPjgwsnDWC5PFOpKa05yeDq+JP
 mblKmMDz+BG/EDo+VkHPfjBO9izAEndqUr0+6OUaYhvpA/DFggj68kPbl/EHChvow5uNZl2e76J
 ajc/+07i/Fm7WPq0M6/XI/O4OZsF/F5L48Ly4AUoIgI+bY0VP/Q3YhQDkqOkehXQlaXntVuNF51
 CDfkZs+5CAr15KTj8NHkGIQG/mTJ7+XQSwmdjyeA3R6M5sxEF7VHENMCjXVeq/QkXOWtm2Mjrt5
 3Srj+dej4xGtQAeD0JSHo/eNrQ7I1namRxO4AQBlwD8fPC9GqOz2/T3Y/Ccown9xIEaNv3V7LZN
 jJ14VSO/utFJ9yr5shIzaI+vd6jKEvn6fjAFz2rDJPWcCEBa7yUObfU/0bXAXgYkH/WzcSV0AQQ
 7/qmjz3Zq7CXWG3HqQQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMSBTYWx0ZWRfX7BR6B8N2Av4a
 EYAhjl/lA7V5ijXWcabuCzWoHNWl6eIJPLgKMUvAD0vNq8GYiWO0IcihThCOMSKWyo/+0PsuMFI
 P74EgqlYhjmPrISCt32CMhvgl3IQ/gD6p8O14KpD3hjVmVBEnO+4
X-Proofpoint-GUID: T8Ki7DLXKVxkzICJnXzkKZEHtAvNITem


Catalin Marinas <catalin.marinas@arm.com> writes:

> On Mon, Nov 16, 2026 at 02:24:31AM -0600, Ankur Arora wrote:
>> diff --git a/kernel/bpf/rqspinlock.c b/kernel/bpf/rqspinlock.c
>> index 1b249c6f0674..9e8f19afd7b0 100644
>> --- a/kernel/bpf/rqspinlock.c
>> +++ b/kernel/bpf/rqspinlock.c
> [...]
>> @@ -421,7 +425,9 @@ int __lockfunc resilient_queued_spin_lock_slowpath(rqspinlock_t *lock, u32 val)
>>  	 */
>>  	if (val & _Q_LOCKED_MASK) {
>>  		RES_RESET_TIMEOUT(ts, RES_DEF_TIMEOUT);
>> -		res_smp_cond_load_acquire(&lock->locked, !VAL || RES_CHECK_TIMEOUT(ts, ret, _Q_LOCKED_MASK) < 0);
>> +		smp_cond_load_acquire_timeout(&lock->locked, !VAL,
>> +					      RES_CHECK_TIMEOUT(ts, ret, _Q_LOCKED_MASK),
>> +					      ts.duration);
>>  	}
>>
>>  	if (ret) {
>> @@ -582,8 +588,9 @@ int __lockfunc resilient_queued_spin_lock_slowpath(rqspinlock_t *lock, u32 val)
>>  	 * us.
>>  	 */
>>  	RES_RESET_TIMEOUT(ts, RES_DEF_TIMEOUT * 2);
>> -	val = res_atomic_cond_read_acquire(&lock->val, !(VAL & _Q_LOCKED_PENDING_MASK) ||
>> -					   RES_CHECK_TIMEOUT(ts, ret, _Q_LOCKED_PENDING_MASK) < 0);
>> +	val = atomic_cond_read_acquire_timeout(&lock->val, !(VAL & _Q_LOCKED_PENDING_MASK),
>> +					       RES_CHECK_TIMEOUT(ts, ret, _Q_LOCKED_PENDING_MASK),
>> +					       ts.duration);
>
> Looking at check_timeout(), it does a check_deadlock_ABBA() every 1ms.
> With ts.duration a lot higher (0.25s), I think we miss this frequent
> ABBA check if we ever disable the event stream on arm64. Shall we turn
> the above into a fixed 1ms timeout, something like:
>
> 	RES_RESET_TIMEOUT(ts, RES_DEF_TIMEOUT);
> 	do {
> 		locked = smp_cond_load_acquire_timeout(&lock->locked, !VAL,
> 				RES_CHECK_TIMEOUT(ts, ret, _Q_LOCKED_MASK),
> 				NSEC_PER_MSEC);
> 	} while (!ret && locked);
>
> (similarly for atomic_cond_*; completely untested)

Yeah something like this is a good idea. Let me rework this on these
lines and send an updated patch.

Thanks
--
ankur
