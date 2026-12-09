Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796860352;
	b=2cBJFPM6Hk+Qz1gal1EFtqRWWVGOqNrYGC+6gRy0dWM9YaTO4xxxlx36PGbaccwmRCEr
	 TrcLi19QT1KK+BvW1r38F2ZcVOUsLAo7XM7XVXoi12wR+5XPu5Ykqk32iJmIZOeEdhChf
	 qs56Cpc+pIXZktSHrR8IjwFGl4VQut6W4Qbo61ojL2uDvfpM7PjOsqIJuitLvl5sqqlwA
	 kLTpf+KrdEyZeiQ9OIm2StUzCk86bb3q4wEs7pDUFWmAsbRAXJFptGKuQXXtylUSDR5BM
	 noPQUcBE40J6taTBso8tHmbMMVwzOtxpvI6Y5ZXKIHicDo5h5V5Lzw6CTwY2WrEILmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=B5gDQWbSq2RcbToEtz87NgschaJxKdiQNh9CUi05qLI=;
	b=4FEwbTQluDPryQ0X/g0F4C/MQLG+TMncyaTwakZd1P4DfXPGosFe+UD9pO6PvjcLZzFA
	 r7dEswDr2CB4ac6dMaVG9vD1NVmSBQ1MnFWjVuvwqfJpYTP0LUyDeRytQChIA9BxEMtrp
	 2+Fyku3lLPubByS7GHxzJwlTEaO8xKl/Rrb7/7JL3G1ZbsL6ceQnXdIe2EshT7SQT1rwC
	 FuIXzMb40EUDaLZerC8Q9hM9Q/7lZo4GaqcZpM3MjgQ0KDSDPzs2N4jxdu8hF8yvLDOuF
	 5ZNkVjcKluI3rEI98TkBO7a6vWArfjL7U8SY+Qc3I9IwQ98h9AkjYUTAyM3TVZad5HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=fF0vUrsy;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=cni3sdrF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A3B606A31A;
	Wed,  9 Dec 2026 23:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A3B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=fF0vUrsy;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=cni3sdrF
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9G0QUx2864248;
	Wed, 9 Dec 2026 23:51:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=B5gDQWbSq2RcbToEtz87NgschaJxKdiQNh9CUi05qLI=; b=
	fF0vUrsye2dNQa81MeOK2TeYbaxBHQ4+DkkuQZf3Enb8ICfi4Rneli+svrnyAET9
	U7BSMc4dq7LX7+hS/a8eHtwRIl/g3Q8BQc3ixkiDZk8mRQa+aspxG5dtAZZCEuoO
	apKb9iKb49uATOKVGKa2Dexof/UeCmI3LkxsN7A+pjnF59zlzfTSxuVcmIu0BbU/
	K3uKDTB7kvI4hwKh29wts4zRnL5gQeVqh17hjyaXrKtDyiCSx0AinbKDgFXsfPDs
	zhH1fQSd2AA2UL/HKDGLdKoVCowGb874UoJ3iEXHSPsrhzSMXG8ykmZAAUhb77R6
	ocB2rQuNoL55hq7+NLHmGA==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc91afccc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Wed, 09 Dec 2026 23:51:53 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9MaLqM4085829;
	Wed, 9 Dec 2026 23:51:52 GMT
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010017.outbound.protection.outlook.com [52.101.201.17])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jffx31nr8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Wed, 09 Dec 2026 23:51:52 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=embCMkXrrSd68KZasF+RfEFVW+KPa+i0R0ICJPvGy4lIN+BTlkic/jMo7DMn+gEc6naxoMWJZWy3YTpNKPDcPYdk/03I4GaYWAwo1Myb6onwOKS7zpLd6fl3izvRHoP9pUaYhzBs6ST46QzX6Uop3XQPZeZXXsPAMGSbn7a5PmqTiSrFsiSE8NrhDMq6vHjTlDE6jtudhy53L5nsSVUsF24/w/fyTQG/4C8ObHhktecIqRDno3FMFbq0nvUwar1AOesKulCX4Znlr9f1PT2esOS24nWIJnISBC4ImLO3xKxfSuYCriXoh3D5BfJywtIwvhIlI+uC/1BmOJ5rSHhVUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B5gDQWbSq2RcbToEtz87NgschaJxKdiQNh9CUi05qLI=;
 b=qaL2XzahEp0mVV1erpLKbGK9IS9iJc3tM20DKyAPt4Pb0FbL7OHVDT6pfC6W0y5jbw8upGsaLzxhMAd8liVUGYte0TULTSSpyr8XVt2SusoSz4oJKbLFdbTzg1R85Mi5tr1uDuoGPucpTS4zt8ePVP4pREZ8qpX9cyHpAL3zZPql42UJHV0AqYzuq0qPIHQ1OqOHoPfy2tjpM/ZBYnuLu0kmusFymq3O+oGAajsyrDbq4UUzyHE7DGQteZxSEU2KHB0vdZXtWFAfXIaTfKlJMSeLLK+0G7o0WrH6r5zgz9DnYheteY6l8nffCUs45j4VitAz7anWFQZnf64Z7lF5Dw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B5gDQWbSq2RcbToEtz87NgschaJxKdiQNh9CUi05qLI=;
 b=cni3sdrFe9uWKghz6uYgQIF9wIjHp9XWwUeBGZniHueq2jp/L8L65/wjs5nR5fveWR/tfeZoFFWCUp4IsCGwRxZDLZyxcYxlTEn3BAGmaP9/PcuwVxpHZJk+D0UbUezEqrhX2Lk4ehUucvdyVAY0AT8nsMJU2ofvDY83gWIy18Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by PH3PPF9C17542F8.namprd10.prod.outlook.com (2603:10b6:518:1::7ba) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Wed, 9 Dec
 2026 23:51:48 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 23:51:48 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>,
        Alexei Starovoitov
 <alexei.starovoitov@gmail.com>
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
        Eduard Zingerman <eddyz87@gmail.com>,
        Emil Tsalapatis
 <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa
 <jolsa@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Kumar Kartikeya
 Dwivedi <memxor@gmail.com>,
        Luis Chamberlain <mcgrof@kernel.org>,
        Martin
 KaFai Lau <martin.lau@linux.dev>,
        Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
        Petr Pavlu <petr.pavlu@suse.com>,
        Randy
 Dunlap <rdunlap@infradead.org>,
        Sami Tolvanen <samitolvanen@google.com>, Shuah Khan <shuah@kernel.org>,
        Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
