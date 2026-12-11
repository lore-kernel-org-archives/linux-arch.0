Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797016051;
	b=4UHvCMXMhzSuwiJ3mDxB+mwtW/jAcZ8+lNUlZolISJSWHQbIK3BFhe+F0B/2CIyqcQ3S
	 rC0+dpvntqqYax/hDsirKqhyi3TN6X4IY7VSrspkBVABbDGJG97S9LAYUN7Gz9+bfrpXj
	 uqqDliHjPvAjVQV70yia97TIsnWfU2jY4b7oamEf/p0B1B4W0e6QldajC+hBlOuXxfx8m
	 WGfcUEZJ5Nz3ls6+J4C9z8zWyE9Ou/1XxDU1jtIvHnr5vVNjveQxxWGNtWOf0iNhvqvGv
	 /qAN3Y/dP10wGXNIGDNA6NfybNcvZK+VBVEoNH4VBm/V5G2qMR44u/XtF7ELwluL7DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016051;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:In-Reply-To:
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=AR7ZmQ7+5WqVdjEuq81tPEDznX/sVXs8BHuZ4r56wrQ=;
	b=gp/cZz/sy6LZO7tzYCsIMviyljHYffWRqOpX+siGuuPBKAAm4TksRitKM1sZJ3uGGmkO
	 mNlgH4hPjUsHN31k0U4I6vmVQqDYQYVvnupHSD+/1Y9eww4k0KhH2JQdD6k07+TUwswi/
	 vB9bZ8l3PNbt/nIb54ogmibArChmg2hBvqKS3JbokscUu2ZnN0GozHRxcPdwi4qLWBfMc
	 Hbj73GBtTnmwkN+Kpe+VEaIrVfRMyiNc8ngcvf2RnN/aHc8KiBFq/Go3cu9YIqDUON6k1
	 Hlr/qrpAm10J1yv2f3XXD5SqcNSPStiiuSEnwWfAc66yy3voD7dToYre7ShGnImHLQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=eIo9aRtj;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Npy7ivkO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69074606A682;
	Fri, 11 Dec 2026 19:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69074606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=eIo9aRtj;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Npy7ivkO
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBHtZKZ2956233;
	Fri, 11 Dec 2026 19:06:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=corp-2026-11-19; bh=AR7ZmQ7+5WqVdjEuq8
	1tPEDznX/sVXs8BHuZ4r56wrQ=; b=eIo9aRtjUt+Kj2dnURjc3dr8DbXGK5jOq8
	1qEcmhb2Btpc3YlZbeFbO8uLmm7guXAveAAaSK80HbE8aCQsrz+pthDjPGI7i3f/
	X/QApYg2NI25ion/Cwu/oU4GSHHJWktwip6TxAzTgLFlBP2ZdM5w8+5UkKUb7ACE
	MfngVgZ5posORCM5ZTp3NthGwH+8X/g4be2L1JdXmr0hWk8OYJ1A8ZIRKKfjaDCs
	yIbSdd2symJG1/HgtUwycLweul3l2SuXaX32PlCpyuzpDdh2D1yWabI+HYBmWMRQ
	EVM/BXC+vFKXiGQrj5zgwN2mVV/VZIVEVXgXsm6oBoslu3xUbLQg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcb5ratj5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 19:06:47 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGwllT2037932;
	Fri, 11 Dec 2026 19:06:47 GMT
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010034.outbound.protection.outlook.com [40.93.198.34])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jgmx3m3xs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 11 Dec 2026 19:06:46 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jvk+/Cb9qdPu33iC452NhSgjSUPKEpLNbPvZMCsz83zWnINJNBO/0NDC7+NOuzFUmeTy0Abp2CNicMSx4e6KKtC7Y+Wm7o9/RahbAz1dvyalAxNM0jCmYfa2x9pcETJ1uvGDVD5O20PIG9ePVE+bS4CNDQVBhICUG9sZjE3lf5Bn++Aj+aq1Il/rbRQz3JxUNIzP8tX7M+COfFdv7sMXq/OV4kg3nD7rcPwy/Vh7TQbM5CcO9IR3SYnLyICoKglBPw9d1HGT4UQGk0yWO37VdrPJaxVsaJ7z0Djh97q3V9IWqLgb+WSxpPVjNuQ1gOUzvbSgitXTgkOUVL84pUqeSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AR7ZmQ7+5WqVdjEuq81tPEDznX/sVXs8BHuZ4r56wrQ=;
 b=jrnpBIuZksE+3TSHN2Rs9czyy8HOohZb3KFU9HrGf/2uV+bA8F+xQnDPH3FQBa1FofuRDmJw48DXo9o98stFFLmEQbLEcdQlJJukWYy8+S3edqvSA9zsUW2w/NAt3BCMUfVrwnjZxQrq4lttIp+w/fdF1+3MuGZ83VvkBtd1zx84Km19CZzXDP+B5+AFlxqNo3pxYJhObitaOuWk8dYHhR8eXfoAlt+9x4BSWVoclr93ekgWvS1mmaoJ/1ngLtpgfHYkZyUbLHV11ST8Uvt+abT6eBDYn298x0lz5Ry+amEg8Hw149vZHcOeQCNxQoDdPOfgdhtRUc/IYzcBV0eVmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AR7ZmQ7+5WqVdjEuq81tPEDznX/sVXs8BHuZ4r56wrQ=;
 b=Npy7ivkObSVVSutowI/HAbsROvfZbgwM7XiTmW/f/etUC9eZQo7hhwVuAMgJo4CjwCuR6ad93DzoGO6fN6EWRY2iE+l/lRZp7J+qYYO+DYDN0M8EOMdG5HVy/s/t0h+3hEXXs9ai3yXcVFTeRsoMY8eSpDgFjGwBOEjrxFtVgZA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by CY5PR10MB6117.namprd10.prod.outlook.com (2603:10b6:930:37::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 19:06:39 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 19:06:39 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
        Andrii Nakryiko
 <andrii.nakryiko@gmail.com>
CC: <bpf@vger.kernel.org>, <linux-arch@vger.kernel.org>,
        <linux-debuggers@vger.kernel.org>, <linux-doc@vger.kernel.org>,
        <linux-kbuild@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <linux-kselftest@vger.kernel.org>, <linux-modules@vger.kernel.org>,
        "Aaron
 Tomlin" <atomlin@atomlin.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        "Daniel
 Borkmann" <daniel@iogearbox.net>,
        Daniel Gomez <da.gomez@kernel.org>,
        "Eduard
 Zingerman" <eddyz87@gmail.com>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        "Ihor
 Solodrai" <ihor.solodrai@linux.dev>,
        Jiri Olsa <jolsa@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        "Luis
 Chamberlain" <mcgrof@kernel.org>,
        "Martin KaFai Lau" <martin.lau@linux.dev>,
        Nathan Chancellor <nathan@kernel.org>,
        "Nicolas Schier" <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>,
        Randy Dunlap <rdunlap@infradead.org>,
        Sami
 Tolvanen <samitolvanen@google.com>,
        "Shuah Khan" <shuah@kernel.org>,
        Shuah
 Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
        Yonghong Song
	<yonghong.song@linux.dev>,
        Tony Ambardar <tony.ambardar@gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
In-Reply-To: <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
 <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
 <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
 <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
 <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com>
Date: Fri, 11 Dec 2026 11:06:37 -0800
Message-ID: <875wwz4oxu.fsf@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: PH7P221CA0003.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:32a::33) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|CY5PR10MB6117:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f85adb1-7d06-41a1-3d12-08df57b9e2d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|22082099003|261026140227099003|261021135927099003|261022105027099003|261022075727099003|261021121427099003|10067099003|261009223027099003|261102123227099003|261028144727099003|18002099003|4143699003|56012099006|6133799003|4133799003;
X-Microsoft-Antispam-Message-Info:
	EEaMP98e3AvwYNxNmmqEqiAA8OQLV8gkwd2DOVbR5Q07IrfpHNNbBEzZlTgaQJVTloAV2TvEFuPovp7mH9ybxe9NMcyKbheidv+polPhbJbHADRSBKgrqmc+KaeHx2MiemkR8X7kLaIKF6xM+gaFPBEuAkiVK9S8ey6dNfgAGMsgVuOr/BRBXPoO5mmmmM93sE7C2D/5SeUnZVBZXMjIjjvazgxjnpee/E6LOYnDwxjCJdIZc/KBrr2QHyJnBnGfoCaB2527/yFsE8M1PrEvwXHfRJ65C2+MrxuT5uxEP8StvggcCV4dwYqoMOr2mSdrvputpGFevu1Vnanf2K88ZRSsXORjWE1zl5vPN3y09Is7WyTednCHIkLBukP3ZE+Dj4rw78Mce7bRBlFwRS4L/lzDMCZ0mxSgaMXmZO20wjgErNHZkLCgwDSZMipTT3O49J8QVNWOdINgXojPD9gRdkl+XmrjpbT6pmgyUqmKauJr93rINl/ShjSljdu3x5IzV2pwemPhBtiNElfH6c5KYG+RonLZ5V0djBcEHG9xrJPZVkKdCUMIyi/RjrRVUPqNtZuzRF/9xqmVRV5Uhl7CDMC/POGwYhk6beei+z7qf1qfg7vE0cnIROrv4EuQ3/bS
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(22082099003)(261026140227099003)(261021135927099003)(261022105027099003)(261022075727099003)(261021121427099003)(10067099003)(261009223027099003)(261102123227099003)(261028144727099003)(18002099003)(4143699003)(56012099006)(6133799003)(4133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jquo3dqMiWMGAP5QUM7Wgoo4CJF4YjS3zInoH/rgk88CSxlxuTWXyFOvxJYC?=
 =?us-ascii?Q?ug1hTescpXYda66njQG26jA6UGf744U/e4pw+fpiiPOKICFl1YMgbkFZSxZU?=
 =?us-ascii?Q?g31wUROTrMTt22VhgjCHu7y7DOD4vAEM85swrR0DOFKldSjgAyvH71nR7wko?=
 =?us-ascii?Q?oRTsvEOPUjfHOauYweZaBR65ipHVIcbrl99dF/JflaPKgVVJqcSj8/sSubIf?=
 =?us-ascii?Q?vtYGke9IVXwHKAY/PDMAA2N4fad055di/rfy8Ro9a6r9rmroWXsC0fG87dNT?=
 =?us-ascii?Q?ZNIFCedxC7OJVwPSFgcr+EywadGjdQQo2jipFGahOIzfr27ZIw6eQIWQRHsL?=
 =?us-ascii?Q?2OYi2q6xwaxaPDbN67aW979+y2Zd0PnBhyvMZi+h+7WCS+exZbrhVC941DR4?=
 =?us-ascii?Q?UMfljGoUlkutKgahj5kgti4c2WXomJ+bXS+UEQLOkRaaF/Om212/DF6eUBWK?=
 =?us-ascii?Q?vAJlVU8B7C33odbgCqmvDsvynVnBfgr6Ob680m93Z25rOwe0XOLnvcat7Kg/?=
 =?us-ascii?Q?knAVGoanbuayzzFnjaIIHdTA0JUU07NacLwCa0G3JlfMqICzLMPTmdG3X+6/?=
 =?us-ascii?Q?y+fGe3Acq7FurN2nPXerpCDeIBWoWz6daB5hdN2isz/GFkRaiHcWDFRhY/wi?=
 =?us-ascii?Q?kNOS1taF0iayaHbJuXodPAuzH+BDR98JoS8VZJOTz5FdcSt2tCb0Up7sh/4H?=
 =?us-ascii?Q?HIeFvS85wNAS2vcj8tNansfeYYg+QYVUQLS21R+AkKVNr/XUplw2GKpVbMgs?=
 =?us-ascii?Q?BGocOu7KVv9UAi/RRL1CZLkcNB90fu8sKZfndrCLebxj47sTmBn/mcw2mIqb?=
 =?us-ascii?Q?1p3FPHP0UogHp4E/YTctwji8m5y30HvcfobiE0zUgiM/OXkQevmOt3jzKozb?=
 =?us-ascii?Q?dzwwmPmFYrA4nTJEey/v0XXW9YS176x0D5jWjGzTGi4z+xi+6PZI4QDvz7dj?=
 =?us-ascii?Q?YrA/cat6PrrTWLUwf4DElT1hq57Uw92ivOcMORFD3XEbuTij9DhcMj0KHcp1?=
 =?us-ascii?Q?pX8UMh7vB3iTKA+NkcE9OQwQav8e4IPCewPNnmortv9U3iPhtRaBhrCLgJxK?=
 =?us-ascii?Q?8i7CF5n1KZGHJv9keX+S8IGE+s4bmlOP1nmb9mZ7n+dVlQJVufZA96mR9zO3?=
 =?us-ascii?Q?sQfVa1Lk+rZLjpPsK094beTY2lyKyuLoNovLXzL+JfLf1jpESQRWWKG/SFoh?=
 =?us-ascii?Q?pFoMWNTT0ndE8z9KZwcZhtEbZTo/9peB19rdkCAfKCK1pnr7Em+/zk2JLXwv?=
 =?us-ascii?Q?10BF8ZlV3+JSaYMvIbhCVUEfYNYOk2UEO124lUZQw1jRPauhPOiQLJbwlcdq?=
 =?us-ascii?Q?lh2tpBhEVN131YBod/42fUdWJaxVYZiDCoC+PrZA2gOs1Tug/gzAgldbkHFM?=
 =?us-ascii?Q?a6SpS+7iYKpB5AnoI9GJSGFmb+YqiwZmDCf/nr349Y3Qf78C4nkIzT0ayaMn?=
 =?us-ascii?Q?ANUlJ9aQE1jNzqbizXcU+kglmOzebQQvYNemZe9FTT1nofJMJXiEumOr9YqL?=
 =?us-ascii?Q?A8TYE/EEOOLb4lhObeSo03ykUSXFcmgOJM1ascEQxDGlvlzDq3UNHFbCM2f+?=
 =?us-ascii?Q?dJMATCUx3WI/E1HpVEFipHmRVWjaNwfQ7b7qUX459BM2O37n3EuH89TrNfRF?=
 =?us-ascii?Q?WeDcNYCj534DHSAiuIYKLPGXYKxhL0XilHTs3jstGDYVET15xw7WVI2HJ1ml?=
 =?us-ascii?Q?6ZtzV3NTZ6aLIbNP1O+kDwXUs2ef8LLRGO4sZBWodn+puEMsaLs8PC+ZReak?=
 =?us-ascii?Q?nhoiqkUtGPoEVIcyWsFCdfJotbEjvN8=3D?=
X-Exchange-RoutingPolicyChecked:
	HBljbVh8X42EvYYsCYMNdBBZ7S4Mfwa1N0LJl+iv/OL1vnEhbwkh3nS8nPQN/F4q9eQZix3aWcnIajjqbHzJMqhjczujRvOwJj2y2ILf/2zNq5er1eUyMk2AG3JRjkTlk6VtHjXQmeyAmv0y1m7Fc4HD/kqswSj2+yRW8/qx6zVIq7/ujipdmU87wdS7JtYGvk1WAl6cSDfltT+s8gUvwGbgi9k3/Spq+y5iKxUdi70/tfUL31rH50KGB2CTh1tZuSJpY4ibYldicWB9fqiZZqi+oEkavRHeHQqay98Rx06ZZ79Gi3NLAfbtJOK+RqUVWuCRGYCmXbnCtn3IhDpkQA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	vdHtwwJ46pzQwgWB5g6EJKW9W8AB0vx/aUjkoUKgp1KO++29Fb4YdxjOemreMZUyb8ZAsEryw5FNkPH6TgFjJk+cCApUp4wTFBUY6WUK/QUkh6dD/e4KKvUVetcOdCSQi+ITDztvxtU5AvAFvz/YOMWMcl0LRHpiVnn/knsc3avfcjKBQ8hUlzHOMapsoETm0KqWbyyLkoyPZP6etuXz940MAJImf1LfmzsTisJY6MZzQ6qKmFmhrgOKC6fpqkINplBxmldSnVhOfq0Fp+aMrj5waFylieodDH/7Jql9Nq2lB236vqwv8R+PDiuvh2VmuMdUzgre2Tnm6WKB7kWlG7wwS/geUK1m5psKuNrOLUkKZHlwsPB/GYYNibmCTtozn/PomE4kknkUDguLfi3qWRu5ngiGJTSYPp+oboK+muqf3S9lbgH++ZSFv1WlCotiV6Z/cCY2+Wze+h4MvEuoVH+ZLsPtQ+u04EtHZZN4K/DlOzqJTGrBt5IDz2nLcTNnE+gGvqlDJ0LrHMD76g3bZyCzldDV6r9tooaOH/R2v9yLerKmJYrnzhh1FaaxyS4deN0/pvHA+l2T5/NPrAY1xgli2YhlM5HYy3VvJbYwnJE=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f85adb1-7d06-41a1-3d12-08df57b9e2d2
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:06:39.6926
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Kwdfs9/RiGkt4fF2oxsVAnvmQ+lDfBRi9FZkoit9xgeiVjplYf79znfKTo9r/kNWq6MC/o8/IbwnN/yztEhYwy7738NbUtOWfkdtnNCYWJ4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6117
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 suspectscore=0 adultscore=0 mlxlogscore=999 lowpriorityscore=0 bulkscore=0
 phishscore=0 malwarescore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612110076
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NiBTYWx0ZWRfX2ODcJAJBUzZG
 t/v3WK80asFZpJQR688Wk5J9bW+/RspR8wgtbJ/YGeK4l6Y+5jnaWdEIO355wekA6NX1RwVCl9P
 Al7m5Spz5m1AAIpp2dYaUMUrDnkthiprd1jfwgXSOJfZ3cJIRCqLlwGFqVVflHqRnbjMnHJxLth
 Vfr95cQXnEg3AByd+D4kfLwsLWevQtONP4ZKpoieCA3UyeK+htWHqcDiDylDiyIlFATlS9M/Sxf
 3LvsUfhRskqU/bxLnMSrrucqqO/nUB5Gy/B96OSo9GWKb4zDQDKeF2YB+WQc6KOymi2uwPCtzUC
 QhkebzCdE7fduBkHODXzibpOh767fN7N3tETCwv/LCxrHeMivbjI0pfPi+9kdTL207JzbE6URx3
 0Nm3auS7zLULVdJ+aYCTFPpKQf8ip1RcxtRN1npVOiEo1PiLzR18rOONfAVAhwDbfOssyNM/52r
 gvmZUJ0dsVzrhfBEeHTxjJc7apl7rNc8f52cWDxU=
X-Proofpoint-GUID: 5FI5t2Eq7mKlCNLxep7H1dAtIwzSd-Jy
X-Authority-Analysis: v=2.4 cv=e4WT2qp/ c=1 sm=1 tr=0 ts=6b1c49c8 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=7Gl3-_t3PgB9XO-mQDs3:22 a=VwQbUJbxAAAA:8 a=yPCof4ZbAAAA:8 a=pGLkceISAAAA:8
 a=MhAyj7lBNBdkcvR_sA4A:9 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:12092
X-Proofpoint-ORIG-GUID: 5FI5t2Eq7mKlCNLxep7H1dAtIwzSd-Jy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NiBTYWx0ZWRfX4lnwRwiEtCBG
 YhwT2gftZvglzl4lLa6VtTCvDN0cfcwfTBymHRaDfN0N7ZXwWDRBeyxmbK0SDAQYLWYd7uTkvep
 HraIX76zXV7mm2hlVKVO8QUYL1TAG6jv+pUU3aJBuB19tztWcICv

Regardless of the way forward for globals, it sounds like we have
concensus that ".inline" should become something like ".extra" before
tools consume it. Here's a patch for that:
https://lore.kernel.org/bpf/20261211184657.924216-1-stephen.s.brennan@oracle.com/T/#u

"Alexei Starovoitov" <alexei.starovoitov@gmail.com> writes:
> This Message Is From an External Sender 
> This message came from outside your organization. 
> Report Suspicious 
>  
> On Fri, Dec 11, 2026 at 10:23 AM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
>> Seems like Omar and Stephen would really benefit from having ability
>> to have global variables embedded, while keeping much larger "tracing
>> extras" BTF separately, so that's just another vote for a separation.
>
> I see. so the main use case is to keep global vars in vmcore memory.
> Fine, but then there is no need for separate .ko, ELF section
> and sysfs file.
> Just add them to base BTF under bool kconfig?
> bpf progs will be able to use them via typed __ksym.
> That would be a plus.

This was my approach last year. At the time, the concensus[1]
seemed to be that adding global variables to the core BTF would
be too large for some consumers, and the extra ".ko" approach was
brought up to solve that.

Of course Alan was the one who did the dirty work of implementing that
(thank you, Alan!!).

[1]: https://lore.kernel.org/linux-debuggers/CAADnVQLiyezBW34dhkwZw+mWmkFAYMZUdHbOa4uYCdPbgS10SQ@mail.gmail.com/

If the concensus has shifted, and we think it belongs in core (with the
option for embedded use cases, e.g. Openwrt, to disable), then I'm even
happier with that. (Ccing Tony from that discussion since he had chimed
in regarding Openwrt).

> If we go with separate ko then it can still be one 12M ko
> with global and inlines and kdump service will load it
> at boot.

True. You can also package btf_vmlinux_extra.ko in the kdump initrd to
make it accessible to drgn.

> I'd think for drgn run in kdump the inline func info will also
> be useful to stack traces at least.

I think it will be useful too. It's just a matter of degree. Inline info
is nice-to-have. Without global variables, no drgn script will run at
all.

Thanks,
Stephen
