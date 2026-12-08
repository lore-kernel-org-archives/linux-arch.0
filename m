Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796691897;
	b=0IIELY+4581hGMs0qupomODW+p6sT+g/bqsL8VPm4QCUQ8NduxwZ8xSBSL1YEzakf/HB
	 y1QN+W/WPTF2gTjpIeN4cSxRec3PJVMkuzhF+bUmu1u+LKr6AioWM/36BiBP9yO9Q2oGX
	 NDHvIMt9Q8HqrjRS/pe+8ChNMHaawzBAUVxBU+V2CI34d9GfbKTmWYUsIpsAlikQGmHPh
	 6YrqFqoIFc6/O0JxTXp0tysGvWmZCSPjo/4iD+2Hb++LA9FsRqW0ykdtFWmDGamVlbI1r
	 EiPIBGK9DB/V26WFAb77q29OJ4gE5tHGDxoYbFnCI+/LtMmVyzenaS/O1SyToYymBxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=yYYmNJ18nSKFnmjVH37HbfrJDJL1EB/2pbH9iQkBQoY=;
	b=RBxA+4OQEuq6KOnUSycrXMNQjtaDzc/6Fzl2/Y2mMhkJWXITJMALj+0t4zQhxmdl4Mee
	 Y+ROIekGYISkJjN69N+C0KTkjY2ozTb9CAkbnZ4NSVQTkKnCpIimoMuX1Mpv3+qNBy4FS
	 JXRNl64rnta/ZxyF+cKIa57R7hO5qQF8zxIbd3i/JUnuWPnkBuuokoJxkmR2U6uzZd/ih
	 LBtWyY/Evjqd9V00RZKFUB+wHZbdNLu+A0mQ9qfbp9r8Bnivj7auGJXIiR9zjGcKLk06m
	 RpKKGniM8P9sJK5w9EioFp5MFJrMDmrVrFEiKa0rqA7zbeaVPotEwRtuOiEeaZZLkig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=B9ujqWFy;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b="ydNX/h1Q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE1A606A68B;
	Tue,  8 Dec 2026 01:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BE1A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=B9ujqWFy;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ydNX/h1Q
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7Jf7SM1670917;
	Tue, 8 Dec 2026 01:04:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=yYYmNJ18nSKFnmjVH37HbfrJDJL1EB/2pbH9iQkBQoY=; b=
	B9ujqWFysBICepEYCvuE8GJdPELyre5/TuLv7DsGOGhTgOEoVs2O8eFU4oB4rCUA
	/DbyrRHozoZ/Oz7B/Ssgy2UUjSKUwaQ2x8MWeWFappjNq56aB9RkZZDgmcJUEiq8
	Exk4YAW8BWt8/FUYsPPBmlz2p3o7hLgCVvb7bf9zi9iboLoS+XXz12xU4g9ySZ4c
	1Q5MlM/yf7NhJspGbBdj2lVJlAhmmi6tTK5eN8LpMYY5bwoa/+PhzcEmnDeoUekB
	OB/xXhYrmrELPPDukx7Bm3KgYLAfI80pQlRkThiXVeoziLHw3OkWCNomE41Nn9Wo
	2t3z1mjDg2Ivn1AanNpeTw==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc91abu7j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Tue, 08 Dec 2026 01:04:14 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B80NQnd3142283;
	Tue, 8 Dec 2026 01:04:14 GMT
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012049.outbound.protection.outlook.com [40.107.200.49])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4je7aarx9n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Tue, 08 Dec 2026 01:04:13 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MzK6aG83MmkARTEUEeUj22xC6um4qP2Tuqki5L+rbHS0XMbP3VUXiBFlBPBl9N7h6N7ibnk0ht/I+OI0tz6j7TW0A1JQiIjOKo8uM8VkbyrbuA4eaEvplEkZsxV0HBj+R2pf9Bh/peHwC6Qa0zWnMLTaD0VrsdfhGfo6Nt6waUTzy55Pk+CjOS6TpSZutfQyRURrltmnaWoPaSTUCvHdH0ms5J+VK1vjlnnVQeisXCk+Z/Q4VlL+JTBQE9tfAno5RSSQw2WB00aapnFSagFWTIkNc1zQq5rJpow5z659T2vegJuktqLaiDrkQsMgnorvaQS8hVwwOMyVANTuPn83VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yYYmNJ18nSKFnmjVH37HbfrJDJL1EB/2pbH9iQkBQoY=;
 b=XaFu4+iV65kx5AKuSnsy0IstHENH6Y5Ld3dY6FhO13LINP7uGiCdkYsp1fKscgACodwP3GYwAIgIDZGaxlgsxcO+7Kjo8J5FyDvNEuytSNpyOAJewGuyORfkMnBTZka3yv1M613T4K6x8Cyc9bvAXH1AG9eEp0VA9PDfa8IgfmhBFLx7byqtc5GroBWj7g69zLnGr01iwHhhIFFptlUUFwgogErkHOPYAhz/ZUviJFjalw3oUFWgV2QOYDm3oU2Bh9DgdGygbGkN2I/R9WopwM9OWn1xJsyeM8YXT9G5T06plwZlSV4gCiSwQfahfAwEbCDtN0OqFcxQsLOGe6SRKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yYYmNJ18nSKFnmjVH37HbfrJDJL1EB/2pbH9iQkBQoY=;
 b=ydNX/h1QtNPO2LIN+UwczFTU0G3cVxOmTPmmjVBijA2eaA/kn9fG3FkYpJDOc76ZqHFiwTGRQg4f+oKrLnsZH5J4Uzg0F78sOsHCalG0kzPfcVE8R5FumaadW6HtywptDviS+B26Bzk0iJue0MD1hefS35tqxytMcmvMyLvBEiU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by DM4PR10MB6743.namprd10.prod.outlook.com (2603:10b6:8:10d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 8 Dec
 2026 01:04:06 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:04:06 +0000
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
Subject: [PATCH bpf-next 1/6] libbpf: Deduplicate VARs, respecting DECL_TAG
Date: Mon,  7 Dec 2026 17:03:39 -0800
Message-ID: <20261208010400.2462647-2-stephen.s.brennan@oracle.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8P220CA0055.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:2d9::23) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: cf727059-58c9-4fd1-51a6-08df54c72841
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|261021135927099003|10067099003|261026140227099003|261021123027099003|56012099006|261102123227099003|261021121427099003|261009223027099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|18002099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	UQ7Vm0XaYj8g3OzihaSTmaycYsrrHjBM59jy3f4lWz+kMxHtBZZr91fRkflm7JajKJH9lupmQ4wMhCGvJCPX70QCUaeir5KM3fcVZPGsCDu44gmGQub/UGF/wu0qtL+y8ShLaR8nDFm6/9udoCMyAW+VpELMjpQwMQLj7zPqWnrvHZBqjA7keKlUd0b0EFEnnMEOKmSXR3JoQLWLdTtEvvZ4VVkomMKMCQ2ai0y0VP1iRi/kZIDG1q1XDjJJa0tUCwz0rMvkuwdq6CDCR+EpCgtGjjfevzjWsJqE4IbH0Q1av97nBX9sHJzgidncegDVRksaiterh2lNDJqigpG9JmlDUrcurdmHSbJhQlsrzZ/j8iHbd6nVnFqLhdJSJ53MVnGQB41Pno2ld1vBjwm0mbN6eTv7IUNjxrBHCWO3fS1SOOO7EBYaWcitvTKdprcAQS5nKnlr8JPW62jHDAfovc7GtAgINLx1orxvheWk0BzcMvGSAF6pRp+ee/14hIscZCEZrqN5DdpoWzUT0YymMWWRuPcpqJQ8COPghht6799FBDuG5/BBFxJec/lgHH/8mvIym02JY/xSpK10/biyXk3Nu2ejBi0YHDg3qlWUruehQtnuLrrCYSIB/HdDOFEsmXEJnIkHng0rlnIJYdYTiRzR3Juh68RtK1l+4R2r4ow=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(261021135927099003)(10067099003)(261026140227099003)(261021123027099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(18002099003)(22082099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mLrklSG+jtapmuYN6R3f0FvcfkHzeTr/rsWuGQv10fVW1viRh8TNHl/HBgg0?=
 =?us-ascii?Q?v9CDNdyFPZE0KjL6n6r8ZfldsX+heSFlOYyCr0iDUZ4O8a/fH4bDkNGNhS8s?=
 =?us-ascii?Q?sYyAU/TgzMPI/mwB/pmbjN3FMj5ZyMrxwt+M6rntOIC5fkj57/p2Ooi34Vvy?=
 =?us-ascii?Q?qJzn/N1Zff/vfkw3VxeeMuYJLeH52sbkx17TEp5c/S8BANBHUHfF3HI9RLqu?=
 =?us-ascii?Q?P+HSUtdKak43NCrTpP2uc/Iyrb0T+tqxbnFXNCRbo26W6QI4HLBcoywVqa+/?=
 =?us-ascii?Q?HzcxnScujJiEqPeYfmC6WW16oVEtkrXQUYdjrU7eNAvm3kjquCO4NXzcIhIb?=
 =?us-ascii?Q?SOseet7pIs0xSdOceBolynUbZVuP8LQFtbT4pL5LUYgcz/nmLenLmsvEUek8?=
 =?us-ascii?Q?4i3dg18L19YE8kkKoljRfDjCkJlpeU21yMBlsd6MNecIu1b8kgjoTASW8Fh9?=
 =?us-ascii?Q?a9mYGi4Zob7idRbmoUuygv28bHSNqadaa5x19HXsaonWwdhvdlAZk1hHf/T5?=
 =?us-ascii?Q?Fi9cBtGmo3T1Lg4c03DZhD4oJQS64A9aJK2SIjYxVzntNUT2ky/f+JzNtvtj?=
 =?us-ascii?Q?eiGPpn5revhoLeOKOaov3MaTQSX/ynNml+vnxFx0/7XqSN2dJ13mG4lgsOvD?=
 =?us-ascii?Q?4ZEzYNUQKrtagQ+j0evQk1PJ0jDLbVclagHbZCuBSsKbfqXyKF8nLEKBF61b?=
 =?us-ascii?Q?LjL9101Jti1QQydgYzgWElJf/Vf4toXfMMCT242a3fHv4sYY2T1UTSS4/Qou?=
 =?us-ascii?Q?LeZhV/p9n54uBQteAaXEYF1zG6Z4EsxKfgEYLrqUGP7YPlb5UMDrFDKK6fmz?=
 =?us-ascii?Q?38X2t2lMkk6ynkE5qTnOKW/Og3Yl6beAeF6H99HOiPO6usJiEgTZkCbYx581?=
 =?us-ascii?Q?CwflDeFqyWAAWqYQl+EyFxxXYIx8zHjrqyufO93Q2EkOc+WRLoQCWWFw2jlA?=
 =?us-ascii?Q?lZxPoJ/dSSx3+musCFcFuxAtfiefbi1U7DX6QMU3If0p2ermceUk2aH6hEmB?=
 =?us-ascii?Q?gvyeQteCllLXxO/J6ahOUgJgjQOYeSrzY0pZwWumz/BWhPznbhiKQkUu5hTR?=
 =?us-ascii?Q?WN0kIkfiTK07VnxmIYyyLC8ziXtmBcOT8eOHXy1aHmtTibBtD06XkqAzLifc?=
 =?us-ascii?Q?RaPrZZMtTpBYrYT2KCPWKXo/X1JntxSHhyn/Brgdv588MlvxvM+qZJE8qXDS?=
 =?us-ascii?Q?/z6Fc55QNuS9M2e5qE+J1zbgZNTwKJAQ7u1ArnVc2xy20S7nMjWgRBEyLqgM?=
 =?us-ascii?Q?VGumu2JN1iinhfWmij5csb/7va5r3Bj9a3/5etsA5jPmR8HrPzOhdxJCGFzZ?=
 =?us-ascii?Q?rhkurIBRVY4aBv+D5ye016G/lGFy10dz1OYE1nZ/Qdlf7LyznYkGEEpaYO+u?=
 =?us-ascii?Q?j3L6BubisRbLRofl37vRDH11ysWVZr7yyjH+IhXk9AsF4MtiFSsheXJN00u8?=
 =?us-ascii?Q?u4eVuuKtFb8drrOHUoWw1tWj9uqFsCVf1HPyUv3197UB+0E5zlyKmj+8AhZ9?=
 =?us-ascii?Q?8ARDB9etgZ8XJdaBg9nAe0SSUM+htgbniEy8gkmDv9eS0TbkxDVtdR4Rerqn?=
 =?us-ascii?Q?JiYMYSIQk0AvQ8Vi+1jQghYySOXtKUEfTYUBlWslXO4Fjadfoa5gL4Y+KrQV?=
 =?us-ascii?Q?t3Werdl//l4PyhRltYT0gPg18UIzPOUhqJQohe71Pxp1XYkOVTWJ/1llDnit?=
 =?us-ascii?Q?jlMvRWpGf2cL051u655yAalCd2vsHGlD6MZ/aEj6lpKHwr5KtNA4IQLD88ew?=
 =?us-ascii?Q?R3EjGFed1CGcA6TEwEogCdtKWDfW2V0=3D?=
X-Exchange-RoutingPolicyChecked:
	H+EDqsW4b/V9PDNyfdPjSA4IWeNno0+9lemr+Pghy6LErg3kdAHtdr96u6U09elDOWQ4lijpzkr9KYBeN3DhpuzD1wNUEDc+fknpSRBavUJ8bgBUtkiIDExpbrTUxeGPUiNgINRcrdywfkhp940KXv83Hdk+R18CtssNfxSwH26zzZS5LYlhOYHyKGRIYzVyZPvfNAw5lpuCkHuotf0ANvEDcsIMPNFaHWsZxz+o+IrcXJPFGOvodOm6jTLTmAjwvry4v/vgGud42MiJK5A9TEAdFeJGSYPQOW8/mRxtQaTtpCSr5UfJ7lLIwZpl+qxyfjn1ZmHoEMPgBMTyg0dTUg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	P2IU+vk+cN5MYJ+71Gke6/IbmYwDefkIFukEN4mbD/iguS2eIBKImyOsnbBj1YZ0WBYp9VA2xCNd/HqihLYshSFRFtBC9rKA2SEvSWQ/RM4/83ESPY2WmfLgmkYzfBtmVGk8kz8krE5Ayp96QiDFhD4eOkiTJDxGJXeOyvonh0ufoITGo38qWXsSv8ghKpJ64qV6mWtZziroMVUzdGUr0pwS1C6KVYFELk+I5ZXA8xsZc3gDdugkbxGdnzf818BadzifGfPUIXrBeScr23JS+glpHlKw2JwwgCeao6HK2pUPK+uG51NcwB1SenaEF4YcMaHtN6A3gLp6DuPEO+guAthjP6O/viya0S8OcLkqFpCR8whsAmZTV1kBO7JCUZxCRLL3/YgfcDKsRVW1ATXKDoHlrla0nQmSowQPNg/s1UFYoQjaqS1yKpCL6ZshL2C33O1fUkRuBtCJIp5feIanAaEVsJvbbA1oQRorpQiOBC62vWmKk4q23bwrFXiY/AjBOHfjI9eovYSfHfkE08DQ2vpHAvWBhzt15Vc21gH712FrBcdtU0DRLdtdJRe8ophzNLcUBMj0LyfOB75ODm1P/w/LLkp8xy8GJ7JKzMMhBmA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf727059-58c9-4fd1-51a6-08df54c72841
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:04:06.2697
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UnRdtFWxCKRouZ2itDO6Nr0EseQZLUuodJtb6vjHP7gu7tbPcbMLdSTnQ+YIJ0MHuD60hJrUWs6ia1NeptU4QTp9qWJ7VPYYGfw60rWOy+8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6743
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxlogscore=999 spamscore=0 malwarescore=0 mlxscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080004
X-Proofpoint-GUID: lCp5DXFrh30-tGrsX3qTuz2N7T2Wzz49
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwMyBTYWx0ZWRfX5YGlJI/ozpal
 7Ja3oxpTv/rnxHrTygQKgMhwWuOI30ZV+eH3/iWeGC7JALA4hUU75JdjhtFpNiTXiCHZkjRrBkT
 s115rdwWEV5RHRShXrAkqgd2utyBSgHco0TiHrs+xYia3mP3OJkmEWGd6DLgHlWyBqlGwa2x3Vs
 A3RDzPvnBPk7dgrzILBHR7PYsNKvs0Aryu5IslsBop3lX2FgEBxJHydI3+pybE7LcIYd81KkawI
 ojMIXsm724ufpgeWqEfJUqJSBqUpZLsm3uDU74qWWDUEPLBLKJJ2QRsJ4n22Y71WFEnUjTREHql
 0JE5bEs9tBk34LZaGNp3Y3UQNz/Lj45l75xjI76dErZIh6hwur++XYpBwP9EECxuFGFMuoBa4+3
 wCiQSxHwlrSwILqsYVrFdqP8m+7+wHQa8cWHaQzgB9wjJcUjB2j9qznGq4Wtbp1AP20/5tj86TZ
 ljZ9oOpJ/KDuXrhCVkQ==
X-Proofpoint-ORIG-GUID: lCp5DXFrh30-tGrsX3qTuz2N7T2Wzz49
X-Authority-Analysis: v=2.4 cv=eYCo7LEH c=1 sm=1 tr=0 ts=6b17578f cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x4eqshVgHu-cdnggieHk:22 a=yPCof4ZbAAAA:8 a=ie-gS8WqfOavgS4ILaYA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwMyBTYWx0ZWRfX3ltHRho7b/Ve
 nSMpU1XihBrpUK6aJKr61ZAnMMLamkhNNaWnNMICBXtdF3djG3HqQgNGFZJVVlq0kdALJbJFfo3
 uibGishhS/umtfmwMU31WfUM1Pgj2Vuimvs47rXdYE6GXWEjpMZK

VAR types are currently self-canonical and never deduplicated. When
including all global variables in BTF, duplicates may be introduced
thanks to overridden weak symbol declarations. This duplication isn't
terribly significant in terms of size, but it will make deduplicating
DATASEC contents harder.

One snag is that VAR types are modified by incoming DECL_TAGs. Two VARs
should only be considered equivalent if they have matching DECL_TAG
sets. Split out the deduplication of DECL_TAG types from the other ref
types. After ref types are deduplicated, deduplicate the VARs (taking
into account the incoming DECL_TAGs), and once this is complete,
deduplicate DECL_TAGs.

Interestingly, we do not currently treat DECL_TAGs as modifying any
other type during deduplication. For instance, two STRUCTs whose
contents are equivalent, yet one is modified by a DECL_TAG, will be
merged, resulting in a union of DECL_TAGs. This existing behavior does
not make sense for VARs (and arguably does not make sense for other
types, but that's a separate issue for a separate patch).

Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
---
 tools/lib/bpf/btf.c                          | 165 ++++++++++++++++++-
 tools/testing/selftests/bpf/prog_tests/btf.c |  94 ++++++++++-
 2 files changed, 246 insertions(+), 13 deletions(-)

diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
index a4bf01403a433..2e4ebc43dbe65 100644
--- a/tools/lib/bpf/btf.c
+++ b/tools/lib/bpf/btf.c
@@ -4067,6 +4067,8 @@ static int btf_dedup_strings(struct btf_dedup *d);
 static int btf_dedup_prim_types(struct btf_dedup *d);
 static int btf_dedup_struct_types(struct btf_dedup *d);
 static int btf_dedup_ref_types(struct btf_dedup *d);
+static int btf_dedup_vars(struct btf_dedup *d);
+static int btf_dedup_decl_tags(struct btf_dedup *d);
 static int btf_dedup_resolve_fwds(struct btf_dedup *d);
 static int btf_dedup_compact_types(struct btf_dedup *d);
 static int btf_dedup_remap_types(struct btf_dedup *d);
@@ -4175,16 +4177,18 @@ static int btf_dedup_remap_types(struct btf_dedup *d);
  * Algorithm summary
  * =================
  *
- * Algorithm completes its work in 7 separate passes:
+ * Algorithm completes its work in 9 separate passes:
  *
  * 1. Strings deduplication.
  * 2. Primitive types deduplication (int, enum, fwd).
  * 3. Struct/union types deduplication.
  * 4. Resolve unambiguous forward declarations.
  * 5. Reference types deduplication (pointers, typedefs, arrays, funcs, func
- *    protos, and const/volatile/restrict modifiers).
- * 6. Types compaction.
- * 7. Types remapping.
+ *    protos, and const/volatile/restrict modifiers), except declaration tags.
+ * 6. Variable deduplication, including incoming declaration tag sets.
+ * 7. Declaration tag deduplication, using canonical target IDs.
+ * 8. Types compaction.
+ * 9. Types remapping.
  *
  * Algorithm determines canonical type descriptor, which is a single
  * representative type for each truly unique type. This canonical type is the
@@ -4257,6 +4261,16 @@ int btf__dedup(struct btf *btf, const struct btf_dedup_opts *opts)
 		pr_debug("btf_dedup_ref_types failed: %s\n", errstr(err));
 		goto done;
 	}
+	err = btf_dedup_vars(d);
+	if (err < 0) {
+		pr_debug("btf_dedup_vars failed: %s\n", errstr(err));
+		goto done;
+	}
+	err = btf_dedup_decl_tags(d);
+	if (err < 0) {
+		pr_debug("btf_dedup_decl_tags failed: %s\n", errstr(err));
+		goto done;
+	}
 	err = btf_dedup_compact_types(d);
 	if (err < 0) {
 		pr_debug("btf_dedup_compact_types failed: %s\n", errstr(err));
@@ -4417,8 +4431,8 @@ static struct btf_dedup *btf_dedup_new(struct btf *btf, const struct btf_dedup_o
 	for (i = 1; i < type_cnt; i++) {
 		struct btf_type *t = btf_type_by_id(d->btf, i);
 
-		/* VAR, DATASEC and LOCSEC are never deduped and are self-canonical */
-		if (btf_is_var(t) || btf_is_datasec(t) || btf_is_locsec(t))
+		/* DATASEC and LOCSEC are never deduped and are self-canonical */
+		if (btf_is_datasec(t) || btf_is_locsec(t))
 			d->map[i] = i;
 		else
 			d->map[i] = BTF_UNPROCESSED_ID;
@@ -4934,7 +4948,10 @@ static int btf_dedup_prep(struct btf_dedup *d)
 		case BTF_KIND_VAR:
 		case BTF_KIND_DATASEC:
 		case BTF_KIND_LOCSEC:
-			/* VAR DATASEC and LOCSEC are never hash/deduplicated */
+			/*
+			 * Variables are indexed later, together with their tags.
+			 * DATASEC and LOCSEC are never deduplicated.
+			 */
 			continue;
 		case BTF_KIND_CONST:
 		case BTF_KIND_VOLATILE:
@@ -5903,12 +5920,144 @@ static int btf_dedup_ref_type(struct btf_dedup *d, __u32 type_id)
 	return new_id;
 }
 
+struct btf_var_tag {
+	__u32 target;
+	__u32 name;
+	bool kflag; /* Distinguish declaration attributes from ordinary tags. */
+};
+
+static int btf_var_tag_cmp(const void *p1, const void *p2)
+{
+	const struct btf_var_tag *a = p1, *b = p2;
+
+	if (a->target != b->target)
+		return a->target < b->target ? -1 : 1;
+	if (a->name != b->name)
+		return a->name < b->name ? -1 : 1;
+	return (a->kflag > b->kflag) - (a->kflag < b->kflag);
+}
+
+static int btf_dedup_vars(struct btf_dedup *d)
+{
+	__u32 type_cnt = btf__type_cnt(d->btf), nr_tags = 0, n = 0;
+	struct btf_var_tag *tags;
+	struct hashmap_entry *entry;
+	struct btf_type *t, *cand;
+	__u32 *starts, id, i, cand_id, count;
+	int err = -ENOMEM;
+	long h;
+
+	/*
+	 * Create a sorted set of incoming DECL_TAGs for each VAR. Equivalent
+	 * VARs are only merged if they have identical DECL_TAG sets.
+	 */
+	for (id = 1; id < type_cnt; id++) {
+		t = btf_type_by_id(d->btf, id);
+		if (!btf_is_decl_tag(t))
+			continue;
+		if (t->type >= type_cnt)
+			return -EINVAL;
+		if (btf_is_var(btf_type_by_id(d->btf, t->type)))
+			nr_tags++;
+	}
+	tags = calloc(nr_tags ?: 1, sizeof(*tags));
+	starts = calloc(type_cnt + 1, sizeof(*starts));
+	if (!tags || !starts)
+		goto out;
+	for (id = 1; id < type_cnt; id++) {
+		t = btf_type_by_id(d->btf, id);
+		if (!btf_is_decl_tag(t))
+			continue;
+		if (!btf_is_var(btf_type_by_id(d->btf, t->type)))
+			continue;
+		tags[n++] = (struct btf_var_tag) {
+			.target = t->type,
+			.name = t->name_off,
+			.kflag = btf_kflag(t),
+		};
+	}
+	qsort(tags, n, sizeof(*tags), btf_var_tag_cmp);
+	for (i = 0, n = 0; i < nr_tags; i++) {
+		if (n && !btf_var_tag_cmp(&tags[n - 1], &tags[i]))
+			continue;
+		tags[n++] = tags[i];
+		starts[tags[n - 1].target + 1]++;
+	}
+	for (id = 1; id <= type_cnt; id++)
+		starts[id] += starts[id - 1];
+
+	for (id = 1; id < type_cnt; id++) {
+		t = btf_type_by_id(d->btf, id);
+		if (!btf_is_var(t))
+			continue;
+		if (id >= d->btf->start_id)
+			t->type = resolve_type_id(d, t->type);
+		h = hash_combine(btf_hash_common(t), btf_var(t)->linkage);
+		count = starts[id + 1] - starts[id];
+		h = hash_combine(h, count);
+		for (i = starts[id]; i < starts[id + 1]; i++) {
+			h = hash_combine(h, tags[i].name);
+			h = hash_combine(h, tags[i].kflag);
+		}
+		d->map[id] = id;
+		if (id >= d->btf->start_id) {
+			for_each_dedup_cand(d, entry, h) {
+				cand_id = entry->value;
+				cand = btf_type_by_id(d->btf, cand_id);
+				if (!btf_is_var(cand) || !btf_equal_common(t, cand) ||
+				    btf_var(t)->linkage != btf_var(cand)->linkage ||
+				    count != starts[cand_id + 1] - starts[cand_id])
+					continue;
+				for (i = 0; i < count; i++) {
+					struct btf_var_tag *a = &tags[starts[id] + i];
+					struct btf_var_tag *b = &tags[starts[cand_id] + i];
+
+					if (a->name != b->name || a->kflag != b->kflag)
+						break;
+				}
+				if (i == count) {
+					d->map[id] = cand_id;
+					break;
+				}
+			}
+		}
+		if (d->map[id] == id && btf_dedup_table_add(d, h, id))
+			goto out;
+	}
+	err = 0;
+out:
+	free(tags);
+	free(starts);
+	return err;
+}
+
 static int btf_dedup_ref_types(struct btf_dedup *d)
 {
 	int i, err;
 
 	for (i = 0; i < d->btf->nr_types; i++) {
-		err = btf_dedup_ref_type(d, d->btf->start_id + i);
+		__u32 id = d->btf->start_id + i;
+		struct btf_type *t = btf_type_by_id(d->btf, id);
+
+		if (btf_is_decl_tag(t) || btf_is_var(t))
+			continue;
+		err = btf_dedup_ref_type(d, id);
+		if (err < 0)
+			return err;
+	}
+	return 0;
+}
+
+static int btf_dedup_decl_tags(struct btf_dedup *d)
+{
+	int i, err;
+
+	for (i = 0; i < d->btf->nr_types; i++) {
+		__u32 id = d->btf->start_id + i;
+
+		if (!btf_is_decl_tag(btf_type_by_id(d->btf, id)))
+			continue;
+		err = btf_dedup_ref_type(d, id);
 		if (err < 0)
 			return err;
 	}
diff --git a/tools/testing/selftests/bpf/prog_tests/btf.c b/tools/testing/selftests/bpf/prog_tests/btf.c
index 24ab62b2834ae..51f7d8b41ed85 100644
--- a/tools/testing/selftests/bpf/prog_tests/btf.c
+++ b/tools/testing/selftests/bpf/prog_tests/btf.c
@@ -31,6 +31,15 @@
 static int duration = 0;
 static bool always_log;
 
+static bool btf_dedup_equal_payloads(const struct btf_type *test_type,
+				    const struct btf_type *expect_type)
+{
+	if (btf_is_var(test_type))
+		return ASSERT_EQ(btf_var(test_type)->linkage, btf_var(expect_type)->linkage,
+				 "var_linkage");
+	return true;
+}
+
 #undef CHECK
 #define CHECK(condition, format...) _CHECK(condition, "check", duration, format)
 
@@ -7580,7 +7589,7 @@ static struct btf_dedup_test dedup_tests[] = {
 	},
 },
 {
-	.descr = "dedup: datasec and vars pass-through",
+	.descr = "dedup: datasec pass-through",
 	.input = {
 		.raw_types = {
 			/* int */
@@ -7610,11 +7619,9 @@ static struct btf_dedup_test dedup_tests[] = {
 			/* .bss section */				/* [3] */
 			BTF_TYPE_ENC(NAME_NTH(1), BTF_INFO_ENC(BTF_KIND_DATASEC, 0, 1), 4),
 			BTF_VAR_SECINFO_ENC(2, 0, 4),
-			/* another static int t */
-			BTF_VAR_ENC(NAME_NTH(2), 1, 0),			/* [4] */
-			/* another .bss section */			/* [5] */
+			/* another .bss section */			/* [4] */
 			BTF_TYPE_ENC(NAME_NTH(1), BTF_INFO_ENC(BTF_KIND_DATASEC, 0, 1), 4),
-			BTF_VAR_SECINFO_ENC(4, 0, 4),
+			BTF_VAR_SECINFO_ENC(2, 0, 4),
 			BTF_END_RAW,
 		},
 		BTF_STR_SEC("\0.bss\0t"),
@@ -7623,6 +7630,81 @@ static struct btf_dedup_test dedup_tests[] = {
 		.force_collisions = true
 	},
 },
+{
+	.descr = "dedup: vars with different linkages",
+	.input = {
+		.raw_types = {
+			BTF_TYPE_INT_ENC(0, BTF_INT_SIGNED, 0, 32, 4), /* [1] */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [2] */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [3] */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_GLOBAL_ALLOCATED), /* [4] */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_GLOBAL_ALLOCATED), /* [5] */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_GLOBAL_EXTERN), /* [6] */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_GLOBAL_EXTERN), /* [7] */
+			BTF_END_RAW,
+		},
+		BTF_STR_SEC("\0t"),
+	},
+	.expect = {
+		.raw_types = {
+			BTF_TYPE_INT_ENC(0, BTF_INT_SIGNED, 0, 32, 4), /* [1] */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [2] */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_GLOBAL_ALLOCATED), /* [3] */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_GLOBAL_EXTERN), /* [4] */
+			BTF_END_RAW,
+		},
+		BTF_STR_SEC("\0t"),
+	},
+	.opts = {
+		.force_collisions = true,
+	},
+},
+{
+	.descr = "dedup: vars with different decl tag sets",
+	.input = {
+		.raw_types = {
+			BTF_TYPE_INT_ENC(0, BTF_INT_SIGNED, 0, 32, 4), /* [1] */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [2] untagged */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [3] tag a */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [4] tag b */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [5] tag a */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [6] attr a */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [7] tags a, b */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [8] tags b, a */
+			BTF_DECL_TAG_ENC(NAME_NTH(2), 3, -1), /* [9] */
+			BTF_DECL_TAG_ENC(NAME_NTH(3), 4, -1), /* [10] */
+			BTF_DECL_TAG_ENC(NAME_NTH(2), 5, -1), /* [11] */
+			BTF_DECL_ATTR_ENC(NAME_NTH(2), 6, -1), /* [12] */
+			BTF_DECL_TAG_ENC(NAME_NTH(2), 7, -1), /* [13] */
+			BTF_DECL_TAG_ENC(NAME_NTH(3), 7, -1), /* [14] */
+			BTF_DECL_TAG_ENC(NAME_NTH(3), 8, -1), /* [15] */
+			BTF_DECL_TAG_ENC(NAME_NTH(2), 8, -1), /* [16] */
+			BTF_DECL_TAG_ENC(NAME_NTH(2), 5, -1), /* [17] duplicate tag */
+			BTF_END_RAW,
+		},
+		BTF_STR_SEC("\0t\0a\0b"),
+	},
+	.expect = {
+		.raw_types = {
+			BTF_TYPE_INT_ENC(0, BTF_INT_SIGNED, 0, 32, 4), /* [1] */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [2] untagged */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [3] tag a */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [4] tag b */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [5] attr a */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [6] tags a, b */
+			BTF_DECL_TAG_ENC(NAME_NTH(2), 3, -1), /* [7] */
+			BTF_DECL_TAG_ENC(NAME_NTH(3), 4, -1), /* [8] */
+			BTF_DECL_ATTR_ENC(NAME_NTH(2), 5, -1), /* [9] */
+			BTF_DECL_TAG_ENC(NAME_NTH(2), 6, -1), /* [10] */
+			BTF_DECL_TAG_ENC(NAME_NTH(3), 6, -1), /* [11] */
+			BTF_END_RAW,
+		},
+		BTF_STR_SEC("\0t\0a\0b"),
+	},
+	.opts = {
+		.force_collisions = true,
+	},
+},
 {
 	.descr = "dedup: func/func_arg/var tags",
 	.input = {
@@ -8558,6 +8640,8 @@ static void do_test_dedup(unsigned int test_num)
 			err = -1;
 			goto done;
 		}
+		if (!btf_dedup_equal_payloads(test_type, expect_type))
+			goto done;
 	}
 
 done:
-- 
2.52.0

