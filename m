Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796853948;
	b=YdqkSTkgAgP1wENraJGqPrtziBtxsdwj32DU6qhEmChnMEnrRO8YoSGSardx0d6Br6+T
	 I8+n9ZOVbIcMmMtuCa7GvCoQfl65FJyo7Xt1CxXLcTpmN97BtzxWAk/fohHC9CAJgJ4Aw
	 cTmKIRXaDSm9hL8xh6lrvlSMzkqH0VvMTJn78hVHbkCdAoBFZ3n1uqSIIkjw6TTzbqOoa
	 LaW9rSjcRb823CV8Gqr6n/QcxrfNL1ZEdUFbrsAxOtjHSnUKO/3agmeUlFcWTVhWf8a0r
	 zGUtmvUFLnhaymKZ/KTEX+M4ipHsKfvYuEgbtUCQNBrYcj9kjFuyJ80izwHg0vkb2vA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853948;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=o0Cnw9+qWAS7Wwc5qICt5opYntAtYZfjPLXHc2tp8D4=;
	b=jRYpg7zB6JdJcH62jBj00cEyMM60PbZCINqtzHBKC0A1d065K+tAatjzoVRuJEORS80A
	 TxpbDXpZJ+lGPQlpeSRHvrqSQjKVyE7CkPaWwOchQlnuXgkP5HUVj1d5bp0xNtSpwpkKa
	 Q4b6xFYx8YJOvG3ZFosFHOAmtRKTSAm610+pa7SMjdXQSE4AFfserzj+xO3NZK4W56LVO
	 sqroJaaSnL02NDed1P/bARRYMEOJxj58KKQHijB4one5ubsjz7MNqfdE4886Xxvhq652A
	 tzX9LHn8aiPE7kCN3gRbtIcV2B5axezcmu0kDI+mxMrN+yuS2gO1zhSXuzdwzRPt6FQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=EkqaPWXn;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b="K3ToC/ud";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F48606A31A;
	Wed,  9 Dec 2026 22:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64F48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=EkqaPWXn;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=K3ToC/ud
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FrpXP3986694;
	Wed, 9 Dec 2026 22:04:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=corp-2026-11-19; bh=o0Cnw9+qWAS7Wwc5qI
	Ct5opYntAtYZfjPLXHc2tp8D4=; b=EkqaPWXnA4WHVPOJErULif87eXvNnlNhLs
	ariMByq0hi1ftlFeJO7GeYlxoueuid72eJ2vbtK4/M6idGGhn8g/nuBilkrlTkVX
	C/73y/+9lwbP/cSoIsBm+Kiz/kCyQUublhhmsn76N/TjQLVwFdkXYj7OUUcKFTpr
	h8bX41+dKj1iQbVFiqVqd76bWqzLhcsdQn7465tpDJpi0FdffobqTfwNhvaujSDr
	mcbLcdSeHMrOAhjUkexI5Q70Is+qGDJhaKfNmBQM+gJt/BxU1m5lR5YDmLpmGC5Z
	oZSNVQmkXpPD/T1Oqyy/dlN2/CMBiWQUDAaXfzROw4kM7C5BRJlg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9d0q7k1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Wed, 09 Dec 2026 22:04:40 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Kh8K83844159;
	Wed, 9 Dec 2026 22:04:40 GMT
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011052.outbound.protection.outlook.com [52.101.52.52])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jfe95j8te-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Wed, 09 Dec 2026 22:04:40 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SLfndm3DrYfVY9zn6br+9gphJX3avPVgIZQ2BcFNck0fiaRdVfsXWIFwCegfaBhcUwsOdDy/maEb8ovZR4grM3t1Z595QJw+1DC2fK/1xeGRiFb/+RsnFHmimWEde3ULMwyHcJQNKYmgvxpW06gbvqIhCsHUKSwlND/RhoqxruuQKXYHmDKfCboF1TQXgEabX82x6HltXhzFR6EpydWBfN5PHEgUg+KqXXV7BTirWH1DuUM6ELXN3KaPTo1Tmp74kA+1tRbaOByhvNRxRuHB/8tOfjn3t0jyAPj88uZL6S65/7oDTTKGfY9+NWIgBQjjMnLzvCN1k/akP/M7bbr7PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o0Cnw9+qWAS7Wwc5qICt5opYntAtYZfjPLXHc2tp8D4=;
 b=DmKsZwOQYwXbvKugxFN87uVN9qQFKJCDkl3+MbPNnNAjdDS5dccNPcpZwJK4VdLSCvizsRXJcCMPK6XZ6Uuuf4eQvufWLJKrrUGvWITHJDE7k6DBFnpFLIKYANpC7bP3RH6Pm1BKkZO7Me/P2AdmmkzQdcRqIBAenPfrdEc3/IQYLsR3MT2NaC5V3L+iSNUgLKCBOAw2hIXJLf9RtnWC54M58WVJlxT0RPm+TK+LZC5WJeFDaHhTRlpvFAdX0RNPZ42YWHQTHi3uCzGVu7rw4EeRSMA193FaUiRBUCUIgJ/+T5gAmjHvqIN2RDOzWYrj8KAzvDAV5BlYBmDigwJ/JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o0Cnw9+qWAS7Wwc5qICt5opYntAtYZfjPLXHc2tp8D4=;
 b=K3ToC/udJUi3Ob8+k/c8CdwDwcTuEA5jMLb2v+f/c7bSSX2YHNKc827eoMAhJMjriCtbqRzphRwIoU2pekL9WxB8CU+6//2RaWxQFRa3eU5GdArJJEm32iZAArLjwv6AIIBlaGWOAGUpPMnspkxRjxRQOEkH73tmNmXBJx3IhYk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by DM4PR10MB6837.namprd10.prod.outlook.com (2603:10b6:8:107::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 22:04:36 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 22:04:36 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: Alan Maguire <almagui@kernel.org>,
        Alexei Starovoitov
 <alexei.starovoitov@gmail.com>,
        bpf@vger.kernel.org, linux-arch@vger.kernel.org,
        linux-debuggers@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-modules@vger.kernel.org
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
        Ihor Solodrai
 <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Jonathan Corbet
 <corbet@lwn.net>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Luis
 Chamberlain <mcgrof@kernel.org>,
        Martin KaFai Lau <martin.lau@linux.dev>,
        Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
        Petr Pavlu <petr.pavlu@suse.com>, Randy Dunlap <rdunlap@infradead.org>,
        Sami Tolvanen <samitolvanen@google.com>, Shuah Khan <shuah@kernel.org>,
        Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
