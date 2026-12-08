Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796691916;
	b=447QsJzZ1oPDkF44xUKonZ4wy0sZ9D2Ijl7hLy8foJeDc63odJMfkOsoRFTpXYdWPkry
	 moBddquS5eyoDeNnDbBiiMbATTFriraMnxIXefNvVPIOz6hb3Fy63ZC2bZQboDpnrADpX
	 7T2Z+zAjhjg5xrjGKGabTqPZ7Mlp/Hrk6uTxoxlwhqjzbSc2Ab7cfMuNoe9lONgVw3zsR
	 09K35q3MKmoWdhvmqbfCa+R+Vqps/KaXiaWH4nM3/m2lcc1EPkGRSbYpj2e+qiG//DgEE
	 SfTtTHzPWbh726cCuRESp+5a64jg+U94VLOTp1gAEFq388pXJw/I0i8WDnHR7PXR9Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691916;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info;
	bh=snIroGu6MAH7/9WRmYIlycHsdgfjkcu5BMjgOX6Je7Y=;
	b=Hz8jsThZ5erJVanwQZ+QfspIJfVn7hCXPEJvIVhUIQaZXMYx4yDz0YCAdCuVyH805ykx
	 mceqfxJ47+27qo/xMFkSDlWVRbM4hN8Br0rPgl/foIpqTRqJbbCNQBA2OXpAxpK1zWV2n
	 /YObvbfWPEhxZfA8pjY+JF+xmbQiNZ5OgfC2mgxk/ypAXUiqETdlvCMuzjrzAVLRT4IyP
	 JQrmqHcHxBtJSR5tJPRnkbAcvEbaSUtY95ksCJyB2700lVHla24hKPRnoPl5rIpB55hbA
	 +o7phB53LXO641wWeOjDTNvStzNhTakupdvUyV6WFRGJh+URKnbnRcuf5Fuqew9M8vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=yf13w8WZ;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=I5lY8+55;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA82C606A32F;
	Tue,  8 Dec 2026 01:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA82C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=yf13w8WZ;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=I5lY8+55
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7MJgbv1670983;
	Tue, 8 Dec 2026 01:04:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=snIroGu6MAH7/9WRmYIlycHsdgfjkcu5BMjgOX6Je7Y=; b=
	yf13w8WZaPToKilRdw7+XTJd3HVknGYchbwuTc7sT09mYFk3IHeOy2eAhvooWUyZ
	BcG7YqE6kCSYUFRQDT3BNyB4WL5igBMFlUVjEjCqo8+LDWnFFVZun4LY/QzR+1LX
	fbzWUs5H2eLNURN5zBOhgEPyNxiiN8+RiSx7e4o9POu5Dtx8dfMrQo3acmVJvBQa
	NkBs1sGae2992eP975Z+Xj1o6DYebVnU3xv9Ov0fKK3zbvLHWXm+zmTHVaVY/2AQ
	gvkoBtYKuTkIpp9gBUKRqzRMs/7CnWRSbeBpq4wncIYy1Lj1OGWmM3kxga33hmXM
	nd9XbQQlq73XmDf+sTKptg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc91abu80-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Tue, 08 Dec 2026 01:04:30 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B80IJae1926648;
	Tue, 8 Dec 2026 01:04:29 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013022.outbound.protection.outlook.com [40.93.201.22])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4je77ws1tq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Tue, 08 Dec 2026 01:04:29 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TNbLlVsqpNfNajoUBuFRCsCutixsjh7AKkkXtptVqNcM+rFBijUYEes25iEMAeSjLotd6chQEgDYx4aO2385vWmOQeH2mqPKNtvCVWkG7UbsEoCNC+rcHJAbdt2jJvenToO95qhT5eYRGP0uAWyek+2szSxe71/yVvYkNN3QpARb4a8PD/BzQvHmp/BohcwvMPiabm+kiswGr0Ovy5YqnFj5k6MX6qs/pcYleMK3n8RDOavw6iOshKtKLEasa9ZxFbH4eDKJYEMmkLP/dzYBr9fUMRc8WKG+JVfSQ3mlIeKrEAfVbisyd7vBCvndDKR6DbWUk/RoKzaFx6fapZf+bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=snIroGu6MAH7/9WRmYIlycHsdgfjkcu5BMjgOX6Je7Y=;
 b=T+jveO01kbwtrt9P8Mbyua1wf785zKHGpnJuyrC/Q6+Thz5glfyCeUgWCajAiVqdcPo9C+lKcDyLxPedYrOscuGbKKQzyYBec05yiQfx6RmCudL+BVJAWhA0Lhj1idfUPydM3cjLi90++jJj//ZlZeXYYYqJXn8Rjue8Ex7gMMvSEfZv4Z88zcq6da5eX41hcq4Efl3SvLsdbHkdF6k02jgkOWibXJPMs2KStz5sOf5D4vkk4AMXitlX9ZSib3I/yBLZRux3WiM0yWV1st6z0As68yDxGJn77CBNf4M+dDkkhOyKsfMdoR9lNBVWnvknzrKcRAQFvEDhOPSD7hNsEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=snIroGu6MAH7/9WRmYIlycHsdgfjkcu5BMjgOX6Je7Y=;
 b=I5lY8+55hH/Xf7EpZxcecYr13dEbcMWQ0NTWVAySdPzuUFJeT+37RizDm+nuhnnusSWaeElNl+ZU/ZHoC8xBQM4JHalMrjhmjz/+G+Z+MvpZpH/O5+kJIyREsGq2HzgMNE7VfexlSL7LvBpwzfMJiMwkgOolhtUAHN1XfMHXDAE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by DM4PR10MB6743.namprd10.prod.outlook.com (2603:10b6:8:10d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 8 Dec
 2026 01:04:22 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:04:22 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: bpf@vger.kernel.org, linux-arch@vger.kernel.org,
        linux-debuggers@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-modules@vger.kernel.org
Cc: Aaron Tomlin <atomlin@atomlin.com>, Alexei Starovoitov <ast@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Daniel Gomez <da.gomez@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Luis Chamberlain <mcgrof@kernel.org>,
        Martin KaFai Lau <martin.lau@linux.dev>,
        Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
        Petr Pavlu <petr.pavlu@suse.com>, Randy Dunlap <rdunlap@infradead.org>,
        Sami Tolvanen <samitolvanen@google.com>, Shuah Khan <shuah@kernel.org>,
        Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
        Stephen Brennan <stephen.s.brennan@oracle.com>,
        Yonghong Song <yonghong.song@linux.dev>
Subject: [PATCH bpf-next 6/6] kbuild, btf: Add global variable BTF as a tristate
Date: Mon,  7 Dec 2026 17:03:44 -0800
Message-ID: <20261208010400.2462647-7-stephen.s.brennan@oracle.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH7PR02CA0003.namprd02.prod.outlook.com
 (2603:10b6:510:33d::31) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|DM4PR10MB6743:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e505f78-d0ca-44b3-8334-08df54c731dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|261021135927099003|10067099003|261026140227099003|261022113327099003|261021123027099003|56012099006|261026135527099003|261021130227099003|261022115727099003|261102123227099003|261021121427099003|261021133027099003|261009223027099003|261102130727099003|261102124527099003|261009221227099003|261022075727099003|261028144727099003|261022105027099003|261026130827099003|261026121527099003|18002099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	6LUjEoO9sw8Te9M++lVfp9imNhPRF1JhM2PZ7xVqU1/fVxbmIykkhKTy8NZ8rcV5br0Y2qXKPsWz7BDvsPnTWb1Iy4/AjMjbsglbEqb2agnOPE5vLTK7rDhOrsNUabTO11WyquNnaWIfG6YLNcaBLfjdXOQ0KplC4WW8vdU4LEr2vno2uw1hS/aUlg+MMWDlN5P77QrABGULDMqkqJpfAoolgAYl8B5N53NqIIPTQZRO3VbsAeSeEaYwsO7KlK9Hy0SoRFp50YaqYN6wBDw0FQrNhMjOGHAE5S1043w5lKU8dRpey9Wcsm/5s/Q+fmyhOrvsQShFbrVxIOQtiSzb6CieyE1ebKij9+xhLpRbOlCICmfRVoSer7lawtgvD0+wkhKbe8HedQNoYFsDkQztKbHqMaJHO5fQSoVz67Vd0W/LcRkE/5vh/Wz8cocQ6LSJ+9xUklwJ06Fj/sJHEfaho/F8fsrV8Jk3o+jHF0F2YlQfU/GFTygPPpY5t98XSWh2dCe1A1DkIkLSaB2eNmG+8vJBtK+dfvhmsC4s5tr1L8+OrAe40gL7BDLIJQzh4qkyGx6ZBW39tu2xhq5uuIzGdY2HT+6qSWHLpbThATQ51rw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(261021135927099003)(10067099003)(261026140227099003)(261022113327099003)(261021123027099003)(56012099006)(261026135527099003)(261021130227099003)(261022115727099003)(261102123227099003)(261021121427099003)(261021133027099003)(261009223027099003)(261102130727099003)(261102124527099003)(261009221227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026130827099003)(261026121527099003)(18002099003)(22082099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z295cGVPOXZjU1l6ZlNpMDVLQm9HS2c5WjlxdlYxMFRXTkg2ODlrNm1ZeUxR?=
 =?utf-8?B?dXB3ZnlESW5lcE5VTVVpb1RsMjk4SEpMMnlWZEJROXExRHpNSk9LdTZQMXpS?=
 =?utf-8?B?V0svZzhPQkZaUWpGdnY2NkdoS1d0SzJDMmNsY0NXeFZ5OGptNDRMSkpxWk90?=
 =?utf-8?B?U1grN2VPNWJEd2tiQmQzS2JmMEYzdFYwK1BvZ3JOQUxsWlozS3d5cXBRODYw?=
 =?utf-8?B?NkNLWCtoSDJtdFVGRGgySU1ILzBaQ0UwVXN1MmxuWE5FalJhWUdtcWlRcGZ4?=
 =?utf-8?B?UDNkNXAySm5tMHgwVEtkdVdlRkI4NGZuY3FESUhrbkU0ZXF6UnZNQkxlQmMx?=
 =?utf-8?B?ekpDV1BoREhtVGMrbTVsdUdwM2g4ZFJWblcrUnltMC9tSXVqaHg3c2xHUUFI?=
 =?utf-8?B?RVJCc2ZkZG1VdDZmTXFlUksvcmNkTm5BTi8rUUd3RmhwbGlJVEJkcHVJcjhk?=
 =?utf-8?B?UlVkZjU5d1dJc1h4U3d5RDJlK1VGd2FMYy9mekFiTnJRajBXRXloZFNQVHhl?=
 =?utf-8?B?c1pURWFuY2ROTFgwb1UvRXVHZVhMUDh5QndvNmxROHZzS3Y3QXltSGVOOEdj?=
 =?utf-8?B?NEpBcFBicEFnZ0ZsZGxYWjI1NFRvdHdsTEc1QW1Sdk9pd0lNaFRkWWFLZHk4?=
 =?utf-8?B?VHpJWWNMVFh4SG8yZ3NlT21GY0Nkbi92dHBBMWUxU2NkNkx3ZUtReWh1Mks4?=
 =?utf-8?B?SnRIWHlNMGhrbEVuK3NkMjUxVXMzZXRvSUpKV1h5b0lOeGYrUTRONU56NzRO?=
 =?utf-8?B?ZGxOU3NBTk5uY1FIQXFhZ0ZWTmpERnpGWFJpYkQvNG9qdlNEMDhLa2hNdXpR?=
 =?utf-8?B?aVIwNExuQmVxR0hKQ2JDd3pzV0hTNkxSQUdhR25CTTVFaDMwaHZLalNobDFN?=
 =?utf-8?B?WHJmNlMxT0Fzd0p6SVYrb3JyWklyTEpKUWd2N1p3b1Z5eE1NNnMwNDBBTFZq?=
 =?utf-8?B?Q3hjQ092cXFka0RVcVVXUXZhVW5YWVJmYkk2cFI0V045a050UURwa2JiWjlP?=
 =?utf-8?B?R3N1bDRTTjNUZmk3aWZTTU9rd0tXRURvZHJQYlpPR0Z3NmxRRWZ5OVBaWU8z?=
 =?utf-8?B?UFNKS0JDNDhHMVl2ZlJ6bjFvQUdrQklvMzJNQ05KZG1wZjBmM3FYSllodTBo?=
 =?utf-8?B?aXF0Z1d0czFySExMVk1hL1NOUzNhT1F0VGF5RDVqY2t2Rm9GNXlqNVpDY3pa?=
 =?utf-8?B?MlNFNWRSYkRMU1JVd0RTbzNzckVQZUdxU0xaMlFybGpCZG5CN0FBT2JGUkMy?=
 =?utf-8?B?MXNmY1M5aHdSWisxWVlKSWFacEd4dW01NnNScVEzRnNhcjAzY3d0VjFCeHdq?=
 =?utf-8?B?QlRNMjNPckoxZHhPSkpueStjSWdYOHR3TkpwNEg3SzFLM09ZN0wrNTRidk9X?=
 =?utf-8?B?dG1BS1pLSlV3VVFEeEJjdUlvYS9LOGFzc0k2MmF0TUFXM3MxSVQ3TEk5Slk2?=
 =?utf-8?B?L2tGbUxKNXhEcXZJSW5JaWthR0RudXlWT0N5YXpzbzZpVEVoZ1U0R2FDR3pF?=
 =?utf-8?B?WWhEa2VJRHRCVC80dlhwQ2hBdVpQMGFTOXBKSjYwa0l4ZUdwTWFjeUNTTGNF?=
 =?utf-8?B?cGNjeVd0UUpNL204QThPcU80NU5lTDRPNXRqYzBYdkdMK3lCVXRmNGxpTW85?=
 =?utf-8?B?ekJFMjJsMUFDZURSSWtQcDBGWEM0NXNyVUxjc2NPekRJWWNjdUdJakZDVGdQ?=
 =?utf-8?B?a2sxVmIrTElGNkYrWEZJSjNsZmNxZlVwME1nSzczQkNEdm5TOWtVQW5BZzc1?=
 =?utf-8?B?czloOFFiaWpkbE5VbXZxQm5PcFNHdGp4NS9CNGhtVytBazhmRjNOdHJUb3pX?=
 =?utf-8?B?SkpER3YzamtVZE1NK0RMQUF2czMweklwTXovQ0VmeFNUT1B1b25zWUpVaExk?=
 =?utf-8?B?ODdOR25GSVJNZERMazNKdm1hNFpQSVdMOEhITE1lM2FJdk1ieUtDVnk0Qkcx?=
 =?utf-8?B?V2VIZTNLQjF1T1VkdEd5TURId1FPRkg4SGVDaG03aUp3dlJIRDRHZkUweE52?=
 =?utf-8?B?WC83ZE03RWRpNFYyVStuNkVwM2NWYlYyOGp1NWcyZWRZUFNld3cwdFFTWXZn?=
 =?utf-8?B?YmhiMk9lZW90NUdKUkpwYm54Z2NvaXJ1eHhoMGRiY2VLQUJBY3lta1JIQ0Ix?=
 =?utf-8?B?eTlIb0xhV2xUVlJIVDJIdlg0WVllUUUwK0JSNVRoVHo3aWw4dTI1SVViMUFT?=
 =?utf-8?B?UFB3MG9Kclg5RFRxM3AxQnFERVlaZmVwOHhzeW04c3ZmQyt5dEtMeEVwUHZy?=
 =?utf-8?B?Wk9oZzNwRzI3M3JGUGlaM0p3OVROaXhJVHJ2dzI1Y1YwSmNPWFJ6bjJweGVQ?=
 =?utf-8?B?NDYxelAvaHJwcExTR3UvNlQzYldTMDRzWDVydnZCVE1mcnFnYmpISXlYTXhr?=
 =?utf-8?Q?KOYkhSJftX5bSNGI=3D?=
X-Exchange-RoutingPolicyChecked:
	EpjduhiQulM8S0J6M5LDBTIrqL7Jjbw65OiNYo+ykPqfoaemwoyo1Z+LYoDuObQm1SOQDz4oN8JBWctgy8rIXHVopbAWAJwbCjiZsOcpzV5iCSujbuo5WTxw/pHRHFbzr4nVXaAk6etVJBNTJQDug/rivg8M0WiydoZgDSgJk2XBxFAZQ99hkOPMrDme7ep5vESoxhe4w6PVBYlDxozmyQMPcEwTvTCnrR3LddBSUdXdo60P4dOW0Bz6mQBvEhJL2wQYFLi5UJO6gmAdXWrIOxCR4ix9hcV8OyMzxNqKJzo7YoSDWZ6phQGkLS/fTEsD0eIm63KbBzS3d5Zmz3fvtQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	B9FW5AHVvMfzSpZxgJGAPfY4JE0bTYeLr8j8oFAI/tinkgtV/xVEVQ4Btt/gnQaUiJMOyk5Yvu6tW9ymPgR6cxYhApQkgqWOI4gLmW7q0Zn8vK6SFpytyhsjP21J+H5lcbKsqmn0JLEBFi4i/12SODXOFTMwQrYAu2TLw/WY+8NMBEBlOMFxyrYGo12OVgHRwrhgTvziu2BFm0QOt1mxL2jJfF2U47e4O3+uZ4pBrxaWO1fCf4O4F/kon1HWv058dY1GMn45MRNli1T5DLlXCnnHtd4byF5Mpr4W9zCGcYkhthi9yX+xWUeI54puLJyyt/CcdB1rjwgxWGM/p9T/9+bN6wdjIOqrvxmgoGHO0V1emiDGhEMmO+qR1FqCWZzlu8mo1yU+/pdAplnYkKkJYYLDSkI+qvVRm2QAUatiAoud4/NNdssKw/R4WbbXpo6DXwL0nZ6+YwiDwHXtrYOvW97UMXoKA/9uV0r5FDh7xlxkMJAXUg2uYb+/s0UacHP6Te1i3jF/4anVM4vj8a4I7hHWoqMWbDY2/vvSmjGt7WY1AgGPcciFWNJtaWZKAVdRM5HMoir1aG6Vb1TnD6RSjntMtF8XgorqhJ5GSRjwyaU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e505f78-d0ca-44b3-8334-08df54c731dd
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:04:22.4250
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qDwQXVQBY6k1YFHv6DwgZCP9vCADw7G1R+DumsaktZ50AXOZHUAP+JFmTwEeTZY52GqvNNrnwraNg5ywBtNdSEsa7L+7QQpGcpjNrRvfviE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6743
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 spamscore=0 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0
 mlxlogscore=999 bulkscore=0 mlxscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612080004
X-Proofpoint-GUID: GsNCsq1QSmsFXg5HJ3PlPSF4MsmvLT1g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwMyBTYWx0ZWRfX27/1BQ/xE6XS
 YvYQO3Ud+glNrHxlieNqGhKEqU+MRf7MVdeC4k8813cFUVSAhwP/3nVs4gem4moJ6hvzyw6qO7x
 WQEVu/cZJiU2nKRiEFvLEBuiZe5pgzi91KHqeN7X2HFySTVreAVwOixWHtLhrJPFGpkBtsl9N8z
 xodr3NCQ+jGY1mwxkrjyi09HCpT0IcZybqV3HZj3VKBZR9VXmsyC+f2zDlBn5C0WfilL8tg5QNK
 EW/qwHZWZRDX8CYMT9HFNDo5RvSs/tka9WidBgZG+c+trqgGpN5bWnVtcZrJkQxzTRFM5F6xyVz
 keXagyuZWkdV3dW6rJLI7vl9VC/4a3ugh1HiHnmQ/p37Fea/XlujhxttdQQYnsd1h8dfPj4bi1g
 CWBg9HWeCdCaijttkkLyGz2lhNQL4LJBnTnuFW0oltGrqabo2DNv6/KRNmw200eZ7FWojJ5LsYp
 lA3kyoMz6bYOixKaEny6+m3c+TMf42hnCcd2yRlo=
X-Proofpoint-ORIG-GUID: GsNCsq1QSmsFXg5HJ3PlPSF4MsmvLT1g
X-Authority-Analysis: v=2.4 cv=eYCo7LEH c=1 sm=1 tr=0 ts=6b17579e b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x4eqshVgHu-cdnggieHk:22 a=NEAV23lmAAAA:8
 a=VwQbUJbxAAAA:8 a=yPCof4ZbAAAA:8 a=Oj8QnWZAzeuiIw_iqd0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf
 awl=host:13532
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwMyBTYWx0ZWRfXwQxUtl5okcUg
 6nyP/Z4EUd+WEOCgW96Brut3GMe+MZ4sgEeWYPsaXAwPaPyErI9ERMMbaIh+YGN8l8LKHCFS9pn
 4kLmu9eJJnEDkIEUNOITh2xMlrElYo7k2ORNpzEbUcq4TFnxkWVv

Introduce CONFIG_DEBUG_INFO_BTF_GLOBAL. When enabled, the pahole
global_var feature is enabled, generating BTF for all global variables.
VARs, DATASECs, and associated DECL_TAGs are split out to a separate
BTF file with suffix ".global" by resolve_btfids.

When configured as =y, the vmlinux.global data is embedded into the
kernel image. When configured as =m, the vmlinux.global data is embedded
into a new btf_vmlinux_global module. Regardless, the data is exposed at
runtime at /sys/kernel/btf/vmlinux.global. For kernel modules, global
variables are embedded in the ".BTF.global" section and exposed through
sysfs at /sys/kernel/btf/$MODULE.global.

This implementation shares the same approach as inline BTF, and wherever
possible, we try to share code and make the implementation more generic.
Inline & global variable BTF are indpendent: they may be enabled,
disabled, or made modular without impacting each other.

When enabled, the added global variable BTF makes it possible for drgn's
in-development BTF support[1] to debug the kernel without DWARF
debuginfo.

[1]: https://github.com/osandov/drgn/pull/625

Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
---
 .gitignore                                    |   1 +
 Documentation/bpf/btf.rst                     |  29 +-
 Makefile                                      |   1 +
 include/asm-generic/vmlinux.lds.h             |  31 +-
 include/linux/btf.h                           |   4 +-
 include/linux/module.h                        |   4 +
 kernel/bpf/Makefile                           |   1 +
 kernel/bpf/btf.c                              | 274 +++++++++++-------
 kernel/bpf/btf_vmlinux_global.c               |  28 ++
 kernel/module/main.c                          |   7 +
 lib/Kconfig.debug                             |  15 +
 scripts/Makefile.btf                          |   9 +-
 scripts/Makefile.modfinal                     |   6 +
 scripts/gen-btf.sh                            |  58 ++--
 scripts/link-vmlinux.sh                       |  11 +-
 scripts/package/kernel.spec                   |   4 +-
 tools/testing/selftests/bpf/config            |   1 +
 .../selftests/bpf/prog_tests/btf_sysfs.c      |  63 ++--
 18 files changed, 389 insertions(+), 158 deletions(-)
 create mode 100644 kernel/bpf/btf_vmlinux_global.c

diff --git a/.gitignore b/.gitignore
index f3efefe2db77a..e8d11a0e1c3b6 100644
--- a/.gitignore
+++ b/.gitignore
@@ -74,6 +74,7 @@ modules.order
 /vmlinux.thinlto-index
 /vmlinux.unstripped
 /vmlinux.BTF.inline
+/vmlinux.BTF.global
 /vmlinux-gdb.py
 /vmlinuz
 /System.map
diff --git a/Documentation/bpf/btf.rst b/Documentation/bpf/btf.rst
index 94a81a9e99be3..bff9eaddc1f2e 100644
--- a/Documentation/bpf/btf.rst
+++ b/Documentation/bpf/btf.rst
@@ -445,7 +445,7 @@ map definition.
 
 ``struct btf_type`` encoding requirement:
   * ``name_off``: offset to a valid name associated with a variable or
-                  one of .data/.bss/.rodata
+                  an ELF section name
   * ``info.kind_flag``: 0
   * ``info.kind``: BTF_KIND_DATASEC
   * ``info.vlen``: # of variables
@@ -1284,3 +1284,30 @@ provides an extensive set of BTF-related tests.
 .. Links
 .. _tools/testing/selftests/bpf/prog_tests/btf.c:
    https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/tools/testing/selftests/bpf/prog_tests/btf.c
+
+8. Kernel global variable information
+=====================================
+
+The kernel's BTF contains definitions for all types it uses. However, the core
+BTF only contains variable entries (of type ``BTF_KIND_VAR`` and
+``BTF_KIND_DATASEC``) for percpu variables. Definitions for all global variables
+can be included by enabling ``CONFIG_DEBUG_INFO_BTF_GLOBAL``. When enabled,
+global variable definitions will be available in a new ``vmlinux.global`` file
+in sysfs (or ``$MODULE.global`` for modules). These ``.global`` files are split
+BTF, generated relative to their corresponding base::
+
+    vmlinux
+    ├─ vmlinux.global
+    └─ $MODULE
+       └─ $MODULE.global
+
+When ``CONFIG_DEBUG_INFO_BTF_GLOBAL`` is built as a module, ``vmlinux.global``
+is embedded into ``btf_vmlinux_global.ko``, which will be loaded on-demand when
+``/sys/kernel/btf/vmlinux.global`` is read. When it is built-in, the data will
+be embedded into the kernel image.
+
+For kernel modules, when ``CONFIG_DEBUG_INFO_BTF_GLOBAL`` is enabled (``y`` or
+``m``), global variable data is placed in the ELF section ``.BTF.global``, and
+the corresponding ``$MODULE.global`` sysfs file is created when the module is
+loaded. External modules' global variable BTF is relocated along with its main
+BTF before being exposed in sysfs.
diff --git a/Makefile b/Makefile
index 9d5bfe5e0b43c..7d66738505806 100644
--- a/Makefile
+++ b/Makefile
@@ -1782,6 +1782,7 @@ CLEAN_FILES += vmlinux.symvers modules-only.symvers \
 	       modules.builtin modules.builtin.modinfo modules.nsdeps \
 	       modules.builtin.ranges vmlinux.o.map vmlinux.unstripped \
 	       vmlinux.BTF.inline \
+	       vmlinux.BTF.global \
 	       vmlinux.thinlto-index builtin.order \
 	       compile_commands.json rust/test \
 	       rust-project.json .vmlinux.objs .vmlinux.export.c \
diff --git a/include/asm-generic/vmlinux.lds.h b/include/asm-generic/vmlinux.lds.h
index 41a57914838d6..11c0be58958f1 100644
--- a/include/asm-generic/vmlinux.lds.h
+++ b/include/asm-generic/vmlinux.lds.h
@@ -686,13 +686,27 @@
 #define BTF_INLINE
 #endif
 
-#ifdef CONFIG_DEBUG_INFO_BTF_INLINE_MODULE
+#ifdef CONFIG_DEBUG_INFO_BTF_GLOBAL
+#define BTF_GLOBAL							\
+	. = ALIGN(PAGE_SIZE);						\
+	.BTF.global : AT(ADDR(.BTF.global) - LOAD_OFFSET) {		\
+		BOUNDED_SECTION_BY(.BTF.global, _BTF_global)		\
+	}
+#else
+#define BTF_GLOBAL
+#endif
+
+#if defined(CONFIG_DEBUG_INFO_BTF_INLINE_MODULE) || \
+	defined(CONFIG_DEBUG_INFO_BTF_GLOBAL_MODULE)
 /* __MODULE_NAME_LEN + SHA-256 digest + u32 BTF size */
 #ifdef CONFIG_64BIT
 #define BTF_LINK_SIZE	(64 - 8 + 32 + 4)
 #else
 #define BTF_LINK_SIZE	(64 - 4 + 32 + 4)
 #endif
+#endif
+
+#ifdef CONFIG_DEBUG_INFO_BTF_INLINE_MODULE
 #define BTF_INLINE_LINK						\
 	. = ALIGN(PAGE_SIZE);					\
 	.BTF.inline.link : AT(ADDR(.BTF.inline.link) - LOAD_OFFSET) { \
@@ -705,6 +719,19 @@
 #define BTF_INLINE_LINK
 #endif
 
+#ifdef CONFIG_DEBUG_INFO_BTF_GLOBAL_MODULE
+#define BTF_GLOBAL_LINK						\
+	. = ALIGN(PAGE_SIZE);						\
+	.BTF.global.link : AT(ADDR(.BTF.global.link) - LOAD_OFFSET) {	\
+		__start_BTF_global_link = .;				\
+		BYTE(0)						\
+		. += BTF_LINK_SIZE - 1;				\
+		__stop_BTF_global_link = .;				\
+	}
+#else
+#define BTF_GLOBAL_LINK
+#endif
+
 #ifdef CONFIG_DEBUG_INFO_BTF
 #define BTF								\
 	. = ALIGN(PAGE_SIZE);						\
@@ -713,6 +740,8 @@
 	}								\
 	BTF_INLINE							\
 	BTF_INLINE_LINK						\
+	BTF_GLOBAL							\
+	BTF_GLOBAL_LINK						\
 	. = ALIGN(PAGE_SIZE);						\
 	.BTF_ids : AT(ADDR(.BTF_ids) - LOAD_OFFSET) {			\
 		*(.BTF_ids)						\
diff --git a/include/linux/btf.h b/include/linux/btf.h
index 6014282feacbf..7298eb5c1fe03 100644
--- a/include/linux/btf.h
+++ b/include/linux/btf.h
@@ -123,8 +123,8 @@ struct bpf_prog;
 #define BTF_LINK_SHA256_LEN	32
 
 /*
- * A .BTF.link or .BTF.inline.link section identifies the module which
- * carries a vmlinux BTF section.  The module name is NUL terminated and the
+ * A .BTF.link, .BTF.inline.link or .BTF.global.link section identifies the
+ * module carrying a vmlinux BTF section. The module name is NUL terminated and the
  * field is padded to __MODULE_NAME_LEN.
  */
 struct btf_link {
diff --git a/include/linux/module.h b/include/linux/module.h
index 76f4f35964773..468f769c04116 100644
--- a/include/linux/module.h
+++ b/include/linux/module.h
@@ -507,6 +507,10 @@ struct module {
 	unsigned int btf_inline_data_size;
 	void *btf_inline_data;
 #endif
+#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_GLOBAL)
+	unsigned int btf_global_data_size;
+	void *btf_global_data;
+#endif
 #ifdef CONFIG_JUMP_LABEL
 	struct jump_entry *jump_entries;
 	unsigned int num_jump_entries;
diff --git a/kernel/bpf/Makefile b/kernel/bpf/Makefile
index 199c8635a71fe..0f80f0919415b 100644
--- a/kernel/bpf/Makefile
+++ b/kernel/bpf/Makefile
@@ -47,6 +47,7 @@ endif
 ifeq ($(CONFIG_SYSFS),y)
 obj-$(CONFIG_DEBUG_INFO_BTF) += sysfs_btf.o
 obj-$(CONFIG_DEBUG_INFO_BTF_INLINE) += btf_vmlinux_inline.o
+obj-$(CONFIG_DEBUG_INFO_BTF_GLOBAL) += btf_vmlinux_global.o
 endif
 ifeq ($(CONFIG_BPF_JIT),y)
 obj-$(CONFIG_BPF_SYSCALL) += bpf_struct_ops.o
diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index e5debed991863..c7768b331678e 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -7066,14 +7066,31 @@ static struct btf *btf_parse_split(struct btf_verifier_env *env,
 	return ERR_PTR(err);
 }
 
-static int btf_rebase_inline(struct btf *inline_btf,
-			     const struct btf *module_btf,
-			     const u32 *module_id_map,
-			     const u32 *module_str_map,
-			     u32 old_module_type_cnt)
-{
-	u32 old_start_id = inline_btf->start_id;
-	u32 old_start_str_off = inline_btf->start_str_off;
+enum btf_module_extra_kind {
+	BTF_MODULE_INLINE,
+	BTF_MODULE_GLOBAL,
+	NR_BTF_MODULE_EXTRAS,
+};
+
+static const char * const btf_extra_suffixes[] = {
+	[BTF_MODULE_INLINE] = "inline",
+	[BTF_MODULE_GLOBAL] = "global",
+};
+
+struct btf_module_extra {
+	void *data;
+	unsigned int size;
+	struct bin_attribute *sysfs_attr;
+};
+
+static int btf_rebase_extra(struct btf *extra_btf,
+			    const struct btf *module_btf,
+			    const u32 *module_id_map,
+			    const u32 *module_str_map,
+			    u32 old_module_type_cnt)
+{
+	u32 old_start_id = extra_btf->start_id;
+	u32 old_start_str_off = extra_btf->start_str_off;
 	u32 old_module_start_str_off = old_start_str_off - module_btf->hdr.str_len;
 	u32 new_start_id = btf_nr_types(module_btf);
 	u32 new_start_str_off = module_btf->start_str_off + module_btf->hdr.str_len;
@@ -7082,14 +7099,14 @@ static int btf_rebase_inline(struct btf *inline_btf,
 	u32 i;
 
 	/*
-	 * The inline BTF was parsed relative to the original module BTF. Its
+	 * The extra BTF was parsed relative to the original module BTF. Its
 	 * base IDs must therefore use the map generated when that BTF was
-	 * relocated, while IDs for inline-local types only move by the change
+	 * relocated, while IDs for extension-local types only move by the change
 	 * in the module BTF's starting ID.
 	 */
-	for (i = 0; i < inline_btf->nr_types; i++) {
+	for (i = 0; i < extra_btf->nr_types; i++) {
 		struct btf_field_iter it;
-		struct btf_type *t = inline_btf->types[i];
+		struct btf_type *t = extra_btf->types[i];
 		u32 *id, *str_off;
 		int err;
 
@@ -7128,26 +7145,24 @@ static int btf_rebase_inline(struct btf *inline_btf,
 		}
 	}
 
-	btf_set_base_btf(inline_btf, module_btf);
-	btf_check_sorted(inline_btf);
+	btf_set_base_btf(extra_btf, module_btf);
+	btf_check_sorted(extra_btf);
 	return 0;
 }
 
 static struct btf *btf_parse_module(const char *module_name, const void *data,
 				    unsigned int data_size, void *base_data,
 				    unsigned int base_data_size,
-				    const void *inline_data,
-				    unsigned int inline_data_size,
-				    void **relocated_inline_data)
+				    struct btf_module_extra *extras)
 {
-	struct btf *btf = NULL, *inline_btf = NULL, *vmlinux_btf, *base_btf = NULL;
+	struct btf *btf = NULL, *vmlinux_btf, *base_btf = NULL;
+	struct btf *extra_btfs[NR_BTF_MODULE_EXTRAS] = {};
 	struct btf_verifier_env *env = NULL;
 	struct bpf_verifier_log *log;
 	u32 *module_str_map = NULL;
 	u32 old_module_type_cnt;
-	int err = 0;
+	int i, err = 0;
 
-	*relocated_inline_data = NULL;
 	vmlinux_btf = bpf_get_btf_vmlinux();
 	if (IS_ERR(vmlinux_btf))
 		return vmlinux_btf;
@@ -7179,13 +7194,18 @@ static struct btf *btf_parse_module(const char *module_name, const void *data,
 	}
 	old_module_type_cnt = btf_nr_types(btf);
 
-	if (inline_data_size) {
-		inline_btf = btf_parse_split(env, module_name, inline_data,
-					     inline_data_size, btf);
-		if (IS_ERR(inline_btf)) {
-			pr_warn("failed to validate module [%s] inline BTF: %ld\n",
-				module_name, PTR_ERR(inline_btf));
-			inline_btf = NULL;
+	for (i = 0; i < NR_BTF_MODULE_EXTRAS; i++) {
+		struct btf_module_extra *extra = &extras[i];
+		const void *extra_data = extra->data;
+
+		extra->data = NULL;
+		if (!extra->size)
+			continue;
+		extra_btfs[i] = btf_parse_split(env, module_name, extra_data, extra->size, btf);
+		if (IS_ERR(extra_btfs[i])) {
+			pr_warn("failed to validate module [%s] %s BTF: %ld\n",
+				module_name, btf_extra_suffixes[i], PTR_ERR(extra_btfs[i]));
+			extra_btfs[i] = NULL;
 		}
 	}
 
@@ -7198,18 +7218,21 @@ static struct btf *btf_parse_module(const char *module_name, const void *data,
 		base_btf = vmlinux_btf;
 	}
 
-	if (inline_btf) {
-		err = btf_rebase_inline(inline_btf, btf, btf->base_id_map,
-					module_str_map, old_module_type_cnt);
+	for (i = 0; i < NR_BTF_MODULE_EXTRAS; i++) {
+		struct btf *extra_btf = extra_btfs[i];
+
+		if (!extra_btf)
+			continue;
+		err = btf_rebase_extra(extra_btf, btf, btf->base_id_map,
+				       module_str_map, old_module_type_cnt);
 		if (err) {
-			pr_warn("failed to relocate module [%s] inline BTF: %d\n",
-				module_name, err);
-			btf_free(inline_btf);
+			pr_warn("failed to relocate module [%s] %s BTF: %d\n",
+				module_name, btf_extra_suffixes[i], err);
 		} else {
-			*relocated_inline_data = inline_btf->data;
-			inline_btf->data = NULL;
-			btf_free(inline_btf);
+			extras[i].data = extra_btf->data;
+			extra_btf->data = NULL;
 		}
+		btf_free(extra_btf);
 	}
 
 	/*
@@ -7227,8 +7250,9 @@ static struct btf *btf_parse_module(const char *module_name, const void *data,
 errout:
 	kvfree(module_str_map);
 	btf_verifier_env_free(env);
-	if (inline_btf)
-		btf_free(inline_btf);
+	for (i = 0; i < NR_BTF_MODULE_EXTRAS; i++)
+		if (extra_btfs[i])
+			btf_free(extra_btfs[i]);
 	if (!IS_ERR(base_btf) && base_btf != vmlinux_btf)
 		btf_free(base_btf);
 	if (btf)
@@ -9413,8 +9437,7 @@ struct btf_module {
 	struct module *module;
 	struct btf *btf;
 	struct bin_attribute *sysfs_attr;
-	struct bin_attribute *sysfs_inline_attr;
-	void *btf_inline_data;
+	struct btf_module_extra extras[NR_BTF_MODULE_EXTRAS];
 	int flags;
 };
 
@@ -9423,12 +9446,12 @@ static DEFINE_MUTEX(btf_module_mutex);
 
 static void purge_cand_cache(struct btf *btf);
 
-#if IS_MODULE(CONFIG_DEBUG_INFO_BTF_INLINE)
-extern char __start_BTF_inline_link[];
-extern char __stop_BTF_inline_link[];
-
-static struct bin_attribute *vmlinux_inline_attr;
-static const struct btf_link *vmlinux_inline_link;
+#if IS_MODULE(CONFIG_DEBUG_INFO_BTF_INLINE) || IS_MODULE(CONFIG_DEBUG_INFO_BTF_GLOBAL)
+struct btf_vmlinux_extra {
+	/* The payload is published through attr->private after module load. */
+	struct bin_attribute *attr;
+	const struct btf_link *link;
+};
 
 static const struct btf_link *btf_parse_link(void *start, unsigned int size)
 {
@@ -9464,69 +9487,101 @@ static bool btf_verify_link(const struct btf_link *link, const struct module *mo
 	return true;
 }
 
-static void btf_vmlinux_inline_lazy_init(void)
+static void btf_vmlinux_extra_init(struct btf_vmlinux_extra *extra,
+				   char *start, char *stop, const char *name)
 {
-	vmlinux_inline_link = btf_parse_link(__start_BTF_inline_link,
-					     __stop_BTF_inline_link -
-					     __start_BTF_inline_link);
-	if (!vmlinux_inline_link) {
-		pr_warn("invalid vmlinux inline BTF link\n");
+	extra->link = btf_parse_link(start, stop - start);
+	if (!extra->link) {
+		pr_warn("invalid vmlinux %s BTF link\n", name);
 		return;
 	}
-	vmlinux_inline_attr = sysfs_btf_add("vmlinux.inline", NULL,
-					    vmlinux_inline_link->btf_size, true,
-					    vmlinux_inline_link->module_name);
-	if (IS_ERR(vmlinux_inline_attr)) {
-		pr_warn("failed to register vmlinux inline BTF in sysfs: %ld\n",
-			PTR_ERR(vmlinux_inline_attr));
-		vmlinux_inline_attr = NULL;
+	extra->attr = sysfs_btf_add(name, NULL, extra->link->btf_size, true,
+				    extra->link->module_name);
+	if (IS_ERR(extra->attr)) {
+		pr_warn("failed to register %s BTF in sysfs: %ld\n",
+			name, PTR_ERR(extra->attr));
+		extra->attr = NULL;
 	}
 }
 
-static bool btf_module_is_vmlinux_inline(const struct module *mod)
+static bool btf_module_is_extra(const struct btf_vmlinux_extra *extra,
+				const struct module *mod)
 {
-	return vmlinux_inline_link && !strcmp(mod->name, vmlinux_inline_link->module_name);
+	return extra->link && !strcmp(mod->name, extra->link->module_name);
 }
 
-static int btf_module_handle_vmlinux_inline(const struct module *mod)
+static int btf_module_load_extra(const struct btf_vmlinux_extra *extra,
+				 const struct module *mod,
+				 const void *src, unsigned int size)
 {
 	void *data;
 
-	if (!mod->btf_inline_data ||
-	    mod->btf_inline_data_size != vmlinux_inline_link->btf_size)
+	if (!src || size != extra->link->btf_size)
 		return -EINVAL;
-
-	data = vmalloc_user(mod->btf_inline_data_size);
+	data = vmalloc_user(size);
 	if (!data)
 		return -ENOMEM;
-	memcpy(data, mod->btf_inline_data, mod->btf_inline_data_size);
-
-	if (!btf_verify_link(vmlinux_inline_link, mod, data, mod->btf_inline_data_size) ||
-	    !sysfs_btf_update(vmlinux_inline_attr, data)) {
+	memcpy(data, src, size);
+	if (!btf_verify_link(extra->link, mod, data, size) ||
+	    !sysfs_btf_update(extra->attr, data)) {
 		kvfree(data);
 		return -EINVAL;
 	}
 	return 0;
 }
+#endif
 
-#else
+#if IS_MODULE(CONFIG_DEBUG_INFO_BTF_INLINE)
+extern char __start_BTF_inline_link[], __stop_BTF_inline_link[];
+
+static struct btf_vmlinux_extra vmlinux_inline;
+#endif
+#if IS_MODULE(CONFIG_DEBUG_INFO_BTF_GLOBAL)
+extern char __start_BTF_global_link[], __stop_BTF_global_link[];
 
-static bool btf_module_is_vmlinux_inline(const struct module *mod)
+static struct btf_vmlinux_extra vmlinux_global;
+#endif
+
+static void btf_vmlinux_extras_init(void)
 {
-	return false;
+#if IS_MODULE(CONFIG_DEBUG_INFO_BTF_INLINE)
+	btf_vmlinux_extra_init(&vmlinux_inline, __start_BTF_inline_link,
+			       __stop_BTF_inline_link, "vmlinux.inline");
+#endif
+#if IS_MODULE(CONFIG_DEBUG_INFO_BTF_GLOBAL)
+	btf_vmlinux_extra_init(&vmlinux_global, __start_BTF_global_link,
+			       __stop_BTF_global_link, "vmlinux.global");
+#endif
 }
 
-static int btf_module_handle_vmlinux_inline(const struct module *mod)
+static bool btf_module_is_vmlinux_extra(const struct module *mod)
 {
-	return 0;
+#if IS_MODULE(CONFIG_DEBUG_INFO_BTF_INLINE)
+	if (btf_module_is_extra(&vmlinux_inline, mod))
+		return true;
+#endif
+#if IS_MODULE(CONFIG_DEBUG_INFO_BTF_GLOBAL)
+	if (btf_module_is_extra(&vmlinux_global, mod))
+		return true;
+#endif
+	return false;
 }
 
-static void btf_vmlinux_inline_lazy_init(void)
+static int btf_module_handle_vmlinux_extra(const struct module *mod)
 {
+#if IS_MODULE(CONFIG_DEBUG_INFO_BTF_INLINE)
+	if (btf_module_is_extra(&vmlinux_inline, mod))
+		return btf_module_load_extra(&vmlinux_inline, mod,
+					     mod->btf_inline_data, mod->btf_inline_data_size);
+#endif
+#if IS_MODULE(CONFIG_DEBUG_INFO_BTF_GLOBAL)
+	if (btf_module_is_extra(&vmlinux_global, mod))
+		return btf_module_load_extra(&vmlinux_global, mod,
+					     mod->btf_global_data, mod->btf_global_data_size);
+#endif
+	return 0;
 }
 
-#endif /* IS_MODULE(CONFIG_DEBUG_INFO_BTF_INLINE) */
-
 static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 			     void *module)
 {
@@ -9534,9 +9589,7 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 	struct module *mod = module;
 	struct bin_attribute *attr;
 	struct btf *btf;
-	void *inline_data = NULL, *relocated_inline_data = NULL;
-	unsigned int inline_data_size = 0;
-	int err = 0;
+	int i, err = 0;
 
 	if (op != MODULE_STATE_COMING && op != MODULE_STATE_LIVE &&
 	    op != MODULE_STATE_GOING)
@@ -9544,17 +9597,10 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 
 	switch (op) {
 	case MODULE_STATE_COMING:
-		if (btf_module_is_vmlinux_inline(mod)) {
-			err = btf_module_handle_vmlinux_inline(mod);
+		if (btf_module_is_vmlinux_extra(mod)) {
+			err = btf_module_handle_vmlinux_extra(mod);
 			break;
 		}
-
-#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_INLINE)
-		if (mod->btf_inline_data_size) {
-			inline_data = mod->btf_inline_data;
-			inline_data_size = mod->btf_inline_data_size;
-		}
-#endif
 		if (!mod->btf_data_size)
 			break;
 		btf_mod = kzalloc_obj(*btf_mod);
@@ -9562,10 +9608,17 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 			err = -ENOMEM;
 			goto out;
 		}
+#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_INLINE)
+		btf_mod->extras[BTF_MODULE_INLINE].data = mod->btf_inline_data;
+		btf_mod->extras[BTF_MODULE_INLINE].size = mod->btf_inline_data_size;
+#endif
+#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_GLOBAL)
+		btf_mod->extras[BTF_MODULE_GLOBAL].data = mod->btf_global_data;
+		btf_mod->extras[BTF_MODULE_GLOBAL].size = mod->btf_global_data_size;
+#endif
 		btf = btf_parse_module(mod->name, mod->btf_data, mod->btf_data_size,
 				       mod->btf_base_data, mod->btf_base_data_size,
-				       inline_data, inline_data_size,
-				       &relocated_inline_data);
+				       btf_mod->extras);
 		if (IS_ERR(btf)) {
 			kfree(btf_mod);
 			if (!IS_ENABLED(CONFIG_MODULE_ALLOW_BTF_MISMATCH)) {
@@ -9580,7 +9633,8 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 		err = btf_alloc_id(btf);
 		if (err) {
 			btf_free(btf);
-			kvfree(relocated_inline_data);
+			for (i = 0; i < NR_BTF_MODULE_EXTRAS; i++)
+				kvfree(btf_mod->extras[i].data);
 			kfree(btf_mod);
 			goto out;
 		}
@@ -9589,7 +9643,6 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 		mutex_lock(&btf_module_mutex);
 		btf_mod->module = module;
 		btf_mod->btf = btf;
-		btf_mod->btf_inline_data = relocated_inline_data;
 		list_add(&btf_mod->list, &btf_modules);
 		mutex_unlock(&btf_module_mutex);
 
@@ -9600,19 +9653,20 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 		}
 		btf_mod->sysfs_attr = attr;
 
-		if (relocated_inline_data) {
-			char name[MODULE_NAME_LEN + sizeof(".inline")];
+		for (i = 0; i < NR_BTF_MODULE_EXTRAS; i++) {
+			struct btf_module_extra *extra = &btf_mod->extras[i];
+			char name[MODULE_NAME_LEN + sizeof(".global")];
 
-			snprintf(name, sizeof(name), "%s.inline", mod->name);
-			attr = sysfs_btf_add(name, relocated_inline_data,
-					     inline_data_size, false, NULL);
+			if (!extra->data)
+				continue;
+			snprintf(name, sizeof(name), "%s.%s", mod->name, btf_extra_suffixes[i]);
+			attr = sysfs_btf_add(name, extra->data, extra->size, false, NULL);
 			if (IS_ERR(attr)) {
-				kvfree(relocated_inline_data);
-				btf_mod->btf_inline_data = NULL;
-				err = 0;
-				break;
+				kvfree(extra->data);
+				extra->data = NULL;
+				continue;
 			}
-			btf_mod->sysfs_inline_attr = attr;
+			extra->sysfs_attr = attr;
 		}
 		break;
 	case MODULE_STATE_LIVE:
@@ -9646,9 +9700,13 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 			list_del(&btf_mod->list);
 			if (btf_mod->sysfs_attr)
 				sysfs_btf_remove(btf_mod->sysfs_attr);
-			if (btf_mod->sysfs_inline_attr)
-				sysfs_btf_remove(btf_mod->sysfs_inline_attr);
-			kvfree(btf_mod->btf_inline_data);
+			for (i = 0; i < NR_BTF_MODULE_EXTRAS; i++) {
+				struct btf_module_extra *extra = &btf_mod->extras[i];
+
+				if (extra->sysfs_attr)
+					sysfs_btf_remove(extra->sysfs_attr);
+				kvfree(extra->data);
+			}
 			purge_cand_cache(btf_mod->btf);
 			btf_put(btf_mod->btf);
 			kfree(btf_mod);
@@ -9667,7 +9725,7 @@ static struct notifier_block btf_module_nb = {
 
 static int __init btf_module_init(void)
 {
-	btf_vmlinux_inline_lazy_init();
+	btf_vmlinux_extras_init();
 	register_module_notifier(&btf_module_nb);
 	return 0;
 }
diff --git a/kernel/bpf/btf_vmlinux_global.c b/kernel/bpf/btf_vmlinux_global.c
new file mode 100644
index 0000000000000..2a2ba4570d614
--- /dev/null
+++ b/kernel/bpf/btf_vmlinux_global.c
@@ -0,0 +1,28 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Provide kernel BTF global variable information for debugging tools.
+ */
+#include <linux/btf.h>
+#include <linux/init.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+
+#if IS_BUILTIN(CONFIG_DEBUG_INFO_BTF_GLOBAL)
+extern char __start_BTF_global[];
+extern char __stop_BTF_global[];
+#endif
+
+static int __init btf_vmlinux_global_init(void)
+{
+#if IS_BUILTIN(CONFIG_DEBUG_INFO_BTF_GLOBAL)
+	size_t data_size = __stop_BTF_global - __start_BTF_global;
+
+	if (data_size)
+		sysfs_btf_add("vmlinux.global", __start_BTF_global, data_size, true, NULL);
+#endif
+	return 0;
+}
+subsys_initcall(btf_vmlinux_global_init);
+
+MODULE_DESCRIPTION("BTF global variable information for vmlinux");
+MODULE_LICENSE("GPL");
diff --git a/kernel/module/main.c b/kernel/module/main.c
index 34e0204ea37c1..1fe0b25f85374 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -2739,6 +2739,10 @@ static int find_module_sections(struct module *mod, struct load_info *info)
 	mod->btf_inline_data = any_section_objs(info, ".BTF.inline", 1,
 						&mod->btf_inline_data_size);
 #endif
+#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_GLOBAL)
+	mod->btf_global_data = any_section_objs(info, ".BTF.global", 1,
+						&mod->btf_global_data_size);
+#endif
 #ifdef CONFIG_JUMP_LABEL
 	mod->jump_entries = section_objs(info, "__jump_table",
 					sizeof(*mod->jump_entries),
@@ -3195,6 +3199,9 @@ static noinline int do_init_module(struct module *mod)
 #endif
 #if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_INLINE)
 	mod->btf_inline_data = NULL;
+#endif
+#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_GLOBAL)
+	mod->btf_global_data = NULL;
 #endif
 	/*
 	 * We want to free module_init, but be aware that kallsyms may be
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 1d35a99d6cb5d..62a959239cadf 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -441,6 +441,21 @@ config DEBUG_INFO_BTF_INLINE
 	  The information describes inline locations and how to retrieve their
 	  associated parameters.
 
+config DEBUG_INFO_BTF_GLOBAL
+	tristate "Provide information about global variables in BTF"
+	default n
+	depends on DEBUG_INFO_BTF && PAHOLE_VERSION >= 128 && SYSFS
+	select DEBUG_INFO_BTF_MODULES if MODULES
+	help
+	  Generate type information for non-per-CPU variables in .BTF.global
+	  sections, as split BTF relative to the kernel or module BTF. Per-CPU
+	  variables and supporting types remain in the main BTF.
+
+	  If Y, embed the vmlinux global BTF in the kernel image. If M, provide
+	  it in btf_vmlinux_global.ko, loaded on demand when accessing
+	  /sys/kernel/btf/vmlinux.global. Both choices expose variable information
+	  with a ".global" suffix in /sys/kernel/btf, including for modules.
+
 config MODULE_ALLOW_BTF_MISMATCH
 	bool "Allow loading modules with non-matching BTF type info"
 	depends on DEBUG_INFO_BTF_MODULES
diff --git a/scripts/Makefile.btf b/scripts/Makefile.btf
index 8cd8c88d45806..1f466233e2895 100644
--- a/scripts/Makefile.btf
+++ b/scripts/Makefile.btf
@@ -28,9 +28,16 @@ btf-inline-feat := inline
 pahole-flags-$(call test-ge, $(pahole-ver), 132) += --btf_features=$(btf-inline-feat)
 endif
 
-export PAHOLE_FLAGS := $(pahole-flags-y)
 export BTF_INLINE := $(btf-inline)
 
+btf-global := $(CONFIG_DEBUG_INFO_BTF_GLOBAL)
+ifneq ($(btf-global),)
+pahole-flags-y += --btf_features=global_var
+endif
+
+export BTF_GLOBAL := $(btf-global)
+export PAHOLE_FLAGS := $(pahole-flags-y)
+
 resolve-btfids-flags-y :=
 resolve-btfids-flags-$(CONFIG_WERROR) += --fatal_warnings
 resolve-btfids-flags-$(if $(KBUILD_EXTMOD),y) += --distill_base
diff --git a/scripts/Makefile.modfinal b/scripts/Makefile.modfinal
index 01a37ec872b90..15f6f22b915a1 100644
--- a/scripts/Makefile.modfinal
+++ b/scripts/Makefile.modfinal
@@ -56,6 +56,12 @@ endif
 
 targets += $(modules:%.o=%.ko) $(modules:%.o=%.mod.o) .module-common.o
 
+ifeq ($(KBUILD_EXTMOD),)
+ifeq ($(CONFIG_DEBUG_INFO_BTF_GLOBAL),m)
+kernel/bpf/btf_vmlinux_global.ko: $(objtree)/vmlinux.BTF.global
+endif
+endif
+
 # Add FORCE to the prerequisites of a target to force it to be always rebuilt.
 # ---------------------------------------------------------------------------
 
diff --git a/scripts/gen-btf.sh b/scripts/gen-btf.sh
index af40d746f218f..1512d80b9e07b 100755
--- a/scripts/gen-btf.sh
+++ b/scripts/gen-btf.sh
@@ -69,6 +69,7 @@ esac
 gen_btf_data()
 {
 	inline=${BTF_INLINE:+--inline}
+	global=${BTF_GLOBAL:+--global}
 	btf1="${ELF_FILE}.BTF.1"
 	${PAHOLE} -J ${PAHOLE_FLAGS}			\
 		${BTF_BASE:+--btf_base ${BTF_BASE}}	\
@@ -87,6 +88,7 @@ gen_btf_data()
 		${BTF_BASE:+--btf_base ${BTF_BASE}}	\
 		${fmodret_deny:+--fmodret_deny ${fmodret_deny}}	\
 		${inline}				\
+		${global}				\
 		--btf ${btf1} "${ELF_FILE}"
 }
 
@@ -102,19 +104,25 @@ gen_btf_o()
 	${OBJCOPY} --add-section .BTF=${ELF_FILE}.BTF \
 		--set-section-flags .BTF=alloc,readonly ${btf_data}
 	ONLY_SEC="--only-section=.BTF"
-	btf_inline=${ELF_FILE}.BTF.inline
-	if [ "${BTF_INLINE}" = "m" ]; then
-		if [ -f "${btf_inline}" ]; then
-			cp "${btf_inline}" "${objtree}/vmlinux.BTF.inline"
-		else
-			rm -f "${objtree}/vmlinux.BTF.inline"
+	for extra in inline global; do
+		case "${extra}" in
+		inline) mode=${BTF_INLINE} ;;
+		global) mode=${BTF_GLOBAL} ;;
+		esac
+		btf_extra=${ELF_FILE}.BTF.${extra}
+		if [ "${mode}" = "m" ]; then
+			if [ -f "${btf_extra}" ]; then
+				cp "${btf_extra}" "${objtree}/vmlinux.BTF.${extra}"
+			else
+				rm -f "${objtree}/vmlinux.BTF.${extra}"
+			fi
 		fi
-	fi
-	if [ "${BTF_INLINE}" = "y" ] && [ -f "${btf_inline}" ]; then
-		${OBJCOPY} --add-section .BTF.inline=${btf_inline} \
-			--set-section-flags .BTF.inline=alloc,readonly ${btf_data}
-		ONLY_SEC="${ONLY_SEC} --only-section=.BTF.inline"
-	fi
+		if [ "${mode}" = "y" ] && [ -f "${btf_extra}" ]; then
+			${OBJCOPY} --add-section .BTF.${extra}=${btf_extra} \
+				--set-section-flags .BTF.${extra}=alloc,readonly ${btf_data}
+			ONLY_SEC="${ONLY_SEC} --only-section=.BTF.${extra}"
+		fi
+	done
 	${OBJCOPY} ${ONLY_SEC} --strip-all ${btf_data}
 
 	# Change e_type to ET_REL so that it can be used to link final vmlinux.
@@ -136,15 +144,21 @@ embed_btf_data()
 	if [ -f "${btf_base}" ]; then
 		${OBJCOPY} --add-section .BTF.base=${btf_base} ${ELF_FILE}
 	fi
-	btf_inline=${ELF_FILE}.BTF.inline
-	case "${ELF_FILE}" in
-	*/btf_vmlinux_inline.ko)
-		btf_inline=${BTF_BASE}.BTF.inline
-		;;
-	esac
-	if [ -n "${BTF_INLINE}" ] && [ -f "${btf_inline}" ]; then
-		${OBJCOPY} --add-section .BTF.inline=${btf_inline} ${ELF_FILE}
-	fi
+	for extra in inline global; do
+		case "${extra}" in
+		inline) mode=${BTF_INLINE} ;;
+		global) mode=${BTF_GLOBAL} ;;
+		esac
+		btf_extra=${ELF_FILE}.BTF.${extra}
+		case "${ELF_FILE}" in
+		*/btf_vmlinux_${extra}.ko)
+			btf_extra=${BTF_BASE}.BTF.${extra}
+			;;
+		esac
+		if [ -n "${mode}" ] && [ -f "${btf_extra}" ]; then
+			${OBJCOPY} --add-section .BTF.${extra}=${btf_extra} ${ELF_FILE}
+		fi
+	done
 	btf_ids="${ELF_FILE}.BTF_ids"
 	if [ -f "${btf_ids}" ]; then
 		${RESOLVE_BTFIDS} --patch_btfids ${btf_ids} ${ELF_FILE}
@@ -158,6 +172,8 @@ cleanup()
 	rm -f "${ELF_FILE}.BTF.inline"
 	rm -f "${ELF_FILE}.BTF.inline.link"
 	rm -f "${ELF_FILE}.fmodret_deny"
+	rm -f "${ELF_FILE}.BTF.global"
+	rm -f "${ELF_FILE}.BTF.global.link"
 	if [ "${BTFGEN_MODE}" = "module" ]; then
 		rm -f "${ELF_FILE}.BTF.base"
 		rm -f "${ELF_FILE}.BTF_ids"
diff --git a/scripts/link-vmlinux.sh b/scripts/link-vmlinux.sh
index d5710e900bd40..eaf4fed39f34c 100755
--- a/scripts/link-vmlinux.sh
+++ b/scripts/link-vmlinux.sh
@@ -295,13 +295,14 @@ vmlinux_link "${VMLINUX}"
 
 if is_enabled CONFIG_DEBUG_INFO_BTF; then
 	info BTFIDS ${VMLINUX}
+	set -- --patch_btfids "${btfids_vmlinux}"
 	if [ "${BTF_INLINE}" = "m" ]; then
-		${RESOLVE_BTFIDS} --patch_btfids ${btfids_vmlinux} \
-			--btf_link .BTF.inline:btf_vmlinux_inline:vmlinux.BTF.inline \
-			${VMLINUX}
-	else
-		${RESOLVE_BTFIDS} --patch_btfids ${btfids_vmlinux} ${VMLINUX}
+		set -- "$@" --btf_link .BTF.inline:btf_vmlinux_inline:vmlinux.BTF.inline
+	fi
+	if [ "${BTF_GLOBAL}" = "m" ]; then
+		set -- "$@" --btf_link .BTF.global:btf_vmlinux_global:vmlinux.BTF.global
 	fi
+	${RESOLVE_BTFIDS} "$@" "${VMLINUX}"
 fi
 
 mksysmap "${VMLINUX}" System.map
diff --git a/scripts/package/kernel.spec b/scripts/package/kernel.spec
index 8f0933cbbe452..f2b8c2006f2a4 100644
--- a/scripts/package/kernel.spec
+++ b/scripts/package/kernel.spec
@@ -68,13 +68,13 @@ This package provides debug information for the kernel image and modules from th
 %undefine _debugsource_packages
 %undefine _debuginfo_subpackages
 
-# Preserve .BTF,  .BTF.base and .BTF.inline sections in kernel modules during
+# Preserve .BTF, .BTF.base, .BTF.inline and .BTF.global sections in modules during
 # debuginfo stripping. find-debuginfo.sh uses eu-strip which removes
 # non-allocated ELF sections like .BTF by default. .BTF.base is required for
 # BTF distillation support; without it, module BTF validation fails.
 %global with_keep_section %(%{__find_debuginfo} --help 2>&1 | grep -c keep-section)
 %if %{with_keep_section}
-%global _find_debuginfo_opts -r --keep-section .BTF --keep-section .BTF.base --keep-section .BTF.inline
+%global _find_debuginfo_opts -r --keep-section .BTF --keep-section .BTF.base --keep-section .BTF.inline --keep-section .BTF.global
 %else
 %global _find_debuginfo_opts -r
 %endif
diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index ce0db4be4d260..f4c6195ebfd04 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -24,6 +24,7 @@ CONFIG_CRYPTO_ECB=y
 CONFIG_CRYPTO_AES=y
 CONFIG_DEBUG_INFO=y
 CONFIG_DEBUG_INFO_BTF=y
+CONFIG_DEBUG_INFO_BTF_GLOBAL=y
 CONFIG_DEBUG_INFO_BTF_INLINE=y
 CONFIG_DEBUG_INFO_DWARF4=y
 CONFIG_DMABUF_HEAPS=y
diff --git a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c b/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
index 3fde8598189f4..4472518e7fb19 100644
--- a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
+++ b/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
@@ -11,7 +11,32 @@
 #include <unistd.h>
 
 #define BTF_SYSFS_DIR		"/sys/kernel/btf"
-#define BTF_INLINE_SUFFIX	".inline"
+
+static void test_btf_global_types(struct btf *btf)
+{
+	__u32 start_id = btf__type_cnt(btf__base_btf(btf));
+	__u32 i;
+
+	for (i = start_id; i < btf__type_cnt(btf); i++) {
+		const struct btf_type *t = btf__type_by_id(btf, i);
+
+		if (!ASSERT_TRUE(btf_is_var(t) || btf_is_datasec(t) || btf_is_decl_tag(t),
+				 "global_record_kind"))
+			return;
+		if (btf_is_var(t))
+			ASSERT_LT(t->type, start_id, "global_variable_type_in_base");
+		if (btf_is_datasec(t))
+			ASSERT_NEQ(strcmp(btf__name_by_offset(btf, t->name_off), ".data..percpu"),
+				   0, "percpu_section_in_base");
+		if (btf_is_decl_tag(t)) {
+			if (!ASSERT_GE(t->type, start_id, "global_decl_tag_target_in_global") ||
+			    !ASSERT_LT(t->type, btf__type_cnt(btf), "global_decl_tag_target_valid"))
+				return;
+			ASSERT_TRUE(btf_is_var(btf__type_by_id(btf, t->type)),
+				    "global_decl_tag_target_is_var");
+		}
+	}
+}
 
 static void test_btf_mmap_sysfs(const char *path, struct btf *base)
 {
@@ -84,7 +109,7 @@ static void test_btf_mmap_sysfs(const char *path, struct btf *base)
 		close(fd);
 }
 
-static void test_btf_inline_sysfs_all(void)
+static void test_btf_extra_sysfs_all(const char *suffix)
 {
 	struct btf *vmlinux_btf;
 	struct dirent *dentry;
@@ -102,11 +127,11 @@ static void test_btf_inline_sysfs_all(void)
 	}
 
 	while ((dentry = readdir(dir)) != NULL) {
-		struct btf *base_btf = NULL, *module_btf = NULL, *inline_btf = NULL;
-		char btf_path[PATH_MAX], inline_path[PATH_MAX];
+		struct btf *base_btf = NULL, *module_btf = NULL, *extra_btf = NULL;
+		char btf_path[PATH_MAX], extra_path[PATH_MAX];
 		struct stat st;
 
-		/* Skip ".", ".." and "foo.inline" */
+		/* Skip ".", ".." and BTF extensions such as "foo.global". */
 		if (strstr(dentry->d_name, "."))
 			continue;
 
@@ -115,9 +140,9 @@ static void test_btf_inline_sysfs_all(void)
 
 		if (snprintf(btf_path, sizeof(btf_path), "%s/%s",
 			     BTF_SYSFS_DIR, dentry->d_name) >= sizeof(btf_path) ||
-		    snprintf(inline_path, sizeof(inline_path), "%s/%s%s",
-			     BTF_SYSFS_DIR, dentry->d_name, BTF_INLINE_SUFFIX) >=
-			     sizeof(inline_path)) {
+		    snprintf(extra_path, sizeof(extra_path), "%s/%s%s",
+			     BTF_SYSFS_DIR, dentry->d_name, suffix) >=
+			     sizeof(extra_path)) {
 			ASSERT_FAIL("BTF sysfs path is too long\n");
 			break;
 		}
@@ -134,20 +159,23 @@ static void test_btf_inline_sysfs_all(void)
 			}
 			base_btf = module_btf;
 		}
-		if (stat(inline_path, &st)) {
+		if (stat(extra_path, &st)) {
 			err = errno;
 			if (err != ENOENT)
-				ASSERT_OK(err, "stat_inline_btf");
+				ASSERT_OK(err, "stat_extra_btf");
 			btf__free(module_btf);
 			continue;
 		}
 		if (base_btf == vmlinux_btf)
-			test_btf_mmap_sysfs(inline_path, base_btf);
-		inline_btf = btf__parse_split(inline_path, base_btf);
-		err = libbpf_get_error(inline_btf);
-		if (!err)
-			btf__free(inline_btf);
-		ASSERT_OK(err, "parse_inline_btf");
+			test_btf_mmap_sysfs(extra_path, base_btf);
+		extra_btf = btf__parse_split(extra_path, base_btf);
+		err = libbpf_get_error(extra_btf);
+		if (!err) {
+			if (!strcmp(suffix, ".global"))
+				test_btf_global_types(extra_btf);
+			btf__free(extra_btf);
+		}
+		ASSERT_OK(err, "parse_extra_btf");
 		btf__free(module_btf);
 	}
 	closedir(dir);
@@ -158,5 +186,6 @@ static void test_btf_inline_sysfs_all(void)
 void test_btf_sysfs(void)
 {
 	test_btf_mmap_sysfs("/sys/kernel/btf/vmlinux", NULL);
-	test_btf_inline_sysfs_all();
+	test_btf_extra_sysfs_all(".inline");
+	test_btf_extra_sysfs_all(".global");
 }
-- 
2.52.0