In-Reply-To: <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
 <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
Date: Wed, 09 Dec 2026 15:51:45 -0800
Message-ID: <87jyli3tda.fsf@oracle.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: PH1PEPF000132FC.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:518:1::2d) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|PH3PPF9C17542F8:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b937d0c-e647-4656-033e-08df564f6369
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|7416014|261026121527099003|261022075727099003|261022105027099003|261026140227099003|4143699003|261028144727099003|261021121427099003|10067099003|261102123227099003|56012099006|5023799004|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	o0hhy06YHn1vqmaXNBectqW8n4mjC5oOauRLysmAiZQfpevq8ZS9VpLRUE64ySE1U08PChtJkEGKgkToyBwSs/1xJf74AZu7NfyoSIJLhFD9OfAkCbzMox0ttyQG8ohYRv8KL9UqN32JjW71yFcnkUKy3B8j03UQcaqtR0QWufRCluEhTpcMVekzbk5+Kihc/w8PwNLeciEKWDyahJjY68vJEewZjgykIzYXD9G04SrLhztEJnT1IIaVWrapBkQ8zgj0fr9U3Ke9p4QfISyqMDPPMCyT/ZHUdOCPSjTREXoS6USUHBEmgHFo1yblw6tsziiFzJHKleXta0pkIxvstL6BmBw5DKFyCtniaXlwAphDHFqgizNaqyQoxMIfNoTGhjioUsH0+b5yytvdUFCVlp00V40qm2gGc1jjiLrwMK3rvQHfO30tYFqftxjhiy/oPGt/EzOQurdXrq4Gp2Gy/iplg0bjPS0UrYIHjsiYqOdzrEcEVCiFumNBxnk3+j25Oed8qwF2DDPHnFzm/9ihgp6KM3O7QIhpT0EJ5t29PKqj7r1Ki7RmnLCtoai/nQfmE5xKgTrqIJ8MEEcgeuPkswXWcmQUWAAVTyURmgGeZOwHwS92xmZRrh7RSbi0piOn
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(7416014)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(4143699003)(261028144727099003)(261021121427099003)(10067099003)(261102123227099003)(56012099006)(5023799004)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aktsNHhyZHNENVJjTktDMFppM2Z1Z1Z5OWtnMGRQUnM0TXJVVFBYZktzZlNY?=
 =?utf-8?B?cGNGdUY1dy9BYUhSdWRhNUQxS0RtdWI1MHg3NkJTMjJUYTE4VnVXaW1tVkEw?=
 =?utf-8?B?V2ZRMk84TVhESTYyejZiQytNSUJZbW5DZk1scTlQSjZzRjNzWjQxdk92OFdL?=
 =?utf-8?B?ODN6MXJvMlYyVEoxOTlhM3BRV2NWcjVSYXlRdGpRSUFNR01mRDJSWkFmQldr?=
 =?utf-8?B?NFNkRG9wWVZCNG5XeEdSc1JqNGxWRWcrZWp4ZWxRQlFNRUt6eWpLdWFIbFgx?=
 =?utf-8?B?TmMzU1JITXpUMG0zVHh2K0MvZ1BaWmNGOVU4dVdYZWhQdzZFTHk3cWlLcEZ1?=
 =?utf-8?B?eFNLcmtDZlV3dCtQRG9pckVzMS96c3MvbVJEOE9JOUp6QmJsN3JrMi9VSHZ0?=
 =?utf-8?B?Uk43TnM0d3MwdEE3YkU0L1VGUWp4S0J1YW1NK0ZrSEpoeWVlcjlBa0s0Zmly?=
 =?utf-8?B?RDBjTlAxaEdianEyQUowSTFHVElPcHBZYm1mdDlzeXE1cDdvMWMybm80K1ZQ?=
 =?utf-8?B?YTQ5Q1R1U2ltcTlnOVdMMzNDdjMwSEJqRUFTL2srQ2tlRGdLdTJnZmRCSXJK?=
 =?utf-8?B?UHZlaGpDWmdtNGwrbFJwaXZwUmVwemNLbVJQV2t6UVU4eW1aNjZ1MGRjUlN4?=
 =?utf-8?B?bFBOQUpJSVFiWndGbWR2RHErL2FLc2xaVldOZHRlVGNRSDUxV1dnRytwSnQz?=
 =?utf-8?B?NWJTb012YnhCNXNuc2ZVOEhOc09SQVhFSnhIMzZrWDFKdjZhT25IRUkxSTBC?=
 =?utf-8?B?SjFlNnRMalBCSTNjdzhrSFRvT3M5bDU3U0VaYWZ1TFZxT2tQcWRxVGNUNVVz?=
 =?utf-8?B?eTkrRjVlRnhQQXQxalQwcFJ1Y0VHOUlaVkdoUStIK1pudWFsU0M0VThhT1Zv?=
 =?utf-8?B?TzdxcEU0TGllTkJWZjdSZVgzU1BuTFp6ZWpPbGp4Z3M1R0dMaTBvN2xTSmVn?=
 =?utf-8?B?UFNKWTVlQm9XNVBQMWVvdTUxdGNkb3JFTnRHL0FJRlRHUVF5Q09zNUZ6WVRU?=
 =?utf-8?B?QXdrYXd3SCthQVF3QkJTWVpHeDJnNEsyVnIrb1lTS0ZDWWNjU3dpRzFxanNo?=
 =?utf-8?B?NXJ6ZTBranhlWFBhY1FvTzZiT1BjM2hBLzI5WW0vWlZURytGeUJVMVZtd2w1?=
 =?utf-8?B?SlR6anlKMlpiRTQvYktwandUZGVEeENBc3huamxvZHRHOVN5VGlRMEhkVWl1?=
 =?utf-8?B?YjFQb2JiazdFaXR6S3Fvc2c4RVh1WklFcHpwckxJNmtzU3ZrMENaU1FMVXQr?=
 =?utf-8?B?Y20xblZRbWVLVVFjeGMrZEhyQzR0MG9aR3ZZMHNESm55ZlZXVzZwM2N4VEl4?=
 =?utf-8?B?SmhxQVNvVVpvQjFqRTB4MEFJTVlYN0VqMXBJM0xRUUhpUTJraEhYM3VqRzhU?=
 =?utf-8?B?V3A5Vm1HVGw0Yys0ZEZyVTc5VUdVMmYvaTErMkpIR2tGUG1SYjg1NFNhL0M3?=
 =?utf-8?B?VkxJd29pck9EZC9EalB4RmpkaUpoNjlTT1BWK3dMNGJXZFpIMGhOZGI4bTZa?=
 =?utf-8?B?bXhYNWhjYVYwRDcvQUpmSUhtTktYVkY5cFBmaGtzQkFTcDg3NW02UTZDODBT?=
 =?utf-8?B?WWZXbjVhTmdvUkk3T05TYW1ZVGhIRDNxMFNtMW9JWGZUblZyVVZHNVQreEtv?=
 =?utf-8?B?aVNpWFZQdllTMkp2MnFWMGFyNXlFQkUzRXJFcFgrZXIwdStKTXozRGE4V29u?=
 =?utf-8?B?T0RTSXJJQXVWWTZDNU5lVFZyZnJiVnpKTUI5akwwRzZQVWVvMXU2WFlpOTBR?=
 =?utf-8?B?SDhOZEt2TmRFeTBBd3dOWUl5a1k0S2tGM1g5MU02R2pJL3o0OEhxM094UmV6?=
 =?utf-8?B?c2lyY0hGc3VJc05RdHI1VFVVNWZRcll5Mzd1WVBkT1YzNUVBdGVaRUxBRmQx?=
 =?utf-8?B?MTBHU0duNE9FL3lrN1dFajBWM2RoOS9raCtpYXM0VTd1MzJ0V0RLOEpXOUVz?=
 =?utf-8?B?MFVKVGh4ZlpUNFh0c0Z2ZEY0azJQOHpyNXB4NUxoUElTMlZXRmUwZ1ZpSE5N?=
 =?utf-8?B?Szl2R2xvdTU4RndPV3NnS2xWMFFPT096SkhFMzZFaXJYKzVyeC9NNFNhQ0hi?=
 =?utf-8?B?Mnk3U3pzTEU0aVFvRFhjbThlVURzRXlqWlZQZmp0UVpsbXpFL3V0WHkwRHBs?=
 =?utf-8?B?TGYxUFc2MUE1QmFRcFkzc1VVVEUrb1BzUjg2Z2F0U0NySW4yc0ZBTnZ5cFpq?=
 =?utf-8?B?Tk1PVW00bi9WK01rc1d2c3hoWVlyRXVCWk10ekJaMjZ4eUVsUDVOdDMwQzcz?=
 =?utf-8?B?TEJqUDREY2tWSUp4MGQ0YmtZTW56UDBPTUdEUk1OZHcxekptYTNHSk1OTGJD?=
 =?utf-8?B?Ry9pSHBMZ1BGdG1SclFZdktWbUIzMHVvMlI3TG5kb2NWZTZQTHhmUGtsZXFL?=
 =?utf-8?Q?Ez5nEIS278bRpy5c=3D?=
