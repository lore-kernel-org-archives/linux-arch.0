Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797496379;
	b=Aw+EXa2jr4cdSaqqW8+E1Os7FOnfR+TKwwry4D1qZlkff5xoVNklF7CuP5Awp+s8/MeT
	 PolOMBpt16wx2oqFS4LZ7z13tsQnlx4C56wPHB6b8NNjwrr4hgZxprC8urRkKU3h+P7nS
	 5oknIR3S4G6dEzPEkPI7k2NnXcDqWLnkpY4ypFHtYgnZHnfaErV6FS4mdivyDBnYcrkNO
	 z8JRP2V+sadlKxGbhwzMUlSZCIzFLV6dpnE9cWDpJE6PUXMEB1e2aknpW/zGx8M9z9mX+
	 FibswRKKFe5m1Pl55feqMj5W9x/GdEkoSNWcj1UvEr3dSOIMLdKmkTl9K9IxsofLKPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496379;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID;
	bh=zmSW9e3sUY8eOLIpdRDy/D/ZrIxai+ugKKjcKOOlRjc=;
	b=NiXYtlW8sLUgIEsh2y0Oqb0ijdB7eTWUjrXwv/OBR9IqGY4tu4nxRcuBQFIIXz+QuDf5
	 BWfo7VQI7qj/K3GLlLzXFBHczv0Ng8z5sV4rQ80plMhBAujV/sWmYaCyB1FrG0cmmyIBK
	 QsiH4/lePvvsi3IYjWz/me9z9It6j2uf0DHNnquALwAZuk5OZ5PvzVkz/tFlaT4eVZLjD
	 +i1nAPO8Zy55zEEolCKxWXgise6C3Ha+/a36lOCo1BxLZnVVlj5ts5l/P2PLa+2JyBMFr
	 yXtWD0E82UcH4wLRqamM04bsdCsr9pEoyA7IJR5UHDyuincbcrPmnLdJMwQY0YyI90w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Wx7W3N7t;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=DeTIgCvN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E2E606A33A;
	Thu, 17 Dec 2026 08:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E2E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Wx7W3N7t;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=DeTIgCvN
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNo45X2237352;
	Thu, 17 Dec 2026 08:32:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=zmSW9e3sUY8eOLIpdRDy/D/ZrIxai+ugKKjcKOOlRjc=; b=
	Wx7W3N7tNj4E3G8t3fKdpSZU7WjmELyQPSwxUpdkUimo3/SU1IjYAHfJFTYw0tIR
	LZ+vOZ35GE9LNI3AYhbwBb9xhT+WU4B9bLc4Xmue/tuXHESEp03d0CgcWPooLzKT
	J8CjjPpCUgyNzdMm74GYT77DrXeM25TUeqcpk2mz9fHUXZydwJiH+f8vYxV4pbEg
	OpxyeYMQ8zQLnDkObhBLGvfks3epDlxyg5n3aEGKMDlbIXp7m2dn+dk25cAm9e8Z
	S11f2wcZvHuyGUT8jyWraVXRTOu71bQLJBqBfZeGgOzNayQH/zm//5SD8QnQJ021
	TRJEOk/8E36tBQeo9rammw==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyhbqu85-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 08:32:17 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH8Kve0585712;
	Thu, 17 Dec 2026 08:32:16 GMT
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012064.outbound.protection.outlook.com [40.107.200.64])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jmc590a9s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 08:32:16 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EFfh/j32jt5s16Fpxr2P1Ho54ZMA85CgXlnUwYyecAADdeUT/Buj7emEKWeaj7JPguhcZuce6SQeYm3ILigGrFge4YMbA2/pH8z53MAFVE4q+ry4kDypZ6CHVWBLO296zemVSYRUszUH+U7VnXs7npiQPlS3iZTeSHtkFkEqa35lbzzYzn7ftfKJEWGp6m00MtD/murUpBh68wkytSuCjObL2F+592eFm2Ye+Ne/lmUHuj2qP3i/rmF40nohuA8k4PfDC6JLNtbgTw+U0d+vQFeBkD+WdajYCDINqg9pOUGgLJQcaACmFqXZb7GzPUHP75fXlHHeKuwYaD034DBnMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zmSW9e3sUY8eOLIpdRDy/D/ZrIxai+ugKKjcKOOlRjc=;
 b=Hp5KEJyFAggtapPA+7QeS/+U6hApDMVK+GjFHXN1fM0oJo6ajuKjZsIejeoAOq0CaC8vEkeY6mHorFPjmEiwgYMfcF05ddLNodBaaGLbBeaksjett6p/7E86l1zHExMo/kd+bKB3oShjlKXfwtN305cpa0VeoT99CtCD+6pA0YZdYgiARMvhvWV3Otv0S9hbxYSBHiwi1uhqftjrCu8Ul7dIO9j55pQGrlSDHCqKQTdrLS7YWrltDYNYHqISjqUIjbzH0UV6Zy407JlaACzFtLnXZMSFd5fHyQH+tdoZVQ/xF9a51xDTVQMS/cP9zzOY/kMDWvXt+QQpHX7zatkC3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zmSW9e3sUY8eOLIpdRDy/D/ZrIxai+ugKKjcKOOlRjc=;
 b=DeTIgCvNFpJrsmAUeM1Ja0YhHgcUngeO8FhfWDExgzImmxWWz8qe/aooTqYiOpFT4sTeM0m79nLAnTLDIHsj1uNwueB/PpG8jjw3yMLjkCVivnkiWgrw1675up4AN1h0+cXtrVIY0Yrbq7jipmOZP05PlyPF/PAtAAu7ppdNbLc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by CH3PR10MB7305.namprd10.prod.outlook.com (2603:10b6:610:12e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 08:32:13 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 08:32:13 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: bpf@vger.kernel.org, linux-arch@vger.kernel.org,
        linux-debuggers@vger.kernel.org, linux-kbuild@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-modules@vger.kernel.org
Cc: Aaron Tomlin <atomlin@atomlin.com>, Alan Maguire <almagui@kernel.org>,
        Alexei Starovoitov <ast@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Daniel Gomez <da.gomez@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Luis Chamberlain <mcgrof@kernel.org>,
        Martin KaFai Lau <martin.lau@linux.dev>,
        Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
        Omar Sandoval <osandov@osandov.com>, Petr Pavlu <petr.pavlu@suse.com>,
        Sami Tolvanen <samitolvanen@google.com>, Shuah Khan <shuah@kernel.org>,
        Song Liu <song@kernel.org>,
        Stephen Brennan <stephen.s.brennan@oracle.com>,
        Yonghong Song <yonghong.song@linux.dev>
Subject: [PATCH bpf-next v2 3/3] bpf: Add CONFIG_DEBUG_INFO_BTF_GLOBAL
Date: Thu, 17 Dec 2026 00:31:59 -0800
Message-ID: <20261217083203.680771-4-stephen.s.brennan@oracle.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261217083203.680771-1-stephen.s.brennan@oracle.com>
References: <20261217083203.680771-1-stephen.s.brennan@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8P221CA0049.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:346::6) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|CH3PR10MB7305:EE_
X-MS-Office365-Filtering-Correlation-Id: 028a3652-3c31-479a-2196-08df5c183ff9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|56012099006|261009223027099003|6133799003|3023799007|22082099003|18002099003|261022075727099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261102123227099003|261021121427099003|10067099003|261102130727099003;
X-Microsoft-Antispam-Message-Info:
	EF1/fNd1K8pYK2Z4h23TlzdOymmWoWLBMS0jq6FCqW3cUel+vplYxIvPCwEUAAs2dKKG6A2W7Qlx/Y3GVtkD+FcdwbB4rvVZoZ6DQDribzvzmMmtv37/PO9c47/zTJsWdCXMooJ3NhgqQR2MPs2JW6r9E6TYe0l1MNTjevpjjLogKAuRtMmXfN1ycVzwx6I2yRVRvxdMQWUOvscFOyqsoh/pNxzoyU5ezpgCF6CxXzxsX8mRMOruL+4osKMzkg1QjmfeBmFcxR/H9nFry9c3FHGkRBSoJpBiAIxYK6odxqd9jLk4zf/waSDZm6eLkeKsUTsGgIb5i8sql+KNKBwhfctM56h2SbkBpW5ncjpf9N0eWly5ZKCkBsW7F6We9u6lp7CRrlFgltVC9/+1yYEjJ2cqNP432DWK9UFZ/Ssvtqb7GQ/+vR9bGEXRjfRblxY8uJ/70L8qMmxastMa3L9egVbRzLpa1os+danUx8EhgD2wVAzP7G51wEXuKXnkLWDTKBmhJ/GH8shoz8ctx/whkcM7539cIZYg0MqYbPyq7BeailOoC12b1sEFoSEwlubjKA0ui21zbXy2XIdWbDm41lcCmu87+Ik+W3V0cGEokyZYd0oV1yKdznomW4zm6Hhbj1td8KBUPoTDdOdsL1nchoOjUHEUSTDDAJ7YbwdBkpM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(56012099006)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261102123227099003)(261021121427099003)(10067099003)(261102130727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0TllmoBess1IUDlb1C11WB4tz3dWdqgC1Di/TjaZtI++DJRepwR4tazQGI9c?=
 =?us-ascii?Q?cloGaE6UHdF+rgyKeHnQfKh1V7y5agE7VjPsm2Q99qczvobZx1Gdu8BzvQ6n?=
 =?us-ascii?Q?0RMXjxvrsMbhvk/mtTPLExhE1b+s41xSy46r81g8PPRlQ7zQEnne9uH+HV8v?=
 =?us-ascii?Q?aVmfc2Bq3ImUTqhJV2XiX4nFNWKvrFNS6Daz23OMcQqcFcawBBKBKFXV30Bo?=
 =?us-ascii?Q?R9kYKpgB2f1ZSOCxEFcGZ9l391ngzdj1jN0skFVS8BuzDBV6NlEILrJs9KxP?=
 =?us-ascii?Q?vaUe1a4+wKu8QNfE+omlriyN9osWcvmgWDZu6i/sJIY/Ye/L4sJymj8LxJdm?=
 =?us-ascii?Q?mS1wp+nIUX2xN1b7vZ6pZLi1sdVh5aFkdAjs4ETZyXQShzNdULIQVnlJqI4P?=
 =?us-ascii?Q?9i5QB5sNYA9A0XDU5kSfMychL7mmcMSkpLouakRa0HEN7bnwLOgbFhZBP5Kn?=
 =?us-ascii?Q?6lOeD4CkiNXksCpkqIh5SSp1xEPywHdba/U8se1lbJ61pZAqLsdlHsqimo2v?=
 =?us-ascii?Q?Fx9UoJ2xSTIfL75LXDutqnY33yQgJXXDps8ovifgHE5EqZlhRMthjJVPiuu+?=
 =?us-ascii?Q?snbKl7iyNdO7FDShhQjlPmJQRZnoMzbPHwZz8LbknEm1NAHNEFt986TvQFhh?=
 =?us-ascii?Q?k+V/VlAeNBMps+6Wg2E9+/6TGIi6iZlnRocTaB+KjozqFKcxfcCML2hXEJi/?=
 =?us-ascii?Q?1Y2YF09LBa6fcNwIuptV0/26zdHSjFM2mjbNPgdzygogsNwpXCdiHQKQb7Ox?=
 =?us-ascii?Q?Q3Jz4r60yA2DQTCvbiRrr+hAh7s3buj+9wyjmOo3cwEcB03ZqZtTBVH1yjA1?=
 =?us-ascii?Q?tVnbeYYLj8xn9O0Dl6HtPcW++qCvdj5Xs2b2csHTjFUWEf3hqVWL2kLW+LjK?=
 =?us-ascii?Q?ETOerJageJgOyy4UirNxC7o/9l15yZ0dI0Yy1lkOaa9ewpbnauH3lsO7YMEp?=
 =?us-ascii?Q?6OFAZQdNxgWAnXqh2MbC2gPMKZC841CrXKG+r/w7bYBp9lqIjiWKsy8uOYLh?=
 =?us-ascii?Q?ncVcfreoQ3MXNOQu9UUtpOlioKU75PqnAxHwA/LZ3LrXzTgoxC1BrfOi7GuY?=
 =?us-ascii?Q?zCmbrYFSguoifpZ+DnV34cpjmw2xae6pN1VVIXfBggV86bbJ7iHQ7g3rKORn?=
 =?us-ascii?Q?CJzoJfhW+bxsVht+GeNf4XA7STlpLwdraeAAwOUu4kmMC+4NIpJNjuJykPGd?=
 =?us-ascii?Q?8bcix8up29CDGlqZdkNJlc3dIMiKyPkvrPOeJNv3SeTqvicmdOwrA8eOien5?=
 =?us-ascii?Q?qrNIpwfYQtwgDUrRGdHE4kayQr2blLSEN5W0Z7pdTN7ZGM3XNf7qP9outace?=
 =?us-ascii?Q?ZFQxKH7h9zidVYV+yjR0RWhreI2/wQCO7BOJgCFPX47ftmENdNovN4OrYZrY?=
 =?us-ascii?Q?VP5DsdZVjaPLNQS4L5StlBb4tuCNeZgcGdvQU2uXrHizCW5gUv/ue0oqT/HH?=
 =?us-ascii?Q?fplTDpTEl8ojnWclhWOIjD72BjoliAQtKmWZ+m8FS4/VYVX+v8jKdXRdkKtv?=
 =?us-ascii?Q?Pih1kEuydBnq2NZcIy0fp3gahH7UBiWsDgjCnTvhGQDYcUMBIyHksDDPL/gV?=
 =?us-ascii?Q?RPvP2+9untZEDtfaFgiBRJuIcq7r6hsTJasTkGJu8TShoeqikLCczr7Yr8g7?=
 =?us-ascii?Q?TWUEtHn77AgA8vveH/4BFTuXTvhOKKmyaPi2KpR98B6Z+etWXDmEEGQr4ola?=
 =?us-ascii?Q?8waYCku1Ij62XOaNnW0imKeMFLBHzI7d5ze99C6dpDUYDX55cEc4LFSD4+bw?=
 =?us-ascii?Q?fregFFMLtAIoCGrcg8qWpRkXHTHaDak=3D?=
X-Exchange-RoutingPolicyChecked:
	aSZEM3NejoMtr+2cio09H4EvbvAmYCCSdRQiyNdPjePN60LkLASPw6tXQZ6vNz1M1W7y19399f6xwUrT9tT32JrigfJ3AkFXFkwdTP+Ty6KByzKYKMBH9PGyZT4lx9q7qWx7DQlkCE6EU9GaEOQPMq44TT6OMZGALwcYptLPMvZjr7cW5sl0sdF+7jEIXUhdWddsP7JVMY38QEAjqLYCsQN7Os66L7+DaX+IO3EvllJlhIjSn7F0fOh01GxabMDxi47qnAwSneVDH2i8Wosvt1z4OG2v06Gzv7Vh/zyYv943e8pOKZXynxQd4qt8PHTISkBnylMgnZZLhtFO2CUXhA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	YCMJ7ujWwxOxLUzlBU0PjCTZFbHYnxxsgbjmFdWYzUoQpDOiJ1t5+5jyx6L26MofuYLUaUTx6M6LPmxFLsDB55VlJv1TN0vGBVet7wuiPkBKwuZjRYt76miXLIyHFLKgXO+EuAgOTCbzuzs4ZMkaHrwQSgUidueEc8EpHb2hYMkdhWgNmmr05SMF7i7b+bpKKCQ56b4VaKzHIHttPRHPEq3XekqFN18I4aUXJG9NrJcPtcGAFuuFL3yQAzfrJ5GAr0IQkiysMDX7CGDjs+8mOZGwWHnN65bdCK2gszKhJBHu9EFMZpZQRGKrttH5gT5hKszf2UIRuAN3zWAws2oeR8iTw4fhoemOv6SVvgE0enZAFlqyWMw5868zaMF8fxFyeUaWEoK1zVXGk9yMY2K0B7QKKAKGiEQBSRl1gWUdXBs/U4VrIPOpGOzumgh03WIEM84rNvHpc4fGE8Zt88vruI4pukSilsq/EciATT49Q1adD8rXFdFXZHpYLg4iuZRCdZcQFckc5eA2m08qyJ39VncInnuP/Vy22OPCPFD/WLdxm4qJe5zfzuOpMS/xdXq7YVAenNfslbBMlI2pV23QXynaEREIb8+nQsulDgKQEAY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 028a3652-3c31-479a-2196-08df5c183ff9
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:32:13.3169
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kWUGW5itt4hb1zC/XRLS9YK/Rph4NwFC5D+cqINAUAiLEQsSRqp5lSXfGgDsfg8Qtran6UIULCpD/fyuulU1HKK62A+UrkDrtzqxDA9b6/c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7305
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0
 mlxlogscore=999 mlxscore=0 bulkscore=0 phishscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170033
X-Proofpoint-ORIG-GUID: hUUNFNL0srsEVS6UYuuIrFjT82kfRfVv
X-Authority-Analysis: v=2.4 cv=I7Lw19gg c=1 sm=1 tr=0 ts=6b239e11 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=7Gl3-_t3PgB9XO-mQDs3:22 a=yPCof4ZbAAAA:8 a=AqNhEJMfcOykQ0t__EsA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX5PaQiyifSu9o
 Hqoni6Vhx0gtEmU4ZrE4G1UsxoroCKgIVe4osmRtYDmTB6hw9yHxmj//xDsWgZcWjJowAhNxtII
 0XXJm/7qJw0BIX9L52qPTwUBeYJbpANRcxaSjG2a2EhaoNZsQKWv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX3MqZWlHwEXLZ
 LhR9ZYENxQVX1x+22LOLuFG5v11TkCme7OIUx0jhXCJlYDNnENF2xf6qRdAUrdgR22TaJ++szWa
 BYFgGbYvq8aC761y5kSrWuJEAgG2XQQLUpqsyag/aFQjmZap2tXtAcdwPL6Uhp6OMYBaTmQA3Xz
 x3lhYmDHs6AVevjDJKKYk6IpnY5b36ha//l4N4Zgv95CDkr61YAgGjFTxWOZj64kntH3aC+tItz
 ezw8XWewd1ZlazL5YYDv9WIoImn7xI0QAJq1Q6ZlUaUO87UxFPP9zRddBh3fy5QT0mEgSt269Qx
 CsOYdxZsUzEIgsgBrXpoPRAmDJ2cCFQGU3Co9WUruorBpUisgywCsiJXoBHu1aNHELHBl67+jnF
 fF5+L99hxhfD6bTyJYspyibUSix6A7Xc3+Ae4jdbE/9nXj5DMhXzMKD/z6EGXPdMKZ52WRKCseT
 J26+Hr5rsbKMYJln//g==
X-Proofpoint-GUID: hUUNFNL0srsEVS6UYuuIrFjT82kfRfVv

When enabled, main BTF will additionally contain VARs for global
variables, in the kernel and modules. Non-percpu DATASECs are filtered
from the main BTF for now.

Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
---
 lib/Kconfig.debug         | 15 +++++++++++++++
 scripts/Makefile.btf      |  2 ++
 scripts/Makefile.modfinal |  6 ++++--
 scripts/Makefile.vmlinux  |  1 +
 4 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 348f10b99bd3c..6e8c2f64263f9 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -420,6 +420,12 @@ config PAHOLE_HAS_BTF_TAG
 	  btf_decl_tag) or not. Currently only clang compiler implements
 	  these attributes, so make the config depend on CC_IS_CLANG.
 
