Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796861148;
	b=VXwAZQYRq6/UwZcmIFYhOG9CLNEp1ct7QWgTeZXu567GEXtY0fiA5Dze5RqbGep0+yPk
	 b+G50UfBzdh8NHaOr1+14GTKov8iYWV5i8Cg3tMr325drj/Fpd7eCutF/2PD3zMbCLFTI
	 hFB3r92GcYpyAlrZgPc3ha4SR0Ds/tCgfNtqzzY+aVK9uRSS2ovYLV1sSJhoAvi1lwfX+
	 ou4iHjQP7T5nmhqCbpgiHuJmQuM4b+Vh5Un+iX7QFlEciT4dptGuyna2ZllLAsoq3Wu8J
	 6q0uKQMII3DQBSF0sEGCWuUlLrp2kWVqakz51ojuiVT/3o1rCKKF17o1Ho1ovban6aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861148;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info;
	bh=9XiloOraLPgPWWWmrzAMlVfH0JHudXp2Kv1+c/pfZxQ=;
	b=muJKdWDoT3Wn0+7Zzm5UBrVzVxZmPy6zar3eVD0HYb0hK/E96rV16AlIZyJO1UQE8lsP
	 SrRnizXtlNfpOFcdyuAqQYaIXrcwt4bYZI9/Q16v69oBxuxfDSqjqesRf/Q5P0Bb2kQ4O
	 3mYov1ckiKrghyajLv0nTG1sr6U8zXlGpY+jc+L+ewTxUmLAalkVmqA2hxgbm6QXaNBcs
	 EBPOX+keG/xYnLEFbuKcn1lcdYiAiw+KxdIpgYX2V6Bw07kdhpaa4R1bSJXjvqQfnWZAF
	 dqBTt43m1XbpsVYD2+SlhNO8zwx36ylyYZbLZ9wjwJPG8j637T6tBeZFfyr/NU3BKrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=P45yZXuD;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=gPsWtgEb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9EA606A31A;
	Thu, 10 Dec 2026 00:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA9EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=P45yZXuD;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=gPsWtgEb
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9IT2mw687694;
	Thu, 10 Dec 2026 00:04:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=9XiloOraLPgPWWWmrzAMlVfH0JHudXp2Kv1+c/pfZxQ=; b=
	P45yZXuDbZVQ3Nuh/nae3Z8zXjWzG9VuSXQwUm6hG+e27FqCh7Fq33XWcD2mpNUN
	jrVn0SPoef2bfeM8N7Xo8FXGReCHqWeLJsDsWe12LkbtkoNa6Oa5pAs167YL7Wbs
	7TJ7QeJhbDsI5qSUgPwnU5WB2LTRce3GN56t1qqwk4Vqbg9+DEhgMyekJSYXWoT0
	QsMXsaAViB/4/nIUtguM9gsGJ7DI8x7yFRaOO/YC/4tjFz8FjFdl2kBS4ZQGTC43
	t9zwPeVSFOx98qnZD7toukueIPnYD4beHBB7w46F1w8MaI2wvZO/63/LVCG+borj
	wXJv8nYG3I1RRjzOS7A9hg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcag6fcx6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 00:04:59 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9NHOmA3844245;
	Thu, 10 Dec 2026 00:04:58 GMT
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011044.outbound.protection.outlook.com [40.93.194.44])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jfe95n2a6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 00:04:58 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PzDUk5kTDYLbW1v9Gu8JSICG6fW3q1Zxu9pvOF6HtvNG1hZDSUJ038m3a1+KyA3c4fz1UHIHb0VBv77a4WcJ+u0rtO7g+XThc4nfcpVc/VwG2ELRZ4bh+14wfSpTrTaP5tjKP4VEs2MrTS9KVIrsLqDTD8XHqO0eyslLS/W+wQ3oCOJuFWDKVMDGqG1C2Zy7kQPTht2aNztaemTPj4bobqprMktDoWnwDdLY7hoWztogdlWuKgo4NIvi7RKBnTvTZBUEQFYKjWCQs9LEpSfd1Wuu/ybQ9IsYjRLc5uBLePp9xYewNCRsIiqisrJ1EzXXHr9vWLza2JoaxL7HpnmnDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9XiloOraLPgPWWWmrzAMlVfH0JHudXp2Kv1+c/pfZxQ=;
 b=PPBvwngPuCdIuSJW3aj4xMLHhp+7XQn9o/mrl3cZo4tQjY8S5+6CYom30OX77h/+bK9kwfxzJ+qzm35UWLKTtMZG05fqp141I9IKTMqf+npBUM8V45ffrIBGSIgBtWJI4I5tqle4koePGDy8WjnWBVh5IEQ+ontn6hH3SrSSZHQxoZ6PSb0qFf3BVkG66Ah6rnfmAPU/sbQx6i1sT7/JmYB93oYRAxqg1d4O8ewWQhC25CoE1X04atGKlrxrFzUXp7G63MPlqYvvi/qC/cK2FiGtAT+2Mt+Z/XxPgyqNDHiCoXtC8Wm/il9ZxEDF1kzn3MSmS2UrKU9s6RZjI1Bwfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9XiloOraLPgPWWWmrzAMlVfH0JHudXp2Kv1+c/pfZxQ=;
 b=gPsWtgEbuDwRZUlMmiOj3Ou9h5r5b12IniMm9/WHxWW5pNddPfTB+IlIUGx9dmoVADORJicpmEeS16POETk/Z7fLNY5OWUlCtMCMQYoKnKZcgJ0LdajihDy4o0Xs9F3qnNdSljrBN/2fuAr+mREYlVqzOMP/cSZIEJpEYVs6acQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by DSVPR10MB998103.namprd10.prod.outlook.com (2603:10b6:8:3aa::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 00:04:53 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 00:04:53 +0000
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
        Martin KaFai Lau <martin.lau@linux.dev>,
        Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
        Petr
 Pavlu <petr.pavlu@suse.com>,
        Randy Dunlap <rdunlap@infradead.org>,
        Sami
 Tolvanen <samitolvanen@google.com>,
        Shuah Khan <shuah@kernel.org>, Shuah
 Khan <skhan@linuxfoundation.org>,
        Song Liu <song@kernel.org>, Yonghong
 Song <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
In-Reply-To: <87jyli3tda.fsf@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
 <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
 <87jyli3tda.fsf@oracle.com>
Date: Wed, 09 Dec 2026 16:04:51 -0800
Message-ID: <87h5gm3srg.fsf@oracle.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: PH7PR17CA0051.namprd17.prod.outlook.com
 (2603:10b6:510:325::14) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|DSVPR10MB998103:EE_
X-MS-Office365-Filtering-Correlation-Id: f47700e3-9f64-4e83-b4f1-08df565137b1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|5023799004|56012099006|4143699003|6133799003|22082099003|18002099003|10067099003|261028144727099003|261022075727099003|261026121527099003|261022105027099003|261026140227099003|261021121427099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	0//zrHA4qEYJ6j6t8d3w96PK7bdYoJzbxJ3Cm/8in/uAIGHo9kmdEiysKXA/qptf6OhSna/26k8YbCFIDV3Ze0llGcOjmf+cpBlTGggMDQHJFpDKIKbudAb2aPBK0ybDkDNZDhd5nq2+ock8QFK4y2xssfhaR9SwE/WskrYi72zJt6zDJdLDsEXr0CdptzLhTgOHEbZ+y9sOamIyoz8AuprEeh51xF2kc9JmpMH3vWIcJSzep2uecaPFIc7gnufgflXxR0Xei4J2nFeI3+woLATRy9BGcub/O9/oVkL3pWNO+xMBJfa86/2nGnPwShE/SAkdABSrM2QmPIt9cgyRBl7T5/VGib6SbRS049SWCQzATt1oIMKKb5qWv0GBWSwYOhQpOMTxOQFbN9WjGlH7qZH6S1ND8z3mY3FATDsTvQAB7nkKevcL8ctccw9NekOmx8gB3BcIaQPaYBq10UsNZob4Xo4/gLx0gSPmceTHYgRxzoTcoQQsb7OwG7UhhOXKN1+LlrL16+KWEV1uShP9UwHju1dsUKJheF8lez28UoCzbz4NufgxhbPpqamk1UtHZT6Q4MKDZLHscpKrVTaEeF+aOH+GmxtZCmGdVGDYijkATBQ2rktskuXRoDuJzTZJ
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(5023799004)(56012099006)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022075727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021121427099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WE9QMDRQV21lM3lmZlRmU0FPYjcreGZsNW1yM3ZwbFZHK2Vuak53anU5SzBu?=
 =?utf-8?B?eEJpRDdUUHVVL0VQOUtDUUx1ajh6QUR3K0dxcjZsN3VCR1JLeXZWVkFUMm00?=
 =?utf-8?B?WXlTZEM5UDZwRG1SMXdpN21WNVd1SEF0TXA2ajVNNTc1cVNld1JxRFM4TCtO?=
 =?utf-8?B?cUEvUTRDVmZLRFNDRG9GZTJDc0JhYnBDb01CcmYvNjVCNlZXMUhET2RMaGFn?=
 =?utf-8?B?OXhMeHVwdFQzanFuMVZ1N0dhUU1Ob2IvcHNqK3RocCtvTkY2YUg5TURMOThu?=
 =?utf-8?B?ZmZzYlJXQUFveEtYdm8rRElMWi93cE51bm0vQkJNMGQ0ZUdxaWRxMndvbStD?=
 =?utf-8?B?aUpwOGtOYjQ1ZVQ5V2NaNzVleFIxemx5Q3Jpenp2Y25rZnNCRHdSeFBCbGRu?=
 =?utf-8?B?Z0dZcjRPOFNvQnU3TjNFbjJVd1RaUXZNTk5HNzZVbHFUNEE1RjVyTFkrSk5B?=
 =?utf-8?B?SlhJS0dsdy9BNmUvRit5MFR1RCsrUGkrSnpBWGdDN2kzN1NnSkdYVVR4dlFH?=
 =?utf-8?B?OHZUYnpudGs0V0grdjJPZklhcS9VbjJhNGFLbzBZWFdocEhyRS8xaGlFbU9h?=
 =?utf-8?B?Y1A4TDZsTncvamRLQk9Fd3dhOGlGRVhkeVZKV3ZocUpSN0p3TkZNT0NwUld0?=
 =?utf-8?B?Z1phL0wxbUZ1YWsvZlYza29kUW4rOTNpN01hOVFBOVFHanMzM09yTWpJbnFj?=
 =?utf-8?B?aDk2VXlkWUltWVMrV0lES1p0enhlVnpEeFg0QU4wR2tXNktTOGJLK1lrN3lM?=
 =?utf-8?B?RDhHQmQ5b1ZqcDN1TkJtekt1RjV4TjIrWmJpL3g0aUVVcXhpQy9WWEhJR3k4?=
 =?utf-8?B?MGZ4aGRRVG1OVFFHVlpVZE9abUI0WWhVN1cxMUJFZFJLL05jdTBqeVl2dGpB?=
 =?utf-8?B?Z3JOSnRuTzBwSmhaODNFSWg2dGZGZDJHcXRORVd2T2ZOTFdUUEhQZHE3Tko5?=
 =?utf-8?B?a0R0cXB0bUp3amRFYWxSaThSY0FmTzhQUzZ5QXY0UW5adnlGOXNPTXN0dkFv?=
 =?utf-8?B?dE9Ub1VlYXBGSnp0MmdKVUR0MFE5d25RRmdhUC8yaHl5RkZIRDVGdEFWSngv?=
 =?utf-8?B?LytiR0tsbTIrYkdOSENpbG1pM1kwZEJSYmR6b2h1d0E4WklDL3B0Zmx1NHVh?=
 =?utf-8?B?cFR2cEN0WExoWDhGTkIxR2JQeFNXMmpLTDRKaEpYUHI4R25nNk1Lc0tkblpi?=
 =?utf-8?B?a25OdUc1QUM3ZE9FN0ozbk1Uc3BpdU1kdlhBYjd0WnNSWXI2Z0hFUW5LcVFy?=
 =?utf-8?B?c2JGZ1ZCQjY3aytlNmdYb25MNjFYNUFFZnZzTUlWYUFpYjF5MzBwYkZyeVZH?=
 =?utf-8?B?REFGeFZKdXpKY0hoVFF4ek9sMWFuMktyWmo0UktPT1l4QzcxNWg4eGZ5ZWY0?=
 =?utf-8?B?dmFlWU1XdWM3WDFyR2lTWHgwNCtsc0hLZUdTbUl2NjlUbnlxTnVJZ2kwVDhG?=
 =?utf-8?B?OWN6U1JmbTlOQVd4cmtwM0VxaGQwQnpDclAyZzJkRGQ5dnBuOFJHa2lvRFBC?=
 =?utf-8?B?RmJYdWRJOFh5MDlDUkU5d1VtZUZ3VUR5d2xYWWdUdllGRWE2UU9qOFJoVFNo?=
 =?utf-8?B?VnZNTDJ5bUJIbXM0VS9tVXY5SzBudzlzSktlK1pkRkY2eERaTHNWSlk5Ri95?=
 =?utf-8?B?WTM4VVBmZDdaRC81cmJudFNDaHZrS0lsS044NEVxTTgwMUhOQUhqalpoNVJa?=
 =?utf-8?B?aThkSUwzUHVKM1hPRXl0WnlZV3JPMkNubHE0R0J0ZzQ5UmZzWGdGYkxrdTha?=
 =?utf-8?B?cXNUVG9HK1p3STZWRCtJSEZyVVB3ZDRBQSszT0lhM0sydy9PWElBeGxtOXdv?=
 =?utf-8?B?dlpWbVpLQjRQLzNSRDB0NUhoSkRLekhuUXlwZXlIajFGVU41eUd3ZDF6b1lU?=
 =?utf-8?B?T3BhckV0RjB0ZmxCd1Nkd0tyQjEvMk52bUZRMXNYWERtK1Y0V3dTSDJjamN0?=
 =?utf-8?B?NmJhaEFQYTBIUWkrREFIZ2kxVUpPMnVRUnhLNEFoMm5wR1JBb0hXREY0NVlZ?=
 =?utf-8?B?REFhemV4Mm9wSlpiY00xRi9FRWFvTUpiY2JGTzZ4MEE1MmttZ2FSaEl5L1NN?=
 =?utf-8?B?SS94YnJHOUhOTmlHdjJhaTZ0ZDdOaFNTVlVyaERtVDhMeFY5MCtxVThZWXh5?=
 =?utf-8?B?d1pLQkRialQ1UDBIZW4rb1lCcmZNR2hMVWNTTEo1U05pSkhsazlwWm9IcDJj?=
 =?utf-8?B?YUdKVW1uRmlQeWJYREtSckdjVWVRME5MY1BKcEpGSkpDS1ZXeithd21ZMlk4?=
 =?utf-8?B?N2ZEdWw0ejJsNUsxWHA2RHlrZVU2NTh5RjRvcHhRcmYyYjZ6NXpmd1o0SGlH?=
 =?utf-8?B?azJZOUtmdkZDYmFUbnNxMS9LNnExbmM4TmswamE4Y1F6V0w0N0JrbWI3NGNz?=
 =?utf-8?Q?nbOMo6TsvAISdBas=3D?=
X-Exchange-RoutingPolicyChecked:
	gN1I/xtofX/LPNx3cs960Y7hS2BNDzl+1l8VOUOkUSHsT5Wm4djeR3uOdJDD8yh0cwz3DniUulO8X8dKHoIMxUyf4/CewzzRpDXdDDnMJU+br3CNi32zdiSfr0ToTgixTgnR2pzeF1eDga8ZRLjhe8Q40/ix/PqoSgUsvf3I8L/jhIcZfRRJeB8vX8K3f0Y/bEUdRXZRxaSpJpijnLHU+XjuC86AQ42aFWvjsSHtrB0vKVmN0zfi2t74o62Q8YJpWICDyZh9AUpLlQFdi6tLalxseKSrR+S7JfsmziAawTF+UaVGBVZWeeUqzevyRjMrcR3bxemQ8zQAvCGdJPtqjQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	cJOyXkok21aee/9bJh50cfYs8c0Brg9a1zN4wDuvWVN2940eLrdUC/Gyw29PQWV7PwrGwqoJbZ2opmN8YExjobNvP9aFrsW6UaXTrs6SsbjZrWj6ujmV2FPTvFcP+0nJrjpTD5XnhOfEZX84meJFLKqyhl5UrxnM3bFo22j66aM8OuFKFdifW1CjEZjkHimhGUURjh1LIlML+389W+mV5q8eIUVAT8pkI3N88aG2PDJeLdSuqpWhqsy6Szo0X3DKd7/H/HzfGrAml+8Oib3rP08GO+GGcUcdBB0do0xox4hHcqR6Bmy3CJLkfQEvo0dv39dE1gjnMsK03e3ad3VURa4NDMWPyXU+xiJiDMVNDfCDQ64tpdehVsAruYhTLVALn2N+UA/n85SOrXLkBXgT7XxRpG+jglJhBMksxR8/URgjX13rt1uFEmAX9t2BiQ9KJ0+8qo6imxvd3Pm+V8g8mncs+TY32wBaBW3WkmtqBPo8R2GVNaIyJ/QfXhYs7JbM7ISGuTwgf9HIlY4qz95rCvGxnIDGo+mypUd+d87vtVMLCRju85zVrJk3BmPFzylOt39VlAHztWVn2+/6389GFeRCXlhfSLI5u2mZ+ZjUux0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f47700e3-9f64-4e83-b4f1-08df565137b1
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 00:04:53.8137
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7SFF7Yj6HFVsMjZECylnPGf34bLc6hvSsTOlUiV3QWdK4dGw/tn9/M4PGNDfU8hbFEkVJtRAcskwcQGDLx2nXiPrIH4r3C4OMFhgbcik6Hs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR10MB998103
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=999 adultscore=0 spamscore=0 suspectscore=0 phishscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090091
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b19ecab b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=EIcjfB9IiI4px24ztqRk:22 a=UXIAUNObAAAA:8
 a=yPCof4ZbAAAA:8 a=pGLkceISAAAA:8 a=b9tBdXdjndECxR_ksKIA:9 a=QEXdDO2ut3YA:10
 a=a1s67YnXd6TbAZZNj1wK:22 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:12101
X-Proofpoint-ORIG-GUID: STe82Q9HOBtIwbz7J5I4nw5Df4_AMIvI
X-Proofpoint-GUID: STe82Q9HOBtIwbz7J5I4nw5Df4_AMIvI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX4SJBteMMowhk
 cy+E1W2h2etufydFgFU66dQtnfBYLHj4MDWqrxmKJpeMqe9Xi31s7QLcNkc5lXxzLsakJbnbZLT
 COraGHPCPklrq3wU9IfVTNiVX7sCXdIxY7K05WIgr4Tp1NJnUSlbUbP/lHijZSnLjUp5YUmJp7w
 AOjbrgdiIFeBDSVZ47pWkEk3agohs8si8n7IYJHtwr5zzNKHp+0UtUpgRDR7DQkR+Ihw+HiiPEZ
 0vYvWx/whLSowTdni4DWI8BSYaGJ6amgOitVhPP37lUT0JUUrKPSnFdwO6gSvhuouY0b1BRPD/u
 F+MSk+1CaX7/z3PVEHoJ+gjJdnwmxbeTgTzoO/URGlx1mTtRFcm98u8pYIfyPgHMXL406/ojcaV
 MTpXTxYU2q4t8CoTQesQ2cOwyJkqxP5w+YfKUj76XmZlC2BjkTuTcKsZdL+ToXRJO4gVjC7zKLv
 pP0dDOnED15D+ghyJ4IoRNLZ/a5CfRChxUFR0AZo=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfXxUqVWkqN50aU
 wYSqT1GJ+aJvhGVCd/cyXzhIj7wZPNVYRPBfnf1v6EX067OkO0qeUbJ9Z/PzAvff/Z4ZwBDgDcC
 cblCEkkqsFqBmGSPPOmopN+TFdXex1A6I9098Kgwq1C6eOdRKRGg

Stephen Brennan <stephen.s.brennan@oracle.com> writes:
> Andrii Nakryiko <andrii.nakryiko@gmail.com> writes:
>> On Mon, Dec 7, 2026 at 8:17=E2=80=AFPM Alexei Starovoitov
>> <alexei.starovoitov@gmail.com> wrote:
[...]
>>> vmlinux.inline is loaded on demand already.
>>> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
>>> The kernel code doesn't change, and the next kind of debug info can go
>>> there too.
>>>
>>> Also drop DATASECs. kallsyms has the addresses.
>>> Without the offsets there is nothing to dedup, nothing overlaps, and
>>> kallsyms can stay where it is.
>>>
>>
>> for static globals name is not unique, so having offset/address would
>> allow to disambiguate them, no?
>
> Yes, though this isn't as helpful as you'd think. It does avoid type
> mismatches. However, unless there is a way for a user to specify *which*
> static global by that name they want, the user can't reliably look up
> that variable anyway. Most of the time we lookup variables by name, not
> memory address.
>
> Drgn can disambiguate variables using the filename of the CU that
> defines them[1]. This works for DWARF, but BTF doesn't have the
> necessary info.  It would be interesting to add such information to the
> BTF, if feasible. But I don't think it's necessary for this to be very
> useful as-is. Oracle currently uses drgn with CTF, which doesn't have
> the capability to disambiguate duplicate static globals either. It
> hasn't posed a problem to us.
>
> [1]: https://drgn.readthedocs.io/en/latest/api_reference.html#drgn.Progra=
m.variable

Sorry for the double email.

In case some data helps: on the Fedora configuration described in my
cover letter, the DATASECs account for 472KiB of the global variable BTF
on vmlinux, out of ~2.1 MiB. (On modules, they account for 2.3 MiB out
of 7.6 MiB total).

So eliminating DATASECs for globals saves about 22-30% on the space, and
it eliminates the BTF validation & deduplication concerns that this
series has to contend with. But as you point out, it does remove some
useful information.

Stephen
