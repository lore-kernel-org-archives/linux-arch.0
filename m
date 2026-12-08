Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796691897;
	b=EjOmTtGLDxB/1X76q1YvpG7gzOhyDSSFYkfJsytCV+0k8bOJujMHSFeXKNRgk2yYCPeZ
	 bF54bdnQY9a83/7Sa7/4T0kkZWDC054vFsThYvuzVudqn8F4amPqG0bq0B9NZMvuIUfqT
	 jgh9aJob2OICMRBj4H/263fXRT6/YeUi/zNpPCgGEckgYiqQxLXVsxU3u4yam1jQd3xSr
	 quqHRhmkgtrgfdNWNpRqP18vCemUp+J4J4OsczIrWKSzIyw9/v7q1sKo8NbDUQTGbJtWv
	 IdKyJEApEz66qmt6vnduuXl6rL45Seqil37iaGRPUJP5oSRXjoRNuLR2pwNaXRjzfJA==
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=WuA/bZ9M94koAHzV4cAKv3VaAIT3Bd1eR/Xv46ODiGs=;
	b=c5g9iEhGKHmc5jsepx3Wb19/fpDavvQyDfOCAYDW2Wg0X/GByu1zIT4XN2zUHIOhxRma
	 k6pcQQ1MJBiCX/Y7PMHM4Qiy4ya+2NTgHNhYWBljbZggicZ5CX7YYL/SuGzLO4Q+Oo54i
	 /O0uJnFVh6NPbNSfds/7FmoUnQ0hPo2At9aqQ7TngC94Yim7gNTSPzYcIlEWhNxlWIj0L
	 VjEy0RnX4b+KM0+/dHZdL+T5KP48fPKrhieTSRMDU8KJvT6DNi2P61XE96dwDENsLL3xA
	 hsCwKOkAcIdOkJxE7OHXGnFYt7J22gc8vPUncceka5GRDyuxCDtHA5M2v0XJH/OD9cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=QJ3ZN6eV;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=i31B5BBZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 708CE606A695;
	Tue,  8 Dec 2026 01:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 708CE606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=QJ3ZN6eV;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=i31B5BBZ
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JTtbV1938634;
	Tue, 8 Dec 2026 01:04:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=WuA/bZ9M94koAHzV4cAKv3VaAIT3Bd1eR/Xv46ODiGs=; b=
	QJ3ZN6eVgy80ht+v1/MB2m2l+TZhJlfLoLVKse7640IDv6Zp3tYDpZk1KYVIRzNy
	8quwBsOgI7dBvnaYxZiU2q6JKXErtseq0nCvx9f6gLKCtwx5qsJwrBXvBmvG3EZY
	sdqkbwbifSboeOMWMAYyk5CowKeZKNWPLlr9l1fdxuKFhfLkqIJCxevxGYTcLoRl
	Zm1F/siJermAcNhYMBwt6EuQTNUBovijzDn2H66DDWUI9XmriU0xULdHo2rWnvIp
	MOvl65v8xotLnSeg6qttefauciI2crDmL/v7r4fTIxiK3RdME95EnpmElzZCTyhE
	9sAlW4+6PQWnSclBcRvpkA==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcanakxaj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Tue, 08 Dec 2026 01:04:16 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B80NQnf3142283;
	Tue, 8 Dec 2026 01:04:15 GMT
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012049.outbound.protection.outlook.com [40.107.200.49])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4je7aarx9n-3
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Tue, 08 Dec 2026 01:04:15 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KqY6bUGmHnu+D85/lPE/7TRivmqBLzbET08ihOP1y5/jr39dHTjXnTxLooGMXZtwIttXa5LuwTZNGY76hBxRRaYTwhzH1yJokSBXW5Xl3kyHDzdOzB2j8izNYY412M4talFM7/cpqZ2caAcb6iBJkQwVUCWwIJBwg8lHEVA7Phnn4Ush2vg7syildbRqvoKyhmSKxn3i5UxdcqZmU7PLjTMCs1skE0nzTwdiwzO3cn2Lb9/G2ePdS0EjxOk4sG+cPPqm3zGSFUSaEvunIV9uaaqonIvrAFuBdTHWJYKyOy9DE2XwOvFgCADOaNW50aYIL7r/GyLvyJws7QYYi9kW9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WuA/bZ9M94koAHzV4cAKv3VaAIT3Bd1eR/Xv46ODiGs=;
 b=bWAXVKzNY7YXJLu8akvB2M8jxqndow7D4usY8zr0+MImPr6cxK2RJ2SmO9ebrUT1ZPMnbYG6BH07yuKr9WsAmAB7fwBGWkUkMBR61z5P8rlXJJ9Hn/yuksDfSKAIgyvgtFotHMRxWkUK1LzV5DzZI5c6S3pyYtlTkQA5vmRf/b0y4b320A6oeZQ2vA9DnlTuOZKIVtX8crRzohTdogG6M3xGt05Eok2C4CKReKdQcFcIa/JBYZuii7L73lxN6J7V97KQ/vDRoyF23ZAKSVf42OcFTh+mTsW6qc4DAzXdonmdaiqHNNsXGuGIOAL2hYVo7U3KYSrz7Tmde/8GHgeJkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WuA/bZ9M94koAHzV4cAKv3VaAIT3Bd1eR/Xv46ODiGs=;
 b=i31B5BBZ6bxChz35oF2GrrQv/91AyZBO62z1J4msv2/0CVFprw5LVEO3pHXXkm9IWLfkNyuPUdrZMIKzKMSPUxLXn/A1qjC2RWgzcERp4NiQ6IwcCFMtQ23RBXBVUZufwNbbj8+DZ/VEvkdWz4Po1aYynYoxdyy95XqwvhKwS2w=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by DM4PR10MB6743.namprd10.prod.outlook.com (2603:10b6:8:10d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 8 Dec
 2026 01:04:09 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:04:09 +0000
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
Subject: [PATCH bpf-next 2/6] libbpf: Deduplicate DATASEC var_secinfo entries
Date: Mon,  7 Dec 2026 17:03:40 -0800
Message-ID: <20261208010400.2462647-3-stephen.s.brennan@oracle.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8PR02CA0002.namprd02.prod.outlook.com
 (2603:10b6:510:2d0::11) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b144dbe7-87f1-4089-f0c8-08df54c72a25
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|261021135927099003|10067099003|261026140227099003|261021123027099003|56012099006|261102123227099003|261021121427099003|261009223027099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|18002099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	8PWyIC86yUwf2FIF7HRbbh+07zhoOUXO/XX7etyZVq01Dp43X0gOzaASzZvUKMS6sycBkkMg+AGV946xjBwr9Ff3Xv0ZzRzyKEn5MvweTOtHwl6tEAAbqbRokhlv4MgJkdBBUVYy+l+9GTonUWgOZzFPoXgrHAWi2g+l6c1fqogLIZotIRP7+jHMGkCpm+alXEZDH5AjAxeJ2BmiZvmZX1QyEnDks77KqzPFOelMfoVFAmZ5FSzEioX1j+asAoAWL9M5m71NPq8pffs9rILhHNtDYME39JRLvH0WGsBFVpJPrdZl298evfJwyGpu/Sv/9LlsXOzEh21OiAY7mU70LT6Sy5hMHV1tlkCb5/HAUuXOn6p6RPVFSKr4g53bbYKta+fjMxLkyKB7TTGn7EeY7815yh0Dodfix8TJ2JgHiQ1SPOGOg0FeHXxaCS0ZOiC6Psz6vS4aCvMbu8jGq9u7nu5YyHlyMGzEYFSKAv4tsuEesTYhodgbY2QVtAGpd+l8KzAFDUGk701oOUpvLdijnxdY13SHWIdryL52aCJEld5meOUYLfTlm8ZjvLNo6x2l2SSsVOCDYegQhbDJgeir4S4vFhN0oBiZLdMqj9UBkbXygAnMh8Wc5hIPb+mi/mDrbENgdkUD0IkAPi/oPl7fL2J6YBSoGSV+wFPqrqNJ9b4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(261021135927099003)(10067099003)(261026140227099003)(261021123027099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(18002099003)(22082099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?C9LeU8wZVjJOHVx4zLTRXUCXtS9ENDtMv2x9RKHte/PaHLqW9n+qM2VODdPC?=
 =?us-ascii?Q?8qBk1oPlrZA4sBfkvSrh/hlLm+pPIUgPy40SyurxdXna7yiIKUwDQikmFlHQ?=
 =?us-ascii?Q?6sMDJA1pG7jxVACT2ux+j081t3MlXVh7ALBiQQN7PFbftGs71BxQJV0oP9DT?=
 =?us-ascii?Q?6Z16huKLvyE2bXj2mzMNljskzoGJVX9sD5CyifuMqGR+KxiOKDYu5v8q+4BZ?=
 =?us-ascii?Q?b3gljg9UcrJL3FpVynvKw6Mfy3M2b+tIF/TVqs4SCjafoJPMx1zPJnZyzkYI?=
 =?us-ascii?Q?GzV4UdRGu5uA++ECJyOXOmcwWMwy7GOru+O6eAYMYt4WOzZHGYN73Eou9Yzw?=
 =?us-ascii?Q?bU3TPrYiUxctMsWeuX79J/GLMn3E8SABXpuYbY5wLix6e9J8EUWt2XPJUsEZ?=
 =?us-ascii?Q?yr4bEVyNhByCc77xIREA4BlORLT6J1nY9v6Szh26XNoEHcUTkeXnmDtVyEXl?=
 =?us-ascii?Q?uxuzC2ht9WIU36aFdTZR2V0vjhfvA58uJrTPHWa8UF2fF49HMAgmUubRdI+K?=
 =?us-ascii?Q?bBw2QuBPFSiWJUL40V8f+p/QcS0GCR1j9IZPTFLBf6uboX8LlxWY6Oo5WeKY?=
 =?us-ascii?Q?VrT01XeWXM6pZL9zalWEYqRh4T3zz5opzp1gQyNXooLlkpCJrHtaSZ71M7m2?=
 =?us-ascii?Q?Qm/5mYDq9Ic73ADqXk/R+NyE4A3J5rkrRSzpvHfopa8KfrqN8dfqPIhSzPDR?=
 =?us-ascii?Q?XNfda3bti93xtW9wrhmn1ect+JftgT6GTjA1kKKRDRMF9l901t3IixE/JmA8?=
 =?us-ascii?Q?mr5yhplRME4T5Z8V24LEY/hNRN9jRWiSngvaPY3M7Hq7ilTN3nfZwd407W+L?=
 =?us-ascii?Q?d2PHNsuGrm/mWTAhvzXbKjVqZWKLv65R4LbZVduIKqN6W10LWVrpWNgW9p0M?=
 =?us-ascii?Q?CqKlJB1vQwihk+ln301HdwEKu+AO2XPU72svXaLpxHMAYzn76Z/EIJnlxJjy?=
 =?us-ascii?Q?BYIrrbwvY9FBs7K95QYaXUCsY4VbZPmV0g9/NPeN5X3OhkBltrqQY2+g/gGa?=
 =?us-ascii?Q?dHRTBU7/4hhX1R3Lvs5TXW/jW4U47xeOE0E9gRltdgSn2pXEVas00J+M5PT8?=
 =?us-ascii?Q?NJJkeIz74Q1xmhE1/HU4DFAL0eky+0pFTP1j/C/yLJc5Fx9wrR/humhYrO8M?=
 =?us-ascii?Q?m0Oz9ilcHtfJ2axtrP0wtlBt8FbbWSSuOilQdUMOixVEjupt2XIipQfZnpRk?=
 =?us-ascii?Q?WQAYuRuifAQnVGf7PG9vj3njOtlfcTQ4Iq1ue1N+u75SNJBoBMh9UtM/vkyd?=
 =?us-ascii?Q?POPXv9IUWPQVphhCbRejBHbwGTfJRDZ0ulNyg5YH8hTwlB1g4Inb9pTD3ygo?=
 =?us-ascii?Q?UuXFMEnBkQMr+Seeqf9KQyYeSBjswhu/yDoHuOKSZnCePrz+t1CH2GA8+5Hd?=
 =?us-ascii?Q?ewWNz2O/ikrmvbmhJuTc6yw1X3MwY2PrINop738vQARNyI/3HmuGRuejv3VK?=
 =?us-ascii?Q?VIhPpHg/dE4ioibg9MqyVnQ22W7ziKGpig6GtRM/1MVNBGfz6pJPbaMhux9l?=
 =?us-ascii?Q?cysJBfMICJj/yehqjxHZsM5CLRbioLYSztbxVmb6qJeU8Gp6eJX4P/hmUDks?=
 =?us-ascii?Q?Yd5k4qADNvVXrlZZq+7N5uCQOcytHOrMVcW8cAIZKuE62wmCpbV7RtZGdtgb?=
 =?us-ascii?Q?MPaERtGVzQuv2SZlFGVGGh9DcsqS1zZUjAdHxojUzn+jcM17UQ4MSzFz+/DL?=
 =?us-ascii?Q?jiTBdLa/KXf4ofbXkRfpAoJdsY4woSo+oTD6tXmdW99z0O6qFY4yKfmIPttj?=
 =?us-ascii?Q?WBZYjBkGbkVssh+iGHaG3HkrW8yrrKA=3D?=
X-Exchange-RoutingPolicyChecked:
	kjMh/XEmLC2kz+2k9leN1ZZXNAG9+x6gKUUA5pnWQU6pf8Kkt6BN30pSBksY5fmnPbdRXeWwiPxicwusav5UIgI5zxqKRWF4F6U4Wupk7fzUgfc7aa5iZ4BpnuJNYV9zNXpriaZsnIvAa6GbjJgOfQUtjAQVugtFJz4Cj2yRDxNg0OnOC/momPLdclDr1Hg1QDAfmUHuUaIV7Uewqf4QVvXUoiqyo3hhMQlqN53iL7wDAlTUAkyJuetL0xiDARGzbuYgbpwno0wOw6u51HjTKOi4Tg47O0rkFbqWWNkjRGDpZYp6b7zMKhcH01RvcVm+dlFt24Wwh6k2EIWWxu/kYg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	CL959GJl90PeomE5ufE95dKLQ8EyaJtuym6pd+C38oSTU60TttoAhcjq3EqT8x6c134ufgeQJJ9Z3xu9ZeJkC9j2bSPTrfiwOyqbQqplsjQ+awDgtwW5n2UcI3ZM/TfrmGzHw1hDtqgbXJRsV4xRPXtEXZChcl/dyi+ulxCbvtVEIiF/20sD9PHO0P4Qm1eQm4t08AeGAcv6ZDbxw5H1uGvS7UFXseUe3EM4tCXN0Fxd8Ijz80jX/4cGRNeMutCi116X8+0cExSO1+OszP9likBh2z+4p7Kzd0Hmy3/vNvfKJSmiGaram98JnsBGutuQXhjsF2MaZlnmas3eQyBJS9GWV4XmaFMEAZDzA7QntUw6YRkjpkTNtB01i752eugIZei6cCK7hLoMBoZ8ca2tiOITfGuaeTGU0PnmGKN4LNSzPD4wzVbrjecs2iQlaR3Gp5F65lcxQxRwBmSO99JsX07u7tgg8EQ1/jA5bjsFE7CoubYewd5k73AQY+rr1mjLd0aBhIFV6SVL9s8mhUr1qkeAfrR6j7hwjbHygWyQuv5x7oFcu4+MPVAgrtePra4/qWsit2ASeXDM/O/b1A0I0u7Ly9cn+uaBmhXPYAz96C8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b144dbe7-87f1-4089-f0c8-08df54c72a25
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:04:09.5284
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X/JG90MwhgTsAMXfDwiu1cYBOJ3i9FibEcjqwn8fuSIetArw8hgVHH8d/MErdZT2pgHpfCqgvS/lUUS9vFiLlPxdYTc8zqWBzFrxAhE5oTQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6743
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxlogscore=999 spamscore=0 malwarescore=0 mlxscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080004
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwMyBTYWx0ZWRfXwqbOTNsRNroA
 hwOcSBV0uLa0U3VtRM6fVpxtocKaTRfhAjtO6NFqRBKh8x7EaU+z/cQN5VVN5P2y1W9Ii6cE+Ed
 4tmSZ99oyWBy+VI8COk2PiHFocqO9gb0UXO+A7b8i5aVI9MLxHul
X-Proofpoint-GUID: PKLd5R724v4ryGHmJX1xm87svhbZWf9O
X-Authority-Analysis: v=2.4 cv=P/uvFSAu c=1 sm=1 tr=0 ts=6b175791 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=yPCof4ZbAAAA:8 a=vzP_YI-IpHHAw7x1IfAA:9
X-Proofpoint-ORIG-GUID: PKLd5R724v4ryGHmJX1xm87svhbZWf9O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwMyBTYWx0ZWRfX2Lg06i3LLEjV
 17rLLq2z/zWjq/NvNyiM9ZY0j6W0bHZRQrLpP/RCixwMI/dM0BfBC2Z+GaZSXmpnJKt0zDDoQbS
 X+whytHTG7owrkzlUxAfKGJ5DrvfTonVJheCdRKu1ucVjsoLFomwP6tWL81NjX8tmHVyrNP9TqW
 +5c5UPeRhH6Z/Iwh/Xp70q/qQM4zajyzi54YFYcCw1UylMm+7kidQ+dV6lkpeLCoMkcboEsKqg9
 VgeepKiGSJmWEV2aXRpsRx2srCrQH/ZXK8RSaBCw30L5YgR7A/WmBV0DFL/+XOLVzGE1D+ldfhR
 NvzjtdYPihJvWmZa5C2YKWeH0hBgtVUxyNy5BvtT/OjIrzd57LOA3Rw9xnt9r3hB6d/qo3gZYEH
 2siTTYthmmg53lFAGVnmrH39Eu10zb++Hm1FsBf8oPU57FuCY7Qs3qAmhuBK5srhcPihbPub6zd
 Egtx7oUkP2kBaAVNH7A==

When including all global variables in BTF, some duplicates can occur
due to overridden weak symbols. The kernel will reject loading such
DATASECs due to the overlapping variables. Now that VARs are
deduplicated, we should be able to detect and merge duplicate
var_secinfo entries. In case that a variable exists with the same name
and offset, yet a different type, it's very likely that there is a bug.
Flag this with a warning, since the kernel's BTF verification will
reject this.

Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
---
 tools/lib/bpf/btf.c                          | 103 ++++++++++++++++++-
 tools/testing/selftests/bpf/prog_tests/btf.c |  65 ++++++++++++
 2 files changed, 165 insertions(+), 3 deletions(-)

diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
index 2e4ebc43dbe65..c94997b1b6fea 100644
--- a/tools/lib/bpf/btf.c
+++ b/tools/lib/bpf/btf.c
@@ -4069,6 +4069,7 @@ static int btf_dedup_struct_types(struct btf_dedup *d);
 static int btf_dedup_ref_types(struct btf_dedup *d);
 static int btf_dedup_vars(struct btf_dedup *d);
 static int btf_dedup_decl_tags(struct btf_dedup *d);
+static int btf_dedup_datasecs(struct btf_dedup *d);
 static int btf_dedup_resolve_fwds(struct btf_dedup *d);
 static int btf_dedup_compact_types(struct btf_dedup *d);
 static int btf_dedup_remap_types(struct btf_dedup *d);
@@ -4177,7 +4178,7 @@ static int btf_dedup_remap_types(struct btf_dedup *d);
  * Algorithm summary
  * =================
  *
- * Algorithm completes its work in 9 separate passes:
+ * Algorithm completes its work in 10 separate passes:
  *
  * 1. Strings deduplication.
  * 2. Primitive types deduplication (int, enum, fwd).
@@ -4187,8 +4188,9 @@ static int btf_dedup_remap_types(struct btf_dedup *d);
  *    protos, and const/volatile/restrict modifiers), except declaration tags.
  * 6. Variable deduplication, including incoming declaration tag sets.
  * 7. Declaration tag deduplication, using canonical target IDs.
- * 8. Types compaction.
- * 9. Types remapping.
+ * 8. Duplicate DATASEC entry removal.
+ * 9. Types compaction.
+ * 10. Types remapping.
  *
  * Algorithm determines canonical type descriptor, which is a single
  * representative type for each truly unique type. This canonical type is the
@@ -4271,6 +4273,11 @@ int btf__dedup(struct btf *btf, const struct btf_dedup_opts *opts)
 		pr_debug("btf_dedup_decl_tags failed: %s\n", errstr(err));
 		goto done;
 	}
+	err = btf_dedup_datasecs(d);
+	if (err < 0) {
+		pr_debug("btf_dedup_datasecs failed: %s\n", errstr(err));
+		goto done;
+	}
 	err = btf_dedup_compact_types(d);
 	if (err < 0) {
 		pr_debug("btf_dedup_compact_types failed: %s\n", errstr(err));
@@ -6067,6 +6074,96 @@ static int btf_dedup_decl_tags(struct btf_dedup *d)
 	return 0;
 }
 
+struct btf_dedup_secinfo {
+	struct btf_var_secinfo var;
+	__u32 name;
+};
+
+static int btf_dedup_secinfo_cmp(const void *p1, const void *p2)
+{
+	const struct btf_dedup_secinfo *a = p1, *b = p2;
+
+	if (a->name != b->name)
+		return a->name < b->name ? -1 : 1;
+	if (a->var.offset != b->var.offset)
+		return a->var.offset < b->var.offset ? -1 : 1;
+	if (a->var.type != b->var.type)
+		return a->var.type < b->var.type ? -1 : 1;
+	return (a->var.size > b->var.size) - (a->var.size < b->var.size);
+}
+
+static int btf_dedup_secinfo_offset_cmp(const void *p1, const void *p2)
+{
+	const struct btf_var_secinfo *a = p1, *b = p2;
+
+	if (a->offset != b->offset)
+		return a->offset < b->offset ? -1 : 1;
+	if (a->type != b->type)
+		return a->type < b->type ? -1 : 1;
+	return (a->size > b->size) - (a->size < b->size);
+}
+
+/*
+ * Shrink DATASECs before compaction, while the original type offsets still
+ * locate subsequent records. Base DATASECs must remain unchanged.
+ */
+static int btf_dedup_datasecs(struct btf_dedup *d)
+{
+	struct btf_dedup_secinfo *entries, *prev;
+	struct btf_var_secinfo *vars;
+	struct btf_type *t, *var;
+	__u32 id, i, n, nr, name;
+	__u64 end;
+
+	for (id = d->btf->start_id; id < btf__type_cnt(d->btf); id++) {
+		t = btf_type_by_id(d->btf, id);
+		if (!btf_is_datasec(t))
+			continue;
+		nr = btf_vlen(t);
+		if (!nr)
+			continue;
+		entries = calloc(nr, sizeof(*entries));
+		if (!entries)
+			return -ENOMEM;
+		vars = btf_var_secinfos(t);
+		for (i = 0; i < nr; i++) {
+			if (vars[i].type >= btf__type_cnt(d->btf)) {
+				free(entries);
+				return -EINVAL;
+			}
+			entries[i].var = vars[i];
+			entries[i].var.type = resolve_type_id(d, vars[i].type);
+			var = btf_type_by_id(d->btf, entries[i].var.type);
+			entries[i].name = var->name_off;
+		}
+		qsort(entries, nr, sizeof(*entries), btf_dedup_secinfo_cmp);
+		n = 0;
+		end = 0;
+		name = 0;
+		prev = NULL;
+		for (i = 0; i < nr; i++) {
+			if (prev && !btf_dedup_secinfo_cmp(prev, &entries[i]))
+				continue;
+			if (prev && name == entries[i].name && entries[i].var.size &&
+			    entries[i].var.offset < end)
+				pr_warn("DATASEC '%s': overlapping variables named '%s' at offset %#x\n",
+					btf__str_by_offset(d->btf, t->name_off),
+					btf__str_by_offset(d->btf, name), entries[i].var.offset);
+			if (!prev || name != entries[i].name) {
+				name = entries[i].name;
+				end = 0;
+			}
+			end = max(end, (__u64)entries[i].var.offset + entries[i].var.size);
+			vars[n++] = entries[i].var;
+			prev = &entries[i];
+		}
+		free(entries);
+		qsort(vars, n, sizeof(*vars), btf_dedup_secinfo_offset_cmp);
+		t->info = btf_type_info(BTF_KIND_DATASEC, n, btf_kflag(t));
+	}
+	return 0;
+}
+
 /*
  * Collect a map from type names to type ids for all canonical structs
  * and unions. If the same name is shared by several canonical types
diff --git a/tools/testing/selftests/bpf/prog_tests/btf.c b/tools/testing/selftests/bpf/prog_tests/btf.c
index 51f7d8b41ed85..936b7d9af43f2 100644
--- a/tools/testing/selftests/bpf/prog_tests/btf.c
+++ b/tools/testing/selftests/bpf/prog_tests/btf.c
@@ -34,9 +34,23 @@ static bool always_log;
 static bool btf_dedup_equal_payloads(const struct btf_type *test_type,
 				    const struct btf_type *expect_type)
 {
+	const struct btf_var_secinfo *test_vsi, *expect_vsi;
+	int i;
+
 	if (btf_is_var(test_type))
 		return ASSERT_EQ(btf_var(test_type)->linkage, btf_var(expect_type)->linkage,
 				 "var_linkage");
+	if (!btf_is_datasec(test_type))
+		return true;
+
+	test_vsi = btf_var_secinfos(test_type);
+	expect_vsi = btf_var_secinfos(expect_type);
+	for (i = 0; i < btf_vlen(test_type); i++) {
+		if (!ASSERT_EQ(test_vsi[i].type, expect_vsi[i].type, "datasec_var_type") ||
+		    !ASSERT_EQ(test_vsi[i].offset, expect_vsi[i].offset, "datasec_var_offset") ||
+		    !ASSERT_EQ(test_vsi[i].size, expect_vsi[i].size, "datasec_var_size"))
+			return false;
+	}
 	return true;
 }
 
@@ -7705,6 +7719,57 @@ static struct btf_dedup_test dedup_tests[] = {
 		.force_collisions = true,
 	},
 },
+{
+	.descr = "dedup: datasec entries",
+	.input = {
+		.raw_types = {
+			BTF_TYPE_INT_ENC(0, BTF_INT_SIGNED, 0, 32, 4), /* [1] */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [2] */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [3] duplicate */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_GLOBAL_ALLOCATED), /* [4] */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [5] tag a */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [6] tag b */
+			BTF_DECL_TAG_ENC(NAME_NTH(2), 5, -1), /* [7] */
+			BTF_DECL_TAG_ENC(NAME_NTH(3), 6, -1), /* [8] */
+			/* .data section */				/* [9] */
+			BTF_TYPE_ENC(NAME_NTH(4), BTF_INFO_ENC(BTF_KIND_DATASEC, 0, 8), 16),
+			BTF_VAR_SECINFO_ENC(3, 0, 4),
+			BTF_VAR_SECINFO_ENC(2, 0, 4),
+			BTF_VAR_SECINFO_ENC(4, 0, 4),
+			BTF_VAR_SECINFO_ENC(5, 0, 4),
+			BTF_VAR_SECINFO_ENC(6, 0, 4),
+			BTF_VAR_SECINFO_ENC(5, 0, 4),
+			BTF_VAR_SECINFO_ENC(2, 8, 4),
+			BTF_VAR_SECINFO_ENC(2, 8, 2),
+			BTF_END_RAW,
+		},
+		BTF_STR_SEC("\0t\0a\0b\0.data"),
+	},
+	.expect = {
+		.raw_types = {
+			BTF_TYPE_INT_ENC(0, BTF_INT_SIGNED, 0, 32, 4), /* [1] */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [2] */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_GLOBAL_ALLOCATED), /* [3] */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [4] tag a */
+			BTF_VAR_ENC(NAME_NTH(1), 1, BTF_VAR_STATIC), /* [5] tag b */
+			BTF_DECL_TAG_ENC(NAME_NTH(2), 4, -1), /* [6] */
+			BTF_DECL_TAG_ENC(NAME_NTH(3), 5, -1), /* [7] */
+			/* .data section */				/* [8] */
+			BTF_TYPE_ENC(NAME_NTH(4), BTF_INFO_ENC(BTF_KIND_DATASEC, 0, 6), 16),
+			BTF_VAR_SECINFO_ENC(2, 0, 4),
+			BTF_VAR_SECINFO_ENC(3, 0, 4),
+			BTF_VAR_SECINFO_ENC(4, 0, 4),
+			BTF_VAR_SECINFO_ENC(5, 0, 4),
+			BTF_VAR_SECINFO_ENC(2, 8, 2),
+			BTF_VAR_SECINFO_ENC(2, 8, 4),
+			BTF_END_RAW,
+		},
+		BTF_STR_SEC("\0t\0a\0b\0.data"),
+	},
+	.opts = {
+		.force_collisions = true,
+	},
+},
 {
 	.descr = "dedup: func/func_arg/var tags",
 	.input = {
-- 
2.52.0

