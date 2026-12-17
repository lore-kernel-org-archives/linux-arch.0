Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797537691;
	b=a7iS5CMFuGMZFGpCZ4jCWBgC4XipDmUnaMFKA9qSmip7nDhx4RzybYCvhEJg50ah+rrm
	 ih04F8kJCaUheRSTdFipG1jTQpx77H4rMnOKsdWPZQDa10eFDLyNox/JIOOtFGD1Hr3Nx
	 dgpAwwp9CDLSw1ufi1vae4J6HiP93SYgIwbAVzDi5ZO5E+lyt1IUB4rEYb2ayFvHXuj/J
	 PzChPZ89NS5Llt4eIzmCve8S94OmDadGkIlzbKXxd/yY8gP91DCRCy1Bs+8xI1B/J0q4j
	 iD7kAUF1+/5LQ7i1cLw9q6ilP8Sn6dcmlSDsNfNpzdE/3AlczgJb8Nkk296A/C1FDPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537691;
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
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis;
	bh=uRGS6Rjb3A/NHY/Qseyt6zCBhhkxDZtd02AOq0KdjO4=;
	b=c23boERhKUbrryUAHDJzAgpXj8YOAhRBiXG13pUEgkzZoL9mdZciRL6jo4I50THzcJNY
	 2vauWBfNo+WfqWqpreAQnOZWynGhx2td6XsXQyKtzRJ7aVDLWrbEeKD4BiAJdX6GuN0IJ
	 XIFjdTvHK+MhnWa5koXD1TrBrkie3Iw279JXGqkeAv8b1ErpyCZX/IdYoQuOuA+1o0pWF
	 VY2X9dKwvDrEmP2IufgeBdYDB1jFdG/9P19VbwZBfhI8MejaaRGT08AQFx1j20Qgkh61l
	 hywLLFAMyBuq0zcHa6EpCB1eveTHIkoUnY/XMwc02bhvFIqzFDhbtOoLxJEvEc9Z/Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=2NVGURDV;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=CGnPY5yE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E85606A31D;
	Thu, 17 Dec 2026 20:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=2NVGURDV;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=CGnPY5yE
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHCWZ4l1467977;
	Thu, 17 Dec 2026 20:01:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=corp-2026-11-19; bh=uRGS6Rjb3A/NHY/Qse
	yt6zCBhhkxDZtd02AOq0KdjO4=; b=2NVGURDVhBZgCqm8IN/3aatDihJ36M0QeB
	dMHwYQGWfheRo8y0hYqvw2e0nLnuKVngJuAfJ5ZXA2+mZayBokGFuKbx1P48oqmP
	sy6RqMYFoSv+JV/x851CW1YGpuqqnLZpOOk0R0X5QuuO3BAfHVQkNbRO3wGoslGi
	0vhT0hdFppJ5aNqHtaZLPa2T30cNukzJt51fODOFvkiOtZLfNmyqqcAHPJQMYUwk
	QlXNbkADJaCLtzMw5nrLFK03RSWbNewruFGBcmvfGXsf1zQQJfiO8WcZSJbHmGqI
	PjTiqT7uqoOeVwlceQVGTp5hAck4uchtw9Jtu/uT1bkAkDlVcnmw==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyeugvvt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 20:00:59 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJuKUF2526974;
	Thu, 17 Dec 2026 20:00:58 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013059.outbound.protection.outlook.com [40.93.201.59])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jmn7cjka4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 20:00:58 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oz9o6zx1fURKvDwYtXNcou3Pfb65QAqrW8HZl7SwNnwyQq5vA2mLYVgZdBeGKdzfqlsGd0v1KuY1sqQ2FQyV2fVlq669/pmLl5KgoqzLId7eGOpMXDi4rv/TU9CX+6WFa6m9PvLpTZsnVXt3m6TSV0s8oKlUViEqpE4cXL9OUvVJYh4ztR9KUzvR4cm79WnoH/vUH9TsMOP9GAvWr4XxHkH2ampH9wBcBv7fJG6oIyIkW5DBeuHZ/QJ5qoz/dMYA7nzPaqFuxkEGT31lLz6FWcJYeHjX9jusZriGZcg6VGWFsAgYYZlRek/H38tseDA83Gdvs7gq9CWO8DjtDTlzJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uRGS6Rjb3A/NHY/Qseyt6zCBhhkxDZtd02AOq0KdjO4=;
 b=hHtpsuUz9vbuNhiubc6ZvDnKqoIjPx9aaNnbUz+vkfvudlTZS0O5qUeNbZsE2idZIPqt2p6aNx3bplyktNA9Wyp8hh0A6rVn1Pu7KLvOhLkNtJLXeqOAg8nmNESvCA9gnZA7lo2KH4M1NzkSQs7hAbbuAfEOhbDwEl5ymMXftMadp4rpm2yYyLULU013ksFEyHDXoCMA0KDfSni6Gju2wz2Ooa4ZxyWRAc+GNegmIUcDnH9cQvXZvBOlezEhLvADnvjIjPFgLtsmKiRsnSbet9pbu8WwENpmt4pbclzm2NA9OPQaHW1nUprojxQ7kNWWZYZ8Ll3k75Hx1MLg8F0mog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uRGS6Rjb3A/NHY/Qseyt6zCBhhkxDZtd02AOq0KdjO4=;
 b=CGnPY5yE9eQG3kmieHhG8BDUWoVBDd01NLLwuU3HB9m6CgR1hTp76oKdmB32s09u3YoRRFC1dE/h6sTwUfbLJyeTueS/nDi0W3LFTCIDNGBHWk1Fh2ZZLREhSoJwJPIDdKEDDzEUxeYP9uAq8n58vwP9t1MKd51LKXGXKBAH8RI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by IA3PR10MB8164.namprd10.prod.outlook.com (2603:10b6:208:514::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 20:00:50 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 20:00:50 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: Alan Maguire <almagui@kernel.org>, bpf@vger.kernel.org,
        linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org,
        linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-modules@vger.kernel.org
Cc: Aaron Tomlin <atomlin@atomlin.com>, Alexei Starovoitov <ast@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andrii Nakryiko
 <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Daniel Borkmann
 <daniel@iogearbox.net>,
        Daniel Gomez <da.gomez@kernel.org>,
        Eduard
 Zingerman <eddyz87@gmail.com>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Luis Chamberlain
 <mcgrof@kernel.org>,
        Martin KaFai Lau <martin.lau@linux.dev>,
        Nathan
 Chancellor <nathan@kernel.org>,
        Nicolas Schier <nsc@kernel.org>, Omar
 Sandoval <osandov@osandov.com>,
        Petr Pavlu <petr.pavlu@suse.com>,
        Sami
 Tolvanen <samitolvanen@google.com>,
        Shuah Khan <shuah@kernel.org>, Song
 Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next v2 2/3] resolve_btfids: drop non-percpu DATASEC