In-Reply-To: <1c1729d4-a281-4294-986a-eaf79308ffaf@kernel.org>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <87pkvb4pz7.fsf@oracle.com>
 <1c1729d4-a281-4294-986a-eaf79308ffaf@kernel.org>
Date: Wed, 09 Dec 2026 14:04:33 -0800
Message-ID: <87mrqe3yby.fsf@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: PH8P220CA0049.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:2d9::18) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|DM4PR10MB6837:EE_
X-MS-Office365-Filtering-Correlation-Id: 334898c9-5546-4b7f-c6fc-08df56406980
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|5023799004|6133799003|4143699003|261009223027099003|3023799007|18002099003|921020|22082099003|56012099006|261026121527099003|261022115727099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	yQpN+75X74XWEdXwlRCk9YnKmAi3YZnlDU+diJyG+Jhvrx/T1R8J2T/gkWoiD5l+/isuR5Xy46YFUcdfi0LZma+1mIgnpHGb4P9uiNNRgJL6isWc78ugxyBy6NbO5dqkFt4qPebn8D9LZ0WOPb1D6BApsWe0Sdt1SQ/cR2gLUaOm3FZjf5D72U8xQxmsqEuGS2SfCqlx0AWjL3nM3W6h+zSxblgyiD3Kc516VSySf9ToWNGMymzYVau9DQd9mYiXeM1HmdzO3uFA/Ba/9YZYqnE2gx+BKNQTlAGNDNyDLzX9qpX2YF6Gv8bNEhfHtjqW6mYBFuMbAN/d1gi9BIJ4ImPBy6q1HB2D+btcDAzJaMfT4qLLawvdblkFoelrFH36dsd375R0C9NvE+kZO5hqj9pH6jVAs2ISrYfyDpR18eeKdcl3llKvgiOCNSzien5pnWCTKabEqGDRDipTw6x4LzwGsWDYn0QPTkV75aPpSgYoE6+U3k9EHwCN7/PjRsjvFSKTZ5HJ3oq6tFuvlwP+aXXBgHUXvda4Wqsb+g4AOC9Sqz6X1JihjfMezgW0QFoQqGLFT7KeiQYO65nPU3hFNvZ3IH4qaGgmXkTm8BR9gs2ZAeaovEkERjEXG9BdZJGsh1o2UOnyCjJpt+11tz7UTZoVDNclopSEkzZKMeoiiL0L/GQOk0rpcP3ecfBVj5yB7XUV2k2z6OC1aAGNLCLtWw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(5023799004)(6133799003)(4143699003)(261009223027099003)(3023799007)(18002099003)(921020)(22082099003)(56012099006)(261026121527099003)(261022115727099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?EUNpPWk2yNoIkk/F7wlfwmd7xuM7DkAZnMgikTa7i0juD9Dm+hEKcgTAR8qA?=
 =?us-ascii?Q?208SlsZUrS4/hXwIoFTFOZ7N9EWx+X4RmPbPXaqaXPUTN7ctlHkytakqD93o?=
 =?us-ascii?Q?RDwboPVt3WHCriUpNJN7t+wAf/8wltKhDKMLLKOWKoOJ9fhfdJLCpPCohkbS?=
 =?us-ascii?Q?B8x/0hBrxsNWv5bx5lcC/kgvHc2JPfQZvpZ5HrpdGHl3i+kORXch1LWzqtj1?=
 =?us-ascii?Q?Pr5x6ec2+2rdbW4dCV8spquqNVIdHKGGHKEmbD/UyVoyM9rA1KTA+TSiOWqE?=
 =?us-ascii?Q?MY4lEI/iGvb0XnFRNykq9DYbqVY0Yg5iGV/JdAIm5xUy40MwmDBK8S0XumwG?=
 =?us-ascii?Q?YtvkXx7YkCcHurp4qdM7q49hCCGDdjS2qzgUBC6kGJHPActKgceThnFt4b/v?=
 =?us-ascii?Q?t+NjjEJ4SQToTFWAxO30nJWUG+3dBZu9yWRZHMxdxT3lz2LTWQNljEo52QhK?=
 =?us-ascii?Q?+1Acunq54+t7i6vLvWAqf7SyB9MWLPDfWKi/KyM3rAyaB0OXDD8m1Jwg8w4d?=
 =?us-ascii?Q?wqBnh+/GrLk+37Se5/taEM2LYGmi1jiu40npc9Xi5FZcQSmw04cBvdR0PkUD?=
 =?us-ascii?Q?CXtdWjn4YvFy/I1Bv228gyLKmKPIYTnhf4KiVylpJKDIDN3d4DN82OO5ZHTr?=
 =?us-ascii?Q?NJEEZOG5fhTC9qWIA7GznWi3vmu8Vf7Jo2t+bKecBLGqrNgMH+sNUEkvZ0kR?=
 =?us-ascii?Q?ae1eil9pJQOJ9neIgJplrolnS0wjRyR/tOI/aJutKtv99ChigryRkB95UHIR?=
 =?us-ascii?Q?m4rCfF+qx9kdOdqkS86rVLfI9ZmRdvy1quoNRJeIgKUu0uUeWV04KZqH+IiG?=
 =?us-ascii?Q?lGNdM0mbhs+lKbD5SGkw9/PypV0tpWhpr/fnSkuojRVr9RtecDrlzr2RG+Z/?=
 =?us-ascii?Q?Uaii37ZfMc54C4r5hRr5T+2uQA+Mcs5by8jgzT8yDVYwzM/YC4b4K2SE/pas?=
 =?us-ascii?Q?HISYpn5Wp/E1N2XfvF5Wum0nfjDWKxggbvMf7QjvPtY9gK66n44a8mmtl/oO?=
 =?us-ascii?Q?6KvM6JuPqsT81rS1GButfnMzsjr5I9uLHAbDP+BbN6r0tkNionjur7IatBnq?=
 =?us-ascii?Q?9553q3Kbg/bAG9Y0U33scA2u6QlJ52+3qnC/oh9jl6Yfh8g/UGrQfOGK07eP?=
 =?us-ascii?Q?n6iGx+e4HKXOe7vzeLuNTqAuNCY+pKEf1ccSjSjFDI6rTn8dvqdjpZPizOot?=
 =?us-ascii?Q?Zt9+rh1DSo7614nznyx7JHBnoV2kOc9VpVhys9KaHdMPLEcW8vIPUelnyTKO?=
 =?us-ascii?Q?RM9lZFMzEiWGOvMJLpB4rNUnrnqnHxyVedqIdD9vj8+oCdoYRsoB35tAZpe+?=
 =?us-ascii?Q?obRRr9s9FspkRMaAH6l4TIaEJmel9u8zARAFgqV5PiLzYqT8urla0QZLyeSL?=
 =?us-ascii?Q?6GByd4cQhVZNHSVQ4/+NeAEPx/Cx36fC+snnCH8F/TyOvzkQEos5cUR/ApEw?=
 =?us-ascii?Q?bCJCK3O9RiIGaMtpmns7kZeiun+W7XQo1KpE0TeEMYEdo7TRVj9TfZiRMD7D?=
 =?us-ascii?Q?xx1MKEBf4CXlPSeqCHTUjJmjdpLHS80yWolqMorR3sJxA6AT/GXAaHKkYXjK?=
 =?us-ascii?Q?/JSgexWS7MsUZYs9tsVCXkT8+4oReaL0fokcyjEja7M++k4DpmVYtrJqShcQ?=
 =?us-ascii?Q?mpZ8P/KLNqvCezsbh+QvFQGqCkisI0evkFIsP4anPUXjVIBWt4KDLcJqq5vv?=
 =?us-ascii?Q?fp98x5RpHuNT/gnwdTPdugf24+n4vMCuYNAl5QcpBr5vctVaKFMAf1LDgxA6?=
 =?us-ascii?Q?+BacTMGIVKh+IiskAVrd0sL/OIuLA4w=3D?=
X-Exchange-RoutingPolicyChecked:
	NOdLIFSUFBb8jNd2sSR7mRkC5vuaAGkDeoveIsAw8u3juUIXbOOCUuGKVfcDGTWfxXPCW5QCZSdmP2BoUiG27QC+l/ijZiM9BsMoZeszl2f4NNUHHbZLJL6/FeR9jt9YTakMSdx+xb7soTs5TKaElbWdPcqsUYz6XYOOE1j9rPfAx8QSN5hvEaSHcllWwgjg8XRYzhKxaiqjpYxQOsTgAlmT3u//YeSfMpDg49GEnrKm7I5bT/YufGpbOTl44mwAzXq9WTtNbWcc2TaB7cSIPaVO1gJq1YLLRDhZVADi55unKu117+Cc6hLTDEU40kru9tBapAB+c0KBGY0UAk0E8A==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	zgBfzLLZi/cJAfNYE2gWNVm00mZlM3re4uEjN5caTS0E2kuLofHF+P+RZbUV1dlOMlVMNmjHSvwXF6iollFW8HdXaX5oroc1X4QB9v8el4GG7IAiWUdN74Q5e8w1zT3GVRy0uIRjN8v3elLrzuenpiIp/0VtjFJzyYIhmxZzqijeZlMNSHLjld53f+joQfAhDN5v2p1yyxQk3jE6aYpAvP/GEzVWEed1FsODXwqILhHkksgdewL9JahiYy846un04COPRHlEMqkEzvo7NJ4J5E32UwWaruhjQ9XxM+7E8nE2YYM8mlzwK/fAgwonkY/YCpFvJSw8+1o3rV49yMSDDKrqIH+uCMEZoyRyVEQ8yQ8Uq70LlblONIlLsqPInwrHkqFZNOQr/+BfCYPgatfWpBGf3CWjMQ/2aHWhdrxFE97prdJ9E/82DZiNByaIGxoYxXpha0EARFYSCyC2AonU9hpgeUkEoMQIs5e+fppytIfga913veZ/s4aoMiBc6lDit/uKWcK/zJXIM2NdrX9FPUDY/dkoF0TFF4Xnf6PrwOX9aJGRaCAiVYqgQvojnMH5QV0oGySEZ8CYOvf8JKsHtfr9UOmpfUodjxYHXffRf+I=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 334898c9-5546-4b7f-c6fc-08df56406980
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:04:36.3146
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jSOz8tJY0dWlFDhLCBL2ekPELeKHgENYids3gbFrtMACzSNjQb0CJmByCNl5dTks5Lm3j9/DuPv9TQqX5rKHZ3p0DclixCzzzM4blZ5HDN8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6837
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=999 adultscore=0 spamscore=0 suspectscore=0 phishscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090084
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4MyBTYWx0ZWRfX83BBJe76B9FK
 C17eQth8UE7DNB7CBXMsKtJb5xF7eLOcqpB0WH9BrcgsKg5KI+6EDu65J3FAK2Z+A52hbn8peAO
 FIkcjPjLTYj/e6DUUYrnGfS4Dm61Q8/885kSy/NS7BxwWWFgp9Gn
X-Authority-Analysis: v=2.4 cv=LP/z05W9 c=1 sm=1 tr=0 ts=6b19d078 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8
 a=1eaGenqF-2w9QhoTy9gA:9 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:12101
X-Proofpoint-GUID: UhafpzVXpG5igxv51cUUht-NHblY5HXQ
X-Proofpoint-ORIG-GUID: UhafpzVXpG5igxv51cUUht-NHblY5HXQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4MyBTYWx0ZWRfXyPv140oW9ncf
 CXjpOgSwL4g095NRsAd3N6+0t7yLMkPPMuI4CUyZqQ8TYpqiPipAifaJqr2u4yudmvgFdwD7ecU
 TEAOw48Xno3VXAqjZ7dXubXXGEavi+TVzvP975V7+HdhrjireVQbpIPnlSjNbj8DiUlCT05pNUL
 a+F/po1pcsyZkmAAAHsy7GsBs5hvgOUta14glN7yv2fSvzrjzQHfpZvHdZA9azw9QCLUsO1qT+L
 SBk9r2W5rZuu5VmluM+Fot3Jqnr9ndnnqcmRUfydwQbSiNH01uN+pQL68Nd9WqGjxdNKEYYqkmc
 QTJe4Dm/gveVi1uTh6jbxYtopdJPhenfjcf51UHSSWKBWTnbSNKsYXaGwCGrCxS1X17BckLBQIM
 kF8snVyv38o86JbJZ1Q+QIEnYrGMpWgk/ylFNAowJ7fPq/Lj4l74VxywaportWiOVdDBIEKE9lv
 mt9H+WUaL4W1laIzRUnO8DJaxP7sSm6yc8DTrJQk=

Alan Maguire <almagui@kernel.org> writes:
> On 12/8/26 5:55 PM, Stephen Brennan wrote:
>> Hi Alexei,
>> Thanks for taking a look so quickly.
>> 
>> "Alexei Starovoitov" <alexei.starovoitov@gmail.com> writes:
>>> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
>>>> Since this extra BTF data is not expected to be frequently used, we need
>>>> a way to have it enabled without costing much system memory. We use the
>>>> same tristate approach as was introduced for BTF inline call site info:
>>>> a new "vmlinux.global" sysfs file is created. The data itself can be
>>>> built-in, or built as a module which is loaded on demand.
>>>
>>> Let's put the VARs into .BTF.inline instead.
>>> vmlinux.inline is loaded on demand already.
>>> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
>>> The kernel code doesn't change, and the next kind of debug info can go
>>> there too.
>> 
>> That seems reasonable. I agree there's a cost to adding each new sysfs
>> file (especially per-module).
>> 
>> It is disappointing to lump it in with the vmlinux.inline data, since
>> users lose out on the fine-grained control over which data they keep in
>> memory. Put bluntly, it's a harder sell to dedicate 13 MiB than it is 2
>> MiB.
>> 
>
> Would it be doable I wonder to keep variable info in the .BTF.global section
> that is associated with the vmlinux inline .ko? (we could rename the module
> without affecting the user-visible sysfs representation if needed). Then
> it would just operate as parallel split BTF relative to vmlinux BTF and users
> would just have to read the 2Mb of variable-related info without having to
> parse the full 10Mb of inline data.
>
> We'd need to add a BTF_GLOBAL_LINK and second --btf_link specifying
> .BTF.global.link:<carrier>:vmlinux.BTF.global to ensure we record the
> size+SHA (to allow us to create the sysfs representation prior to loading
> the module), but seems possible.
>
> Downside vs a separate module is that we incur the load size including inline
> info too, but upside is it's a single module containing vmlinux extra BTF
> info. 

That's a cool idea I hadn't considered!

However, I think the load size of the module is a bigger concern than
the size of the data the debugger parses. Even when parsing the 11MB of
extra inline BTF, drgn uses >75% less memory debugging with BTF as it
does for DWARF:

bash-5.2# /usr/bin/time python -m drgn -k --btf -e 'print("hello")'
hello
0.30user 0.35system 0:00.77elapsed 84%CPU (0avgtext+0avgdata 119768maxresident)k
0inputs+0outputs (0major+32829minor)pagefaults 0swaps

bash-5.2# /usr/bin/time python -m drgn -k -e 'print("hello")'
hello
3.97user 0.67system 0:00.53elapsed 864%CPU (0avgtext+0avgdata 538100maxresident)k
0inputs+0outputs (0major+51303minor)pagefaults 0swaps

Reducing the amount of BTF drgn must parse isn't worth the added
implementation cost, if it doesn't also reduce the runtime kernel memory
requirement. That's especially true because I believe drgn may at some
point consume the inline call site information! After all, ORC/FP
unwinds don't tell us about the inlined caller; that's something we lose
when we eliminate DWARF. I think it would be quite helpful to get inline
call frames for our stack traces, if possible. (Disclaimer being that I
haven't actually investigated implementing this yet.)

So if we're not doing a separate "btf_vmlinux_global" module, my
preference would just be to toss it directly into the inline (or now,
"extra") BTF, as Alexei said.

Thanks,
Stephen

>> But so long distros are willing to set it to =m, then I suppose that's
>> fine. Drgn can even load the data from the module file on-disk to avoid
>> consuming the memory. Incidentially, in testing I noticed that Fedora
>> rawhide enabled DEBUG_INFO_BTF_INLINE=y, which surprised me. I wonder if
>> they will keep it that way?
>> 
>>> Also drop DATASECs. kallsyms has the addresses.
>>> Without the offsets there is nothing to dedup, nothing overlaps, and
>>> kallsyms can stay where it is.
>> 
>> This is what CTF does in Oracle UEK: it maps variable name to type, but
>> not memory location. We use kallsyms to lookup the location.  It's...
>> totally workable, and I'd be happy enough if that was the way forward.
>> For a debugger, it's ugly and a hack. But then again, debugging with
>> BTF, kallsyms, and ORC was already an ugly hack!
>> 
>> I chose to implement DATASECs because they did add some value:
>> 
>> * They provide a mechanism to distinguish between multiple same-named
>>   variables (e.g. from different CUs). Even if a two same-name VARs are
>>   both in ".data", their btf_var_secinfo entries distinguish which type
>>   applies to which memory location. This ensures that the debugger never
>>   confuses the two variables' types. (Though without a mechanism to
>>   associate one definition with a CU filename... users don't really see
>>   much benefit, because they can't specify WHICH variable by that name
>>   they want.)
>> 
>> * Knowing the datasec for certain variables helps understand how to
>>   handle them. EG percpu variables, initdata. In practice, this isn't
>>   really a huge deal though.
>> 
>> That said, the trade-off of that small value vs the added complexity is
>> not worth it, you're right. And I don't think I had considered that we
>> could just filter out the DATASECs in resolve_btfids, so this change
>> wouldn't even require a pahole update.
>> 
>>> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
>>> The name .inline doesn't fit then. It's new in 7.4, so it can still be
>>> renamed. The diff doesn't do that.
>> 
>> I can come back with a pared down version of the series according to
>> your feedback. It shouldn't take long. The main complexity will be in
>> updating my drgn code to handle the different BTF data.
>> 
>> Thanks,
>> Stephen
>> 
>>> It replaces the whole series:
>>>
>>> diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
>>> index 1d35a99..caad9e7 100644
>>> --- a/lib/Kconfig.debug
>>> +++ b/lib/Kconfig.debug
>>> @@ -430,7 +430,7 @@ config DEBUG_INFO_BTF_MODULES
>>>  	  Generate compact split BTF type information for kernel modules.
>>>  
>>>  config DEBUG_INFO_BTF_INLINE
>>> -	tristate "Provide information about inline sites in BTF"
>>> +	tristate "Provide information about inline sites and variables in BTF"
>>>  	default n
>>>  	depends on DEBUG_INFO_BTF && PAHOLE_HAS_INLINE && SYSFS
>>>  	select DEBUG_INFO_BTF_MODULES if MODULES
>>> @@ -439,7 +439,7 @@ config DEBUG_INFO_BTF_INLINE
>>>  	  These sections contain split BTF relative to the kernel or module BTF
>>>  	  and are made available in /sys/kernel/btf with a ".inline" suffix.
>>>  	  The information describes inline locations and how to retrieve their
>>> -	  associated parameters.
>>> +	  associated parameters. It also has the types of global variables.
>>>  
>>>  config MODULE_ALLOW_BTF_MISMATCH
>>>  	bool "Allow loading modules with non-matching BTF type info"
>>> diff --git a/scripts/Makefile.btf b/scripts/Makefile.btf
>>> index 8cd8c88..7c2513a 100644
>>> --- a/scripts/Makefile.btf
>>> +++ b/scripts/Makefile.btf
>>> @@ -24,7 +24,7 @@ pahole-flags-y						+= --lang_exclude=rust
>>>  
>>>  btf-inline := $(CONFIG_DEBUG_INFO_BTF_INLINE)
>>>  ifneq ($(btf-inline),)
>>> -btf-inline-feat := inline
>>> +btf-inline-feat := inline,global_var
>>>  pahole-flags-$(call test-ge, $(pahole-ver), 132) += --btf_features=$(btf-inline-feat)
>>>  endif
>>>  
>>> diff --git a/tools/bpf/resolve_btfids/btf_colors.c b/tools/bpf/resolve_btfids/btf_colors.c
>>> index 5d307d7..5f61d27 100644
>>> --- a/tools/bpf/resolve_btfids/btf_colors.c
>>> +++ b/tools/bpf/resolve_btfids/btf_colors.c
>>> @@ -126,6 +126,9 @@ int btf_split_by_color(struct btf *src, const __u8 *colors,
>>>  	for (i = start_id; i < type_cnt; i++) {
>>>  		if (colors[i] != BTF_COLOR_LOC)
>>>  			continue;
>>> +		/* VARs are enough, kallsyms has the addresses */
>>> +		if (btf_is_datasec(btf__type_by_id(src, i)))
>>> +			continue;
>>>  		err = btf__add_type(inline_btf, src, btf__type_by_id(src, i));
>>>  		if (err < 0)
>>>  			goto out;
>>> diff --git a/tools/bpf/resolve_btfids/main.c b/tools/bpf/resolve_btfids/main.c
>>> index 919b301..1ea5671 100644
>>> --- a/tools/bpf/resolve_btfids/main.c
>>> +++ b/tools/bpf/resolve_btfids/main.c
>>> @@ -1787,7 +1787,12 @@ static bool keep_in_base_btf(struct object *obj, const struct btf_type *t)
>>>  	case BTF_KIND_LOC_PARAM:
>>>  	case BTF_KIND_LOC_PROTO:
>>>  	case BTF_KIND_LOCSEC:
>>> +	case BTF_KIND_VAR:
>>>  		return false;
>>> +	case BTF_KIND_DATASEC:
>>> +		/* The verifier needs percpu variables only */
>>> +		name = btf__name_by_offset(obj->btf, t->name_off);
>>> +		return !strcmp(name, ".data..percpu");
>>>  	default:
>>>  		/*
>>>  		 * Ordinary types stay in base btf even if only inline records use them.
>>> @@ -1809,11 +1814,12 @@ static int color_btf(struct object *obj, __u8 *colors)
>>>  	worklist = malloc((type_cnt - start_id ?: 1) * sizeof(*worklist));
>>>  	if (!worklist)
>>>  		return -ENOMEM;
>>> -	/* First, mark all types reachable from LOC BTF entries. */
>>> +	/* First, mark all types reachable from LOC BTF entries and variables. */
>>>  	for (i = start_id; i < type_cnt; i++) {
>>>  		const struct btf_type *t = btf__type_by_id(btf, i);
>>>  
>>> -		if (!btf_is_locsec(t) && !btf_is_loc_proto(t) && !btf_is_loc_param(t))
>>> +		if (!btf_is_locsec(t) && !btf_is_loc_proto(t) && !btf_is_loc_param(t) &&
>>> +		    !btf_is_var(t) && !btf_is_datasec(t))
>>>  			continue;
>>>  		btf_mark_reachable(btf, i, BTF_COLOR_LOC, colors, worklist);
>>>  	}
>>>
>>> pw-bot: cr
>> 