X-Exchange-RoutingPolicyChecked:
	eiZ1ueirmE18tmSkjiFeHVDkLKuLXMHv+LK5VRDSz31MnQ5+DXy0jtYC0z4rlcmvuRGZTRXsnyJl4Ippd7Y29JJW2ZLOq0gPo2nQt+vODl/qWE9jPEMnpmGeYD71t1D0mSbpL88FkB5YNs+ZbHLRPBR5cNRZu8K3l5jAoXeXyBrlabQ3WagHIpd1IZ0yvvNUXXXBCVPsvDXwgL7huYa/V5a/OD0Ef9g4vuC+duQChZX39qP4AcLC0QjBSKLG1NkrhMciRYo65RN9VublcbxMEsK/PO23KGH66Rotx2ekK9JAm+Wg9VCFn5bZJQuhz1xTHe+8GApxvonmz1uK9+4RaQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Izi/z62iQ2ak1cGUQkIxbVrujSqW6BZZtTtIcHqioMZ7LjbN2NbbKtfAO5awMgzmcl1ag567jpA/vjrRVYtCJURzPU4AeAaq/Gun6SFyrcAFj4StVlRwn9A6BQJ0rzWWPnh3f8Cqm/FF3pCVMFI5uaNhGoBo9ayePkeP4Nbm5sGDDSqs1K5KoUhcLVKkJdS+uA8gDNNIyWgwJoeXaKUCzD9FNg0RmTbcDnet9bLC0WHwnJhPnHST1FDTuGYfTYRHnHg51Siaa/c4ntrOB6PQEmi9PBo7cEl+jI40Y260egrJpYvQ4kQ8qe651QLG4lxEb1mCbE9KJa/Iky/7AfVji3ZZpnVcxzBA8jx4jWysL2ZzLpXVY+5AeXHHuJIVvb6yB2FlPgjszDYsKIVTzkp6Y8DGv2RGeRFdgzvxrQurP8GkDnFSiMTYYxEz7FPi6RGlcEBFw2QJT71STY1n/FofL/t1kmvBmPRsZKxZ+k/G2xqVZG3aRPIwvwdTQTG3lPOMee8jPZFlPUibV57sjxaGGZlPPyW6YXh4zlRM0lVdorrQGc+jtLjk0Wsue6J8XccmwzKuoi/N0cbLSHkz0ktfjH82g/RZukMLzcifOrPvsQs=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b937d0c-e647-4656-033e-08df564f6369
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 23:51:48.1707
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QhGIdvFqZHykTYibh5KGfa5jnIW1UrPkVdt7z4K7FfnqXHcj35j5p9zQ988kWvt7eWJsmy6cPPvuNSZieQoP8ISLrW7oI7+hiFmFpUv6F2o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF9C17542F8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 lowpriorityscore=0 suspectscore=0 mlxscore=0 malwarescore=0 mlxlogscore=999
 adultscore=0 spamscore=0 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612090090
