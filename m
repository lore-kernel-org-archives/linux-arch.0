Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797383856;
	b=WoYSv5OK+UMcFhzjj1fqdzwU2VwRQEP7iRz/JFwJhGAfA2SmEMSQpteqvHrXwlQgfDlN
	 dOX9ra0KJALks8GMfvRBaXkdKLeN/qaHjy5CDjot/Jw0oPqpeqj4S42J4HZhCUHfmCucO
	 z0HvSAlT2pky6orppigkbEBRGvyxBpq1J0mKvd+8cGCZEPgc7WlkFkqebVOLNX2XDV0Zs
	 yCSndfX1AAM+ugJUtpT0y7LWGfCilBs/VORgVRks/TZ1cnExKuFB6GkfQ3L7CvxNvvrdi
	 Oi9jnjmHBfBgasOG4d9/jVOFSn1xJxOHuGIifuKRC83C/asLD1YwWebcE59wwJxTjlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383856;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis;
	bh=Rw0+dbKGNANaruSQW915PLWbLfeWoxx8WtvbFdmtR50=;
	b=RqVw6u+wshnT4pRgO7YYldV6elsRx6L+Uyk+kEuBGSobLSz198Y1UNMSXqoRQ9O76WB3
	 R9kjFNYmiGet8iTDxn0nzJQr+UotJb8mGCbjVW9XqDBG7X4+5OVeJe6KOk1EN9KD+muT3
	 iNOoPwTWid9CTjYGx9igcWtaKAgZlmEz22NidwgKizHmogsuQdj5Adw4zH40lAiCBVUZO
	 F/dDUcdwhscauMvYT8Fev/r1vsu3iZjjZ28L4ZScPVQ/+By0Tfn0tf770mfrF0bVhLh+z
	 PpjsKoHzk2EjdbC+zkWzJRLciRH/o6hb8y8xHzyZNXV2GPrkK32ev3ASHXGtXMHwBEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=dLvCMyxl;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=PFPUIxCg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388DB606A321;
	Wed, 16 Dec 2026 01:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 388DB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=dLvCMyxl;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=PFPUIxCg
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFKjdJP361967;
	Wed, 16 Dec 2026 01:16:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=corp-2026-11-19; bh=Rw0+dbKGNANaruSQW9
	15PLWbLfeWoxx8WtvbFdmtR50=; b=dLvCMyxlpeIJG5w4/9bok3GsZ62lq0Knyx
	Bok8g0c90tzS0fkOO/9v1lToiEtnxib2hrQ/TIPLXu9RoGJMGgEfWDuMvrpZSZ21
	8Yh822/OuaPd9azk55QKdTzGquloTEiSVTdGmvVfINHhq2+tvrRxUZI/EsUrwFc4
	dR+UIhZY8jmFMXhA4/tvBd+cLvyzTDYZG3NdZ9X9tL5zAZZ3x6jEBL+YdqhiArwh
	/4eypGsc7cb2HLsPbKOQWuuTUYo2EaVkvrMtmVo7hl246J4PHg1oEJx3ArWNLuMA
	MOOVxySzsrB1WgQJDyD4vsCemF2v3D6LWKcGB9sq/gCdst5eUzkQ==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyen54u1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 01:16:56 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG136XB3726482;
	Wed, 16 Dec 2026 01:16:55 GMT
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012005.outbound.protection.outlook.com [52.101.43.5])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jke84vfnc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Wed, 16 Dec 2026 01:16:55 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gyl3ragbRYS0A2k2O7hWz6Eqs8OhXVVfNfuHRDwbIkP61gbWNw1qdhxNM5gH8ogqbQ2MHpGPz223c2qBKHgDPyhicDE0qzgRIbbxXTw5Go1c6b8IXrwFSIkwSQwYRqeNho54ubPGZyO3FQtphCeLcSPGiKI7Ww52u7AsuB0u5xvZlxnNf3zvhsXQds8MgpZsfIKA1NQ4nxKvCN/xReyh/SXuDKwKOKz153lggXX3Mkc37pTaKy0qYxZgYTmZ8rdqepHiFlnahCyfcaB9m0YhPjGzl6p/o6GpMOuAtKB2hqlX9prwmpc56Mo9aE7EM4gY+VlasJ51F4CHwTLtrD5dVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rw0+dbKGNANaruSQW915PLWbLfeWoxx8WtvbFdmtR50=;
 b=igS6yMp5li6uRrYzREWJQbnxnuilhD+JU10+POIVNgkfoxZXi8JB7kdieE7wYdp4ioKMxhbXKS8hvuvBV01zftuu4NV7dGIrOv/JMZk4x+a19J97+y3FZGiUhcsOfTJq2rX7yLTI5PPNnoNgp0viY2ditRqNGuV0tdxd65rORyo9hEwM1Thw1451ydeQJT+4Op5OAtTxPpyu1LQyKf0m7kJigfpPZG7AHTBNfBt4D/RR/XMK0Q8H3oNOwzPw/xBfO0KWl8dSGyglkzfnJ3Pm0gmLYMoWh1fUDXWEG20GXCNz699+9YtQJi7wlRvFFGLP12ulFCWrTI4STQ0I3SG5yw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rw0+dbKGNANaruSQW915PLWbLfeWoxx8WtvbFdmtR50=;
 b=PFPUIxCgCJa5NUtgyVC9xxBQwjx3qXIcG3CefdBtP9iPHtQnpQwiFFdULqtuojoPr+qs33fXsJwEFbi99ebI/DyO0IXdAQKYX+EwXU01hXOIPjPBvRrn1ipj6iZ0hbuXWswAcJgmakDba8D4YWRT684hNHLNRBOrrLtIvfXfXeU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by DS0PR10MB8150.namprd10.prod.outlook.com (2603:10b6:8:203::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 01:16:49 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 01:16:49 +0000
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
        Eduard Zingerman <eddyz87@gmail.com>,
        Emil
 Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Jonathan
 Corbet <corbet@lwn.net>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Luis
 Chamberlain <mcgrof@kernel.org>,
        Martin KaFai Lau <martin.lau@linux.dev>,
        Nathan Chancellor <nathan@kernel.org>,
        Nicolas
 Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>,
        Randy
 Dunlap <rdunlap@infradead.org>,
        Sami Tolvanen <samitolvanen@google.com>, Shuah Khan <shuah@kernel.org>,
        Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>,
        Tony
 Ambardar <tony.ambardar@gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
In-Reply-To: <DNII7QHCS1SP.3BDHHU8GJL9WX@gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
 <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
 <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
 <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
 <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com> <875wwz4oxu.fsf@oracle.com>
 <DNII7QHCS1SP.3BDHHU8GJL9WX@gmail.com>
Date: Tue, 15 Dec 2026 17:16:46 -0800
Message-ID: <8733ry3tz5.fsf@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: CY5PR17CA0024.namprd17.prod.outlook.com
 (2603:10b6:930:17::33) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|DS0PR10MB8150:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c3f931d-1ddb-40be-8550-08df5b124205
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|56012099006|4143699003|5023799004|18002099003|22082099003|261026121527099003|261021121427099003|261028144727099003|261026140227099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	AwdPMhhIagQvPjVrxJmejTobvBmZqy0slJ1qVK4hclRL9nr8TtPDKx4nKGwzH84w0wYKz4wlV35hehRCXkZvEUfSxvtzutj0cFSuTrL7fK+uFF6k13lT8Nf06P+4DADhNL8dANEtvGJnXtAwElC2puNiP6fDPv6BK5IjySgXqEr/wN+82gxeNEbgJny0rAExrx719O32t9zX41VS/0voOJB+fdC5Tv/QriJYMaH3Da10C+BwcJphWPSqM3k4GH4UAsqXSHVDyx0m1CnvmyT7SuIlxrRtKAS0BmKhyKO2z7h8c+BPlhDH0oE9m4o9tnSFBJF9xRQiSks3bOijnVDNsMxGSxPT5eOHQ6D6AV68iPmaX8hD+i6vwcAPbdo4t8DgWjp8fghMMtbSVgq5DUWtHfJKXhguK/o04/wkn5GbIDtFQ7kfw1S7s/K7mXy0MU7nz32CJ70JDAXteWs5+bqvCZC2JqlvcdrOImYD35LSZebW3etGDrXBkLBfGnwoGfuVyT34IXBQPZCFo1h57spK1nqI8r7JOzGZ42xssRnkeac2Zjyw0O+570BvxtW5kXomxrbvAt+I+lBhv4meX0WygeUHW3nNzBTV/lLE5G84YjGGcqfMXZS5wfNvfxP3nVApX1NMAqFMbbJkjaV8eeoyK1nkfY9SJXjCq/ytzSdJNTc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(56012099006)(4143699003)(5023799004)(18002099003)(22082099003)(261026121527099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3RsmtkAgCRY/+JHsC79A/XkOhL7nKQMyekOYJCC3QfQXsyUaGctHwCvVsZkG?=
 =?us-ascii?Q?VPmgDyU4f8du4AM+CCbpMiDvuMV5qyyk/63t5ViyJ2zoLKxXgJfBJLuPpDLF?=
 =?us-ascii?Q?dbS5pq6ioY8qmbEB1DZtPiJcol+N5AIujCfWHaiiLYmiMlJvYhtzpB4A5qYE?=
 =?us-ascii?Q?O44xSmESM40FyN58GrnLq/5o0yy8o7ta3xmZchNn3MudzPOhoeeSMLWBnJ5h?=
 =?us-ascii?Q?UohnqB8E2WMaPXzNNL1w3by4LjuUJjhpg8DMNQDXjNGTI3e4VyyH9594qlmZ?=
 =?us-ascii?Q?p1WIqd8QXX5KHsMDn0/aQorT0Ab9lqRJcU08WaKgISM0byv1VoR1TOg+7aqD?=
 =?us-ascii?Q?QdyRqhar1jcA2yGF6IL5jxu59c1bBcDgi1MpWHPwiTBnp5+fbJSUJo7xaC2k?=
 =?us-ascii?Q?A01Jv3EyCzS1B8ibf901qdfjWBdHR6QXcurXXhxP/udZ3HPY17YdhBfE4R54?=
 =?us-ascii?Q?w4+6BrASAzRCHX4Tq9/P3kjVP4NNvGkYMimnjOTma4b8sn2DzMPq8vX1Ckar?=
 =?us-ascii?Q?we14aO871xADe0gfFesENMR/zwZOu60dLU1Y8fV1ygq18Q+K7tWLRSTsVlM0?=
 =?us-ascii?Q?CnHFPYfMfXMuydBUmsN/P26ygszVRPsF58EuSkSYCRpXWMpQ+IOO4ooZirdY?=
 =?us-ascii?Q?wko/pwFS7nWIaC7obe+F+xvBS7Ojk706soG5ttGsqGKBfQZRLWaO2ULXP6Mo?=
 =?us-ascii?Q?/TpJgGvfk5sJmqbkBt2XVaV8GziF5xBfpDN3+dczc2hvaFktDYwH4xWPkKB1?=
 =?us-ascii?Q?murYs6ahTqsoDtbRhyH0BCuSkJpHf197vlo/P1XiYtvtryPGR5aC24ai54sN?=
 =?us-ascii?Q?mM5HCCaQJh/+soEbPOZaONo1H9ajiw6L+YhbSnEmdHHCrLyH2xUmyJSw+C1H?=
 =?us-ascii?Q?IRz2Wp8lrtszD7qyfffJ8YtWGYxMfnzgo6n2VPxC6Bzk+bCFpB3FzJQA36fo?=
 =?us-ascii?Q?8FuaA0mvoa0+FWfBjBc8G90qwsBEJClXaCdU3FXe/om8vn8/MzoC3CIE48rw?=
 =?us-ascii?Q?F/TuAGCM4Qu0Xj+sZ6tsjVt6/giAoRmypYbX2BcLDeqI6YfhIte6zC3u3E9b?=
 =?us-ascii?Q?Inyy0QmknG2y3K0KCuTcKVW9z0UKPoP5vjX/YEh1hyEm+QfeSKn6h/udMkIx?=
 =?us-ascii?Q?DQTRWqLn/7yy9d2VSLmH5f2rmvPKrp0+Gav2ZiwQ3ucfANYfLLQPYhYEF9kA?=
 =?us-ascii?Q?ZAhSY6oIEHc0DuFPgY+ZkZOJj8cQ+uTMAEcpCvxMSAGLMa21eAsyDrBdLOD2?=
 =?us-ascii?Q?bHCyYtSBtli5/0L+1hvWlSnIuKrRNNNQHRomlmXNnKDoYHIYFdkJVN7e8gys?=
 =?us-ascii?Q?x6fL2lEkF2Fd2kECgdu0yV8x+quede/IS2Ld9YvzHKlrm5jygZuZlErIIff2?=
 =?us-ascii?Q?2eYsprcQZqpVnBMuywK2MGRa5v4qH7syMgenB5eJ+DTD0d/8DFFIdN23iaJU?=
 =?us-ascii?Q?8WsV6H1RSG+sz5baEgb+HPZ6N2uwEaIZs4PwlB3yqMC0fxF5xAo/mY+jw0He?=
 =?us-ascii?Q?VgGm04wIX3cTZ2pFDIj435j3bfQUB3sYxePOASwD8ijMJjPVfIAOZiR/CTDO?=
 =?us-ascii?Q?cjVpNYGKKIFvsxk5U+UViqNZZPzi6wPzvKDiVRH9Zts6n735nywETXkH2DYV?=
 =?us-ascii?Q?7UKcgyl87BtJxrp58sF+6ii8AtflQsb43XQINXi8hWRL9HjzJX8IgVdja2IQ?=
 =?us-ascii?Q?t1kOPCmPrcA9jfhsXkMIxQUWRH75dHl6qAGLBSV2A2CV5PR2Z0kNCu5hGne8?=
 =?us-ascii?Q?Z3oMIpb/JyOWeAaE40zr2uma7g8Gxc4=3D?=
X-Exchange-RoutingPolicyChecked:
	UHjnUm0BE6AL4fB7Yxnnj2Witmsbtkam7R36xFi0EiPQLD7tldrocXNpngEMw6bgjfZlqyJsBYoUmYlJj9MzRBBJ2Nnip0MsoBchkbJytAIbzZCfWif89J0atArwCwOaqVY75Qm0JNC8fRZQkqFAOXMBjjb6bZhrlmmNWvWazYIybXk/JsuEbLNYidx9w6dm1z1yrn6+7/7BReStCK3BDq7e07CfZtF1omHokld3A3M8pXKNDzxDZiswnWzlp8qxYWTjuHbDj5xvbcsml3UaW+IZzkDn5LoVzOMHEkD6J+e8d2+tqWSjGSFs6fiBYXya7LczgcGIcdO2G9ZPacnZRQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	dv3KNLmqSp9UrKVawidKaWIxYfO6xkemwY7EZc1TLBE9A0vdEhJ+s0ZqQyqSvflm0h0/z7zP9j5Z9ODc/rkA6ZzGHa8p1sQ6UzVVAKMhCsYBohuGuNEHIQuETpaSRuuHmXRlb1yoOClLJs3aaVTkmDzRvdRdT4vufauiRGm68aSlI8cZZeNMa3Fc7ji4C0gVoqYKLo7B/4yIAna6l3T08XvGOu3byk36vG2zWjt1wTp/J56qSid+nojAYGAQC5LswLjWqE7xGn2e6qBYmB0g5z9BLclS8Fc6Eid3H5NGMNkwzEtPkXC1MoVStv4JtaHDJjnRhVhm5Nv47z3DGLF6CZBZ4LN8ZIh6o8+KjYMh9D8kAc4Bv8pN/ga83u1p1pBpvOt5AHoOj4u4m3Fx46uDIqNgLVEFEYHO7DzQQ4y/PbYybrLLwvtqxMn+GEJroV1oR3t4T/HZ6fV5yo/i4ZE7YaztVUWccABJxXnTMgzbiuu8aGvbEaekqiX+C6JzQvRuBvgpBFWdnfTKWBKXZd+KFs4AKJQ6n4Gs6HMI8icA0zmMlxcqButEaVLvjXQpOaDWIniSn5GpN9yA3O4POouT0jLJSxSWKvzQpJPTP3MucoQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c3f931d-1ddb-40be-8550-08df5b124205
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 01:16:49.0737
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: obdBkC4pyVDdXW4RJkDUvXn9CpO0wYXSqgAwixjeEfE8oRcsq3GmDPRcAQyRdJICdeaF1R/8UhoW6KqNIEOTuERrw5XSmEN235zq22+GDq0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB8150
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 adultscore=0 phishscore=0 mlxlogscore=999 malwarescore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 mlxscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612160004
X-Proofpoint-ORIG-GUID: 3cR-QidF9LvdcxZP3VnTI4VQis9FG-rn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwNCBTYWx0ZWRfX+gdTHs/Q+8Kh
 dU79BkcERe/S4uKG8EZLcAlPOTSHD/15k/6t5IR4mBVi4C2YsMZ39duUZjvpqjLe+Hbt6KOA9M+
 p4cm+dJd4PEUKa6NNbpkfp8qeemhYHKTGsXpV8PUvBPdYvJ7htk47r9sneVZmJhOoQ+XVfzhd9K
 ZuPrk2C/iXFG6pd1IQZpW404jObu+LwXfn3YWO7raNevbx5WNDIl3oCWEUGaaEVKFtHQw6syMF7
 49SjwhWSdB3poDKOPA87PKCiNjoi3DDfLQrV/zog9qGgo5xm+0mpR17/fH9JIo+6C8sPGhwZw0d
 DbwyY/oXpyXnmiRuGFqtV6rHUsAfys7ws1WcCrlsiC1nR2QC/fdU0qb4Pjo4OIwz5Ldo8JMuxcN
 sqdwOAWKu+XElrUog4B1K5YmimSeq0l47k0jvMf7shlKRf6hK0JlqfWJcsYBk6Eqno3GNxRz0qu
 iN7Ae7Imcm/IBtS1G0A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwNCBTYWx0ZWRfX6uiz6nhXrnpH
 bU2MvD6j3XUyX0QURxRc4mT5aC/WspQJxaDkfOKxobmeogUIyq5ybU0fv1YkJkpM4WDMYez4/B1
 7xBWWBSEZRYIhQVwsxotixxP79zAxWEChitdZga5TQQAqKl8P5dd
X-Proofpoint-GUID: 3cR-QidF9LvdcxZP3VnTI4VQis9FG-rn
X-Authority-Analysis: v=2.4 cv=K+K3jCWI c=1 sm=1 tr=0 ts=6b21e688 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x4eqshVgHu-cdnggieHk:22 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8
 a=VRmvhKY3qcXKyEtkZRYA:9

"Alexei Starovoitov" <alexei.starovoitov@gmail.com> writes:
> On Fri, Dec 11, 2026 at 11:06 AM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
>> This was my approach last year. At the time, the concensus[1]
>> seemed to be that adding global variables to the core BTF would
>> be too large for some consumers, and the extra ".ko" approach was
>> brought up to solve that.
>
>> If the concensus has shifted, and we think it belongs in core (with the
>> option for embedded use cases, e.g. Openwrt, to disable), then I'm even
>> happier with that. (Ccing Tony from that discussion since he had chimed
>> in regarding Openwrt).
>
> I'd go with base btf.
> keep the kconfig default n. Then nothing changes for Openwrt.

Hi Alexei,

That sounds good to me. To sum up what I'll do for v2:
- Put globals into main BTF, with a boolean Kconfig default n.
- Drop DATASEC from the main BTF.

While DATASECs can be part of a solution to help disambiguate between
multiple definitions of a variable, they're not the complete solution.

- non-static globals actually are unique in kallsyms, if you filter to
  just upper-case "external" symbol codes.
- static globals need some sort of mapping back to their CU in order to
  meaningfully distinguish. I think that'll require a new BTF type kind
  to help handle.

I think it would make sense to have VARs included for now, with the
expectation that static vars may be ambiguous, and in parallel come up
with an approach for the static var disambiguation. Until then, DATASEC
wouldn't be helpful. But the VARs would be helpful immediately for
debuggers, for the vast majority of cases, even with the ambiguities.

Separately, I'll do the full rename of .inline -> .extra in bpf-next,
once the bpf PR is merged for v7.4.

Thanks,
Stephen