+config PAHOLE_HAS_GLOBAL_VAR
+	def_bool PAHOLE_VERSION >= 128
+	help
+	  Support for the "global_var" BTF feature is available. It encodes
+	  VAR and DATASEC information for all globals, not just percpu.
+
 config PAHOLE_HAS_INLINE
 	def_bool PAHOLE_VERSION >= 132
 	help
@@ -445,6 +451,15 @@ config DEBUG_INFO_BTF_EXTRA
 	  The information describes inline locations and how to retrieve their
 	  associated parameters.
 
+config DEBUG_INFO_BTF_GLOBAL
+	bool "Generate VARs for all global variables"
+	default n
+	depends on DEBUG_INFO_BTF && PAHOLE_HAS_GLOBAL_VAR
+	help
+	  Generate BTF VARs for all global variables in the kernel and in
+	  modules. Only the existing per-CPU DATASEC is emitted in the final
+	  BTF. When disabled, only per-CPU variables are generated.
+
 config MODULE_ALLOW_BTF_MISMATCH
 	bool "Allow loading modules with non-matching BTF type info"
 	depends on DEBUG_INFO_BTF_MODULES
diff --git a/scripts/Makefile.btf b/scripts/Makefile.btf
index 3b35a84f392a7..c42155719360f 100644
--- a/scripts/Makefile.btf
+++ b/scripts/Makefile.btf
@@ -18,6 +18,8 @@ pahole-flags-$(call test-ge, $(pahole-ver), 126)  = -j$(JOBS) --btf_features=enc
 
 pahole-flags-$(call test-ge, $(pahole-ver), 131) += --btf_features=layout
 
