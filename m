Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925951;
	b=LKZmZqh+O6AMDkN81aDgQHSanWeRDD4S/w3c9pMs0CrPJAlr5lb3fp30vLxT1KRDjhWQ
	 Vr3XzYJqCiXURt+gmC7zb3o98UDn9cmdkKYDRETxtG66zo4t0Rl/KWJCjgXULVKLE4s/r
	 fATKqt0IV/XPjKxuyYJjO8dnM6MIVtHVTF6YElrJA3MrG8V8NKVDkWcCDr+sIEXp3guZf
	 FxyvE6wQ+v7iISUHRJjeaNO0VazyPaugXBeJox8O+MRI2u3Gd/TFzz+nVFHVe0HeVQ9WT
	 TdOWQwmlSz4taN+GJySQLpZNOtzZLPGLm9pyEgh8a4GfSLplfucM3IpwV9w8AE7xPoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925951;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=Nl4fcI83dHKnqyrZU305N+UbaArHqdmUOEAcZD3OPoc=;
	b=zxuvAMyqRVjrWt8SJ7FbuXqV1OqUaIC31GMJrDVQ6XO0CEetQqJApwqWkMscEcCK9Pb3
	 2HggJbMlARkM0wJ64JFnbiIRFF+F0Ex7jshKV8TalSfqOt4Gxe2LQ9zl8JzP0+7Xjegrx
	 dNvWCwQe4S6z0eK0j6yLDhalH4FUTi7/IIrOGj92cb0LZZlk/NLZhyQtHUSpEyeGb02dV
	 uK2XPiK6ywo1hJfoks/YIhLxU9tl/ENczJUXQ8Zda/gj3Y7XUTK8aZy5eP/JBAz5bA4cC
	 yYbc3oOPn780rX8xQRk+EpU75QvrrBZhJp21lt4Su1BA0IsuG2Wqj0RrinKkHgvJYzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=CsCvNsm5;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=TEFRq7y4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27138606A31D;
	Thu, 10 Dec 2026 18:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27138606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=CsCvNsm5;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=TEFRq7y4
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFa4eI270878;
	Thu, 10 Dec 2026 18:05:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=corp-2026-11-19; bh=Nl4fcI83dHKnqyrZU3
	05N+UbaArHqdmUOEAcZD3OPoc=; b=CsCvNsm5FsdxrGMOoU8RUgLVRVjEBAjbhZ
	y8KsUcIBaF+KslOPllBDXxqGu8/oQC19SHr6AW72KIWiXkmSHBBn9hXvCtZdx6Vz
	X1eLGSC51/RXebLCXHO/H3KVNmdx3DnVhNbtBAA9MwBt9H66OtqYCu92wen4r2fr
	BRpZYVYNyzsj03PhmETJTc0lSmz/rJNkKckV7gqmD6HOhfblUMyLieO+TL/eA9Lw
	nf9DxJAf6YSyM9dHvUKKmqmbiPsSlrC4LIdYCycnRuAPGoOPQmVSb0WNBGOZzv26
	QM9kyLU1UQe09Wd0b/+l9Y4chVwYI7L5FbueRB04r/ODvwIdifSw==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcanas765-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 18:05:01 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGa8le490382;
	Thu, 10 Dec 2026 18:05:00 GMT
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012070.outbound.protection.outlook.com [40.107.200.70])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jfyrbb7yb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 18:05:00 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y39Jr0KHDJVDg8dsnrze650qfAMJ/jIzMxf2bMlLloLY/Z+/8rmDzX0zwpTsENzAQI7khigw4KKPgL07oalXSBID3T1mdy81dh4rEr7zJq/RjJeEy9zcLgShCzhqYbP0xn94/whtbwCb3VN7iROQCs9J5G3/zeYsSUUTXbAAiynDw+/wLzLMoxmijl9pCqpUqm8XTvtvo8fMQuqbu+SnJRg/4CfICpbPz+bC1NDNkaJFhPYRLQc6JUty9B+O4t/+BRZc6Pl5DKyFP+t/8ziEa0GnwScWRTW324NDuFg0WYCQh+AFRGfC7xyZSh837efwEcGAoO+EMDy8YxcoqI8hXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nl4fcI83dHKnqyrZU305N+UbaArHqdmUOEAcZD3OPoc=;
 b=jZQZlEdn3VvG7i6d48GfY9tVKrlA3N0z6Vf9CFujc5aPLxJ2mWES9TQI1D40vWc0pLrZ4F+vgbahDndWcKk6XVKUR6UKIbTdA0/EkXXkfveEvgpFqI6XIr0VXgk2KLhoe+2c8A4+aW6z0il/e9qkniqqbrB2UEQiu6tjSBsFcpC2Ks5BSqqK+4nUHDu0iqEdi0l2TWx0RTFgxfwj5VDsB87rS4TxOSMctr9FjvDpmo1cpgipYjPgu2esO4+GHM/Q89JFqMnstCSfhYn7pfzlG9QTyRqhSbjJMqhCN0fw0QGG3LjBj0+HyLtV2zZoGsKo79yGnN9lRYZUfG70QFof0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nl4fcI83dHKnqyrZU305N+UbaArHqdmUOEAcZD3OPoc=;
 b=TEFRq7y4NzB6Y5t89LOoX9N6PSNw4KpH5RYsnmjGn6pU/23A5iaaCWKEA7BFcBrndcN5vG8SRoCwlfsK9xG8jvfV8B+B/WImLAhBkcARXyjPp/U8I+ty9AphkdzCEmScI2/TsxOWMf7THeSuCIQ+E0SR5vN7B3/XTdp5D+ImeNQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by LY0PR10MB861881.namprd10.prod.outlook.com (2603:10b6:404:20b::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 18:04:58 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 18:04:57 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
        Andrii Nakryiko
 <andrii.nakryiko@gmail.com>
Cc: bpf@vger.kernel.org, linux-arch@vger.kernel.org,
        linux-debuggers@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-modules@vger.kernel.org,
        Aaron
 Tomlin <atomlin@atomlin.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Daniel
 Borkmann <daniel@iogearbox.net>,
        Daniel Gomez <da.gomez@kernel.org>,
        Eduard
 Zingerman <eddyz87@gmail.com>,
        Emil Tsalapatis <emil@etsalapatis.com>,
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
In-Reply-To: <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
 <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
 <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
Date: Thu, 10 Dec 2026 10:04:54 -0800
Message-ID: <87bj6t3tbt.fsf@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: PH7PR03CA0019.namprd03.prod.outlook.com
 (2603:10b6:510:339::22) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|LY0PR10MB861881:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d820e9a-974e-4f50-5f62-08df56e819b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|4143699003|5023799004|261021121427099003|261026121527099003|261022105027099003|261022075727099003|6133799003|18002099003|22082099003|56012099006|261026140227099003|261028144727099003|261102124527099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	sitjhFFQuBBg5/f6ucl8MIDdcrXF/2254WrDhaHRvBbC5FH6oYSlbsXoGAjlEKcpPOZM1roKcv+ieOXgernNbK9bfYEBswvgDofU/E+IlP95hC2760y7jntvDRD4qvx7K3DjvvWAKjaOu395m2bNPAHfJQ50xSelP8mnyAOUTAWQjX8Z8xT5qC/JyptXJcJ9eWa/2yLPYrCjg9RPueDiD0m/HzyiTGHFi3jRdLrAuqtlXs9pcIT5b96MVMfmXU0gvP3wM7a4oRJnZjA3+mz2rpiOMPSUn7oeRGN1hSmmFBqnTGEFB2Oe8r/bzgMrwv+05RABmlnk5zl6PTZHlWkJ3a1SsOEDQs7tHsFMiorVGKm2WSwAoXRPoR+iUD5cbsMe1DMu3TKfCKVLUrA1yLl+Pha8iqmUBqnUsCNmkv9AkvAp9xmtwWuCD1/Bn02IBsSX+8vDl2OrZ23MhGnObIJDIWkXPYhoYPpoXzx07tGB/5pc8mPAynY38b8KNeI7Cai4Tpc+Lm2ht6ykI9mz8ulkgZ625SoIm+gRPEYCQqZ97oBdHhH6GD2IrDGXENZDCwhz9BhME/qw7bUnWRlj0SOixN32DQBQN/70CdTt1En54RbQLDB41KRl6/klK77Z+XBjz7Jge0DfJ3Fq5sKxooKlTgnDnKIGcKCxqWk9a3W8irU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(4143699003)(5023799004)(261021121427099003)(261026121527099003)(261022105027099003)(261022075727099003)(6133799003)(18002099003)(22082099003)(56012099006)(261026140227099003)(261028144727099003)(261102124527099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LszJ9cR4/w7rNVSD3pbIdBipCVZyTP9oBR4drtjRtjHOyUZSi2o1nlModQGu?=
 =?us-ascii?Q?Upbhyi+PLce3wCH2/hOAZABmRn+hcKUvFs9U4/oEQEwCBZvYlYTrQLmV2ggS?=
 =?us-ascii?Q?ujMBjTVmTr7S9jjie0uzoUGitdJDxawxE2kh7OVCy9euRvWuLQq2R5yveZN5?=
 =?us-ascii?Q?HVHy5+YDDSOtm3vabKFy8ZFkZBVEnJ0q/9y342iFB4nRWL7MYddjJQH4Y4qn?=
 =?us-ascii?Q?VNgFb94vPbEfbPzvo3biHzyODFW/Kr/1emoUqVVrXcZ0ieOv69zwHN29wVZv?=
 =?us-ascii?Q?4+sGTfyW7fN/192TTIku2l/0hPdEssAqrnEBlropD+to1/CTNyen807JKAIk?=
 =?us-ascii?Q?s2/47C2RG4cI6pKPX9Dbcm87X6yT0uYmTq7ih+lKM5L9Zwdq4Ajp9CbSlCkU?=
 =?us-ascii?Q?Ag37U2kFZD2yJ3AtnvWXuLRXnyqx8PBcA4FzwJcJkeMG6yqZ0l5ZOop+mVV4?=
 =?us-ascii?Q?57fGiWCLjsowPuocrZ5vlVlVVJqwaZHSR9R0p1xg0dnqs8dlIMMIiyIZUgqE?=
 =?us-ascii?Q?XKS3idXCi6hL82D8ZoWLMHXuOrnCOovnrxsqeAP3mhAG0IQb6n9B53XHHhyh?=
 =?us-ascii?Q?t8IkuPQUAIMZ0cwZ2DSQ2iOiAt2ATpz2PoCoJH2oD7qZRT+DOHwsd8KpC7nt?=
 =?us-ascii?Q?DlYriA1qJx59MNINkeTGb74DVF9pd/lSKgyqCBKW5yYlWuU22yaWa1GVPexX?=
 =?us-ascii?Q?lMkqXF6ob0VsXcO9pnRSz7prUBfHV3sKzFsw1/DDYjBoo/vzQaXAamGVGdt1?=
 =?us-ascii?Q?9uRLeMBNWa7pZqf8/F3gdZTyo+NsoqsP5DnzJluSFr73Vpqwgq/E2c0n33Pl?=
 =?us-ascii?Q?n8uROkYUNUUyZIxKE3FjJ+AJi9Z9o/4GQGwDHfO2n3AENLXbEvmjUi9iAoNM?=
 =?us-ascii?Q?cApLkKx55GLyht+lGrGgCfuValUybH2Yetn9qRpL304nHUT9pdl7kZ5MdULj?=
 =?us-ascii?Q?nhylOQYmJ+ujDxpVPikJck+SeSu87GWDVCsWxGE4rd8MAoH7olN6CfMwqxiB?=
 =?us-ascii?Q?sJVBXxCzaujB1zjC84oVJKbXsb7Cbht8Kf17umCbqvpQ2tJo7JlqXDK/YcA2?=
 =?us-ascii?Q?1fetRkBpTjCN4ofJErp9eSIIYbPL+Py+8ZWk2jx67xQYohLQ9keaxLfMGRrj?=
 =?us-ascii?Q?yC1rW+/NOvtm1mdomfqM3jIFqfz7vYdpiFZORP5MkRkfFIT0eGQ10iqwg6Hx?=
 =?us-ascii?Q?QVaMvD6H5t7YGthnijwQCVTl591joayL0yNJCwmGkha1b2hhgi25fqf6sld8?=
 =?us-ascii?Q?7fEftBZCMaA4rxxib/AL82Vatvwyi9sdJ7qrRoSRBQgM6qz5xd/KuV4IjV2D?=
 =?us-ascii?Q?pBskUFuD2/VIQNuYSD9zikAiuEUAt/yhYxbiYQ0ys/rgPD/MJt7oLXaBXR7D?=
 =?us-ascii?Q?jl1a3doEIWC5L9L1Euv/90GiV9i7tYYvDdbE0Pcq9XWiObgnsENlfRA9r8Cw?=
 =?us-ascii?Q?KMQeALdYyDXP4lsPMCZX+mDIObaF+WzfS7yUbVEvc4Zb8kDU4BTmtMSknZna?=
 =?us-ascii?Q?Dg6NayRpJldVqS9rxdLxeQhAwZhGn+oXuegsaGQT6XJtmqQKxh+2lgfWME9a?=
 =?us-ascii?Q?v+WwTbjI2ksGl2RnS3Z+Wge0XmOjojd1jM4xW9Ryqn+L+GaJb7CQm7gMpf+a?=
 =?us-ascii?Q?LX1wh+W3NR3wiy5MZWT3e+As9jtJAWJXLyqWEMoVgRfoD2hSxlvSUXcAxUUZ?=
 =?us-ascii?Q?w98LPfbzctK7e87crli5yUff33EI4cBewQVqECs1TQONJi9ffEMjklW3VjuU?=
 =?us-ascii?Q?w5x9OAzkixLw2xDk/Qey37KlumDmKRw=3D?=
X-Exchange-RoutingPolicyChecked:
	pItxjjrffO5Y1sH0iTBhghQtd/4u6Vg6iR3A4LNWNxwXjVJwjwUQARQRY854vdhrUNDk0HfA+uX93ciaJeF4ZmNqq4Do66Ea1BXD0xwswFa3cpAp/s2yKnkO07CGviX0695WWZnyViOXtKt0saUVm7+bvhw745J6x+9NtUuql74zioV6cNwWAAqs3jORjluTilObS10oUbEY+CT2nbeA/3gVAp2MZ/4mjmw0XqoMD1rdMQTODksrlBcBY2LJ7L+9qtqtw5ehO6d6V4wYkdnib+VYkQYzLnhmy4JKdRuKhBJsjLd90VSekcRt9RUn4ca4PEe0jwv4YSupjmHIWOKONA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	L4X/ID0TwnhqJXFCLpksNf7eopfbbCjeCVq4VKNFjyrPZaQ5dmO+Ano9hR4pxxKM8IguETHQMHew5q1Y+HL0pnYhfQ8pnthmdk1+fX+IPE9fI/E8ZyKDPLJnIgQPzjsrejvgNpu/p9lZs+8D8tEuU5ezgGwxinODZyPy2k+ZabV3oxWrGQBGbQLtWH+lzt/xp9nGihaoZcOZBQkcE8TTql0dVfqfRIIsQJQ1Ts7Q0jRLLIhN64GkJU0E1gDm8fyIRk8Ffqdk9ny/QqNcvv6j8Ox8ICULFGPWNRo6F3IPd9v++xW9F3jDuGVdGNoDHi3IgXfTVzPWleYmlMywYXNfgz9BYpORQDW1eD0lBOuSdC8Ze1Eql9IUPcnzBjZYwCPDwASKT0ljGPFOxBFr7zK+6FQAR007KMShh2j+LVtFMqNeqejYjyRP/viZVex6vhUnK3dnYmUIMNrMleH5Y6jx3C7qv5dyiT3OItXf+gYKlykZrQUEiFCIHBYDSH3zwJ26UCR1w7C1xIm6yQc4k7HUNubT6br8fCRz4RJWFr8nJLjkZgL8ICTYbaoxTRQBenow+CqDVUcbTfglrAHCBr6jGrWekMMBdKqy/KY81JrrJYU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d820e9a-974e-4f50-5f62-08df56e819b2
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 18:04:57.6397
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p/gSQJUn1mgDNQc0wc3My0AsqevYWB4PONPIpQNqteDRx6aPLNSDBpYRLY8jCS04UHV7m9Pllli13c2j+K4zoa1sLDzF/Jl6fhDUPfELl8g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR10MB861881
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 malwarescore=0
 lowpriorityscore=0 adultscore=0 mlxlogscore=999 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MiBTYWx0ZWRfXyvdZo/rYt9QW
 dwU9UcodhkSP+hs8O51avDuzliqupZhG27xGEYny8E9PmQsGROSJZiDQroC5GsdQ4VzJ37Hb6za
 RDkGhX2v514TdXX688/1uYgResk/8d4nkaIzpoRYzhQGyptQL3kt
X-Proofpoint-GUID: duHdCS_DZ7nUvBiDciWZhiJJrCBzuANp
X-Authority-Analysis: v=2.4 cv=P/uvFSAu c=1 sm=1 tr=0 ts=6b1ae9cd b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=pGLkceISAAAA:8 a=Kh3OcYgYYpIVWZo9FwgA:9
 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-ORIG-GUID: duHdCS_DZ7nUvBiDciWZhiJJrCBzuANp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MiBTYWx0ZWRfX9rdwFmDGFrdM
 RC6Vgsy7hJ3wQF6LgchJO00goXn6so3UYRYhFhaFmUPrmXbj+0hwQJWEOVzXIc2yo6IwFUF0wa1
 16vrGpG8fhuwKO94zkNAmBjyjNQEXNvLsrRcyZrWh4vjAy9UvOlFz9iSpHgdug921w3QlyylKI6
 ZJ8+SqrQnHbRfxx4Y556Y0x6SB4FK0lRmI62KHcceJg2jVk/7fF7amZMpGZp9rC9FRsx9tcR8T6
 IEfW7J7rYheuW1F+V/PoI0tsksHDkTtCXyvku5Rgq1MbKODoKqparM+qoMB6eqg6wVsY86Ql78x
 +jjrYzxRTwP9PGs8jIOplpzu7n2FXB5yQgkGHSbiRFlLKz4XARtYvccSbps1wKF5EfI8FBIDCzb
 8KDgrhmNnWDBN76X+NLFQXvbieR1XocC+diEa13MO6HcBGfcWzyvf79IjrRujZFX5zyE14XrgdP
 mpDknyuoQQObFvJO32A==

"Alexei Starovoitov" <alexei.starovoitov@gmail.com> writes:
> This Message Is From an External Sender 
> This message came from outside your organization. 
> Report Suspicious 
>  
> On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
>>> Let's put the VARs into .BTF.inline instead.
>>
>> two different data sets for two different use cases, is it really a
>> good idea to lump them together? I'm trying to understand what's the
>> really disadvantage to separate vmlinux.global set of BTFs, and I
>> don't see much. why not?
>
> In my mind BTF for inline and for globals is for user space debuggers
> or in case of inline for libbpf re: Jiri's series.
>
> The kernel doesn't use them.
> So I don't buy size concern of combining two together.
> 2Mbyte or 13Mbyte mmaped is the same thing for user space.

This doesn't account for vmcore/core dump debugging.

If you handed me a vmcore from a kernel with this patch series, I would
be able to use drgn to debug it using just the vmcore file, without any
external resource like debuginfo. Nearly all of drgn's built-in helpers
and scripts would work unmodified. But they key requirement is that BTF
global variables MUST be in the crashed kernel's memory (and thus
included in the vmcore). This is where the size matters.

If you're a distro who wants to have automatic kernel crash
reporting, you want BTF global variables in-memory at runtime. That
simplifies everything: you run a drgn script on reboot after a crash,
collect what you need (without requiring debuginfo!), and send off a
crash report if the user is okay with it.

If you want to skip vmcore generation and just generate a small crash
report in the kexec kernel, this is important too. If global variable
BTF is already in the crashed kernel's memory, then you can run drgn
directly from a crash initrd. No need to mount filesystems to search for
vmlinux_btf_extra.ko.

The inline BTF, and the other extensions you describe, can be useful
additions to the debugging, but not truly required for the basic
functionality of a debugger.

So the 2 MiB is much more attractive for these distros, and it's the
minimum necessary to unlock such a feature. The 11 MiB is still useful
but could be left up to the user (e.g. GLOBAL=y, INLINE=m).

Thanks,
Stephen

> Also if we start forking such inline vs global now it won't scale.
> resolve_btfid, sysfs, build system even packaing would need
> to be aware of such things.
> Then CI test matrix and kconfig multipliers
> I'd rather rename vmlinux.inline to .extra of whatever name
> and keep adding all future things to it.
>
>
>>> Also drop DATASECs. kallsyms has the addresses.
>>> Without the offsets there is nothing to dedup, nothing overlaps, and
>>> kallsyms can stay where it is.
>>
>> for static globals name is not unique, so having offset/address would
>> allow to disambiguate them, no?
>
> idead of encoding file/CU in BTF makes sense to me.
>
> I mainly didn't like datasec because of dedup special cases.
> If you feel dedup concerns are overblown, then sure.
>
> but vmlinux.global, vmlinux.macros (I'd love if we could store
> #defines into BTF somehow), and all other future BTF extensions
> for debugging and for userspace should go into one.