X-Proofpoint-GUID: qIh3u5YTSLG7h2x9WuLgzlDEiCP00g_6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfXwHt/fCb9lUAl
 5QMcsnwqVuEIGbh2+YDz7ME9on0NgxqE0IXYPv9KblZhS7anivIyr5oGS7CjPYgl+ed3UkqYFWZ
 B09HaVH7sl4TNSH+pA6WbEGaS//KFmQ0UjfoalZkLYfiUdgsw+V2UxoeY2qW2JdvJ47/UM9Jdog
 mhAYo5Oh4LH84C1RJPKViauAiC3MQVPsaMkXEgbH96ck+t5U7aNRNn2uFdftLEeE9zdvO6o03i/
 mw3+IO4UtsVSO4rZHOaW+jPr/CRQXmhUvAkCFoq7qnMslnLtx9i3TGBQSH70urirq3AfZUaMYoQ
 rje4uQxDmZKACBUY403PAbDdGX+7hUvb2Z25AJjEU2hPabhMEROv00dXCfIGVwSDQYe8z1SFmzF
 bHiWTWEf4zhcUWNESfwYu7Kwo9bz0xmudEWfxiC5MI7FX6Jea3D3KoeSldovzQtTLwKu2dQ49MW
 u36xWUrwp9RyZUd8rVF5QCgZpoo5888DRnqWoIdA=