In-Reply-To: <00151f39-6685-4a05-9074-e092b1c9b442@kernel.org>
References: <20261217083203.680771-1-stephen.s.brennan@oracle.com>
 <20261217083203.680771-3-stephen.s.brennan@oracle.com>
 <00151f39-6685-4a05-9074-e092b1c9b442@kernel.org>
Date: Thu, 17 Dec 2026 12:00:48 -0800
Message-ID: <87wlp73cen.fsf@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0089.namprd03.prod.outlook.com
 (2603:10b6:a03:331::34) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|IA3PR10MB8164:EE_
X-MS-Office365-Filtering-Correlation-Id: 05c7b0c5-384d-480f-73f0-08df5c78729d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|23010399003|376014|1800799024|4143699003|56012099006|5023799004|6133799003|3023799007|22082099003|18002099003|261026121527099003|261022115727099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|261009223027099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PJFVuEZRYeh/Bfo0jqbqz7tN5qeXkq45xONNvf84aFLd4hCCifq6qp49AWSY7B16d5BjNWWzbtE5TCeqFTdpJo6s11dqZ4aQs/Zo0HT3eFhXuwUFDnd2jEy3kQHjjKu6k/3c3uGn/gOi3LWSrfON5lufBuhnvR8Z/+qz1I+VTmhl/37FEeLyGSs1XA6hxSXF3Z1fyOUzbQvkrQWdyluhhsgwIGSSalcCu4Kzh382c4y8Wets6Fct20+5PSpr9gZmZLfb936simT/c6PgfxeV08vbP6QVUtd619TnAHpQ5d3ILgudTPmG0o3lwomJdV0sor4/jPqDvKXYmJrYH5XrPt64DtUmri4hw1B8aRKVUC112wmqHXKU7aTh4Mx4rCm5o4dQMisO8hFdfmpbrw+ApLs3AcndqhEKfflC4bqe3xul7JNTu3VnX5ILrSDyWGQXG4rD96hoeeEH2F5PGHsLCu6aMPA2DLJIcs2XqcjRnReBLPqK6FXS5kJJxN3JjuIqrO5BI5g+biNdpp9OA0yt7g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(23010399003)(376014)(1800799024)(4143699003)(56012099006)(5023799004)(6133799003)(3023799007)(22082099003)(18002099003)(261026121527099003)(261022115727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261009223027099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?aFDieMS+art+8OCoav5scZySfx+wfY/cs6ZeDoCY8szficiqYNcdZ9e+445y?=
 =?us-ascii?Q?7SqDuNgtBjwuKxUbdnDlzHjYYm+LduuYN4WaGdQAZNGpqBZ3i78W3K/Ydz9t?=
 =?us-ascii?Q?KdFc5x+UyivjkqTTuTq7mXS4ulF5mxbXv4mGEV8Jjh1UZkKnDUMo0lQSERvt?=
 =?us-ascii?Q?V/BnIQfpLEpZyqBih9o49Mmrixqs6BIU4nuHC4uHb49ACIN86XX/goyMBMtn?=
 =?us-ascii?Q?sKGuU3IzLuHhwodWAWxcS+epgUpYqVm1jweFx0iebECOdCTpqLraj2Ll9OsS?=
 =?us-ascii?Q?fW7EYg9/n2dTsIqOOT+Ma7Lg/ColNhNbGp1Bsf0RdxzILxzgmWIE9WLz5g/s?=
 =?us-ascii?Q?ZTd60PZHGXEk1YPhFcYSJg+YM62R6XoRULXZXUALrTCm3c3m9VKUZtbYoB87?=
 =?us-ascii?Q?g3BaI2sGBqfIYoE7keuIzxplR2X0dGij9WgtmQ6rmm/IanPaxVfmnllwIfIr?=
 =?us-ascii?Q?vzNjnS+/Ig6o/53W93OAnPPp3/qvAtfUOHpSn3YOOBuvU1IJrYBW352BGm9X?=
 =?us-ascii?Q?UpHwATenYe8+XVmlgaBbI0y9lFMvnkaUnAWURkSA0rySSolmXCVc87GRrNJX?=
 =?us-ascii?Q?qTrESExvQE0ID37o6cgYGDZCg3Us46Pe4D8wbldE5waKcqbjyO057v2vyT8X?=
 =?us-ascii?Q?WqWaDjf9mthRpFfv4W9nmxImS3lDR+HyAEdqvW76le3PXZM8OqVXwh4Q28W+?=
 =?us-ascii?Q?niOkQEjZvpeD/mnr0T+HX68KZKWoKT7YFhzIK2mqcnuvdYCKzBxV/QhGjga4?=
 =?us-ascii?Q?cNLmThtkFMeVfZg+E+uVgr8ITNmNjRDIQhm4crYD7KDX0Vhgw8p0oBI2xgWw?=
 =?us-ascii?Q?+vzRgJx+wU0E5GIiLVyzlyBOrUoML0HIZ8rRI90e74aSKw8Hz+GMPSw6G3iZ?=
 =?us-ascii?Q?ihaQVlfz7kSUd/f49mMCOAUf3JBbzVXjneyeW4Ud9qK8bh/j0AvEArpAfUsH?=
 =?us-ascii?Q?xWn7w7MU/vzoObiLBb4LH71Ytm+gqnH1ymd3TXBdQVo3LMZuB8IMt8Z9rxc3?=
 =?us-ascii?Q?DbeLsj+VA4tNP2sm/PfXiczsWK8zYfvZQIb7gOOHoGPnsDJ8pamyIffV0M6g?=
 =?us-ascii?Q?GyUqb2ORALvPjLOI5A1UVGI5VqMDftnJKM2UXVtBnDJidrRKa34tJGXDNGe8?=
 =?us-ascii?Q?xjDqk8p+O21il8Fuj9JIBrKGCL4q6krE0fJEFprDFHsuQmlobbdSzmrWCPHi?=
 =?us-ascii?Q?qm5dPPvdj2pa7rsny4j+J2L/dzo+gRG1jFgjD0Wf927xuDoI/FqZ+tpmIKlO?=
 =?us-ascii?Q?HyCKc0H7BaY4Jc0kpkOE1LHQNca4aGe96a1mqAFMtRBXXlJAdVNobBgNVwHj?=
 =?us-ascii?Q?Y1/TsOyiPcYoZlo95LuG/OT/JrxOFIBESKhJnhmSSaLShaDuzRFZVIFvVYqq?=
 =?us-ascii?Q?poDkXN39Fx7J52ubb9r7M0upRoJ3SudE3RLlZcL7JzdfNPEV5YyGDCJx57RH?=
 =?us-ascii?Q?O9LVfjaTgMk0Xn4QjCqkInwLdfRkoeKGFy83/wVz6rf+mCeIq91cMugY2YIo?=
 =?us-ascii?Q?hnSAwL1UnsHfh3YBoIfJIIS9/hJ4TCHQ5LrB/JtxhAsAeXWVp+I4XkMAzkK1?=
 =?us-ascii?Q?FByxbaaSe0UKudYQKA/JZEtKGmaGVriHY42g5UkDXj0d5Mla/dim8KnK8ASJ?=
 =?us-ascii?Q?wVNOBC6Hb9URn89+dTtHVm74eOaw5/uDbYYxVHJ7q1WbtLG87kDMSwEEXAcM?=
 =?us-ascii?Q?+OKpO5JQZzRASdOQF6Lvx03e12J8StiyLcPuMDYmgqsyvZbypepV9FuYw+Qd?=
 =?us-ascii?Q?bt72ecbI5zICosJ4wmDqAPO/Vkoo7OY=3D?=
X-Exchange-RoutingPolicyChecked:
	HaIFz+lHkdhTX1k4R8qcsrDZthHB4ppSmTY4tozu1v1WPOAAkT2WdzvB4UDjn7/ZHgROOl4NDiMe9aOanUQh+PrKczzFhO7Y5w5bq5VDZ6Ir+JP+1LxQpdenTWEG1I744di+c2U2/iUbLnjOCLzz//Y7bPduVQp4xACpwZcv6jhYk1hKa1s0ZnyCLbVygRuNMI52bvdoscLeZKhAEFvyJIWMGNH94jQQgVzZaAw7X7tAAIsYxzLKLhuqo1FNSHIMVlskAobtgDISKvMruZVPZUlppWWaMp8ClGLm/FIFi7Jxx+11caunCD7H+R1jv5HYV9LiP5CcMmtKZSfDG/g/qA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	/Ana3WfDne4TlwcLunadzxFfp2pgwaE5m02FycSahItcgm9Ioj4XM+O4B0JpIp5j5+s0qz2+N7b5gsta9ha/5JjHngdessEDl2DhJ2MP1puE7/ME8/fDi0TJKrpXQrVHMj9rarq4h5TmK+spR5RY5wCVhZDZMeYG6SwW90gG6LaHSps6MGa53qzRa5xpR6DXdqI4BA0QjKmBj//XDNTpdnPdOIIcxa0+ChgTKMDWrLfNu/km9mVAk0bPTwZG6oCpi49zk8clGF1na4Y8V+MPfTzVQ9acadP4OLNc11BfOTm1/b3cpP51EgHWQHxV8SG4HgMn92RnZlvC+SSdt7JTwi0IolvRa+YIHcqO57H+fDwdWlOIUqXzEyRymvzvEA1e1FCoWsPj5iS4510BB70TQJEoShXSvqOnJbsMUo4nMI9VzbT9ssYR8meduUiHsCD9qUsv0j2QG5hu7bvnxo4GdpnstZyz1XSUuFlQ52fT5njipD85Px+WeA/20UnwEDsSz1SMaw/NVOaMuNrZ0GohDjTI11BYenQpp3gKmBQgifcHWih59Be2acOioQK8s5Xxs8JME7X0BaG3rrHu/bJuZWpwgntwIO9j5nZBWGtbsFQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05c7b0c5-384d-480f-73f0-08df5c78729d
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:00:50.1415
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VAZORLl9RuSX4Mow4HCHo40uRpTCBhy4j8wfILKlhe7JlMiPo8JMPgk2y7DqtIe3/NgOgW7lii26p2rKk5nnhE1Q7cl86acq01E3D5SG9D0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB8164
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 phishscore=0 spamscore=0 suspectscore=0 mlxlogscore=999 malwarescore=0
 mlxscore=0 adultscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170079
X-Proofpoint-GUID: pNdDbwhwqz0DzP7aPNzyYlAKGZKQUSd1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OSBTYWx0ZWRfX9HSVJoH8lCYn
 b2IZfEZUi9nWd/At5mI6xxhDyUyt13vxNoZcD6pD1d7fqornrjls3cE/lCP7mW6i/ROBNhgNWPF
 S3GbrRqns9s6Db7J9+LAjiaMLYYfbE4YjGJhxjq9QFYWMz5DWrmQ
X-Proofpoint-ORIG-GUID: pNdDbwhwqz0DzP7aPNzyYlAKGZKQUSd1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OSBTYWx0ZWRfX2yZC61eG1oxe
 ZD/uDseeR9/Z2CIDbeUpnmtXw550XJ32a4EeMpBkmlc4dz4/blzEXDvVHdtM31P6WDOZh4SCkAu
 izAg8AilumTJ8zw4akfoZldLBqm/IoWuzCr04nDo8jR+lCk3AmWq/+ViSfs6Csz3VXRtQ0XbtGu
 DjsdFBphcDVQ2ZBkNZYspHJLBcVeF0OsrEX3EM7aItzG7quBDiHf68xd+1JrtA0rMf38ucOSm4X
 AiXAH9FQTT8dDFG4LOPNR/LCnHRhdr8Z3NG7m5tntypjBJ98WyhnUgOqpuuxqalxcr2CZcYh8aN
 YMvJ1NcQEe/cJ+aE7zPth1TWs2o8ArrTD20ohLPDIl0pQQ+TXGLQRrgP1G/cM7Kf/fEBUFebaef
 aTP7S+90PzG1bHS9ZZmsMCet6xzRjDwnHCIW3lk9qfgbsXNqeDRiRU66j/opCZ6Ods4RC/H+A8g
 5pPOe4ZybgGd0OBpr8Q==
X-Authority-Analysis: v=2.4 cv=MqTHeGae c=1 sm=1 tr=0 ts=6b243f7b cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=VwQbUJbxAAAA:8 a=yPCof4ZbAAAA:8
 a=lq4JVlaMDtH5bxlJBJ8A:9 a=fzVle7jTfV71T6YT:21

Alan Maguire <almagui@kernel.org> writes:

> On 12/17/26 8:31 AM, Stephen Brennan wrote:
>> When global_var is enabled by pahole, DATASECs are emitted for
>> non-percpu sections. The percpu DATASEC is required for the verifier in
>> the kernel, but the other DATASECs only serve to provide the locations
>> of global variables, which are already provided by kallsyms.
>> 
>> There can be ambiguities when there are multiple variables sharing the
>> same name (e.g. static globals), because we don't know which symbol each
>> VAR is associated with. DATASEC can provide the association between a
>> VAR and the memory address, so there is an argument to be made for
>> retaining DATASEC.
>> 
>> However, even with DATASEC providing that association, unless we know
>> the CU where the static global is defined, we cannot meaningfully
>> resolve ambiguities between static globals. In practice, there are quite
>> few overlaps in global variables that debuggers care about: the naive
>> approach of matching a kallsyms entry with a VAR works well.
>> 
>> So for now, filter out non-percpu DATASEC entries. To do this, add a
>> color for types to be dropped entirely from BTF. Use the existing
>> splitting and remapping machinery when types need to be dropped. Special
>> care needs to be taken for remap(): now that types can be dropped, it's
>> possible for a type_id from the source BTF to have no type_id in the
>> output. This error (filtering a type which others depend on) should be
>> caught to future-proof things.
>> 
>> Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
>
> Apologies if this recaps some of the previous conversation, but there
> are a few cases I'd worry about when we leave out DATASECs for VARs. 
> From an LLM-based investigation for numbers, there are a few situations 
> where added DATASEC info could help.
>
> Situation: Same name, different types, same size
> Example: max_cstate, dev_attr_online, generic_device_ids
> vmlinux: 7 names/14 vars
> modules: 9 names/18 vars
> Does DATASEC help?: Yes
> Notes / alternative: Wrong type layout. For structs, reads are fault-safe probe loads, so
>   no crash.
>
> Situation: Same name, different types/sizes
> Example: energy_perf_strings, erratum_1386_microcode, ops;
>   module: aoe.ko:kts, ccp.ko:dev_vdata
> vmlinux: 72 names
> modules: 42 names/93 vars in 19 modules
> Does DATASEC help?: Yes
> Notes / alternative: This one matters for safety. If libbpf picks a larger VAR than the
>   object kallsyms returns, the verifier grants a PTR_TO_MEM larger than the object, read
>   with plain loads.
>
> So in other words, we can match name to type via DATASEC <VAR BTF id, section address offset>
> pair for cases of identical name, different type. Now this doesn't help a tracer pick which one
> of these to use, but at least the one picked can have the type layout consistent with its address,
> and a tracer could display the address/type mapping for the above ambiguous var cases if needed.
>
> So it can always be future work of course, but I think DATASEC would definitely help for
> cases like these.

Just to be sure I understand the concern, suppose we have these
variables:

    // kernel/bar.c
    static int foo = 42;    /* memory address 0x2000 */
    // kernel/baz.c
    static char foo = 's';  /* memory address 0x1000 */

Since (vmlinux) kallsyms are sorted by memory address, a kallsyms lookup
for "foo" returns the address of char foo from kernel/baz.c. You could
try to use an untyped ksym to access foo in BPF code:

    extern const void foo __ksym;

    int value;
    long err = bpf_probe_read_kernel(&value, sizeof(value), &foo);

Libbpf would reject this because the kallsyms scan would return multiple
matches for "foo" with different addresses. Though, even if libbpf
allowed this, it is using the bpf_probe_read_kernel() API rather than a
direct load.

So your concern is with typed ksyms. The idea is that this code would
get loaded, and then the verifier would lookup "foo" with kallsyms and
return the first match.

    extern const int foo __ksym;
    
    int value = foo;

This one, libbpf would be happy with, but the "foo" type would get
resolved to whichever VAR ID came first in the kernel's BTF with a
matching name. Not great, since this could resolve to the int or the
char. Libbpf does a compatibility check, but allows any int type
regardless of width here. If the two variables had different type kinds,
libbpf would likely reject the program.

When the program is loaded, the kernel would match "foo" to the first
kallsyms name match (the one with the lowest address). Which, in our
imagined scenario, is the char. Then the verifier would compare the read
size against the size of the VAR which libbpf selected earlier. If
libbpf chose the char, then the verifier would reject the program. If
libbpf chose the int, then the verifier would load the program, allowing
it to read 4 bytes from the 1-byte bar variable from baz.c.


While I had definitely considered ambiguities (as discussed in this
patch and the cover letter), I was only really thinking from the
perspective of a debugger. I had not considered the impact on typed
ksyms in BPF. Putting the VARs in the kernel makes them immediately
available for typed ksyms to use. That makes BPF less safe so I do agree
this needs fixing.

My preferred approach would be for the kernel to reject typed ksyms
which refer to ambiguous names, and continue with omitting the
(non-percpu) DATASEC. How does that sound?

Retaining the DATASEC wouldn't fully solve this problem. Assume we
provide a way for the verifier to know the runtime base address of each
DATASEC (it doesn't currently know that today). Then, we could extend
the verifier to find the matching address for the correct instance of
the VAR, but there wouldn't yet be a very reliable way for a BPF program
/ libbpf to choose that correct instance (e.g. by CU name). We'd be
adding a bunch of duplicate kallsyms information for a small bit of
added safety, but BPF programs wouldn't be able to take advantage of it.
Tracers would be able to take advantage of it for formatting memory,
which is a good point.

Resolving the ambiguity is my next step, I just think that adding
the VARs as they are now is a good idea, so long as we do it safely.

Stephen

>> ---
>>  tools/bpf/resolve_btfids/btf_colors.c | 60 ++++++++++++++++-----------
>>  tools/bpf/resolve_btfids/btf_colors.h |  1 +
>>  tools/bpf/resolve_btfids/main.c       | 56 ++++++++++++++++++-------
>>  3 files changed, 78 insertions(+), 39 deletions(-)
>> 
>> diff --git a/tools/bpf/resolve_btfids/btf_colors.c b/tools/bpf/resolve_btfids/btf_colors.c
>> index 92d23dc3f8db0..56e76c1e0fd38 100644
>> --- a/tools/bpf/resolve_btfids/btf_colors.c
>> +++ b/tools/bpf/resolve_btfids/btf_colors.c
>> @@ -56,7 +56,7 @@ static int cmp_loc(const void *a, const void *b)
>>  	return 0;
>>  }
>>  
>> -static void remap(struct btf *btf, const __u32 *id_map, __u32 src_start_id)
>> +static int remap(struct btf *btf, const __u32 *id_map, __u32 src_start_id)
>>  {
>>  	const struct btf *base = btf__base_btf(btf);
>>  	__u32 start_id = base ? btf__type_cnt(base) : 1;
>> @@ -70,18 +70,22 @@ static void remap(struct btf *btf, const __u32 *id_map, __u32 src_start_id)
>>  		btf_field_iter_init(&it, t, BTF_FIELD_ITER_IDS);
>>  		while ((id = btf_field_iter_next(&it))) {
>>  			/* Void and types in the original ancestor are unchanged. */
>> -			if (*id >= src_start_id)
>> -				*id = id_map[*id - src_start_id];
>> +			if (*id < src_start_id)
>> +				continue;
>> +			*id = id_map[*id - src_start_id];
>> +			if (!*id)
>> +				return -EINVAL;
>>  		}
>>  		if (btf_is_locsec(t))
>>  			qsort(btf_locsec_locs(t), btf_vlen(t), sizeof(struct btf_loc), cmp_loc);
>>  	}
>> +	return 0;
>>  }
>>  
>>  /*
>> - * Split the `src` into `main_out` base and `extra_out`,
>> - * according to `colors` array. Relative ordering remains
>> - * the same as in `src`.
>> + * Split and filter the `src` into `main_out` base and `extra_out`,
>> + * according to `colors` array. If `extra_out` is NULL, no split
>> + * is done. Relative ordering remains the same as in `src`.
>>   */
>>  int btf_split_by_color(struct btf *src, const __u8 *colors,
>>  		       struct btf **main_out, struct btf **extra_out)
>> @@ -97,17 +101,18 @@ int btf_split_by_color(struct btf *src, const __u8 *colors,
>>  	int err = -ENOMEM;
>>  
>>  	*main_out = NULL;
>> -	*extra_out = NULL;
>> -	id_map = malloc((type_cnt - start_id ?: 1) * sizeof(*id_map));
>> +	if (extra_out)
>> +		*extra_out = NULL;
>> +	id_map = calloc(type_cnt - start_id ?: 1, sizeof(*id_map));
>>  	if (!id_map)
>>  		return -ENOMEM;
>>  	main_btf = btf__new_empty_opts(&opts);
>>  	if (!main_btf)
>>  		goto out;
>>  	btf__set_endianness(main_btf, btf__endianness(src));
>> -	/* Copy MAIN and SHARED marked types to `main_out`. */
>> +	/* Copy all types that belong in main BTF. */
>>  	for (i = start_id; i < type_cnt; i++) {
>> -		if (colors[i] == BTF_COLOR_LOC)
>> +		if (colors[i] == BTF_COLOR_LOC || colors[i] == BTF_COLOR_DROP)
>>  			continue;
>>  		err = btf__add_type(main_btf, src, btf__type_by_id(src, i));
>>  		if (err < 0)
>> @@ -118,23 +123,30 @@ int btf_split_by_color(struct btf *src, const __u8 *colors,
>>  	 * Copy LOC marked types to `extra_out`.
>>  	 * `main_btf` types count is stable at this point.
>>  	 */
>> -	extra_btf = btf__new_empty_split(main_btf);
>> -	if (!extra_btf) {
>> -		err = -ENOMEM;
>> -		goto out;
>> -	}
>> -	for (i = start_id; i < type_cnt; i++) {
>> -		if (colors[i] != BTF_COLOR_LOC)
>> -			continue;
>> -		err = btf__add_type(extra_btf, src, btf__type_by_id(src, i));
>> -		if (err < 0)
>> +	if (extra_out) {
>> +		extra_btf = btf__new_empty_split(main_btf);
>> +		if (!extra_btf) {
>> +			err = -ENOMEM;
>> +			goto out;
>> +		}
>> +		for (i = start_id; i < type_cnt; i++) {
>> +			if (colors[i] != BTF_COLOR_LOC)
>> +				continue;
>> +			err = btf__add_type(extra_btf, src, btf__type_by_id(src, i));
>> +			if (err < 0)
>> +				goto out;
>> +			id_map[i - start_id] = err;
>> +		}
>> +		err = remap(extra_btf, id_map, start_id);
>> +		if (err)
>>  			goto out;
>> -		id_map[i - start_id] = err;
>>  	}
>> -	remap(main_btf, id_map, start_id);
>> -	remap(extra_btf, id_map, start_id);
>> +	err = remap(main_btf, id_map, start_id);
>> +	if (err)
>> +		goto out;
>>  	*main_out = main_btf;
>> -	*extra_out = extra_btf;
>> +	if (extra_out)
>> +		*extra_out = extra_btf;
>>  	free(id_map);
>>  	return 0;
>>  out:
>> diff --git a/tools/bpf/resolve_btfids/btf_colors.h b/tools/bpf/resolve_btfids/btf_colors.h
>> index 311795492429a..89f3d34a623b9 100644
>> --- a/tools/bpf/resolve_btfids/btf_colors.h
>> +++ b/tools/bpf/resolve_btfids/btf_colors.h
>> @@ -9,6 +9,7 @@ enum btf_color {
>>  	BTF_COLOR_MAIN = 1,
>>  	BTF_COLOR_LOC = 2,
>>  	BTF_COLOR_SHARED = BTF_COLOR_MAIN | BTF_COLOR_LOC,
>> +	BTF_COLOR_DROP,
>>  };
>>  
>>  #define BTF_SHA256_DIGEST_LENGTH	32
>> diff --git a/tools/bpf/resolve_btfids/main.c b/tools/bpf/resolve_btfids/main.c
>> index c2709becf3e03..109c5e1c14ff0 100644
>> --- a/tools/bpf/resolve_btfids/main.c
>> +++ b/tools/bpf/resolve_btfids/main.c
>> @@ -1829,19 +1829,50 @@ static int color_btf(struct object *obj, __u8 *colors)
>>  	return 0;
>>  }
>>  
>> -static int extract_extra_btf(struct object *obj)
>> +static bool filter_btf(struct object *obj, __u8 *colors)
>>  {
>> -	struct btf *btf = obj->btf, *main_btf, *extra_btf;
>> +	struct btf *btf = obj->btf;
>> +	const struct btf *base = btf__base_btf(btf);
>> +	__u32 start_id = base ? btf__type_cnt(base) : 1;
>> +	__u32 type_cnt = btf__type_cnt(btf), i;
>> +	bool types_filtered = false;
>> +
>> +	for (i = start_id; i < type_cnt; i++) {
>> +		const struct btf_type *t = btf__type_by_id(btf, i);
>> +
>> +		/* Only keep the DATASEC used to identify per-CPU variables. */
>> +		if (btf_is_datasec(t) &&
>> +		    strcmp(btf__name_by_offset(btf, t->name_off), ".data..percpu")) {
>> +			colors[i] = BTF_COLOR_DROP;
>> +			types_filtered = true;
>> +		}
>> +	}
>> +	return types_filtered;
>> +}
>> +
>> +static int filter_and_extract_extra_btf(struct object *obj)
>> +{
>> +	struct btf *btf = obj->btf, *main_btf, *extra_btf = NULL;
>>  	__u8 *colors;
>> -	int err;
>> +	bool types_filtered;
>> +	int err = 0;
>>  
>>  	colors = calloc(btf__type_cnt(btf), sizeof(*colors));
>>  	if (!colors)
>>  		return -ENOMEM;
>> -	err = color_btf(obj, colors);
>> -	if (err)
>> +	if (obj->extract_extra) {
>> +		err = color_btf(obj, colors);
>> +		if (err)
>> +			goto out;
>> +	}
>> +	types_filtered = filter_btf(obj, colors);
>> +
>> +	/* Skip splitting and remapping if it will be a no-op */
>> +	if (!types_filtered && !obj->extract_extra)
>>  		goto out;
>> -	err = btf_split_by_color(btf, colors, &main_btf, &extra_btf);
>> +
>> +	err = btf_split_by_color(btf, colors, &main_btf,
>> +				 obj->extract_extra ? &extra_btf : NULL);
>>  	if (!err) {
>>  		obj->orig_btf = btf;
>>  		obj->btf = main_btf;
>> @@ -1947,15 +1978,10 @@ static int finalize_btf(struct object *obj)
>>  		return err;
>>  	}
>>  
>> -	if (obj->extract_extra) {
>> -		err = extract_extra_btf(obj);
>> -		if (err) {
>> -			pr_err("FAILED to extract extra BTF: %s\n", strerror(-err));
>> -			return err;
>> -		}
>> -	}
>> -
>> -	return 0;
>> +	err = filter_and_extract_extra_btf(obj);
>> +	if (err)
>> +		pr_err("FAILED to filter BTF: %s\n", strerror(-err));
>> +	return err;
>>  }
>>  
>>  static inline int make_out_path(char *buf, u32 buf_sz, const char *in_path, const char *suffix)