+pahole-flags-$(CONFIG_DEBUG_INFO_BTF_GLOBAL) += --btf_features=global_var
+
 endif
 
 pahole-flags-y						+= --lang_exclude=rust
diff --git a/scripts/Makefile.modfinal b/scripts/Makefile.modfinal
index 01a37ec872b90..eb7c90c75edf3 100644
--- a/scripts/Makefile.modfinal
+++ b/scripts/Makefile.modfinal
@@ -46,8 +46,10 @@ quiet_cmd_btf_ko = BTF [M] $@
 		$(CONFIG_SHELL) $(srctree)/scripts/gen-btf.sh --btf_base $(objtree)/vmlinux $@; \
 	fi;
 
-# Re-generate module BTFs if either module's .ko or vmlinux changed
-%.ko: %.o %.mod.o .module-common.o $(objtree)/scripts/module.lds $(and $(CONFIG_DEBUG_INFO_BTF_MODULES),$(KBUILD_BUILTIN),$(objtree)/vmlinux) FORCE
+# Re-generate module BTF when the module, vmlinux, or global VAR option changes.
+%.ko: %.o %.mod.o .module-common.o $(objtree)/scripts/module.lds \
+      $(and $(CONFIG_DEBUG_INFO_BTF_MODULES),$(KBUILD_BUILTIN),$(objtree)/vmlinux) \
+      $(if $(CONFIG_DEBUG_INFO_BTF_MODULES),$(wildcard $(objtree)/include/config/DEBUG_INFO_BTF_GLOBAL)) FORCE
 	+$(call if_changed,ld_ko_o)
 ifdef CONFIG_DEBUG_INFO_BTF_MODULES
 	+$(if $(newer-prereqs),$(call cmd,btf_ko))
diff --git a/scripts/Makefile.vmlinux b/scripts/Makefile.vmlinux
index 95b523fe4f9ee..5fad071f258cd 100644
--- a/scripts/Makefile.vmlinux
+++ b/scripts/Makefile.vmlinux
@@ -72,6 +72,7 @@ vmlinux.unstripped: scripts/link-vmlinux.sh vmlinux.o .vmlinux.export.o $(KBUILD
 	+$(call if_changed_dep,link_vmlinux)
 ifdef CONFIG_DEBUG_INFO_BTF
 vmlinux.unstripped: $(RESOLVE_BTFIDS) $(srctree)/scripts/gen-btf.sh
+vmlinux.unstripped: $(wildcard include/config/DEBUG_INFO_BTF_GLOBAL)
 endif
 
 ifdef CONFIG_BUILDTIME_TABLE_SORT
-- 
2.52.0