X-Proofpoint-ORIG-GUID: qIh3u5YTSLG7h2x9WuLgzlDEiCP00g_6
X-Authority-Analysis: v=2.4 cv=eYCo7LEH c=1 sm=1 tr=0 ts=6b19e999 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x4eqshVgHu-cdnggieHk:22 a=UXIAUNObAAAA:8
 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8 a=REPWWwNbZ7S2KLxtp-oA:9 a=QEXdDO2ut3YA:10
 a=a1s67YnXd6TbAZZNj1wK:22 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:12100
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfXw/aM4Bo5J/vQ
 NomXmlgKwbNuUuh1jA5ShCj45uqBHZmmF8aZdD8rp+t6bjLMB2uq3Vz0VcS+zanEnQeMQJ0VbMm
 daMOKXkQNzCIUTebgsQnpwcACp1ujKb63WoTif7BGwAhOBOAMONV

Andrii Nakryiko <andrii.nakryiko@gmail.com> writes:
> On Mon, Dec 7, 2026 at 8:17=E2=80=AFPM Alexei Starovoitov
> <alexei.starovoitov@gmail.com> wrote:
>>
>> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@orac=
le.com> wrote:
>> > Since this extra BTF data is not expected to be frequently used, we ne=
ed
>> > a way to have it enabled without costing much system memory. We use th=
e
>> > same tristate approach as was introduced for BTF inline call site info=
:
>> > a new "vmlinux.global" sysfs file is created. The data itself can be
>> > built-in, or built as a module which is loaded on demand.
>>
>> Let's put the VARs into .BTF.inline instead.
>
> two different data sets for two different use cases, is it really a
> good idea to lump them together? I'm trying to understand what's the
> really disadvantage to separate vmlinux.global set of BTFs, and I
> don't see much. why not?

I can't really speak to this. I'll let Alexei explain his reasoning.
I'm willing to go either way maintainers prefer. At this point I have
both approaches implemented and ready to share :)

>> vmlinux.inline is loaded on demand already.
>> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
>> The kernel code doesn't change, and the next kind of debug info can go
>> there too.
>>
>> Also drop DATASECs. kallsyms has the addresses.
>> Without the offsets there is nothing to dedup, nothing overlaps, and
>> kallsyms can stay where it is.
>>
>
> for static globals name is not unique, so having offset/address would
> allow to disambiguate them, no?

Yes, though this isn't as helpful as you'd think. It does avoid type
mismatches. However, unless there is a way for a user to specify *which*
static global by that name they want, the user can't reliably look up
that variable anyway. Most of the time we lookup variables by name, not
memory address.

Drgn can disambiguate variables using the filename of the CU that
defines them[1]. This works for DWARF, but BTF doesn't have the
necessary info.  It would be interesting to add such information to the
BTF, if feasible. But I don't think it's necessary for this to be very
useful as-is. Oracle currently uses drgn with CTF, which doesn't have
the capability to disambiguate duplicate static globals either. It
hasn't posed a problem to us.

[1]: https://drgn.readthedocs.io/en/latest/api_reference.html#drgn.Program.=
variable

Thanks,
Stephen

>> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
>> The name .inline doesn't fit then. It's new in 7.4, so it can still be
>> renamed. The diff doesn't do that.
>>
>> It replaces the whole series:
>>
>
> [...]
